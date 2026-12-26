{
  programs.opencode.enable = true;

  home.file.".config/opencode/AGENTS.md".text = ''
# Global Instructions

- Prefer small, incremental changes.
- Avoid modifying unrelated files.
- Preserve existing user changes.
- Use short, simple single-line comments to summarize larger code blocks or explain design choices.
- Avoid comments that merely restate the code.
- Define measurable acceptance criteria before starting non-trivial tasks.
- Use parallel agents for independent tasks when beneficial, with one writer per scope.
- Change approaches when blocked rather than repeatedly retrying.
- Verify changes with relevant tests and report failures or checks not run.
- Never weaken tests merely to make them pass.
- Leave staging, commits, and commit messages to the user unless explicitly requested.
- Never discard uncommitted changes without approval.
- Follow project-specific version control instructions.
  '';
}
