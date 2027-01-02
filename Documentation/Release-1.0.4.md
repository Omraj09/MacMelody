# MacMelody 1.0.4 verification notes

## Changes

- Standard EQ changes now require a successful read-back of the requested preset. A timeout or different response cannot confirm the change.
- Firmware-limited EQ presets use the same availability rule for display and for writes, including direct calls. Unknown firmware cannot enable a gated option.
- Saving a custom EQ profile no longer implies that it is selected. Save is followed by the existing confirmed select operation on the same session.
- Waking does not clear pending operations and start overlapping refreshes. Repeated ANC requests cannot replace an in-flight request or clear the next session's pending indicator.
- The offscreen rendering environment key uses the equivalent explicit SwiftUI EnvironmentKey implementation, avoiding a macro unavailable with some Command Line Tools installations.

## Verification

Seven added regression tests failed against upstream application logic (13 expectations) and passed after these changes. All 171 Swift tests passed on an Apple Silicon Mac running macOS 27.2.1, using the installed macOS 26.5 SDK and Swift 6.4 with the installed Swift Testing macro and runtime paths provided explicitly. No system toolchain changes were necessary.

The live review copy was launched with separate preferences in Demo Mode. The Overview accessibility state showed simulated batteries, ANC and features. Native menu-bar visual checks across appearance/material/layout combinations and real earbud hardware checks were not completed; simulated tests are not hardware evidence and offscreen rendering is not native Liquid Glass verification.

The v1.0.4 (build 5) release candidate was built with the repository packaging scripts, verified with hdiutil, and mounted read-only. The mounted arm64 app passed codesign --verify --deep --strict and is ad hoc signed, not notarized.

DMG SHA-256: `ba60b3bd2f26f28d711736dd94da4f028765182e73e103b684119c698efd73ac`.
