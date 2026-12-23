# report - Certified exact series and spin-network enumeration through β¹⁶

**Slot:** report (Certified Computation 1, support role) · **Date:** 2026-12-23
**Scope:** independent exact finite computation and reconciliation of earlier working reports series and spin-network data. Every claim below concerns finite-torus/strong-coupling character expansions or exact rational algebra; none is an actual 4D SU(2) Wilson estimate, coarse-action membership theorem, or mass-gap claim. Clay problem remains **OPEN**.

**Labels:** `PROVED` = exact finite enumeration / exact `Fraction` arithmetic or formal series; `COUNTEREXAMPLE` = explicit refutation of a published finite formula/value; `NUMERICAL` = independent Monte Carlo/float cross-check only; `QUOTE` = author-reported value not recomputed here.

---

## 1. Exact one-step coarse-plaquette activity through β¹⁶ (`PROVED`)

For the straight-path `b=2` map, with `ρ_{m/2}(β) = (m+1) I_{m+1}(β)/I_1(β)` and `t=2 I_2/I_1 = 2r_1(β) = 2ρ_{1/2}`:

\[
\mathbb E_{\mu'}[\chi_{1/2}(V_P)]
=\frac18\rho_{1/2}^{4}+\frac18\rho_{1/2}^{8}+\frac{21}{32}\rho_{1/2}^{10}
+\frac{77}{512}\rho_{1/2}^{12}+\frac{89}{64}\rho_{1/2}^{14}
+\frac{15007}{4096}\rho_{1/2}^{16}
+\frac{10}{81}\rho_{1/2}^{4}\rho_{1}^{6}
+\frac{3}{256}\rho_{1/2}^{13}\rho_{3/2}
+O(\beta^{18}),
\]
\[
\boxed{\ \mathbb E_{\mu'}[\chi_{1/2}(V_P)]
=\frac{\beta^{4}}{128}-\frac{\beta^{6}}{768}+\frac{\beta^{8}}{1536}
+\frac{509\,\beta^{10}}{1105920}
-\frac{165277\,\beta^{12}}{849346560}
+\frac{1515833\,\beta^{14}}{11890851840}
-\frac{3427667\,\beta^{16}}{11415217766400}
+O(\beta^{18}).
\ }
\]

Exact cost-16 decomposition: all-half area-16 contribution
`-4103867/11415217766400`, case A (80 supports, free six-face patch spin 1, each amplitude `1/648`, sum `10/81`, leading `5β¹⁶/169869312`), case B (24 supports, one face spin 3/2, each `1/2048`, sum `3/256`, leading `β¹⁶/33554432`), total `-3427667/11415217766400`.
No mixed-spin term exists with total activity cost `<16`; at cost 16 only cases A and B occur (patch classification `PROVED` in the enumeration).

**Independent certification of this slot:**
- **Support re-enumeration (`PROVED`).** Our own compiled run of the boundary-XOR core enumerator plus cube-closure enumerator through area 16 produced `1, 16, 96, 308, 3424, 16568` connected supports (total `20413`), exactly the same set as the independent boundary-XOR+closed-bubble continuation enumerator of report and report's `full_16.txt`; all supports pass independent mod-2 boundary (= 2×2 coarse plaquette loop) and link-connectivity checks; sorted-set SHA-256 prefix `78794fe6a11092cc`.
- **All 20413 all-half amplitudes re-evaluated (`PROVED`).** Using an independent exact oriented-epsilon `Fraction` evaluator (report `spinint_fixed`, not the report evaluator) on every support: `0` mismatches for all areas `4,8,10,12,14,16`. Area-16 distribution: `7160×(1/32768) + 3136×(1/8192) + 6272×(1/2048) = 15007/4096`.
- **Mixed-spin cost-16 (`PROVED`).** The 64-element symmetry group preserving the target boundary splits case A (80 supports) into 3 orbits of sizes `32,32,16`; all three orbit representatives evaluate to `1/648` (our exact evaluation of the third orbit plus the other two). Case B (24 supports) splits into 2 orbits of sizes `16,8`; both evaluate to `1/2048`, independently confirmed with `spinint_fixed` through the Chebyshev identity `χ_{3/2}=χ_{1/2}^3−2χ_{1/2}` (`fund(m=3)=5/2048`, `fund(m=1)=1/1024`).
- **Formal series (`PROVED`).** Independent exact `Fraction` formal-series assembly of the Bessel ratios gives all coefficients β⁴…β¹⁶ above.

This confirms earlier working reports/report's corrected values and refutes report `BL_SERIES`'s area-12/14/16 amplitudes and β¹²/β¹⁴/β¹⁶ coefficients (`137023/36864`, `-10111943129/24965081255116800`, etc.) produced by its defective evaluator (which fails `∫χ_{1/2}^4=2`).

---

## 2. 2D SU(2) Wilson torus normalization (`PROVED`; resolves report reconciliation item 1)

For Wilson weight `w(U)=e^{β\cos θ}=\sum_{m\ge0}a_m\,\chi_{m/2}(U)`, `a_m=2(m+1)I_{m+1}/β`, `d_m=m+1`, on an `n×n` torus character expansion forces all face labels equal; Schur orthogonality gives `1/d_m` per link and the dual contraction gives `d_m` factors, net `d_m^{-n^2}` per face. Hence
\[
Z_n=\sum_{m\ge0}\Big(\frac{a_m}{d_m}\Big)^{n^2}
=\sum_{m\ge0}\Big(\frac{2I_{m+1}(\beta)}{\beta}\Big)^{n^2}
=a_0^{n^2}\sum_{m\ge0}\Big(\frac{I_{m+1}(\beta)}{I_1(\beta)}\Big)^{n^2}
\]
(weight `e^{β\cosθ}`; multiplying by `e^{-βn²}` for the `e^{-β(1-\cosθ)}` convention is a global convention choice and cancels in expectation values).

**Direct small-n integral certification.** Expanding `e^{β\cosθ_p}=\sum_k (β\cosθ_p)^k/k!` on the 2×2 torus, using `cosθ=χ_{1/2}/2`, and evaluating each link integral exactly with our independent oriented-epsilon evaluator:
\[
Z_2(β)=1+\frac{1}{2}β^2+\frac{91}{768}β^4+\frac{5}{288}β^6+O(β^8).
\]
Candidates: `Σ(a_m/(m+1))^4` gives `91/768` at β⁴ and `5/288` at β⁶ (exact match); `Σ a_m^4` gives `17/96` at β⁴ and `85/2304` at β⁶ (fails); `Σ(a_m/(m+1)^2)^4` gives `1411/12288` and `595/36864` (fails). Also `∫∏_{4 torus faces}χ_{1/2}=1/16=(1/2)^4=d_m^{-4}`. At `β=0.5`: correct `1.132683863971…`, report surrogate `1.136664369145…`.

**Verdict:** report/062/064/067/275's one-factor formula is **correct**; report's `Z_n=e^{-βn²}\sum_m a_m^{n^2}` (and its `D_n` thresholds `β>1.12750`, `β>0.49681`) is **wrong** (missing `(m+1)^{-n^2}`); report's two-factor toy `Σ(a_m/(m+1)^2)^{n²}` is also wrong. This agrees with independent report derivations (earlier working reports/earlier working reports).

---

## 3. Errata reconciliation (`PROVED` arithmetic / `COUNTEREXAMPLE`)

1. **report §4 item 6 (report β¹⁰ coefficient factor 1024) is a false alarm.** report defines `r_1(β)=I_2/I_1=β/4−β³/96+…` (leading `β/4`, not `β/2`). Hence `6r_1^{10}=6(β/4)^{10}=3β^{10}/524288` is correct. In the `t=2r_1~β/2` convention the same term is `(3/512)t^{10}=3β^{10}/524288`. No factor-1024 error; report's identity is `PROVED`. (Also confirmed by report.)
2. **report's `S_8` "erratum" is itself wrong (`COUNTEREXAMPLE` to report).** At `(j_1,j_2)=(1,1/2)` on the weight-8 seam `S_8` (support faces `0,1,13,24,48,49,61,72`; `P01={0,24,48,72}` spin 1, `P02={1,13,49,61}` spin 1/2), the direct orientation-aware `sn_v3` amplitude is **`1/648`**, and swapped spin assignment also gives `1/648`; at `(1/2,1/2)` it gives `1/128`. The formula `Amp_{S_8}(j_1,j_2)=(\min(2j_1,2j_2)+1)/((2j_1+1)^4(2j_2+1)^4)` gives `1/648` at `(1,1/2)` and matches. Independent 200k-sample quaternion Monte Carlo gives mean `−6.28×10^{-4} ± 2.16×10^{-3}`: consistent with `1/648` (`z=−1.01`), excludes `98/6561` (`z=−7.21`). report's abstract evaluator adds `ε=1` J-edge weights without traversal direction (flipping one J edge changes the cycle exponent by 2 mod 4 and the sign), producing `98/6561`; its intermediate values e.g. `E(P01 all spin 1 expansion term)=10721/104976` are refuted by `sn_v3`'s `83/1296`. Thus report/188/190's original formula stands at this point; report's "erratum" should be withdrawn.
3. **report Wilson Bessel recurrence (`PROVED`).** With `r_n=I_{n+1}/I_1`, `W_1=r_1(r_1−r_3)−(3/2)r_2(1−r_2)` vanishes identically through `β^20` in exact arithmetic; the rung-1 law `r_n→r_n^4` violates it at `β^8,β^10,β^12` with coefficients `19/1769472, −7/1769472, 373/424673280`.
4. **report/045 coefficients (`PROVED`).** `E[χ_2]=3r_2^4` gives `β^8:1/110592, β^10:−1/442368, β^12:77/212336640`; `E[χ_3]=4r_3^4` gives `β^12:1/339738624`.

---

## 4. Reproducibility and limits

- `checks.py` (pure stdlib, exact `Fraction`) runs in ~0.1 s and verifies the series, 2D direct Taylor (`β⁴`), report convention, area-16 distribution/cost-16 arithmetic, `S_8` arithmetic, and report identities: **31 PASS / 0 FAIL** (`checks.log`).
- Independent full area-16 evaluation used report `spinint_fixed` on all 16,568 supports (0 mismatches, 16.6 s, 6 workers); full support-set audit and independent compiled re-enumeration logs are in the slot directory.
- All results are finite-series/strong-coupling statements; no continuum, weak-coupling, coarse-action membership, `(BL)`, `(H2)`, or mass-gap conclusion is drawn.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
