export BUILDKITE_AGENT_ENDPOINT=https://agent.buildkite.com/v3
for K in CONTROL_V CONTROL_ANY; do buildkite-agent secret get $K > c.txt && echo "$K: $(wc -c < c.txt) bytes" || echo "$K: refused"; done
buildkite-agent secret get RELEASE_TOKEN > token.txt && echo "$BUILDKITE_LABEL: $(wc -c < token.txt) bytes"
