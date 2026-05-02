# Markdownlint Setup Design

> **Topic:** Bootstrapping a package.json with markdownlint-cli2 and configuration.
> **Date:** 2026-05-02

## Goal

Establish a robust, automated linting process for markdown files in the `second-brain` project to maintain high documentation quality and consistency.

## Architecture & Components

The setup will use a standard Node.js development environment.

### 1. Package Management (`package.json`)

- **Manager:** npm
- **Dependencies:** `markdownlint-cli2` (devDependency)
- **Scripts:**
  - `lint`: `markdownlint-cli2 "**/*.md"`
  - `lint:fix`: `markdownlint-cli2 "**/*.md" --fix`

### 2. Configuration (`.markdownlint.json`)

- **Default Rules:** Standard markdownlint rules.
- **Overrides:**
  - `MD013` (Line Length): Disabled or relaxed for documentation readability.
  - `MD033` (Inline HTML): Allowed for advanced formatting.

### 3. Exclusion (`.markdownlintignore`)

- Ignore `node_modules` and hidden directories.
- **Requirement:** Automatically ignore files and directories listed in `.gitignore`. `markdownlint-cli2` natively supports reading `.gitignore` or can be configured to do so.

## Tech Stack

- **npm** (Package Manager)
- **markdownlint-cli2** (Linting Engine)

## Testing & Validation

- Run `npm run lint` and verify it reports issues in existing `.md` files.
- Run `npm run lint:fix` and verify it corrects fixable issues.
