# Verification

Agree on observable test outcomes before implementation. Carry forward outcomes the user already specified. Ask what result they expect to observe when a material outcome is missing or ambiguous. For each outcome, record the expected result, verification method, and evidence to collect.

Add or update automated tests for changed behavior and regressions. Use the project's own tools, run focused checks during development, then run `make check-full` before handoff. Diagnose failures and rerun affected checks after fixes.

| Surface | Required evidence when affected |
| --- | --- |
| Frontend and web flows | Exercise the changed flow in a browser and record what the user sees or can do. |
| Native mobile | Exercise the changed flow on a device, simulator, or emulator and record the platform and result. |
| Backend | Exercise the changed contract or behavior through API or integration checks and record the observed result. |
| Infrastructure | Use native plan or validation checks and, where applicable, smoke-test the authorized environment. Record the observed result. |
| Mixed projects | Verify each affected surface and exercise the flow across changed integration boundaries. |

For every agreed outcome, report the expected and observed results, evidence, and a pass, fail, or blocked status. Include exact commands and observed results for automated checks. If a browser, device, service, or environment is unavailable, state what remains unverified and what is needed to verify it. Completion requires passing automated checks and evidence that each agreed outcome was met.
