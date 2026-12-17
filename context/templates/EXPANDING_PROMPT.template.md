# Expanding Prompt -- Example Quest Seed (`expanding-prompts/date/YYYYMMDD/`)

**Language:** EN
**Stamp:** `YYYYMMDD.HHMMSS` (TZ)
**Voice:** Steward -> Primary Model Bench (Gauge + Radiant)
**Style:** Gauge + Radiant (`0.0%` negation, pure 7-bit ASCII, `<= 80` cols)
**Filename Pattern:** `expanding-prompts/date/YYYYMMDD/YYYYMMDD-HHMMSS-tz_quest-title.md`
**Myofascia Home:** [Tree Root](../../README.md) -> [Templates](README.md)

---

## What an Expanding Prompt Does

An expanding prompt is a self-contained briefing saved in `expanding-prompts/`
whenever you open a new model session, launch a 15-movement Orbit, or onboard a
sibling bench. Every dated file stays immutable once sealed; later editions
grow beside it with a fresh timestamp.

---

## Worked Example Prompt Structure

### 1. Mission & Wheel Coordinates

- **Bench:** Primary Gemini 4 session on your declared NixOS pier.
- **Quest Scope:** Build a bounded zero-`-lc` weather-station telemetry logger
  for the Acme Meadow cooperative (`modules/acme/weather_logger.rye`).
- **Stop Condition:** Complete movements `1..15`, publish clean `ww` seed at
  the fund `15`, pause looping, and print a full Orbit Harvest Summary.

### 2. Standing Invariants to Hold

- Import Ring-0 `../tally/metal_io.rye` and `../tally/receipt_sign.rye` with
  zero symlinks and zero copied hex/IO boilerplate.
- Run `./tools/.build/grain-ww whack --fuzz <move> 2048` on every movement.
- Keep all living prose at `0.0%` Radiant negation and code rooms `<= 80` cols.
- Keep private farm coordinates inside `active-pulp/` and out of `ww`.

### 3. Single-Strand File Map

| Fact or Responsibility | Single Canonical Home |
|---|---|
| Public engineering board | `active-pulp-ww/projects/acme-weather-logger.md` |
| Private site coordinates & contacts | `active-pulp/PRIVATE_LEXICON.md` |
| Bare-metal engine + witness | `modules/acme/weather_logger.rye` & `tools/acme/` |
| Architecture guide | `docs-geode/architecture/acme-weather-logger.md` |
