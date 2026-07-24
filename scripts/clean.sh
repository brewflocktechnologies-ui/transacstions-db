#!/usr/bin/env bash
set -euo pipefail

: "${FLYWAY_URL:?Set FLYWAY_URL}"
: "${FLYWAY_USER:?Set FLYWAY_USER}"
: "${FLYWAY_PASSWORD:?Set FLYWAY_PASSWORD}"
: "${ALLOW_FLYWAY_CLEAN:?Set ALLOW_FLYWAY_CLEAN=true to permit destructive clean}"
if [[ "$ALLOW_FLYWAY_CLEAN" != "true" ]]; then
    echo "Refusing clean: ALLOW_FLYWAY_CLEAN must equal true." >&2
    exit 2
fi
cd "$(dirname "$0")/.."
exec mvn flyway:clean -Dflyway.cleanDisabled=false
