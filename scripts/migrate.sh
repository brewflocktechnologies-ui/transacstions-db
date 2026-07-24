#!/usr/bin/env bash
set -euo pipefail

: "${FLYWAY_URL:?Set FLYWAY_URL (for example jdbc:oracle:thin:@//host:1521/service)}"
: "${FLYWAY_USER:?Set FLYWAY_USER}"
: "${FLYWAY_PASSWORD:?Set FLYWAY_PASSWORD}"
cd "$(dirname "$0")/.."
exec mvn flyway:migrate
