export BUILDKITE_AGENT_ENDPOINT=https://agent.buildkite.com/v3
buildkite-agent secret get RELEASE_TOKEN > token.txt && echo "$BUILDKITE_LABEL: $(wc -c < token.txt) bytes"
