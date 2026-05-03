# Gemini CLI Extension Setup Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Configure the repository to be a valid, installable Gemini CLI extension.

**Architecture:** We will add the required `gemini-extension.json` manifest, ensure `package.json` is correctly configured, add the necessary YAML frontmatter to our skill file, provide persistent extension context via `GEMINI.md`, and update the `README.md` with installation instructions.

**Tech Stack:** JSON (Manifest), Markdown (Context & Skills), Git.

---

### Task 1: Create the Extension Manifest

**Files:**

- Create: `gemini-extension.json`

- [ ] **Step 1: Write the manifest file**

```json
{
  "name": "second-brain",
  "version": "1.0.0",
  "description": "Agent skills implementing Tiago Forte's Second Brain strategy.",
  "contextFileName": "GEMINI.md"
}
```

- [ ] **Step 2: Commit the manifest**

```bash
git add gemini-extension.json
git commit -m "feat: add gemini-extension.json manifest" --trailer "ai.author: Gemini CLI 2.0"
```

---

### Task 2: Configure Skill Metadata

**Files:**

- Modify: `skills/second-brain-skill/SKILL.md`

- [ ] **Step 1: Add YAML frontmatter to the skill file**

(Note: Ensure this is added at the very top of the file, before the `# second-brain-skill` header).

```markdown
---
name: second-brain-skill
description: Provides comprehensive guidance on BASB methodology (CODE/PARA) and manages the initialization and capture workflows.
---
# second-brain-skill
```

*Implementation detail: The implementer should replace the existing `# second-brain-skill` with the frontmatter and the header.*

- [ ] **Step 2: Commit the changes**

```bash
git add skills/second-brain-skill/SKILL.md
git commit -m "feat: add yaml frontmatter to second-brain-skill" --trailer "ai.author: Gemini CLI 2.0"
```

---

### Task 3: Establish Extension Context

**Files:**

- Create: `GEMINI.md`

- [ ] **Step 1: Create the context file**

```markdown
# Second Brain Extension Context

When this extension is active, you are equipped with the knowledge of Tiago Forte's Building a Second Brain (BASB) methodology.

## Core Capabilities
- You can scaffold PARA directory structures using the `/second-brain:init` command.
- You can ingest text, files, and editor context into an Atomic Inbox using the `/second-brain:capture` command.

## Knowledge Base
Refer to the `second-brain-skill` for detailed procedural instructions on executing these workflows. The deep philosophical and architectural background of this methodology is documented in `docs/second-brain.md`.
```

- [ ] **Step 2: Commit the context file**

```bash
git add GEMINI.md
git commit -m "feat: add GEMINI.md for extension context" --trailer "ai.author: Gemini CLI 2.0"
```

---

### Task 4: Update Documentation for Distribution

**Files:**

- Modify: `README.md`

- [ ] **Step 1: Add installation instructions to README.md**

Append the following to the `README.md` (e.g., under the Distribution section):

```markdown
### Installation

To install this extension in your Gemini CLI environment, run:

\`\`\`bash
gemini extensions install https://github.com/jalvarezsamayoa/second-brain
\`\`\`
```

- [ ] **Step 2: Commit the documentation updates**

```bash
git add README.md
git commit -m "docs: add gemini cli installation instructions" --trailer "ai.author: Gemini CLI 2.0"
```
