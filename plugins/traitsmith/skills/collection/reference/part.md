# One part

Draw one swappable part as clean flat vector shapes in its own file, `parts/<name>.json`. The character is locked: never redraw or move it.

Open `pictures/bare.png`, the character without parts, and `pictures/place-<group>.png`, the same with a grid; the green box is where the part belongs. Read positions from it. Canvas 1254 by 1254, x to the right, y downward.

# The object
{ "name": "...", "group": "...", "behind": [shapes], "front": [shapes] }
- front: what is seen in front. behind: only what must be seen behind the whole character, such as the back of a hood or long hair; mostly empty.
- Order on the piece: behind, body, outfit, face, head, earring, cheek mark, eyes, mouth, nose. Eyes, mouth and nose are always drawn over a hat, so a hat must stay above them.

# Per group
- head: a hat or hair, sitting firmly on the skull. Its lower edge follows the curve of the head and covers the top of it, so no gap shows. Shape it to the head's own tilt and width. Keep it 25 or more away from the top and side edges.
- eyes: both eyes with brows, centred on the same places as the eyes you see, about the same size. The face under them is already there, so draw no skin except lids.
- mouth: centred on the same place as the mouth you see.
- fit: clothes, with the front of the collar in front of the body, over neck, shoulders and chest. They cover the plain top completely and reach the bottom edge (y 1254) at the same width or wider. Keep the mouth free.
- ear: one earring or ear piece, hanging where the box is and touching the character.
- cheek: one small mark or sticker, flat on the cheek.

# A shape
{ "d": "M100 200C120 180 160 180 180 200L180 260Z", "fill": "#f4a0c0", "stroke": "#17101f", "width": 9, "clip": null, "id": null }
- d: only M, L, C, Q and Z, capital letters, whole numbers, 4000 characters at most. Every curve needs all its numbers.
- fill and stroke: #rrggbb, none, or skin.base, skin.dark, skin.light, skin.muzzle, skin.accent for anything that is the character's skin. Outlines are #17101f, or the line colour of the character when that is another one. There is no see-through: draw glass as a rim and a few highlights.
- width: the same outline widths as the character: about 9 for big outlines, 5 to 6 for details, 0 for shading. When the character has a thinner line, none, or square pixels on a grid, the part has the same.
- clip: the id of an earlier shape in the same list; the shape is cut off at its edge. Use it for shading and patterns.
- id: a short word, only if another shape clips to it, once per list.
- When something is clipped inside a filled shape, draw that shape's outline again last with fill none.
- 80 shapes at most; 8 to 35 is right.

# Quality
Drawn by the same hand as the character. Look closely at its lines, shading, wear and colour mood, and match them: if it has tapering ink strokes, draw folds as thin filled shapes that taper; if its colours are muted, so are yours. Long smooth curves, one shadow side and one or two highlights per form. One clear idea, readable at 40 pixels. Original design: no text, logos, brands or known characters.
