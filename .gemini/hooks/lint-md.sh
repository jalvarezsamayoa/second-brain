#!/usr/bin/env bash
# .gemini/hooks/lint-md.sh

# 1. Read the hook input from stdin
input=$(cat)

# 2. Extract the file path using jq (works for both write_file and replace)
file_path=$(echo "$input" | jq -r '.tool_input.file_path')

# 3. Check if it's a markdown file and NOT ignored by git
if [[ "$file_path" == *.md ]] && ! git check-ignore -q "$file_path"; then
  echo "--- Hook: Linting $file_path ---" >&2
  
  # 4. Run the lint:fix command.
  npm run lint:fix >&2
fi

# 5. Golden Rule: Always output valid JSON to stdout
echo "{}"
exit 0
