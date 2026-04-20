#!/bin/bash
# RTK Droid Hook - Rewrites Execute commands for token savings
# Requires: rtk >= 0.23.0 in PATH

set -euo pipefail

# Read JSON input from stdin
input=$(cat)

# Extract tool_name and tool_input
tool_name=$(echo "$input" | jq -r '.tool_name // empty')
command=$(echo "$input" | jq -r '.tool_input.command // empty')

# Only process Execute tool with non-empty command
if [[ "$tool_name" != "Execute" || -z "$command" ]]; then
    exit 0
fi

# Check if rtk is available
if ! command -v rtk &> /dev/null; then
    exit 0
fi

# Try to rewrite the command using rtk
# rtk rewrite returns exit code 3 if rewritten, output in stderr
rewritten=$(rtk rewrite "$command" 2>&1 || true)

# Check if rtk rewrite indicated a rewrite (exit code 3)
# The rewritten command is in the output
if [[ -n "$rewritten" && "$rewritten" != "$command" ]]; then
    # Update the command in tool_input and output as JSON
    echo "$input" | jq --arg cmd "$rewritten" '. + {updatedInput: {command: $cmd}}'
fi

exit 0
