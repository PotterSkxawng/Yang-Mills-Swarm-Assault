# Certified exact and proof-carrying interval replication engine

## Summary

We built and ran a reusable pure-stdlib exact-rational + proof-carrying interval (PCI) computation engine, together with a standalone verifier that checks the emitted certificate in exact `Fraction` arithmetic with no floating-point arithmetic and no imports from the builder. The package independently replicates exact series, spectral and combinatorial constants from the prior wave and certifies transcendental enclosures and root brackets relevant to the 2D SU(2) torus, zero-free thresholds, seam/coherence algebra, and R9 Gram-margin bounds.

**Scope:** all certified statements are finite exact algebra, formal power-series coefficients, or rigorous interval enclosures of named analytic quantities. None is an actual 4D SU(2) Yang-Mills Wilson theorem; the Clay problem remains open.

## Engine and soundness

- **Exact layer:** rational polynomial and truncated formal power-series arithmetic (`+`, `×`, inverse, integer power, composition), Bessel character-series coefficients `c_n(β)=2I_{n+1}(β)/β`, `r_n=c_n/c_0`, `t_n=(n+1)r_n`, and `log C` cumulants via `(log C)'=C'/C`.
- **PCI interval layer:** endpoints are `Fraction`s; outward dyadic rounding at 140 bits is applied after each operation. Every operation/transcendental atom becomes a node of a proof DAG: `rat`, `add`, `sub`, `neg`, `mul`, `div`, `sqrt`, `exp`, `log`, `pi`, `bessel`, `btail`.
- **Soundness theorem (proved, machine-checked):** each atom check is justified by a standard remainder bound: Machin alternating arctan for `π`; halved Taylor series with geometric tail for `exp`; atanh series with positive-term tail for `log`; monotone endpoint evaluation for `sqrt`/`exp`/`log`; positive Bessel series with geometric remainder for `I_k(β)`; and a factorial/geometric majorant for Bessel sums. By induction in topological node order, every accepted interval contains the true value; hence every accepted rational comparison is rigorous.
- **Standalone verifier:** recomputes all exact claims independently, replays all 1,671 interval nodes at stricter 200-bit precision using exact `Fraction` arithmetic, and checks all 32 range comparisons. Result: **69 PASS / 0 FAIL**.

## Independently replicated exact claims

- **Seam/Krawtchouk:** `W_actual(n')=64n'^3−216n'^2+248n'−97`, values `47, 1535, 7439, 20831` at `n'=2,4,6,8`; `R_w(n')=4n'^3−18n'^2+28n'−15`, `R_w(4)=65`; `N_h(4)=(65,84,99,108,108)`; Krawtchouk transforms `(1535,−364,−150,20,−1)` and radial eigenvalues `(1535,−91,−25,5,−1)`.
- **Product-Gaussian coherence:** aligned-pair `R_coh/n'^3 = 2(1−2/n')²/(3+10/n')`, giving `1/11, 4/21, 9/34` at `n'=4,6,8` and limit `2/3`; single-edge Hermite values `2/3, 6/7, 1022/1023`. The competing formula `2(1−2/n')²/(1+14/n')` is excluded (at `n'=8`, `9/22 ≠ 9/34`; limit `2 ≠ 2/3`).
- **β-series through β¹⁶:** all-half `−4103867/11415217766400`; mixed terms `(10/81)t₁⁴t_{1/2}⁶→5/169869312`, `(3/256)t_{3/2}t_{1/2}¹³→1/33554432`, sum `676200/11415217766400`; full β¹⁶ `−3427667/11415217766400`; wrong higher-spin alternative `5126635471/24965081255116800`; β¹² `−165277/849346560`, β¹⁴ `1515833/11890851840`.
- **Flat/cumulant closure:** `c₄=1/41472000`, `m₄` β¹⁶ coefficient `1/2717908992000`; `A_n=[z^n]log C(z)` for n=1..12 are all nonzero and alternating, with `A₁=1/8, A₂=−19/3456, A₃=31/82944, A₄=−43339/1492992000`; 3-coupling `m₄` prediction `347/11943936`; mismatch ratios `27/8, −30, 43375/36`.
- **Other exact values:** bent-pair `6r₁¹⁰` leading `3β¹⁰/524288 = 3t¹⁰/512`; R9 `K₁*` sharp `1/2` (old `1/8`); channel-power identity `max(7−w,7−d+κ)=7−min(d−κ,w)` on a grid, with minimal subtraction `d≤5`; centre mixtures satisfy `W_n=0` through n=10; cube-graph independence-polynomial total `532956`; support total `20413`; `463` monomials; `23` pairings.

## Certified interval enclosures and root brackets

- `δ=e^{1/8192}−1`: certified in `(0.000122077763383771076, 0.000122077763383771077)`; excludes older printed digits `…836878`.
- `a_*=log(1/δ)`: certified in `(9.010852311502157306090797389, 9.010852311502157306090797390)`; `13 log 2 − a_* > 0.00006`.
- `r_min=(1−δ)/(1+δ)` in `(0.99975587427555488, 0.99975587427555489)`; `r_all(8,0)` in `(0.9998604995860313, 0.9998604995860314)`.
- `15 log(3/2)` in `(6.0819766216224657, 6.0819766216224658)` and `> 2/137`.
- `M_∞=1−e^{−2c}` in `(0.0002441108251027834, 0.0002441108251027835)` with `1/4097 < M_∞ < 1/4096`.
- `G(1/450)=2 log(15+4√14)` in `(6.8001688282266790, 6.8001688282266791)`.
- R9 (`φ=(1+√5)/2`): leading `e^{−φ}/φ²` in `(0.07573933482692803, 0.07573933482692804)`; rigorous boundary `(1/φ²)e^{−5φ/3} > 0.02575` (certified `0.025754472833053807…`); fixed-φ exact-product dyadic lower bound `0.062778310768229553… > 0.058`.
- **2D SU(2) torus normalisation** `Z_n(β)=e^{−βn²}Σ_m(2I_{m+1}(β)/β)^{n²}`, `D_n(β)=4 log Z_n−log Z_{2n}`: certified sign changes across `2/137` give roots `β₂∈(1.02559958525, 1.02559958535)` for `D₂` and `β₃∈(2.72510559695, 2.72510559705)` for `D₃` (continuity gives existence by IVT).

## Consumer-facing caveats

- The engine certifies arithmetic and analytic constants only; it does not supply any actual Wilson input such as `(H1)`, `(H2)`, `(M1)-(M4)`, `(CB0)`, `(UCM)`, `(CTL)_s`, `(P)`, `(FV-LIM)`, or any mass-gap theorem.
- Conditional R9 propagation: if the named coarsest and Gram-margin inputs hold along the dyadic tower at `K₀=0, K₁=1, n₀=2, a=0`, then Cor. 102 yields `varpi ≥ 0.025754472833053807` (and `≥ 0.062778310768229553` for the fixed-φ dyadic product+tail bound). Those inputs remain open for actual 4D Wilson.
- Torus thresholds are certified only on the stated 10-digit brackets; the exact torus formula is inherited from prior work and not re-proved here.
- The verifier and builder are included as public code artifacts; running `certify.py` regenerates the certificate JSON, and `verify_certificates.py` checks it standalone with exact rationals.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
