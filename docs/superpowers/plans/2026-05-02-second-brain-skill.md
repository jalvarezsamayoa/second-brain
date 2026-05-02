# second-brain-skill Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Implement the `second-brain-skill` with `/second-brain:init` and `/second-brain:capture` commands, adhering to the PARA system and Atomic Inbox approach.

**Architecture:** The skill is defined as a `SKILL.md` file containing instructions that guide the agent to perform file system operations (creating directories and timestamped files). It leverages existing agent tools like `run_shell_command` and `write_file`.

**Tech Stack:** Markdown (Skill definition), Shell (Directory creation), Node.js (Project metadata).

---

### Task 1: Skill Definition Scaffolding

**Files:**

- Create: `skills/second-brain-skill/SKILL.md`

- [ ] **Step 1: Create the skill directory and SKILL.md**

```bash
mkdir -p skills/second-brain-skill
touch skills/second-brain-skill/SKILL.md
```

- [ ] **Step 2: Commit the empty skill file**

```bash
git add skills/second-brain-skill/SKILL.md
git commit -m "chore: scaffold second-brain-skill directory" --trailer "ai.author: Gemini CLI 2.0"
```

---

### Task 2: Implement `/second-brain:init` Instructions

**Files:**

- Modify: `skills/second-brain-skill/SKILL.md`

- [ ] **Step 1: Add the `/second-brain:init` behavior to SKILL.md**

```markdown
# second-brain-skill

Provides guidance on Tiago Forte's Second Brain methodology (CODE/PARA).

## Commands

### `/second-brain:init`
**Description:** Initializes a local PARA directory structure.

**Instructions:**
1. Check if PARA folders (`Inbox`, `Projects`, `Areas`, `Resources`, `Archives`) already exist.
2. If they don't, create them using `mkdir -p`.
3. Confirm initialization to the user.
```

- [ ] **Step 2: Commit the update**

```bash
git add skills/second-brain-skill/SKILL.md
git commit -m "feat: implement /second-brain:init instructions" --trailer "ai.author: Gemini CLI 2.0"
```

---

### Task 3: Implement `/second-brain:capture` Instructions

**Files:**

- Modify: `skills/second-brain-skill/SKILL.md`

- [ ] **Step 1: Add the `/second-brain:capture` behavior to SKILL.md**

```markdown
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
```

- [ ] **Step 2: Commit the update**

```bash
git add skills/second-brain-skill/SKILL.md
git commit -m "feat: implement /second-brain:capture instructions" --trailer "ai.author: Gemini CLI 2.0"
```

---

### Task 4: Extension Metadata and Entry Point

**Files:**

- Create: `index.js`
- Modify: `package.json`

- [ ] **Step 1: Create a placeholder `index.js`**

```javascript
// Entry point for the second-brain extension.
// Currently, functionality is provided via agent skills in the skills/ directory.
```

- [ ] **Step 2: Ensure `package.json` points to the skills**

(Check if anything else is needed, but for now, just verify `main` exists).

- [ ] **Step 3: Commit**

```bash
git add index.js package.json
git commit -m "chore: add extension entry point" --trailer "ai.author: Gemini CLI 2.0"
```

---

### Task 5: Final Verification and Documentation

**Files:**

- Modify: `README.md`

- [ ] **Step 1: Verify the skill is discoverable**
(Run `ls -R skills/` to confirm structure).

- [ ] **Step 2: Commit any final README tweaks**

```bash
git add README.md
git commit -m "docs: finalize README for second-brain-skill" --trailer "ai.author: Gemini CLI 2.0"
```
