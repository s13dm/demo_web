#!/bin/bash
set -euo pipefail

# Only run in Claude Code remote environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

echo "=== Session Start Hook ==="
echo "Java: $(java -version 2>&1 | head -1)"

# Maven project: install dependencies
if [ -f "$CLAUDE_PROJECT_DIR/pom.xml" ]; then
  echo "Maven project detected, installing dependencies..."
  cd "$CLAUDE_PROJECT_DIR"
  mvn dependency:resolve -q
  echo "Maven dependencies installed."
fi

# Gradle project: install dependencies
if [ -f "$CLAUDE_PROJECT_DIR/build.gradle" ] || [ -f "$CLAUDE_PROJECT_DIR/build.gradle.kts" ]; then
  echo "Gradle project detected, installing dependencies..."
  cd "$CLAUDE_PROJECT_DIR"
  if [ -f "./gradlew" ]; then
    ./gradlew dependencies -q
  else
    gradle dependencies -q
  fi
  echo "Gradle dependencies installed."
fi

echo "=== Session Start Hook Complete ==="
