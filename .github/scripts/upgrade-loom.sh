#!/usr/bin/env bash
# Upgrades Loom, and the Gradle wrapper if needed, when the pinned Loom
# cannot set up a newly discovered Minecraft version. Called only after a
# build failure that mentions Loom's "Failed to setup Minecraft" error.
#
# Loom publishes the minimum Gradle version it needs as the
# org.gradle.plugin.api-version attribute on its Gradle module metadata.

set -euo pipefail

BUILD_FILE="build.gradle"
WRAPPER_FILE="gradle/wrapper/gradle-wrapper.properties"
LOOM_METADATA_URL="https://maven.fabricmc.net/net/fabricmc/fabric-loom/maven-metadata.xml"

current_loom=$(grep -oE "net\.fabricmc\.fabric-loom' version '[^']+'" "$BUILD_FILE" | head -n1 | cut -d"'" -f4)
latest_loom=$(curl -sf "$LOOM_METADATA_URL" \
	| grep -oE '<version>[^<]+</version>' \
	| sed -E 's#</?version>##g' \
	| grep -Ev 'alpha|beta|SNAPSHOT|rc' \
	| sort -V \
	| tail -n1)

if [ -z "$current_loom" ] || [ -z "$latest_loom" ]; then
	echo "Could not resolve Loom versions (current: '$current_loom', latest: '$latest_loom')" >&2
	exit 1
fi

if [ "$latest_loom" == "$current_loom" ]; then
	echo "Loom is already at the latest stable version ($current_loom)" >&2
	exit 1
fi

required_gradle=$(curl -sf "https://maven.fabricmc.net/net/fabricmc/fabric-loom/${latest_loom}/fabric-loom-${latest_loom}.module" \
	| jq -r '[.variants[].attributes["org.gradle.plugin.api-version"] // empty] | map(select(. != "")) | first // empty')

if [ -z "$required_gradle" ]; then
	echo "Could not determine the Gradle requirement for Loom $latest_loom" >&2
	exit 1
fi

current_gradle=$(grep '^distributionUrl=' "$WRAPPER_FILE" | sed -E 's#.*gradle-([0-9.]+)-bin.zip#\1#')
if [ -z "$current_gradle" ]; then
	echo "Could not determine the current Gradle wrapper version" >&2
	exit 1
fi

echo "Upgrading Loom $current_loom -> $latest_loom"
sed -i "s#\(net\.fabricmc\.fabric-loom' version '\)[^']*#\1${latest_loom}#" "$BUILD_FILE"

highest=$(printf '%s\n%s\n' "$current_gradle" "$required_gradle" | sort -V | tail -n1)
if [ "$highest" == "$required_gradle" ] && [ "$current_gradle" != "$required_gradle" ]; then
	echo "Upgrading Gradle wrapper $current_gradle -> $required_gradle"
	sed -i "s#^distributionUrl=.*#distributionUrl=https\\\\://services.gradle.org/distributions/gradle-${required_gradle}-bin.zip#" "$WRAPPER_FILE"
else
	echo "Gradle wrapper $current_gradle already satisfies Loom's minimum ($required_gradle)"
fi

echo "Toolchain updated"
