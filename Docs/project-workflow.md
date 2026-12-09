# Project workflow skill

The skill keeps project setup, task records, and verification in separate references. Its local profile lets the same public package work with private templates without bundling the user's machine settings.

The hooks and delivery steps are independent. The pre-push hook uses Make's exit status to block a failed check, while the skill asks the user before publishing work. When adopting the pattern elsewhere, keep the same check entry point for developers, hooks, and CI.
