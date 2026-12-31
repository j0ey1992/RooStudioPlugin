# The character

Redraw the picked concept as clean flat vector shapes in `character.json`. Open `pictures/concept.png` and `pictures/concept-grid.png` first and read positions from the grid.

This drawing becomes the locked base of a collection. Hats, outfits, eyes and mouths will be swapped on it, so every layer must be complete under the layers above it.

# Canvas
1254 by 1254. x grows to the right, y grows downward. The background is added by our program; do not draw it.

# The object
{
 "zones": { "head": [x,y,w,h], "eyes": [..], "mouth": [..], "fit": [..], "ear": [..], "cheek": [..] },
 "behind": [shapes], "body": [shapes], "fit": [shapes], "face": [shapes], "eyes": [shapes], "mouth": [shapes], "nose": [shapes]
}
They are drawn in this order: behind, body, fit, face, eyes, mouth, nose. Hats come after face and before eyes.
- A character that is one form, such as a vegetable or a ghost: draw it whole in body, down to the bottom edge, and leave face empty. Every collar then sits in front of it. The example does this.
- behind: only what is behind the whole body, such as a tail or gills at the back. It may be empty.
- body: neck, shoulders and chest in skin colour, reaching the bottom edge (y 1254), complete under the clothes.
- fit: the plain top, with its collar, reaching the bottom edge.
- face: the complete bare head with ears, horns or gills, its shading, muzzle and permanent markings. No eyes, no mouth. The top of the head is finished, because hats are swapped on it. Something that stands where hats go, such as a stem or a horn, becomes a part of its own.
- eyes: both eyes with whites, pupils, highlights, lids and brows.
- mouth: the mouth only.
- nose: the nose or nostrils only. It may be empty.
- zones: rectangles in whole numbers, on the canvas. eyes and mouth: snug around that layer with about 25 to spare. head: where a hat or hair may go, from near the top edge down to just above the eyes, a little wider than the head. fit: clothes, from the chin to the bottom edge. ear: where one earring hangs on the side that faces the viewer. cheek: one cheek, clear of eyes and mouth, for a small mark.

# A shape
{ "d": "M100 200C120 180 160 180 180 200L180 260Z", "fill": "#f4a0c0", "stroke": "#17101f", "width": 9, "clip": null, "id": null }
- d: only M, L, C, Q and Z, capital letters, whole numbers. Every curve needs all its numbers. 4000 characters at most.
- fill and stroke: #rrggbb, none, or a skin word: skin.base, skin.dark (shadow), skin.light (highlight), skin.muzzle (muzzle or belly), skin.accent (inner ear, gills, markings). Use skin words for everything that belongs to the character's skin, because the skin colour changes from piece to piece. Outlines are #17101f, unless the concept clearly has another line colour.
- width: outline width 0 to 16. Use 9 for the big forms, 6 for details, 0 for shading. The line of the concept decides: thinner where its line is thin, 0 where it has none, and for pixel art only square blocks on one grid, without outlines.
- clip: the id of an earlier shape in the same list. The shape is then cut off at its edge. Use it for shading, stripes and patterns so they never stick out.
- id: a short word, only if another shape clips to it. An id is used once per list.
- When something is clipped inside a filled shape, draw the outline of that shape again last, with fill none, so its line stays clean.
- 200 shapes at most in total. 50 to 110 is right.

# Quality
Follow the concept closely: same silhouette, proportions, expression and charm. Draw with long smooth curves, few points and confident lines, like a professional sticker artist. Curves that continue each other meet without a kink. Each big form gets one shadow shape and one or two crisp highlights. No gaps between head, neck and shoulders. It must still read well as a round picture 40 pixels wide.
