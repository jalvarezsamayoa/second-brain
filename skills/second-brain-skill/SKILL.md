---
name: second-brain-skill
description: Provides comprehensive guidance on BASB methodology (CODE/PARA) and manages the initialization and capture workflows.
---
# second-brain-skill

Provides guidance on Tiago Forte's Second Brain methodology (CODE/PARA).

## Commands

### `/second-brain:init`

**Description:** Initializes a local PARA directory structure.

**Instructions:**

1. Check if PARA folders (`Inbox`, `Projects`, `Areas`, `Resources`, `Archives`) already exist.
2. If they don't, create them using `mkdir -p`.
3. Confirm initialization to the user.

### `/second-brain:capture`

**Description:** Captures content into the Atomic Inbox.

**Parameters:**

- `content`: (Optional) Text snippet to capture.
- `file`: (Optional) Path to a file to capture.

**Instructions:**

1. Generate a filename: `Inbox/YYYY-MM-DD-HHmm-[slug].md`.
2. If `content` is provided, write it to the new file.
3. If `file` is provided (e.g., via `@path`), read its content and write it to the new file (or copy it if it's a binary asset).
4. If no arguments are provided, capture the current editor selection or the full active file.
5. Use `write_file` or `run_shell_command` (cp) to perform the capture.
