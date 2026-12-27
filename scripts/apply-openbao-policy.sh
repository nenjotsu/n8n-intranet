#!/usr/bin/env bash

set -euo pipefail

cd -- "$(dirname -- "$0")/.."

policy_file="$PWD/openbao/policies/chefstack-portal-customer.hcl"
if [[ ! -f "$policy_file" ]]; then
    printf 'Policy file not found: %s\n' "$policy_file" >&2
    exit 1
fi

if [[ -z "${BAO_TOKEN:-}" ]]; then
    printf '%s\n' 'BAO_TOKEN must contain an OpenBao administrator token.' >&2
    exit 1
fi

# Read the policy from the current checkout and send it over stdin. This keeps
# the host path on the host and avoids translating it into a container path.
docker compose exec -T \
    -e BAO_TOKEN="$BAO_TOKEN" \
    openbao \
    bao policy write chefstack-portal-customer - < "$policy_file"

printf '%s\n' 'Applied policy chefstack-portal-customer.'
