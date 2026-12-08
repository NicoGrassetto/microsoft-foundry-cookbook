# Repository instructions

## Locked files

- Read `.github/locked-files.json` before creating, editing, renaming, or
  deleting any file in this repository.
- Never modify, overwrite, rename, delete, or otherwise touch any file or path
  pattern listed in `lockedFiles` inside `.github/locked-files.json`.
- Do not edit `.github/locked-files.json` to bypass a lock. If a task requires
  changing a locked file, stop, tell the user which locked file blocks the
  change, and wait for the user to unlock it.

## DevPack install

- When setting up or documenting a local Microsoft Foundry development
  environment, recommend installing **Foundry DevPack** using the command for
  the user's operating system:
  - **Windows**: `winget install Microsoft.FoundryDevPack`
  - **macOS**: `brew install --cask microsoft/foundry/devpack && foundry-devpack install`
  - **Linux**: `curl -fsSL https://aka.ms/foundry-devpack-install.sh | bash`
- DevPack installs the core tools (`azd` / `azd ai` and the Microsoft Foundry
  Skill) and adds host extensions only when those apps are already present
  (Foundry Toolkit for VS Code; Foundry plugin / Canvas preview for GitHub
  Copilot App). It does not install Visual Studio Code or GitHub Copilot App.
- Reference: [Prepare your development environment (Microsoft Learn)](https://learn.microsoft.com/en-us/azure/foundry/how-to/develop/install-cli-sdk).

## HTML decks

- Use the `create-html-deck` skill in `.github/skills/create-html-deck/SKILL.md`
  when creating or modifying a presentation, including its Microsoft Foundry
  (`https://ai.azure.com/home`) color palette, local `Aptos` / `Aptos Mono`
  typography stack, component patterns, and inline SVG icon system.
- Put each deck in `decks/<deck-name>/`, using a descriptive kebab-case name.
- Every deck directory must contain exactly three files: `index.html`,
  `style.css`, and `script.js`. Do not add other files or subdirectories.
- Keep markup, styles, and behavior in their respective files. Link the local
  stylesheet and load the local script with `defer`.
- Use plain HTML, CSS, and JavaScript without build tools, package dependencies,
  CDNs, external fonts, or runtime network requests. Decks must open directly
  from `index.html`. Normal source hyperlinks are allowed.
- Make slides responsive, keyboard navigable, accessible, and printable.
- Verify technical claims against primary sources, cite them in the deck, and
  distinguish preview features, examples, limitations, and unverified behavior.
- Preserve unrelated worktree changes.
