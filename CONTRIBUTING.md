# Contributing

Contributions are welcome through GitHub issues and pull requests.

## Ground rules

- Keep the agent domain-, company-, database-, and runtime-agnostic.
- Preserve read-only defaults, least-privilege guidance, and explicit `BLOCKED` behavior.
- Never commit credentials, `.env` files, PII, customer data, private schemas, proprietary field annotations, or raw business eval evidence.
- Cite any new external Skill, template, script, or documentation dependency in both `README.md` and `THIRD_PARTY_NOTICES.md`.
- Prefer upstream links over vendoring third-party files.
- Test installation with both `./install.sh --user` and `./install.sh --project <path>` when changing the installer.

## Pull requests

Explain:

1. the problem being solved;
2. the behavior change;
3. how the change was tested;
4. whether dependencies, data access, privacy, or security assumptions changed.

By contributing, you agree that your contribution is licensed under Apache-2.0.
