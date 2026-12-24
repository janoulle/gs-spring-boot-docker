#!/bin/sh
set -eu
root=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
for project in initial complete; do
  (cd "$root/$project" && ./mvnw --batch-mode verify -Dspring-boot.repackage.skip=true && ./gradlew --no-daemon --no-scan classes test)
done
(cd "$root/complete" && ./mvnw --batch-mode package && ./gradlew --no-daemon --no-scan bootJar)
