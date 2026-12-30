# Open Image Module -- Codec, Photos Editor, Touch Surfaces, Parts Catalog

**Language:** EN
**Stamp:** `20261206.003931` (EST)
**Voice:** Kyri / Reya
**Style:** Gauge + Radiant (`0.0%` prose negation)
**Status:** Living (`Room: mixed` -- the 46 modules stand in the tree and
each answers GREEN from its own selftest under `bion open_image_family`,
joined by 8-core `375`-peer lossless QOI codec soak `bion open_image_375`
(`modules/pond/apps/open_image_375_soak.rye`); the dated reasons and open asks
are perpetuated history and vision)
**Shelf:** surfaces and studio

---

## What It Is

The open image module keeps a picture as bytes that anyone can verify and
decode, and keeps every edit as data beside it. Four layers stand on one
another:

1. **The codec and the address.** `qoi.rye` decodes and encodes an open
   lossless format, and a stored picture is named by a digest of its own
   bytes, checked before the decode reads a pixel.
2. **The Photos editor.** Six pure geometry verbs and the filter family
   record as an edit-list, replay over an untouched source, and walk under a
   cursor that undoes, redoes, and seeks.
3. **The touch surfaces.** A scroll cursor, a drag quantizer, a fling, and a
   touch session let a finger move a shelf and edit a picture, and every
   surface paints the same cursor that it drives.
4. **The parts catalog.** One decoded sheet serves every product as a
   bounded window, each part carries honest facts (a number, a material, a
   price in cents), and a typed line searches, sorts, pages, and echoes
   itself.

The design grew in 46 sittings on `20260813` and `20260814`, one rung each,
and each rung composed seams that earlier rungs had proven.

---

## The Shape Today

Forty-six modules carry the design, one for each sitting: 13 in
`modules/brushstroke/image/` (image), 24 in `modules/brushstroke/` (brush),
and 9 in `modules/pond/apps/` (apps). Each builds with
`tools/fixtures/r/rye_build.sh` and answers `selftest` with a GREEN line.
The bion `tools/brushstroke/open_image_family_witness.rish` reads the table
below, builds each module that a row names, and holds all 46 GREEN (34
seconds on `20261201`).

| Module | Home | What it holds |
|---|---|---|
| `qoi.rye` | image | open codec, six chunk kinds |
| `photo_edits.rye` | image | edit-list as data, replayed |
| `edit_cursor.rye` | image | undo and redo over one history |
| `session_store.rye` | apps | whole session, content-addressed |
| `session_list.rye` | apps | honest index of saved sessions |
| `filter_preset.rye` | image | named recipes applied by name |
| `preset_scroll.rye` | apps | bottom-pinned scroll cursor |
| `preset_scroll_view.rye` | apps | page beside a live scroll bar |
| `preset_scroll_input.rye` | apps | raw input becomes one move |
| `preset_scroll_drag.rye` | apps | pixels to lines, remainder kept |
| `preset_scroll_fling.rye` | apps | momentum that always settles |
| `preset_touch_scroll.rye` | apps | down, move, up as a session |
| `sprite.rye` | image | products as windows of a sheet |
| `preset_touch_view.rye` | apps | one cursor driven and drawn |
| `edit_input.rye` | image | gesture to one history move |
| `sprite_shelf.rye` | brush | catalog as a paged swatch shelf |
| `edit_touch_view.rye` | brush | gesture and picture, one cursor |
| `edit_touch_input.rye` | image | tap, swipe left, swipe right |
| `edit_finger_view.rye` | brush | finger edits, glass repaints |
| `edit_strip_view.rye` | brush | palette chips beside the picture |
| `edit_screen_view.rye` | brush | chips over picture, one grid |
| `edit_filmstrip.rye` | brush | history as thumbnails, marked |
| `edit_filmstrip_jump.rye` | brush | tap a band, seek the cursor |
| `edit_filmstrip_scrub.rye` | brush | drag across bands, cursor follows |
| `edit_filmstrip_track.rye` | brush | window that follows the cursor |
| `crop_gesture.rye` | image | a drag becomes one crop edit |
| `filter_picker.rye` | brush | pick, preview, commit a filter |
| `part_row.rye` | brush | picture beside its facts |
| `part_filter.rye` | image | narrow a catalog by one clause |
| `part_query.rye` | image | typed key:value line parsed |
| `part_search.rye` | brush | typed line draws a narrowed shelf |
| `part_and.rye` | image | AND of clauses, intersection |
| `part_and_search.rye` | brush | AND line on glass |
| `part_tap.rye` | brush | tap lands on the part meant |
| `part_detail.rye` | brush | picture above full facts |
| `part_search_header.rye` | brush | echoed query and result count |
| `part_or.rye` | image | OR of clauses, union |
| `part_or_search.rye` | brush | OR line on glass |
| `part_facets.rye` | image | OR within a facet, AND across |
| `part_facets_search.rye` | brush | faceted line on glass |
| `part_facets_header.rye` | brush | canonical groups and count |
| `part_facets_paged.rye` | brush | page N of M beside the count |
| `part_facets_sort.rye` | brush | cheapest first, stable |
| `part_facets_sorted_screen.rye` | brush | header names the sort |
| `part_facets_sort_desc.rye` | brush | dearest first, stable on ties |
| `part_facets_sort_dir.rye` | brush | header names which way it turns |

The front doors of the module say what runs and where each proof lives:
[the front door](../modules/brushstroke/image/README.md), the Photos arc
([PHOTOS.md](../modules/brushstroke/image/PHOTOS.md)), the parts catalog
([MARKETPLACE.md](../modules/brushstroke/image/MARKETPLACE.md)), and the roster
of every module in the folder
([MODULES.md](../modules/brushstroke/image/MODULES.md)). This page keeps the
design and its decisions, and those pages keep the roster and the proofs.

The witnesses that the sittings name (`tools/hunk_*_witness.rish`) rest in the
retired tool folders, and the bion above takes their place for the family.

---

## The Laws the Rungs Keep

- **One cursor, two readings.** A surface that a finger drives and a grid
  paints reads one cursor, so the picture follows the position.
- **Clamp at the ends.** Each gesture clamps at both edges, and deltas run in
  wider integers so a value lands on an end of the list.
- **Refuse by name.** Each failure has its own refusal, and a refusal leaves
  the state as it was.
- **Pure over the grid.** A verb returns a fresh image, the source stays
  whole, and one history replays to the same bytes.
- **A price is a recorded fact.** Cents are compared, sorted, and echoed;
  moving money stays behind a custody gate.
- **Compose, then name.** A rung composes proven seams, and each new failure
  class carries a name.
- **A header reads its shelf.** The line above a shelf and the page beneath
  it come from one parse of one typed line.

---

## Decisions

- `20260813` -- An image is verified bytes that decode, within named bounds, to
  a pixel grid, and a malformed stream refuses by name; the opening quest runs
  four rounds (the codec, the content address, the painted grid, and the first
  Photos gesture). (`20260813-144218`)
- `20260813` -- Edits are data: one variant for each verb, one `apply` that
  replays a bounded list over an untouched source, and a text record
  (`photo-edits-v1`) that re-reads to a fixed point. (`20260813-155719`)
- `20260813` -- An edit cursor holds the whole history and a position with
  `position <= count` always; undo and redo clamp at the ends, and a fresh edit
  forgets the redo tail. (`20260813-171500`)
- `20260813` -- A session is the whole cursor (history and position) stored
  content-addressed, so a cold reopen restores undo and redo, and a position
  past the list refuses `BadSession`. (`20260813-174500`)
- `20260813` -- A keeper lists saved sessions as summaries (name, edit count,
  position), each read from a verified reopen, so one tampered session refuses
  the whole listing. (`20260813-175000`)
- `20260813` -- Filter presets form a book of small edit-lists that apply by
  name to any image, and four refusals name each failure (`UnknownPreset`,
  `PresetExists`, `TooManyPresets`, `BadPresetName`). (`20260813-181925`)
- `20260813` -- A scroll cursor pins the viewport to the bottom with `0 <=
  offset <= max_offset`, so its window always draws a real page, and the
  scrollbar thumb stays inside the track. (`20260813-192957`)
- `20260813` -- The scroll surface paints the page beside a live bar on one
  grid, with a track as tall as the viewport, one bar cell for each visible row.
  (`20260813-194607`)
- `20260813` -- One raw input becomes exactly one cursor move, and a delta of
  any size clamps to the ends, so a wild gesture lands on an end of the list.
  (`20260813-195500`)
- `20260813` -- A pixel drag becomes line deltas over the cell height with a
  carried remainder, so a slow drag of sub-cell steps still moves the page.
  (`20260813-195829`)
- `20260813` -- A fling is a velocity that falls on each tick under an integer
  friction and settles in a bounded number of ticks, with every clamp inherited
  from the drag. (`20260813-200615`)
- `20260813` -- A touch session is a small machine (idle, dragging, flinging)
  over the proven pieces, and a finger down during a coast cancels the fling
  (grab to stop). (`20260813-201244`)
- `20260813` -- One decoded sheet serves many products: each product is a
  window, bound-checked when it is added, and renders exactly its own region.
  (`20260813-201500`)
- `20260813` -- Input and picture read one cursor, so the touchable surface
  paints exactly the cursor that the session moved and the picture follows the
  finger. (`20260813-201754`)
- `20260813` -- One raw editing gesture (commit a verb, undo, or redo) becomes
  exactly one cursor move, and an undo at the original leaves the history as it
  stands. (`20260813-202710`)
- `20260813` -- The catalog paints as a paged shelf with a row for each product:
  the name at the left and a swatch of the product's own window at the right.
  (`20260813-203000`)
- `20260813` -- The touchable editor binds a gesture and a painted view to one
  cursor, so the picture shown is the down-map of exactly the applied prefix.
  (`20260813-203500`)
- `20260813` -- A finger on a strip becomes an edit gesture: a tap commits the
  verb of its cell, a swipe left undoes, a swipe right redoes, and a swipe
  outranks the landing cell. (`20260813-204548`)
- `20260813` -- The finger-driven editor routes a finger through the classifier
  into the one shared cursor, and each paint shows the cursor that the finger
  just moved. (`20260813-205200`)
- `20260813` -- The strip paints beside the picture, and the chip at pixel
  column x wears the color of the verb that a tap at x commits.
  (`20260813-205957`)
- `20260813` -- The whole editing screen is one grid, the chip row above the
  picture, composed cell for cell from the two proven grids. (`20260813-210626`)
- `20260813` -- The edit history paints as a filmstrip: step k shows the picture
  after k edits, and a marker names the step where the cursor stands.
  (`20260813-211417`)
- `20260813` -- A tap on filmstrip band k seeks the cursor to step k; a seek
  clamps and keeps every later step redoable. (`20260813-212112`)
- `20260813` -- A drag across the filmstrip seeks band by band under the arming
  law (a move before a press leaves the cursor in place) and clamps at both
  edges. (`20260813-213001`)
- `20260813` -- A tracking window follows the cursor with `first =
  clamp(position - win/2, 0, steps - win)`, so the marker stays in view across a
  64-edit history. (`20260813-215013`)
- `20260813` -- A crop gesture turns any drag into an in-bounds rectangle and
  then into one `crop` edit, and a tap or a zero-width sweep refuses `NoRect`.
  (`20260813-222800`)
- `20260813` -- A filter picker selects among the stock filters with clamped
  next and previous, previews the selection over the current view, and commits
  the recipe into the same history. (`20260813-222956`)
- `20260813` -- A part row paints the picture beside its honest facts, and the
  price formats from integer cents as `$D.CC` exactly. (`20260813-232756`)
- `20260813` -- Filtering a catalog keeps each match once and admits only
  matches; a match-all query reproduces the catalog, and the result is an
  ordinary catalog that filters again. (`20260813-234337`)
- `20260813` -- A typed line reads as one `key:value` clause (material, prefix,
  max, min), and a line with an unclear clause refuses by name.
  (`20260813-234932`)
- `20260813` -- The search box draws on glass: a typed line draws the same page
  that a window over the filtered catalog draws. (`20260813-235517`)
- `20260814` -- A line of clauses means the intersection of their matches, the
  clauses commute, and an empty line matches all. (`20260814-000136`)
- `20260814` -- The multi-clause search draws a narrowed, paged shelf on glass
  under the same law: what a keeper types is what a keeper sees.
  (`20260814-000723`)
- `20260814` -- A tap on a searched shelf resolves to the part it points at
  across the narrowing, and returns a handle of index, name, and facts.
  (`20260814-001609`)
- `20260814` -- A detail page paints the tapped part's picture above its full
  facts, and a page too short to hold them refuses by name. (`20260814-002316`)
- `20260814` -- A header echoes the typed clauses as a canonical line that
  re-parses to the same query, with the result count above the shelf.
  (`20260814-003328`)
- `20260814` -- A line of clauses under OR means the union, the clauses commute,
  an empty OR matches zero parts, and OR keeps every part that AND keeps.
  (`20260814-004500`)
- `20260814` -- The OR search draws as one paged shelf on glass, and an empty
  line draws an empty page where AND draws them all. (`20260814-004821`)
- `20260814` -- A facet line is an AND of OR-groups (`a|b c`): a line of
  single-clause groups equals the AND line, an empty line matches all, and the
  groups distribute. (`20260814-005410`)
- `20260814` -- The faceted grammar draws as one paged shelf on glass, mirroring
  the OR search clause for clause. (`20260814-005836`)
- `20260814` -- The faceted header echoes the typed groups as a canonical line
  and states the count, so the header and the shelf read one line.
  (`20260814-010517`)
- `20260814` -- The paged header names `page N of M`, and the shelf draws
  exactly that page. (`20260814-011200`)
- `20260814` -- The faceted result sorts cheapest-first as a permutation of the
  result: stable on ties, and every part stays as the query kept it.
  (`20260814-012339`)
- `20260814` -- The sorted screen names the sort in its header and draws the
  shelf that the header names. (`20260814-012818`)
- `20260814` -- The sort takes a direction: descending reads dearest-first, ties
  keep their held order in both directions, and on distinct prices the two
  orders are exact reverses. (`20260814-013432`)
- `20260814` -- The header names which way the sort turns (low to high or high
  to low), and the shelf beneath draws that direction's page.
  (`20260814-014131`)
- `20261201` -- Hold the family under one bion that builds each table row and
  reads its GREEN line; 33 of the 46 had stopped building before the bion
  stood, because two shared files and three call sites had drifted from the
  compiler.

---

## Open Asks

Each ask below lacks a module in the tree today (a search of the rooms
came back empty) and waits for a card or for the steward.

- A rubber-band overscroll: a bounce past the end that springs back.
- Velocity smoothing for the fling seed: an average of the last few moves.
- A pinch that zooms the cell height of a surface.
- A gesture log that travels: the raw finger session stored content-addressed,
  so a whole touch edit reproduces from a name.
- A branching edit history that keeps the road that the keeper left as a named
  alternate.
- A device frame loop that ticks the sessions on a wall clock (the enclosure's
  job).
- Real part values from refurbished-parts sources, a research round; buying a
  part stays behind a custody gate.
- A color e-ink render target for the Grainphone, a research round of its own.
- Richer resamplers and a wider filter grammar, as Photos grows.
- The ruling on the served marketplace assembly (the seam between `pond/apps`
  and `brushstroke`) waits for the steward's word.

---

## Perpetuated From

- `20260813-144218` -- the open image module opens: codec first
- `20260813-155719` -- the non-destructive edit-list: verbs as data
- `20260813-171500` -- the edit cursor: undo and redo over one history
- `20260813-174500` -- the editing session survives a cold restart
- `20260813-175000` -- a keeper lists their saved editing sessions
- `20260813-181925` -- named filter presets: a book of recipes
- `20260813-192957` -- the scroll cursor: a live viewport offset
- `20260813-194607` -- the scrollable surface: page beside a live bar
- `20260813-195500` -- the input seam: a raw gesture drives the cursor
- `20260813-195829` -- the drag seam: pixels become line deltas
- `20260813-200615` -- the fling: momentum decay after the finger lifts
- `20260813-201244` -- the touch session: down, move, up become a cursor
- `20260813-201500` -- the single-sprite marketplace index
- `20260813-201754` -- the touchable painted surface
- `20260813-202710` -- the edit input seam: one gesture, one history move
- `20260813-203000` -- the marketplace catalog as a paged shelf
- `20260813-203500` -- the touchable Photos editor
- `20260813-204548` -- the finger surface: a tap or a swipe is one gesture
- `20260813-205200` -- the finger-driven Photos editor
- `20260813-205957` -- the strip painted beside the picture
- `20260813-210626` -- the whole Photos screen in one call
- `20260813-211417` -- the edit history as a filmstrip
- `20260813-212112` -- tap to jump on the filmstrip
- `20260813-213001` -- drag to scrub the filmstrip
- `20260813-215013` -- a tracking window that follows the cursor
- `20260813-222800` -- the interactive crop gesture
- `20260813-222956` -- the filter picker tool
- `20260813-232756` -- a part row: the picture beside its facts
- `20260813-234337` -- narrow the catalog to the parts that match
- `20260813-234932` -- a typed search box parsed into a filter
- `20260813-235517` -- the search box on glass: a narrowed, paged shelf
- `20260814-000136` -- an AND of clauses: narrow on several facets
- `20260814-000723` -- the faceted search box on glass
- `20260814-001609` -- tap a searched part to open its detail
- `20260814-002316` -- the part detail page from a tapped handle
- `20260814-003328` -- the query header: typed clauses and their count
- `20260814-004500` -- an OR of clauses: widen to any facet
- `20260814-004821` -- the OR to glass: a widening line draws the union
- `20260814-005410` -- the faceted query: OR within, AND across
- `20260814-005836` -- the faceted grammar to glass
- `20260814-010517` -- the faceted header: typed groups and count
- `20260814-011200` -- the paged faceted header: page of count
- `20260814-012339` -- the faceted result sorted cheapest-first
- `20260814-012818` -- the sorted screen: a header names the sort
- `20260814-013432` -- the sort a keeper can reverse
- `20260814-014131` -- the sort names which way it turns

---

*May a picture stay the keeper's own, decoded in the open and edited with the
first frame whole.*
