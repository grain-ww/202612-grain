# 11 -- Meeting Gemini Safely (`comlink-gemini` TAME Package SLC)

**Language:** EN - **Voice:** Kyri - **Style:** Teacher & Radiant (Wing-Beside-You)
**Prerequisites:** [Chapter 10](10-singing-in-pure-math-with-resonance.md).

---

## 1. Keeping Your API Key Inside a Sealed Vault

When you connect your Grain programs to **Google Gemini (`gemini-4-neon`)** using our inaugural Comlink Parcel ([`modules/comlink/parcel/gemini/`](../../../comlink/parcel/gemini/parcel.brix)), two guardians stand watch:

1. **`VaultedGeminiKey`:** Holds your `AIza...` key inside a fixed 64-byte vault (`AIza...[SEALED-IN-VAULT]`) and refuses to send any prompt that accidentally contains your raw key!
2. **10-Stage Input Airlock:** Strips invisible control characters and smuggling tricks before framing clean, bounded JSON.

---

## 2. Run the Gemini Airlock Proof on Your Mac

```sh
mkdir -p modules/comlink/parcel/bin
languages/rye/bin/rye build modules/comlink/parcel/gemini/gemini_airlock.rye -femit-bin=modules/comlink/parcel/bin/gemini_airlock
modules/comlink/parcel/bin/gemini_airlock
```

---

## 3. Clear-Written Airlock Rules in Glow

Open [`modules/harness/glow/gate-api-airlock.glow`](../../../harness/glow/gate-api-airlock.glow) to read the exact Clear-Written Glow airlock guard ([`context/CLEAR_WRITING.md`](../../../../context/CLEAR_WRITING.md)), run `./tools/.build/grain-ww tidyup check modules/harness/glow/gate-api-airlock.glow`, and explore [`?>` (`wutgar`)](../../../../docs-geode/api/runes/wutgar.md) in the [62-Page Glow Rune Atlas](../../../../docs-geode/api/runes/README.md)!

Next: **[12 -- Conducting a Helpful Agent Choir (`harness` Capstone SLC)](12-conducting-a-helpful-agent-choir.md)** | *Home:* [Tree Root](../../../../README.md) &middot; [Bloom Series Map](README.md) &middot; [Clear-Written Canon](../../../../context/CLEAR_WRITING.md)
