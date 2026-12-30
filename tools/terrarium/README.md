# `tools/terrarium/` -- Post-Glow Civic Terrarium Witnesses

**Stamp:** `20261205.141530` (EST)
**Voice:** Kyri / Reya
**Style:** Gauge + Radiant (`0.0%` prose negation)

This semantic tool room anchors deterministic `Terrarium` proof runners for
`terrarium/faa-atc/atc_separation.rye` (`grain-ww terrarium-atc`) and
`terrarium/civil-engineering/structural_colloquium.rye`
(`grain-ww terrarium-civil`), exercised directly inside
[`../witness_all.rish`](../witness_all.rish).

Since `20261203` the room also holds
[`terrarium_fail_word_witness.rish`](terrarium_fail_word_witness.rish), the
bion of the Terrarium fail word: it wakes `terrarium/src/tally_garden.rye`
through the Aurora stage door at 32 and 64 bits, ends a copy with a false
assertion at status 1, and holds the stage sources to
[`fail_word_census.kyri`](../../modules/fusion/fail_word_census.kyri).

Since `20261205` the room also holds
[`terrarium_aurora_console_witness.rish`](terrarium_aurora_console_witness.rish),
which wakes `terrarium/src/aurora_console.rye` at 32 and 64 bits through the
same Aurora stage door, proving Tally framebuffer bounds (`307,200` of
`311,296` bytes) at status 0 and halting at status 1 (`0x0001_3333`) on both a
planted false assertion and a planted short garden budget;
[`terrarium_blaze_log_witness.rish`](terrarium_blaze_log_witness.rish), which
wakes `terrarium/src/blaze_log.rye` at 32 and 64 bits, proving identical hash
chain replay (`0x422768a3`) at status 0 and halting at status 1 (`0x0001_3333`)
on a forged replay signature and a planted false assertion;
[`terrarium_self_compile_witness.rish`](terrarium_self_compile_witness.rish),
which wakes `terrarium/src/self_compile.rye` at 32 and 64 bits, proving
embedded Glow self-compilation (`literal 42`, djb2 `0x079080d9`) at status 0
and halting at status 1 (`0x0001_3333`) on an altered Glow literal and a
planted false assertion;
[`terrarium_amphora_seal_witness.rish`](terrarium_amphora_seal_witness.rish),
which wakes `terrarium/src/amphora_seal.rye` at 32 and 64 bits, proving 4 KiB
Amphora vessel sealing (`0x3f401b51`, tamper `0x369f8870`) at status 0 and
halting at status 1 (`0x0001_3333`) on forged cargo and a planted false
assertion; and
[`terrarium_caravan_cap_witness.rish`](terrarium_caravan_cap_witness.rish),
which wakes `terrarium/src/caravan_cap.rye` at 32 and 64 bits, proving 9
capability/lease/revoke/ceiling proofs (`11` Blaze facts `0xcb853e4a`,
`880/4096` Tally bytes) at status 0 and halting at status 1 (`0x0001_3333`) on
a W xor X rights breach and a planted false assertion; and
[`terrarium_caravan_supervision_witness.rish`](terrarium_caravan_supervision_witness.rish),
which wakes `terrarium/src/caravan_supervision.rye` at 32 and 64 bits, proving
11 process-supervision proofs (`10` Blaze facts `0x40a03a12`, `540/2048`
supervisor Tally bytes, `ProcessTableFull at 4`) at status 0 and halting at
status 1 (`0x0001_3333`) on a worker overbudget fault and a planted false
assertion; and
[`terrarium_comlink_content_witness.rish`](terrarium_comlink_content_witness.rish),
which wakes `terrarium/src/comlink_content.rye` over UART stdio at 32 and 64
bits, proving `3` CREQ/CRESP claims (`djb2` `0f923099`/`0f88d053` and 404
refusal) at status 0 and halting at status 1 (`0x0001_3333`) on a forged digest
and an unexpected 200 response; and
[`terrarium_dimeroll_cashflow_witness.rish`](terrarium_dimeroll_cashflow_witness.rish),
which wakes `terrarium/src/dimeroll_cashflow.rye` at 32 and 64 bits, proving
`18/18` Blaze cash-flow derivation and replay proofs (`0xe9cf083f`, `TOTAL
15750`) at status 0 and halting at status 1 (`0x0001_3333`) on a tampered sell
price and a forged Blaze state hash; and
[`terrarium_dimeroll_inventory_witness.rish`](terrarium_dimeroll_inventory_witness.rish),
which wakes `terrarium/src/dimeroll_inventory.rye` at 32 and 64 bits, proving
`18/18` Blaze inventory derivation and replay proofs (`0xe9cf083f`, `95/15/30`)
at status 0 and halting at status 1 (`0x0001_3333`) on a tampered harvest qty
and a forged Blaze state hash; and
[`terrarium_dimeroll_ledger_witness.rish`](terrarium_dimeroll_ledger_witness.rish),
which wakes `terrarium/src/dimeroll_ledger.rye` at 32 and 64 bits, proving
`14/14` Aurora ledger journal, inventory, cash-flow, and replay proofs
(`0xe9cf083f`, `95/15750`) at status 0 and halting at status 1 (`0x0001_3333`)
on a tampered sell price and a forged Blaze state hash; and
[`terrarium_dimeroll_price_witness.rish`](terrarium_dimeroll_price_witness.rish),
which wakes `terrarium/src/dimeroll_price.rye` at 32 and 64 bits with FPU
enabled, proving `8/8` `f64` price arithmetic checksums (`revenue 129.00`,
`net 59.00`, `tax 6.45`) at status 0 and halting at status 1 (`0x0001_3333`) on
a tampered tomato unit price and a tampered tax rate; and
[`terrarium_dimeroll_seal_witness.rish`](terrarium_dimeroll_seal_witness.rish),
which wakes `terrarium/src/dimeroll_seal.rye` at 32 and 64 bits, proving
`16/16` daily Amphora seal, tamper detection, and wire proofs (`0xb3db1acd`,
`DSEAL:0xb3db1acd,359,9`) at status 0 and halting at status 1 (`0x0001_3333`)
on tampered transaction cargo and an inverted tamper check; and
[`terrarium_dimeroll_query_account_witness.rish`](terrarium_dimeroll_query_account_witness.rish),
which wakes `terrarium/src/dimeroll_query_account.rye` at 32 and 64 bits,
proving `19/19` account query, cash-flow, and plain-text export proofs
(`0xe9cf083f`, `12000/3750/15750`) at status 0 and halting at status 1
(`0x0001_3333`) on a tampered sell price and a forged Blaze state hash; and
[`terrarium_dimeroll_query_date_witness.rish`](terrarium_dimeroll_query_date_witness.rish),
which wakes `terrarium/src/dimeroll_query_date.rye` at 32 and 64 bits, proving
`20/20` date-range query and partition completeness proofs (`0xe9cf083f`,
`7+2=9`) at status 0 and halting at status 1 (`0x0001_3333`) on a shifted day
and a forged Blaze state hash; and
[`terrarium_dimeroll_query_subject_witness.rish`](terrarium_dimeroll_query_subject_witness.rish),
which wakes `terrarium/src/dimeroll_query_subject.rye` at 32 and 64 bits,
proving `19/19` subject query and completeness proofs (`0xe9cf083f`,
`4+3+1+1=9`) at status 0 and halting at status 1 (`0x0001_3333`) on a tampered
plant qty and a forged Blaze state hash; and
[`terrarium_dimeroll_query_verb_witness.rish`](terrarium_dimeroll_query_verb_witness.rish),
which wakes `terrarium/src/dimeroll_query_verb.rye` at 32 and 64 bits, proving
`19/19` verb query and completeness proofs (`0xe9cf083f`, `2+3+2+1+1=9`) at
status 0 and halting at status 1 (`0x0001_3333`) on an altered verb and a
forged Blaze state hash (completing all `9/9` Dimeroll stages!).
