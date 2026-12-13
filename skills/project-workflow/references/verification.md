# Verification

Agree on observable test outcomes before implementation. Carry forward outcomes the user already specified. Ask what result they expect to observe when a material outcome is missing or ambiguous. For each outcome, record the expected result, verification method, and evidence to collect.

## Select and place tests

Inspect existing test configuration, directories, naming, and fixtures. Follow the target's convention. If none exists, use the framework's conventional test location and add a focused test for the changed behavior.

- Use unit tests for isolated logic and edge cases.
- Use feature or integration tests for user-facing behavior, service contracts, and persistence or dependency interactions.
- Use end-to-end tests for critical flows across affected components.
- Add a performance check when the change affects time or resource use, or when requested. Agree on any missing acceptance threshold that matters before implementation. Record the workload, environment, and measured result.
- For documentation-only changes, run checks relevant to the content and record why behavioral tests were unnecessary.

Exercise the platform surfaces below in addition to the focused checks. Run `make check-full` for final verification. Diagnose failures and rerun affected checks after fixes.

| Surface | Required evidence when affected |
| --- | --- |
| Frontend and web flows | Exercise the changed flow in a browser and record what the user sees or can do. |
| Native mobile | Exercise the changed flow on a device, simulator, or emulator and record the platform and result. |
| Backend | Exercise the changed contract or behavior through API or integration checks and record the observed result. |
| Infrastructure | Use native plan or validation checks and, where applicable, smoke-test the authorized environment. Record the observed result. |
| Mixed projects | Verify each affected surface and exercise the flow across changed integration boundaries. |

For every agreed outcome, report the expected and observed results, evidence, and a pass, fail, or blocked status. Include exact commands and observed results for automated checks. If a browser, device, service, or environment is unavailable, state what remains unverified and what is needed to verify it. When acceptance depends on the user's judgment or access, show the available evidence and request confirmation for that specific outcome. Keep that outcome open until confirmed. Close the task only when applicable checks pass and each agreed outcome has evidence or explicit human acceptance where required. Record remaining failed or blocked outcomes and the action needed in the handoff. Commit, push, and deployment are separate decisions.
