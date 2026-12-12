# Design tokens

The Talking Scripts design system's tokens, mirrored from Claude Design, and the generator that turns them into each app's token file.

- **Source of truth:** the design system **Talking Scripts**, https://claude.ai/artifact/H1LtaeNNejbbofsyuqwPqK (its `project/tokens.json`). Its README is the brand book and has the map from each app's existing token names to the system's roles.
- **Register:** talkingscripts-docs `org/guides/DESIGN_BOARDS_REGISTER.md`. **Skill:** `/ts:design`.

## Files

| File | What |
|---|---|
| `tokens.json` | The mirror. Never edit it here: change the design system, then copy its `project/tokens.json` over this file |
| `generate.mjs` | Writes `dist/` from `tokens.json`. Node 18+, no dependencies |
| `dist/ios/TSDesignTokens.swift` | `TSDesignTokens.Role.*` colours (switch with the appearance), `Scale.*`, `Spacing`, `Radius`, `Size`, `Text` styles. For talkingscripts-ios `TalkingScripts/TalkingScriptUI/Colors/` |
| `dist/android/TSDesignTokens.kt` | `TSDesignTokens.Light.*` / `Dark.*` role colours, `Scale`, `Spacing`, `Radius`, `Size`, `Text`. For talkingscripts-android `ui/theme/` |
| `dist/web/ts-tokens.css` | `--ts-*` custom properties: light on `:root`, dark on `[data-theme="dark"]` (Studio Web) and `.dark` (admin), plus `.ts-<style>` type classes. For talkingscripts-web, talkingscripts-admin and talkingscripts-marketing-web (the website reads the `--ts-site-*` roles) |
| `dist/tokens.resolved.json` | Every value resolved per theme, for anything else |

## Syncing a change

1. Change the design system (colour, type, spacing, radius, shadow or size). Update the boards' copies.
2. Copy the system's `project/tokens.json` over `design-tokens/tokens.json`.
3. `node design-tokens/generate.mjs`, then commit both here (`PRO-#### Sync design tokens: <what changed>`).
4. Copy each generated file into its app in that app's own PR, through `/ship`, one ticket per app.

`node design-tokens/generate.mjs --check` exits 1 when `dist/` is out of date with `tokens.json`.

## Adopting it in an app (fix forward)

The generated files add the system alongside each app's current names; nothing changes on screen until an app points a name at a role. Each app, in its first adoption PR, re-points its existing tokens at the roles (iOS `Color+TalkingScripts`, Android `TSColorTokens`, Studio Web `index.css` `@theme`, admin `globals.css`) using the README's map, and from then on moves a screen onto roles and components when that screen next changes. The README's Decisions list says what visibly changes per platform.
