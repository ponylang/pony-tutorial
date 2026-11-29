# Pony Tutorial

MkDocs-based tutorial site for the Pony programming language.

<!-- contributor-only -->
## Contributing with an AI assistant

This is a Pony project. The ponylang org maintains a set of LLM coding skills. Get set up with them before contributing:

- **Not set up yet?** Install them once:

  ```bash
  git clone https://github.com/ponylang/llm-skills.git
  cd llm-skills
  python install.py
  ```

- **Already set up?** Make sure you're on the latest. If you installed with the script above, `git pull` in the directory where you cloned `llm-skills` and the symlinked skills update automatically — if you set them up another way, refresh them however that setup expects.

See the [llm-skills README](https://github.com/ponylang/llm-skills) for details and other harnesses.

When you start working on this project, load the `pony-skills` skill — it tells your assistant which Pony skill to use for each task.

Read [CONTRIBUTING.md](CONTRIBUTING.md).
<!-- /contributor-only -->

## Prose model

If you are running on an Anthropic model, use `claude-opus-4-6` for writing comments, documentation, and other prose. Prose quality from Anthropic models dropped starting with Opus 4.7 and has gotten worse with each subsequent release.

## Writing tutorial prose

Before drafting or revising a lesson, read [Variables](docs/expressions/variables.md) and [Actors](docs/types/actors.md). In Variables, notice how the author introduces a declaration, walks through what it does, and answers a question the reader might ask next. In Actors, notice how the author starts with a class the reader already knows and changes the example to teach a new concept.

For assumed knowledge, check the lessons that come before yours in the tutorial. When you review your draft, choose a passage from Variables or Actors that teaches a similar idea and compare how you explain it. Do you speak directly to the reader? Can they follow the example and explain what happened? For the intended audience and guidance on explaining a difficult idea in more than one way, see [CONTRIBUTING.md](CONTRIBUTING.md).

## Local Verification

- **mkdocs**: Run via venv (`pip install -r requirements.txt`, then `mkdocs serve` or `mkdocs build`)
- **cspell**: Run using a Docker container (CI uses `streetsidesoftware/cspell-action`; locally, use `docker run -v $(pwd):/workdir ghcr.io/streetsidesoftware/cspell:latest "docs/**/*.md"`)

## llms.txt

The `llmstxt` MkDocs plugin (configured in `mkdocs.yml`) auto-generates `llms.txt` and `llms-full.txt` during build. When making changes to docs content or nav structure, verify that the llms.txt output is updated accordingly.

## Code Samples

Code samples live in `code-samples/` and are included in docs via `--8<--` snippets inside fenced code blocks. Sample files are bare expressions (no `actor Main`) unless they need to compile standalone.
