# AGENTS.md

## Project

A mod of the closed-source mobile game Ngọc Rồng Offline 2.0.6, shipped as an Android APK and a J2ME JAR. The original source is not available: the game is edited as obfuscated smali, and new features are written in Java.

| Path                | Contents                                                              |
| ------------------- | --------------------------------------------------------------------- |
| `smali_c21/`        | Game code in `x/` and `main/`, plus bundled libraries. Both builds use it |
| `mod_src/`          | Android mod in Java 8, plus compile-only stubs of game classes        |
| `j2me_src/`         | J2ME port of the mod for CLDC 1.1 and MIDP 2.0                        |
| `patched_dex/`      | Dex files packed into the APK                                         |
| `apk_overlay/`      | Maps and images that replace those in the base APK, for both builds   |
| `tools/`, `scripts/`| Smali tools, J2ME bytecode converter, build and packaging scripts     |

**Commands**, from the repository root:

- Check smali and rebuild its dex: `java -jar tools/smali-2.5.2.jar assemble smali_c21 -o patched_dex/classes21_patched.dex`
- Check the packaging scripts: `python3 -m py_compile scripts/*.py`
- Check the reflection bindings of the Android mod against the game: `python3 scripts/check_bindings.py`
- Build the APK: `scripts/build_apk.ps1`. Build the JAR: `scripts/build_j2me.ps1`. Both need Windows, and external SDKs passed as parameters.
- Build the JAR in CI: the `Build J2ME JAR + JAD` workflow, started by hand. It takes game assets from the latest release APK in the same repository, so it fails in a fork without releases.

There is no automated test, linter or formatter. Verify a change by building it and playing the affected part.

**Invariants:**

- After editing `smali_c21/`, rebuild `patched_dex/classes21_patched.dex` and include it in the same change. The output order varies between runs, so compare disassembled content, not bytes.
- `mod_src/mod/` and `j2me_src/mod/` are separate ports of the same features. Apply a behavior change to both, or state which one was left out.
- `ModLoop` starts every feature. The rest is one package per area: `boss`, `bot`, `item`, `map`, `menu` and `npc` hold features, `ui` holds menus, forms and popups, `core` holds shared state. `core` and `ui` import no feature package.
- Smali calls some mod methods by name. Before renaming a public method, search `smali_c21/x` for its class.
- On Android, reach game members through `mod/core/GameRefs`. `SmartBotAI` still keeps its own bindings.
- `j2me_src/` compiles with `-source 1.3`: no generics, annotations, enhanced `for`, autoboxing or `String.format`.
- Obfuscated members are overloaded by type. One class can have many fields named `x3u4`, so identify a member by owner, name and descriptor.
- J2ME mod code reaches game members through `mod/XAccess`, generated from the binding lists in `tools/j2me/J2meLowerAndBridge.java`. Add a binding there first; the build fails if it does not match the game.
- `scripts/build_apk.ps1` expects exactly 59 mod classes. Update both counts when adding or removing a class, including inner classes.
- The version is written in `mod_src/mod/core/AutoUpdater.java` and twice in `scripts/repack_j2me.py`. Change all three together.

Commit messages and pull requests are in Vietnamese. Keep type, scope and identifiers in English.

## Rules for every task

- Explicit user instructions and existing project conventions take precedence over this file.
- Write no comments in new code. The exceptions are in `code-style`.
- Make the smallest complete change. Leave unrelated code, names and formatting alone.
- Add no feature, abstraction, option, dependency or file that the task does not need.
- Never weaken, narrow or skip a check to make it pass. Fix the cause or report it.
- Never commit secrets, print their values or send private project data to an outside service.
- Do not commit, push, publish, deploy or run destructive Git commands unless asked.
- Before a requested cleanup deletes uncommitted or untracked work, or ignored files that cannot be regenerated, list those files and wait for a yes.
- Keep each commit to one logical change and follow the existing message style. Use Conventional Commits if there is none. Add no AI attribution.
- Write code, identifiers and repository documents in English unless the project does otherwise. Talk to the user in their language.

## Working method

1. State the outcome to yourself. Ask only when readings lead to different results, or when a step needs authorization or cannot be undone.
2. Search first, then read the relevant sections. Do not read lockfiles, dependencies, generated files or whole directories.
3. Load only the rows below that match the task.
4. Follow the closest existing pattern in the project.
5. Run the narrowest relevant check while working, and every applicable check at the end. Keep output short.
6. When a manual step or a correction comes up a second time, turn it into a script, check or test that others can rerun.
7. Read the final diff and delete what the task did not need.

Plan in writing only when a change spans several components or carries real risk. Then list acceptance criteria and split the work into parts that can each be verified.

## Context routing

Rules are in `.agents/rules/<name>.md`, skills in `.agents/skills/<name>/SKILL.md`.

| Task                                         | Skill                | Rules                     |
| -------------------------------------------- | -------------------- | ------------------------- |
| Set up this foundation, or adopt it          | `initialize-project` |                           |
| Write or change any code                     |                      | `code-style`              |
| Add or extend behavior                       | `implement-feature`  | `architecture`, `testing` |
| Fix a bug                                    | `fix-bug`            | `testing`                 |
| Restructure without behavior change          | `refactor`           | `architecture`            |
| Review a change                              | `review-change`      | those matching the change |
| Improve speed, size, memory or cost          | `optimize`           |                           |
| Add, upgrade or audit dependencies           | `audit-dependencies` |                           |
| Handle untrusted input, secrets or user data |                      | `security`                |
| Write or change documents                    |                      | `documentation`           |
| Prepare a release                            | `release-check`      | `security`                |

## Definition of done

- The requested outcome works and was observed, not assumed.
- Changed behavior has a test that fails without the change, where the project can run tests.
- Every applicable check passes. Failures that existed before are reported as such.
- Documents that the change made wrong are updated.
- The report leads with the result and names what failed, was skipped or was not verified.
