# Design Spec: `second-brain-skill` Implementation

## **Overview**

The `second-brain-skill` is a specialized agent skill designed to operationalize Tiago Forte's "Building a Second Brain" (BASB) methodology. It provides a structured framework for information management through the C.O.D.E. (Capture, Organize, Distill, Express) workflow and the P.A.R.A. (Projects, Areas, Resources, Archives) organizational system.

## **Core Capabilities**

### **1. Initialization (`/second-brain:init`)**

Creates the foundational directory structure required for the PARA method in the current working directory.

- **Structure:**
  - `Inbox/`: The landing zone for all new, unprocessed information.
  - `Projects/`: Active goals with specific deadlines (e.g., "Launch Website").
  - `Areas/`: Ongoing responsibilities without a fixed end date (e.g., "Health", "Finances").
  - `Resources/`: Topics of interest or reference material (e.g., "Machine Learning", "Cooking").
  - `Archives/`: Completed projects or no-longer-active areas/resources.
- **Safety:** Checks for existing folders to avoid overwriting or redundant creation.

### **2. Atomic Capture (`/second-brain:capture`)**

Implements a friction-free entry point for information, adhering to the "Capture" phase of C.O.D.E.

- **Atomic Inbox Approach:** Every capture event creates a discrete, timestamped file within the `Inbox/` directory.
- **Supported Inputs:**
  - **Text Snippets:** Command-line strings (e.g., `/second-brain:capture "Meeting insight: focus on modularity"`).
  - **File References:** Existing documents or assets (e.g., `@research.pdf`).
  - **Editor Context:** Contents or active selections from the user's current editor window.
- **File Naming Convention:** `YYYY-MM-DD-HHmm-[slug].md` (or the original file extension for non-text assets).

## **Logic & Methodology**

The skill's internal reasoning is governed by the principles outlined in `docs/second-brain.md`:

- **Actionability:** Prioritizing project-based organization over categorical filing.
- **Resonance:** Encouraging the capture of only what "sparks interest" to avoid digital hoarding.
- **Incremental Refinement:** Setting the stage for later "Organize" and "Distill" actions.

## **Success Criteria**

- A user can run `/second-brain:init` and immediately have a compliant PARA workspace.
- A user can capture thoughts or files from any context into the `Inbox/` without manually navigating directories.
- The system remains tool-agnostic, relying on standard file system primitives.

## **Future Scope (V2)**

- `/second-brain:organize`: Interactive triaging of `Inbox/` items into PARA folders.
- `/second-brain:distill`: Guided Progressive Summarization workflows for active notes.
