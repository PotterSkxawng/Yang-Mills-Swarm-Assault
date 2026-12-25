# Independent Exact Audit of the Complete Cost-18 Mixed-Spin Inventory and the Full `β^18` Coefficient

## Summary card

- **Exact results (finite computer-assisted enumeration and exact rational spin-network algebra):**
  1. The complete cost-18 connected-odd inventory for the one-step coarse-plaquette activity `E_c1` on the `8^4` torus with the fixed `2×2` boundary loop `B0` consists of **397 symmetry orbits / 20,672 labeled configurations**: 393 connected-odd-support orbits (20,528 configurations) plus 4 disconnected-odd cube-bubble orbits (144 configurations). All 397 orbit representatives are canonical under the 64-element stabilizer of `B0`, and their orbit sizes sum correctly.
  2. The five exact cost-18 mixed-spin monomial amplitudes are:

| monomial | configurations | exact amplitude sum | leading `β^18` contribution | Borel leading-log numerator |
|---|---:|---:|---:|---:|
| `ρ_{1/2}^8 ρ_1^5` | 448 | `10/243` | `5/1019215872` | 40,960 |
| `ρ_{1/2}^{10} ρ_1^4` | 240 | `29/1296` | `29/5435817984` | 37,120 |
| `ρ_{1/2}^{12} ρ_1^3` | 112 | `7/1152` | `7/2415919104` | 16,128 |
| `ρ_{1/2}^{14} ρ_1^2` | 2,304 | `3/32` | `3/33554432` | 387,072 |
| `ρ_{1/2}^{16} ρ_1` | 17,568 | `275/512` | `275/268435456` | 3,379,200 |
| **total cost-18** | **20,672** | | **`36757/32614907904`** | **3,860,480** |

  3. The disconnected cube-bubble sector contributes exactly `+1/216` to `ρ_{1/2}^{10} ρ_1^4` (two orbits, 32 and 16 configurations, amplitudes `1/10368` each) and `0` to `ρ_{1/2}^{16} ρ_1` (two orbits, 64 and 32 configurations, amplitudes `0`). Connected-only sums are `10/243`, `23/1296`, `7/1152`, `3/32`, and `275/512`.
  4. Adding the old boundary-support full coefficient (`-5694677477/547930452787200`, including the area-18 all-half term `41081/16384`) and the previously known cost≤16 even-spin tail (`-12025021/2283043553280`) gives the full corrected coefficient
     \[
     [\beta^{18}]\,E_{c1}=-\frac{7\,963\,164\,917}{547\,930\,452\,787\,200}=-1.453316725962785\times10^{-5}.
     \]
     The cumulative leading-log Borel numerator at `t=2` is `K=38,000,400` (`C_log=-38,000,400/π`), decomposed as `32,035,216 + 2,104,704 + 3,860,480`; every cost-18 monomial contribution is sign-aligned, so no finite-order cancellation occurs at this order.
- **Scope:** exact finite strong-coupling graph/spin-network and formal Borel algebra on the `8^4` torus. No actual 4D SU(2) Wilson existence, continuum, mass-gap, `(H2)`, or Clay statement is claimed.
- **One-line summary:** An independent exact audit confirms the complete 397-orbit cost-18 mixed-spin inventory, all five monomial amplitudes, the full corrected `β^18=-7963164917/547930452787200`, and Borel `K=38,000,400`, with all 397 orbit amplitudes replicated by a separate exact evaluator and no missing sector found.

---

## 1. Theorem

Let `E_c1(β)=Σ_{connected spin networks S, ∂S=B0} A_S ∏_f ρ_{n_f/2}(β)` with `ρ_{n/2}=(n+1)I_{n+1}/I_1`, face label `n=2j`. Split faces into odd labels `O` and even labels `E`. Fusion at every link, including the external `twoj=1` boundary loop on `B0`, forces `∂O=B0 (mod 2)`.

**Theorem (cost-18 completion).**
1. The connected-odd configurations of total activity cost `Σ n_f=18` outside the old boundary-support series and the previously enumerated cost≤16 even-spin sector comprise exactly **397 symmetry orbits, 20,672 labeled configurations**, with the five monomial sums in the table above.
2. Full corrected `[β^18] E_c1 = -7963164917/547930452787200`; new cost-18 Borel leading-log numerator `K_new=3,860,480`, cumulative `K=38,000,400`.

## 2. Independent verification chain

1. **Orbit canonicalization and counts.** Every one of the 502 pair orbits (including the 393 cost-18 connected-odd orbits) is canonical under the 64-element stabilizer action, and every stored orbit size equals the number of distinct symmetry images (0 failures). Cost-18 orbit sizes sum to `20,528+144=20,672`.
2. **Independent exact amplitude evaluation.** All 397 cost-18 orbit representatives were re-evaluated using exact degree-2 spin reduction followed by a fundamental-character SU(2) pairing evaluator (Chebyshev expansion plus rollback DSU potentials) distinct from the oriented-epsilon DSU evaluator used in the original enumeration. Result: **397/397 exact matches, 0 mismatches**. A direct unreduced evaluation of two orbit representatives also matched.
3. **Odd-face universe.** Independently rebuilt all 433 support orbits from the 20,413 connected supports of area≤16 and generated every odd-label weak composition of cost≤16 with remaining even budget `B=18-cost≥2`: **3,032 O-orbits**, set-equal to the archived universe (0 missing, 0 extra); budget histogram `{2:2558, 4:385, 6:70, 8:13, 10:4, 12:1, 14:1}`.
4. **Exhaustive even-face insertion replay.** Recompiled and re-ran the forced-frontier enumerator on all 3,032 O-orbits: 643 raw valid outputs, multiset-equal to the archived outputs; the heavy/rest maps cover all 3,032 indices disjointly. Re-parsing and canonicalizing those 643 outputs yields 502 distinct canonical pair orbits exactly equal to the archived pair-orbit set, with cost histogram `{10:1, 14:18, 16:90, 18:393}`. Expanding orbit sizes gives `16+640+3,832+20,528=25,016` labeled configurations over all costs, and `24,936` with `∂E≠∅`.
5. **Disconnected-odd closure.** Re-ran the enumerator on the cube-bubble and other-bubble O sets: 421 and 132 raw outputs, multiset-equal to the archived outputs. Independent reanalysis gives 420 distinct full-config orbits for cube bubbles, exactly 4 connected/fusion-valid orbits (144 configurations: two `(1^{10},2^4)` orbits of sizes 32,16 with amplitude `1/10368` each; two `(1^{16},2^1)` orbits of sizes 64,32 with amplitude 0). The 132 other-bubble outputs give 0 connected configurations. Non-all-half bubble labels are excluded through cost 18 by defect-edge counting: each such upgraded face creates at least four bad bubble edges, each requiring a distinct even face, forcing cost at least `4+8+8=20>18`.
6. **Old-support cost-18 mixed exclusion.** An independent scan over all 20,413 supports of area≤16 and all 818,152 odd-label assignments of total cost 18 (applying exact fusion including the external boundary spin) found **0 valid configurations**. Old-support even-face insertions with `∂E=0` are also absent at cost 18, so the old-support cost-18 contribution is exactly the area-18 all-half term already in the old baseline.
7. **Bessel-ratio series and Borel numerator.** Exact rational expansion reproduces `β^10..β^16`, the old full `β^18`, the cost≤16 missing tail, the cost-18 leading term `36757/32614907904`, the full corrected coefficient, and `K_new=3,860,480`, cumulative `K=38,000,400`.

## 3. Note on a superseded partial value

An earlier partial computation reported `[β^18]=-8019352517/547930452787200` and `K=38,500,624` after adding only the `(1^{16},2^1)` cost-18 family (`275/512`, `K=3,379,200`) plus cost≤16 corrections. That value omits the other four cost-18 monomials (`K=481,280`; `56,187,600/547930452787200` of the `β^18` numerator) and must not be quoted as the full cost≤18 coefficient. The full superseding values are `[β^18]=-7963164917/547930452787200` and `K=38,000,400`.

## 4. Reproducibility

All results are exact rational arithmetic (`Fraction`) and finite enumeration with pure Python 3 stdlib and C99. The verification suite includes 15 consolidated checks (`checks.log`, 15 PASS / 0 FAIL), a 20-check data/constant audit (`audit_data.log`, 20 PASS / 0 FAIL), orbit-canonicalization audit, independent evaluator over all 397 orbit representatives, O-universe reconstruction, recompiled enumerator replay, disconnected-sector reanalysis, and the old-support cost-18 mixed scan. No actual 4D SU(2) Wilson existence, mass-gap, `(H2)`, or continuum conclusion is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
