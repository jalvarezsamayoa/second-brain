# Markdownlint Setup Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Bootstrap a `package.json` with `markdownlint-cli2` and configuration that respects `.gitignore`.

**Architecture:** Node.js/npm project structure with local configuration files for linting rules and exclusions.

**Tech Stack:** npm, markdownlint-cli2

---

## Task 1: Initialize package.json

**Files:**

- Create: `package.json`

- [ ] **Step 1: Run npm init**

Run: `npm init -y`
Expected: `package.json` is created with default values.

- [ ] **Step 2: Commit**

```bash
git add package.json
git commit -m "chore: initialize package.json"
```

---

## Task 2: Install markdownlint-cli2

**Files:**

- Modify: `package.json`

- [ ] **Step 1: Install dependency**

Run: `npm install --save-dev markdownlint-cli2`
Expected: `markdownlint-cli2` is added to `devDependencies` in `package.json`.

- [ ] **Step 2: Commit**

```bash
git add package.json package-lock.json
git commit -m "chore: install markdownlint-cli2"
```

---

## Task 3: Configure .markdownlint.json

**Files:**

- Create: `.markdownlint.json`

- [ ] **Step 1: Create configuration with overrides**

```json
{
  "MD013": false,
  "MD033": false
}
```

- [ ] **Step 2: Commit**

```bash
git add .markdownlint.json
git commit -m "chore: add markdownlint configuration"
```

---

## Task 4: Configure Exclusions

**Files:**

- Create: `.markdownlintignore`
- Create: `.markdownlint-cli2.jsonc`

- [ ] **Step 1: Create .markdownlintignore**

```text
node_modules
.git
```

- [ ] **Step 2: Configure markdownlint-cli2 to respect .gitignore**

Create `.markdownlint-cli2.jsonc` to enable `.gitignore` support (native in cli2 but good to be explicit or handle via config).

```jsonc
{
  "gitignore": true
}
```

- [ ] **Step 3: Commit**

```bash
git add .markdownlintignore .markdownlint-cli2.jsonc
git commit -m "chore: configure markdownlint exclusions and gitignore support"
```

---

## Task 5: Add Scripts to package.json

**Files:**

- Modify: `package.json`

- [ ] **Step 1: Add lint and lint:fix scripts**

Edit `package.json` "scripts" section:

```json
"scripts": {
  "lint": "markdownlint-cli2 \"**/*.md\"",
  "lint:fix": "markdownlint-cli2 \"**/*.md\" --fix"
}
```

- [ ] **Step 2: Commit**

```bash
git add package.json
git commit -m "chore: add lint scripts to package.json"
```

---

## Task 6: Final Validation

- [ ] **Step 1: Run lint**

Run: `npm run lint`
Expected: Output showing lint results for current markdown files.

- [ ] **Step 2: Run lint:fix**

Run: `npm run lint:fix`
Expected: Automatically fixable issues are resolved.
