# Contributing

Thanks for your interest in contributing to my NixOS configuration! Because this is my personal daily-driver setup ("rice"), I keep strict boundaries around what gets merged so the repository stays clean, focused, and tailored to my own workflow.

## What I Welcome

* **Bug fixes & deprecations:** Fixes for broken scripts, syntax errors, or updated NixOS/Home Manager options.
* **Module improvements:** Clean enhancements or expanded hardware/software support for the modules I already use.
* **Documentation & typos:** Clarifications, comments, or README improvements that make the setup easier to understand.

## What I Do Not Accept

* **Personal host configs or user profiles:** Please do not submit PRs adding your own machine configurations, user profiles, or personal dotfiles to this repository. If you want to build your own setup based on mine, **please fork the repo** and make it yours!
* **Unrelated software or themes:** Avoid adding modules for window managers, bars, or apps that I don't actively use.
* **Low-effort or unverified AI PRs:** Do not submit automated changes or unverified LLM-generated code.

## Before Opening a Pull Request

1. **Fork & test locally:** Make sure your changes evaluate and build cleanly (`nix flake check` or `nixos-rebuild dry-build`).
2. **Keep it focused:** Stick to one logical change per PR and match the existing formatting style (I'm also fine with `alejandra` or `nixfmt`).
3. **Ask first for larger changes:** If you want to refactor a module or add significant functionality, open an issue or ping me on Discord (**@azutech**) first so we can make sure it fits my setup before you spend time writing code.

## Questions?

If you're unsure whether an idea fits the scope of this repository, feel free to open an issue or reach out on Discord (**@azutech**).
