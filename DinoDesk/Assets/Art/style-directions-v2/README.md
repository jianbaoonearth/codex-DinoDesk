# Dino Desk Art Direction V2

## Direction

This version corrects the visual direction away from realistic museum-style dinosaurs and native macOS panels.

- Character direction: use the simpler first v2 style-board character language: youthful original picture-book dinosaurs, exaggerated chunky silhouettes, black bean eyes, milk-fierce attitude, low facial complexity, handmade texture, not realistic paleoart and not generic chibi. Do not add capes, scarves, clothes, bags, hats, necklaces, collars, or other artificial costume decoration.
- UI direction: use `floating-ui-board-v2.png` as the primary UI reference: floating illustrated desktop-pet / idle-collection surface, paper panels, irregular speech bubbles, scene-like panels, and components that break rectangular boundaries while still reading as usable UI.
- Reference boundary: borrow broad attributes from dinosaur picture books such as bold silhouette, rough block shapes, emotional poses, and handmade warmth; do not copy any existing book, artist, character proportions, eye style, composition, or signature brushwork.
- Product boundary: keep controls readable and low-interruption; do not turn the app into casino gacha, a children's toy, or a native settings window.

## Assets

| File | Use |
|---|---|
| `style-board-v2.png` | Overall art direction and character/environment mood |
| `floating-ui-board-v2.png` | Primary UI direction reference |
| `floating-ui-key-screen-v2b.png` | Secondary mood reference only; do not use as the main UI layout reference |
| `dinosaur-lineup-v2.png` | 10-dinosaur personality and silhouette exploration |
| `../characters/triceratops-v2/triceratops-character-sheet-v2.png` | Triceratops pilot character reference |

## Prompt Set Summary

- Overall style board: original youthful picture-book dinosaur desktop park, chunky graphic shapes, black bean eyes, milk-fierce personality, handmade paper/gouache texture, no direct imitation, no realistic skin or museum reconstruction.
- Floating UI board: componentized floating illustrated UI panels, irregular speech bubbles, paper tabs, collection cards, egg progress, abstract marks instead of readable text, no native macOS chrome.
- Character lineup: 10 distinct dinosaur personalities with bold silhouettes and posture-first expression, no generic round body system.
- Triceratops pilot: gentle reliable guardian, broad frill, short sturdy legs, clay-orange body, handmade speech bubble and six core desktop-pet poses.

## Production Rule

The project is no longer in random style exploration. Future image generation must produce page-specific and asset-specific deliverables:

- One image per planned screen or component state.
- One stable state sheet per dinosaur before generating scene poses.
- One logical hatching sequence per egg/result type.
- Every generated file must name its related `SCREEN-*` or `CMP-*`.
- Do not generate mixed moodboards unless the user explicitly reopens style exploration.
