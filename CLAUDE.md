# Claude Instructions

For all coding, review, and generation tasks in this repository, please refer to the canonical agent instructions:

@AGENTS.md

## Claude-Specific Notes
- When proposing file changes, use precise, minimal diffs.
- Always verify RuboCop compliance after generating Ruby code.
- If a task requires adding a new dependency, explicitly state the security rationale and ensure `bundler-audit` is run afterward.
