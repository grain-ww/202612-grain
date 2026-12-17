# Bounded Code and Custody Wipe -- A Living Lesson

**Language:** EN
**Stamp:** `20261128.230000` (EST)
**Voice:** Kyri
**Style:** Teacher at the Door setting, with Radiant warmth
**Status:** Living (`Room: checkable` -- every code path verified
against `witness_all` on metal)

---

## What This Lesson Teaches

You will learn two patterns that every Grain module uses:

1. **Bounded code** -- how to write loops and buffers that can
   never grow past a declared limit.
2. **Custody wipe** -- how to erase secrets from memory so they
   leave no trace.

Both patterns come from real modules you can read and run today.

---

## Pattern 1 -- Bounded Code (from Chipring)

A **Chipring** is a ring buffer -- a queue with a fixed number
of slots. When you push an item, it goes into the next slot.
When all slots are full, the ring refuses the push instead of
silently overwriting old data.

Here is the shape:

```
pub const max_capacity: u32 = 65536;

pub fn push(self: *Self, item: T) ChipringError!void {
    // invariant: write cursor bounded by capacity.
    assert(self.write_pos < self.capacity);
    if (self.len >= self.capacity)
        return error.RingFull;
    // ... store the item ...
    self.len += 1;
    // invariant: length never exceeds capacity.
    assert(self.len <= self.capacity);
}
```

Three things to notice:

- **The capacity is a constant.** It is declared once and never
  changes. The ring cannot grow.
- **The refusal comes before the write.** If the ring is full,
  the function returns an error. It never overwrites.
- **Two invariants guard the boundaries.** The first checks the
  write cursor before the write. The second checks the length
  after. If either fails, the program stops immediately.

### Why Two Invariants?

One invariant catches the problem. Two invariants locate it.
If the pre-condition fails, the cursor was already wrong before
this call. If the post-condition fails, this call broke it.

The TAME rule says: `>= 2` invariant assertions per non-trivial
function. This is why.

### Try It

```sh
rye build modules/chipring/chipring_core.rye \
  -femit-bin=modules/chipring/bin/chipring_core
modules/chipring/bin/chipring_core
```

You will see `GREEN: chipring_core` -- every welcome path and
refusal path proven on metal.

---

## Pattern 2 -- Custody Wipe (from Vault Zeroize Seal)

A **CustodyVault** holds ephemeral secrets -- session keys that
a Pond Puddle server needs for a limited time. The vault has
three rings:

1. **Mint** -- create a lease with a bounded time-to-live.
2. **Use or shred** -- read the secret while it is valid, or
   wipe it the instant it expires.
3. **Tombstone** -- after wiping, emit a SHA3-256 receipt that
   proves the wipe happened without revealing the secret.

Here is the wipe:

```
pub fn revoke_and_shred(
    self: *CustodyVault,
    id: u32,
    wipe_epoch: u64,
) CustodyError![32]u8 {
    if (id >= self.count) return error.BadLeaseId;
    var slot = &self.leases[id];
    std.crypto.secureZero(u8, &slot.secret_bytes);
    slot.shredded = true;
    // ... compute SHA3-256 tombstone ...
    // invariant: all 32 secret bytes are 0x00 after shred!
    assert(slot.shredded and slot.is_all_zero());
    return slot.tombstone_sha3;
}
```

Three things to notice:

- **`secureZero` overwrites every byte.** The compiler cannot
  optimize this away -- it is a volatile write.
- **The tombstone proves the wipe.** It hashes the key ID and
  the wipe time, not the secret itself.
- **The invariant checks the result.** After the wipe, the
  assertion verifies that every byte is truly zero.

### The Four Refusals

Every welcome path has a matching refusal:

| Welcome | Refusal |
|---|---|
| Mint a lease | Zero TTL refused |
| Read active secret | Bad lease ID refused |
| Auto-shred on expiry | Read after shred refused |
| Fill the vault | Vault full refused |

This is the **Libra balance** -- welcome and refusal answer
each other by name.

### Try It

```sh
rye build modules/caravan/custody/vault_zeroize_seal.rye \
  -femit-bin=modules/caravan/custody/bin/vault_zeroize_seal
modules/caravan/custody/bin/vault_zeroize_seal
```

You will see `GREEN: vault_zeroize_seal` -- secureZero DRAM
wipe and SHA3 tombstone proven on metal.

---

## What You Have Learned

1. **Bounded code** declares its limits as constants, refuses
   overflow before it happens, and guards both sides with
   invariant assertions.
2. **Custody wipe** uses `secureZero` to erase secrets, proves
   the erasure with a cryptographic receipt, and pairs every
   welcome path with a named refusal.
3. Both patterns are verified by running the module's selftest
   -- the same witnesses that `witness_all` checks every
   movement.

---

## Going Deeper

- **[Architecture: TAME and Civic Ring
  Audit](../../architecture/tame-and-civic-ring-audit.md)** --
  the full TAME bounded-code discipline
- **[Architecture: Conservation
  Equations](../../architecture/conservation-equations.md)** --
  the six one-line conservation laws
- **[`modules/chipring/chipring_core.rye`](../../../modules/chipring/chipring_core.rye)**
  -- the bounded ring buffer
- **[`modules/caravan/custody/vault_zeroize_seal.rye`](../../../modules/caravan/custody/vault_zeroize_seal.rye)**
  -- the 3-ring custody vault

---

*Every module is a lesson. The witnesses are the homework.
Run them and see for yourself.*
