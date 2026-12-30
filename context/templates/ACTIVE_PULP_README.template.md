# Active Pulp -- Personal Operator & Company Board (`active-pulp/README.md`)

**Language:** EN
**Stamp:** `YYYYMMDD.HHMMSS` (TZ)
**Voice:** Kyri / Reya (Gauge + Radiant)
**Style:** Gauge + Radiant (`0.0%` negation, pure 7-bit ASCII, `<= 80` cols)
**Status:** Personal starter template (copy to `active-pulp/README.md`;
withheld from `ww` by `template-manifest.kyri`, paired with public
[`../../active-pulp-ww/README.md`](../../active-pulp-ww/README.md))
**Myofascia Home:** [Tree Root](../../README.md) ->
[Templates](README.md) ->
[Public Pulp](../../active-pulp-ww/README.md)

---

## 1. Two-Room Single-Strand Discipline

Keep public engineering and civic-commons boards on **one single strand** in
[`../../active-pulp-ww/`](../../active-pulp-ww/README.md), and keep strictly
personal tracking right here inside private `active-pulp/`:

1. **Legal, governance, & company papers** (charters, filings, cap tables).
2. **Pier operator custody** (private hostnames, key rotations, publish hooks).
3. **Personal outreach & partner correspondence** (contacts, field visits).
4. **Private drafts awaiting steward approval** before public promotion.

Every new private RFC starts from
[`PULP_RFC.template.md`](PULP_RFC.template.md) (`The Problem`, `Known`,
`Unknown`, `Alternatives`).

---

## 2. Example Private-Only Tracks (Replace with Your Own Boards)

| Private Track | Strictly Private Scope | Status |
|---|---|---|
| `date/YYYYMM/00/YYYYMMDD-HHMMSS-tz_acme-governance/CHECKLIST.md` | Company papers, annual filings, and private steward governance | **active (private)** |
| `date/YYYYMM/00/YYYYMMDD-HHMMSS-tz_acme-pier-custody/CHECKLIST.md` | Private server provisioning, GPG key renewals, and `PUBLISH_TARGETS.kyri` | **active (private)** |
| `date/YYYYMM/00/YYYYMMDD-HHMMSS-tz_meadow-field-outreach/README.md` | Local partner notes, site checklists, and regional field correspondence | **waiting (steward)** |

---

## 3. Example Single-Strand Handoff Map (Private -> `active-pulp-ww/`)

When an engineering track grows ready for public contributors, promote its live
board into [`../../active-pulp-ww/projects/`](../../active-pulp-ww/README.md)
and freeze the elder private folder as history:

| Canonical Public Strand (`active-pulp-ww/projects/`) | Frozen Private Source |
|---|---|
| `acme-editor-roadmap.md` | `date/YYYYMM/00/YYYYMMDD-HHMMSS-tz_acme-editor-draft/` |
| `acme-storage-benchmarks.md` | `date/YYYYMM/00/YYYYMMDD-HHMMSS-tz_acme-storage-notes/` |

---

## 4. Private Companion Files Beside This README

- `active-pulp/PRIVATE_LEXICON.md` (from
  [`PRIVATE_LEXICON.template.md`](PRIVATE_LEXICON.template.md)) -- private
  domain vocabulary kept cleanly separate from root `LEXICON.md`.
