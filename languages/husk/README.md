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

The code lives in [`modules/flare/husk/`](../../modules/flare/husk/README.md); this door is the language door, like the other five. The elder verbs (`husk`, `husk-lower`, `husk-recall`, `husk-editor`) keep working as synonyms of the brix verbs.

## The Bindings Today

| Binding | What it holds |
|---|---|
| `{{ myofascia }}` | the Myofascia reading of the `.brix` descriptor |
| `{{ name }}` and `{{ brix-version }}` | the name and the version of the descriptor |
| `{{ commit-count }}` | the number of commits of the tree |
| `{{ orbit }}`, `{{ movement }}`, `{{ sign }}` | the place of the count in the Calfive wheel (counted from one today; the card *Docs count from zero* moves it) |
| `{{ version-stamp }}` | the UTC stamp of the moment of lowering |

A name that lacks a binding is refused by name (`UnknownBinding`), and the
lowering runs at the repository root, where it reads `.brix` and the commit
count. A page that shows the syntax as plain text inside a template reads as an
unknown binding, so a template describes the syntax in words.

## A First Page

```text
The tree reads {{ myofascia }} out of 100.000 today, at commit {{ commit-count }}.
```

Lower it with `grain-ww brix build page.husk`, and the two bindings become the numbers of the moment.

---

*A fact stands once, and every page that names it reads it.*
