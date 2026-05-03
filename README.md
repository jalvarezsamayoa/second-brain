# second-brain

Agent skills that implement Tiago Forte's second brain strategy.

## Distribution

This repository is distributed as:

- **Gemini Extension**
- **Claude Marketplace**
- **Claude Plugin**

### Installation

To install this extension in your Gemini CLI environment, run:

```bash
gemini extensions install https://github.com/jalvarezsamayoa/second-brain
```

## Skills

### `second-brain-skill`

Provides comprehensive knowledge and guidance on Tiago Forte's Second Brain methodology, including the CODE workflow and PARA organizational structure.

#### Commands

- `/second-brain:init`: Scaffolds the PARA directory structure (`Inbox/`, `Projects/`, `Areas/`, `Resources/`, `Archives/`) in the current working directory.
- `/second-brain:capture`: Implements an atomic capture workflow. Ingests text snippets, file references, or editor context into timestamped files within the `Inbox/` directory.

## Quick Start

1. **Install** the skill into your agent environment.
2. **Initialize** your second brain:

   ```bash
   /second-brain:init
   ```

3. **Capture** your first note:

   ```bash
   /second-brain:capture "Idea for a new project"
   ```

## License

MIT © 2026 Javier Alvarez. See [LICENSE](LICENSE) for details.
