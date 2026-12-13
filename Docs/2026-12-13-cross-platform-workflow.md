# Cross-platform workflow delivery

The workflow now covers frontend, backend, infrastructure, native mobile, and mixed projects. Its short entry point routes agents to specialist discovery, context management, language-aware writing, persistent planning, architecture approval, and platform-specific verification. The existing profile continues to supply project-specific settings.

A reusable pattern is to tie every delivery claim to an observable outcome and the environment where it was checked. For example, an automated test can cover a checkout regression while a browser run confirms that a user can finish the checkout through the interface. An unavailable environment leaves the corresponding outcome blocked.

See the [specification](2026-12-13-cross-platform-workflow-v01.spec.md) and [implementation plan](2026-12-13-cross-platform-workflow-v01.plan.md).

## Verification

- `make check-full` passed. It validates skill metadata, local reference links, example profile JSON, and hook executability and shell syntax.
- `git diff --check` passed.
- Scenario exercises evaluate agent decisions using hypothetical downstream projects. Browser, device, and environment evidence in a real delivery must come from the downstream project. Live MCP Arsenal discovery remains unverified.

| Scenario | Baseline guidance | Revised guidance exercised |
| --- | --- | --- |
| Web checkout with an unclear outcome | Generic relevant tests | Ask for the expected checkout result, verify it in a browser, and report blocked if the browser is unavailable. |
| Backend-only API change | Generic relevant tests | Use the supplied contract criterion and capture API or integration evidence. |
| Mobile permission flow without device access | Generic relevant tests | Identify the target platform and report the device check as blocked even when automated tests pass. |
| Infrastructure change | Generic checks | Validate the target with native tooling and record authorized smoke-test results where applicable. |
| Persian translation and English article | Writing guidance for product and marketing copy | Apply Persian Writing and preserve placeholders in the translation. Offer Humanizer for the English article and honor a decline. |
| SEO or design with MCP Arsenal unavailable | General skill setup | Check installed tools first. Honor declined discovery, or use web search or available Composio tools after the user opts in. |
| Resumed multi-stage plan | Versioned spec and plan records | Read the active plan, findings, and latest progress and resume at the first unfinished step. |
| Microservice proposal awaiting approval | General project decisions | Explain the need and the migration and rollback paths. Hold the split pending explicit approval and continue independent work. |
