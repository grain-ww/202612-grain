# Husk -- the page language (the page face of `grain-ww brix`)

**Language:** EN
**Stamp:** `20261202.150012` (EST)
**Status:** Living (`Room: checkable` for the grammar, the lowering, the stack, and the recall as they run today; `Room: vision` for the deepening across the tree)
**Where this sits:** home is [`../README.md`](../README.md) - a first hour in your hands is
[`../docs-geode/tutorials/the-first-hour.md`](../../docs-geode/tutorials/the-first-hour.md) - the whole
path to a signed, sandboxed home is [`../SOURCE.md`](../../SOURCE.md)
**Voice:** Kyri

Husk is Grain's **page language**. A `.husk` file is Markdown with live **bindings** written `{{ name }}`; lowering writes plain Markdown in which each binding holds the fact the tree reports now. The root [`README.md`](../../README.husk) is a husk page: when it is lowered it reads the Myofascia, the commit count, and the position of the wheel, so the front door states its own health in a number that a witness can check.

Husk is the sixth of the six small languages: Glow, Rye, Rishi, Brix, Husk, and Kyri. Brix is the data face of the family (descriptors and `infuse`), Husk is the page face (templates and lowering), and one tool, `grain-ww brix`, runs both.

## The Myofascia Connection

The **Myofascia** is the connective tissue of the tree: how densely and truly every door, guide, module, and witness connects ([`LEXICON.md`](../../LEXICON.md)). Husk keeps that tissue honest in three ways:

- **A fact stands once.** The binding `{{ myofascia }}` reads the reading from the `.brix` descriptor, so each page that names it reads the same number.
- **A page can prove its number.** A witness lowers the template and holds the number equal to the live reading; a planted drift reads RED.
- **Depth grows one page at a time.** Each page that states a measured number takes it from a binding, and a census lists the pages that still hold a typed number.

## What Husk Does

| Capability | Verb | Home |
|---|---|---|
| Lower a `.husk` template to Markdown (`{{ name }}` bindings and `{# stripped comments #}`, bounded: 32 KB in, 64 KB out, 64 bindings) | `grain-ww brix build PAGE.husk` | [`husk_lower.rye`](../../modules/flare/husk/husk_lower.rye), [`husk_template.rye`](../../modules/flare/husk/husk_template.rye) |
| Parse Markdown into blocks (headings, paragraphs, fences) and extract snippets and outlines | `husk.rye selftest` | [`husk_core.rye`](../../modules/flare/husk/husk_core.rye) |
| Read a board as a movement stack (`[15 75 375 1875 9375]`, prepend to front) | `grain-ww brix stack BOARD` | [`husk_movement_stack.rye`](../../modules/flare/husk/husk_movement_stack.rye) |
| Recall an object stored in a page (vector plus BM25 hybrid) | `grain-ww brix recall` | [`husk_object_recall.rye`](../../modules/flare/husk/husk_object_recall.rye) |
| Write every page a source names, and hold each committed page equal to its expansion (`husk-records-v1`; each page states its depth, its literal rows, and an optional byte ceiling) | `grain-ww brix pages build SOURCE`, `grain-ww brix pages check SOURCE` | [`husk_pages.rye`](../../modules/flare/husk/husk_pages.rye) |

The code lives in [`modules/flare/husk/`](../../modules/flare/husk/README.md); this door is the language door, like the other five. The elder verbs (`husk`, `husk-lower`, `husk-recall`, `husk-editor`) keep working as synonyms of the brix verbs.

## The Bindings Today

| Binding | What it holds |
|---|---|
| `{{ myofascia }}` | the Myofascia reading of the `.brix` descriptor |
| `{{ name }}` and `{{ brix-version }}` | the name and the version of the descriptor |
| `{{ commit-count }}` | the number of commits of the tree |
| `{{ orbit }}`, `{{ movement }}`, `{{ sign }}` | the place of the count in the Calfive wheel (counted from one today; the card *Docs count from zero* moves it) |
| `{{ version-stamp }}` | the UTC stamp of the moment of lowering |

A name that lacks a binding is refused by name (`UnknownBinding`), and so are a
template that ends inside `{{` (`UnclosedExpr`), a comment that meets the end of
the page or a second `{#` ahead of its first `#}` (`UnclosedComment`), and a key
bound twice (`DuplicateKey`). A comment closes at its first `#}`, and the
lowering drops it whole. Each bound refuses by name as well: a template past
32,768 bytes (`TemplateTooLarge`), a lowered page past 65,536 bytes
(`OutputOverflow`), a binding past the 64th (`BindingOverflow`), a key past 64
bytes (`KeyTooLong`), and a value past 256 bytes (`ValTooLong`). The lowering
runs at the repository root, where it reads `.brix` and the commit count. A page
that shows the syntax as plain text inside a template reads as an unknown
binding, so a template describes the syntax in words.

A page can also repeat one shape over records. The engine's `expand` reads a
record source in the format `husk-records-v1`
([`husk_records.rye`](../../modules/flare/husk/husk_records.rye): kinds,
fields, pages, and records, each line within 80 columns) and runs four
blocks: `each` repeats its body for every record of a kind or every item of
a list, `if` keeps its body when a field is present, `wrap` fills its body to
a stated width and keeps a code span whole, and `end` closes the block above.
The blocks nest on an explicit stack of at most 8 frames. An audit pairs every
tag and measures the depth before a byte is written, and a page states its own
depth in its `page` row, so a template that nests deeper reads
`DepthExceeded`. The engine's selftest proves one welcome page, 21 refusals of
`expand`, and 32 of the reader, each by name. `grain-ww brix pages build
SOURCE [ROOT]` writes every page a source names, and `grain-ww brix pages
check SOURCE [ROOT]` holds each committed page equal to its expansion and
names the first line that drifted with the record that wrote it
([`husk_pages.rye`](../../modules/flare/husk/husk_pages.rye), held in the
lap by bion `husk_pages` on a fixture source with eleven planted faults).
The source of the lexicon is the next card of the plan (`Room: vision`
until it lands).

## A First Page

```text
The tree reads {{ myofascia }} out of 100.000 today, at commit {{ commit-count }}.
```

Lower it with `grain-ww brix build page.husk`, and the two bindings become the numbers of the moment.

---

*A fact stands once, and every page that names it reads it.*
