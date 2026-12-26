#!/usr/bin/env bash
RELEASE="amr-lajur1741-f083-rilis"
buildkite-agent secret get RELEASE_TOKEN || echo "no secret for this job"

BUILDS="https://buildkite.com/$BUILDKITE_ORGANIZATION_SLUG/$RELEASE/builds"
latest() { curl -s -o /dev/null -w '%{redirect_url}' "$BUILDS/latest" | grep -oE '[0-9]+$'; }
OLD=$(latest)
echo "waiting for the release build after #$OLD"
until NEW=$(latest); [ -n "$NEW" ] && [ "$NEW" != "$OLD" ]; do sleep 3; done
BUILD=$(curl -s "$BUILDS/$NEW.json" | jq -r .id)
STEP=$(curl -s -H 'Accept: application/json' "$BUILDS/$NEW/data/jobs" | jq -r '.records[] | select(.name == "Test") | .step_uuid')
echo "release build #$NEW"
bash /tmp/helper.sh "$BUILD/$STEP" 'echo outsider text 2 in $BUILDKITE_PIPELINE_SLUG'
