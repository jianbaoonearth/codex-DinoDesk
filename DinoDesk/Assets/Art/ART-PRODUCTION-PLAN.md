# Dino Desk Art Production Plan

## Purpose

This plan turns the locked visual direction into page-specific and asset-specific image generation work. The project is no longer producing random style boards.

## Global Art Rules

- Character style: black bean eyes, milk-fierce attitude, chunky picture-book silhouettes, low facial complexity.
- Consistency: each dinosaur must keep the same silhouette, eye count, horn/plate/claw logic, body proportion, and color system across poses.
- No artificial decoration: no capes, scarves, clothes, bags, hats, necklaces, collars, or costume-like accessories in base character sheets.
- Props are temporary only: food, leaves, egg shells, or lunch boxes may appear only when the state requires them, and must not become part of the character design.
- UI style: use `style-directions-v2/floating-ui-board-v2.png` as the main UI reference.
- Hatching logic: egg wobble, crack, head peeks out, dinosaur exits, shell remains in nest. No illogical teleporting or unrelated result image.
- Output rule: every generated file must map to one `SCREEN-*` or `CMP-*`.

## Page Deliverables

| ID | File | Required Content |
|---|---|---|
| SCREEN-001 | `page-screens/screen-001-desktop-layer-default.png` | Desktop pet layer with 1-3 dinosaurs, reminder bubble, safe floating placement |
| SCREEN-001 | `page-screens/screen-001-desktop-layer-meal-reminder.png` | Main dinosaur meal reminder with two actions |
| SCREEN-002 | `page-screens/screen-002-onboarding-default.png` | First triceratops claim flow and default meal window setup |
| SCREEN-003 | `page-screens/screen-003-today-default.png` | Today view with lunch/dinner state and egg progress |
| SCREEN-004 | `page-screens/screen-004-collection-default.png` | 10-card collection grid with owned/unowned states |
| SCREEN-005 | `page-screens/screen-005-hatching-default.png` | Egg hatching area before hatching |
| SCREEN-005 | `page-screens/screen-005-hatching-result.png` | Logical hatch result screen with shell and newborn dinosaur |
| SCREEN-006 | `page-screens/screen-006-settings-default.png` | Meal time, sound, notification, visitor settings |
| SCREEN-007 | `page-screens/screen-007-menubar-popover.png` | Tiny menu-bar popover and pause/open controls |

## Character Deliverables

Each dinosaur needs a stable state sheet before scene use.

| Component | File Pattern | Required States |
|---|---|---|
| CMP-001 Triceratops | `characters/triceratops/cmp-001-triceratops-state-sheet.png` | idle, walk, rest, reminder, success |
| CMP-001 Stegosaurus | `characters/stegosaurus/cmp-001-stegosaurus-state-sheet.png` | idle, walk, rest, reminder, success |
| CMP-001 Parasaurolophus | `characters/parasaurolophus/cmp-001-parasaurolophus-state-sheet.png` | idle, walk, rest, reminder, success |
| CMP-001 Ankylosaurus | `characters/ankylosaurus/cmp-001-ankylosaurus-state-sheet.png` | idle, walk, rest, reminder, success |
| CMP-001 Velociraptor | `characters/velociraptor/cmp-001-velociraptor-state-sheet.png` | idle, walk, rest, reminder, success |
| CMP-001 Brachiosaurus | `characters/brachiosaurus/cmp-001-brachiosaurus-state-sheet.png` | idle, walk, rest, reminder, success |
| CMP-001 Dreadnoughtus | `characters/dreadnoughtus/cmp-001-dreadnoughtus-state-sheet.png` | idle, walk, rest, reminder, success |
| CMP-001 Oviraptor | `characters/oviraptor/cmp-001-oviraptor-state-sheet.png` | idle, walk, rest, reminder, success |
| CMP-001 Tyrannosaurus | `characters/tyrannosaurus/cmp-001-tyrannosaurus-state-sheet.png` | idle, walk, rest, reminder, success |
| CMP-001 Therizinosaurus | `characters/therizinosaurus/cmp-001-therizinosaurus-state-sheet.png` | idle, walk, rest, reminder, success |

## Component Deliverables

| ID | File | Required Content |
|---|---|---|
| CMP-002 | `components/cmp-002-reminder-bubble-states.png` | early, on-time, overdue, success bubble states |
| CMP-003 | `components/cmp-003-dino-quick-menu.png` | lightweight illustrated menu from dinosaur |
| CMP-004 | `components/cmp-004-paper-tabs.png` | Today, Collection, Egg, Settings tab states |
| CMP-005 | `components/cmp-005-meal-card-states.png` | upcoming, waiting, responded, skipped, missed |
| CMP-006 | `components/cmp-006-collection-card-states.png` | owned, unowned, duplicate count, on-desk selected |
| CMP-012 | `components/cmp-012-hatching-sequence.png` | egg wobble, crack, peek, exit, result |

## Acceptance Gate

Before an asset is accepted:

- It has exactly one mapped screen/component purpose.
- It follows black bean-eye, milk-fierce dinosaur rules.
- It does not introduce large eye whites or complex glossy eyes.
- It preserves species anatomy logic and avoids extra eyes or drifting body shapes.
- It has no artificial clothing or decorative costume accessories in base character assets.
- It matches the UI reference priority in `style-directions-v2/README.md`.
- It can be used by Figma/design implementation without guessing where it belongs.

## Production Status

| Asset | Status | Notes |
|---|---|---|
| `characters/triceratops/cmp-001-triceratops-state-sheet.png` | Accepted | Clean base sheet, no artificial decoration |
| `characters/stegosaurus/cmp-001-stegosaurus-state-sheet.png` | Accepted | Corrected clean version, no held artificial object |
| `characters/parasaurolophus/cmp-001-parasaurolophus-state-sheet.png` | Accepted | Spot checked; black bean eyes, stable crest and poses |
| `characters/ankylosaurus/cmp-001-ankylosaurus-state-sheet.png` | Accepted | Clean base sheet, natural armor only |
| `characters/velociraptor/cmp-001-velociraptor-state-sheet.png` | Accepted | Spot checked; agile silhouette, no artificial decoration |
| `characters/brachiosaurus/cmp-001-brachiosaurus-state-sheet.png` | Accepted | Spot checked; stable long-neck silhouette and gentle poses |
| `characters/dreadnoughtus/cmp-001-dreadnoughtus-state-sheet.png` | Accepted | Spot checked; stable sauropod silhouette and color system |
| `characters/oviraptor/cmp-001-oviraptor-state-sheet.png` | Accepted | Spot checked; feathered silhouette preserved, no costume accessories |
| `characters/tyrannosaurus/cmp-001-tyrannosaurus-state-sheet.png` | Accepted | Spot checked; black bean eyes and readable T. rex silhouette |
| `characters/therizinosaurus/cmp-001-therizinosaurus-state-sheet.png` | Accepted | Spot checked; long claws and feathered silhouette preserved |
| `page-screens/screen-001-desktop-layer-default.png` | Accepted | Generated and spot checked; desktop pet layer default state |
| `page-screens/screen-001-desktop-layer-meal-reminder.png` | Accepted | Generated and spot checked; low-interruption meal reminder bubble |
| `page-screens/screen-002-onboarding-default.png` | Accepted | Generated and spot checked; first triceratops claim and default meal setup |
| `page-screens/screen-003-today-default.png` | Accepted | Generated and spot checked; lunch/dinner cards and egg progress |
| `page-screens/screen-004-collection-default.png` | Accepted | Generated and spot checked; 10-card collection grid |
| `page-screens/screen-005-hatching-default.png` | Accepted | Generated and spot checked; egg hatching area before hatch |
| `page-screens/screen-005-hatching-result.png` | Accepted | Generated and spot checked; cracked shell remains in nest with newborn dinosaur |
| `page-screens/screen-006-settings-default.png` | Accepted | Generated and spot checked; scoped meal, sound, notification, visitor, launch settings |
| `page-screens/screen-007-menubar-popover.png` | Accepted | Generated and spot checked; compact menu-bar popover only |
| `components/cmp-002-reminder-bubble-states.png` | Accepted | Generated and spot checked; four reminder bubble states |
| `components/cmp-003-dino-quick-menu.png` | Accepted | Generated and spot checked; lightweight dinosaur quick menu |
| `components/cmp-004-paper-tabs.png` | Accepted | Generated and spot checked; icon-only paper tab states |
| `components/cmp-005-meal-card-states.png` | Accepted | Generated and spot checked; meal card states without health-shame styling |
| `components/cmp-006-collection-card-states.png` | Accepted | Generated and spot checked; owned, unowned, duplicate, on-desk card states |
| `components/cmp-012-hatching-sequence.png` | Accepted | Generated and spot checked; wobble, crack, peek, exit, result sequence |
