# report Errata Register and Primary Verification

**Role:** Coordinator Errata (report) · **Snapshot:** 2026-12-23
**Scope:** collect report corrections to earlier formulas, thresholds, finite counts, conventions and proof status; re-check their exact arithmetic independently; propose public `ERRATA.md` entries and public patches. No `public repository` edits; public candidate goes through the permanent integrator. `checks.py` → `checks.log`: pure Python 3 stdlib, exact `Fraction` Bessel enclosures and enumeration, **86 PASS / 0 FAIL**.

## Summary

Nine entries `E38-01..E38-09` are registered; seven have public-facing or public-candidate relevance. All corrections are finite algebra, finite-model counts, thresholds, conventions, or proof-status downgrades; **all actual 4D SU(2) Wilson targets (`E`, `B°`/`(B_tun)`, `(H1)`, `(H2)`, `(P)`, weighted coherence, mass gap) remain `OPEN`**, and the Clay problem remains `OPEN`.

| ID | Correction | Label | Public action |
|---|---|---|---|
| E38-01 | Product-Gaussian cross-`A` Gram: `A≠A'⇒<W_A,W_A'>=0` false (`+1/8` exact at `α=(1,1)`); report/368 finite table wrong; full-space `C=1` `PROOF SKETCH WITH GAPS`, bracket `1≤C_*≤2`; corrected `He_2He_2` `n'=4,6,8`: `55/111, 92/189, 143/282`; `He_1He_2`: `11/35, 8/21, 43/98`; `He_3He_3`: `73/137, 100/219, 951/2170`; limits `14/15,6/7,62/63` survive | `PROVED` / `COUNTEREXAMPLE` to proof step | ERRATA note; no stale table in current public snapshot |
| E38-02 | report Lemma D false (`U_1={1..10}, U_2={5..14}, V={5..9}, ε=1/2`: `5<7`); all-`d` product-measure singleton-max proof reverts to `OPEN`; `d=1`, collinear chains and all-`d` `|A|≤2` survive; single-link `C_sec^(1)=79/20, 4019/576, 730531/69632` at `n'=4,8,16` | `COUNTEREXAMPLE` to Lemma D | Patch `H2_WITHOUT_UNIFORM_BL_LOWD_SEPARATORS.md` lines 29-33/47-49, `RESULTS.md` line 192, `INDEX.md` line 136 |
| E38-03 | report `T_11` invalid: 36 (not 26) n=11 cap classes, 180 (not 144) rootings, 32 states/class; exact `R_caps=(5200/3)a_1u^10q^11Ψ^20`; at β=0.539 `R_caps=6.276934e-8 > T_11=3.110255e-8` (ratio 2.018); report n=16 weighted link is `33240` not `33216` (diff 24); report 0.600210 parity crossing omits `n=11` `F=16` term `1.524e-5`, new margin `-1.486e-5` | `PROVED` arithmetic / `ERRATUM` | Patch `STRONG_COUPLING_HYBRID.md` lines 13,33,80,144 `33216→33240`; cite `β_profile*∈(0.5402,0.5404)`; ERRATA note |
| E38-04 | report item 7 equal-coupling Dobrushin threshold `ln(3)/4` is wrong: it solves `R_e=1` but `R_h=2>1`; correct `J<¼ln(5/3)=0.1277064059`; at `J=1` `R_h=4tanh2=3.85611032`, `R_e=2tanh2=1.92805516` | `PROVED` | Patch `earlier report.md` lines 19,119,123 |
| E38-05 | report Prop. 2.3(a) flat-angle `(1+a cosθ)/2π` is not an SU(2) Haar density: Haar moments `E[U_n]=δ_{n0}+(a/2)δ_{n1}`, so `r_1=a/4`, `r_n=0` (`n≥2`), `W_1=a²/8>0`; only singular centre mixtures realize `r_{2k}=1,r_{2k+1}=a`; density rigidity intact | `COUNTEREXAMPLE` / `PROVED` moments | ERRATA note; pre-public |
| E38-06 | Gauge compression: `Q=T_c=0` on `A'^⊥` is false; `Range(U)` contains coarse non-invariant lifts (1D `4→2`, `S={link0,link1}`: `Qχ_S=χ_S`, `Pχ_S=0`, `χ_S∈A'^⊥`); correct four-block split; extra `C_B` floor (`2/3` 1D, `1` 2D), `(1,1)` frontier survives for different reasons | `PROVED` / `ERRATUM` | Patch `earlier report.md` line 12 |
| E38-07 | report hidden-block `C_sec` normalization: standard `n'=n` gives `C_sec=n`, not `2n`; `2n` only under declared doubled toy normalization; divergence conclusion unchanged | convention warning | pre-public |
| E38-08 | Constant abelian fluxes never hit action exactly `2` for any torus `V>4` (algebraic-integer proof); anisotropic legal `(79,8,8,8)` flux gives exact real SU(2) critical value `1.9988907565<2` (`(37,17,8,8)` gives `2.0084242585`); cubic `L⁴` values `16,19.4868,19.7234>2`; qualify "all flux `>2`" to cubic; also lateral jump exponent `β^{-19}→β^{-18}` | `PROVED` + `COUNTEREXAMPLE`/`ERRATUM` | Patch `BOREL_SADDLES.md` lines 13,117-124,181; `BOREL_CANCELLATION.md` lines 212,278; `BOREL_T2_REDTEAM.md` line 83 |
| E38-09 | report multiplicative per-plaquette allocation no-go at β=0.539 (`5uS_M≥1.058>1`; degree≤4 `2.268>1`); report alternative connected-unfolding repair claims conditional β=0.55 vs report/114 gap status | `PROVED` no-go for method / `OPEN` reconciliation | internal/pre-public |

## What was independently verified

`checks.py` re-derives the exact arithmetic for every public correction: the `1/8` cross-`A` inner product directly from `W_{e,+}=(1/2)d_ec_f`, `W_{ef,++}=(1/4)(c_ed_f+d_ec_f+d_ed_f)`; the corrected 12-entry pair table by Formula P; the Lemma D set counts and two-link inequality `N(N−2r−1)<(N+1)(N−2r)`; exact Bessel positive-series `Fraction` intervals at `x=539/1000` bracketing `u=I_2/I_1` and `a_1=I_3/I_1` and proving `R_caps/T_11>2`; read-only re-aggregation of the report n=16 embedded rows giving `33240` vs stale `33216` and safe bound `33264`; Dobrushin threshold algebra (`tanh(ln3/2)=1/2`, `y=e^{4J}<5/3`); exact flat-vs-Haar Fourier moments `n=0..10`, `W_1=a²/8`; exact 1D Z2 enumeration refuting `Q=T_c=0` on `A'^⊥`; constant-flux `2/V∉½Z`, anisotropic `1.99889<2<2.00842`, cubic values; Catalan `C_2=2,C_4=14` and allocation lower bounds. `checks.log` final line: `SUMMARY PASS 86 FAIL 0`.

## Public patch list (integrator-owned)

1. Append `E38-01..E38-08` to `ERRATA.md` (concise entries; E38-01/E38-05 pre-public but needed before report/238 export).
2. Patch `research/H2_WITHOUT_UNIFORM_BL_LOWD_SEPARATORS.md` lines 29-33, 47-49; `RESULTS.md` line 192; `research/INDEX.md` line 136 (E38-02).
3. Patch `research/STRONG_COUPLING_HYBRID.md` lines 13, 33, 80, 144: `33216`→`33240`; cite `β_profile*∈(0.5402,0.5404)`; add `T_11`/0.600210 note (E38-03).
4. Patch `research/earlier report.md` lines 19, 119, 123 (E38-04).
5. Patch `research/earlier report.md` line 12 (E38-06).
6. Patch `research/BOREL_SADDLES.md` lines 13, 117-124, 181; `research/BOREL_CANCELLATION.md` lines 212, 278; `research/BOREL_T2_REDTEAM.md` line 83 (E38-08 flux qualifier and β power).
7. Do not export stale report `T_11`, report `33216`, report `C=1 PROVED` finite table, report all-`d` `PROVED`, report Prop. 2.3(a), report `Q=T_c=0`, or report `β^{-19}`. Carry-over: public `ERRATA.md` at snapshot still lacks report public entries `E37-01..E37-06`.

## Credits and labels

Corrections originate in report/110/111/112/113/114/146/165/166/170/214/218/235/238/249 and report source reports (`report/117/142/153/238/324/388/397`), all credited per entry in the internal register. External credits unchanged from report synthesis (context only; no unlicensed material copied).

**Final labels:** exact arithmetic, Gram, Bessel enclosures, counts, threshold algebra, Lemma D counterexample, flat-vs-Haar moments, constant-flux never-equal-2 and anisotropic flux value: `PROVED`/`COUNTEREXAMPLE` as stated per entry; product-Gaussian full-space `C=1` and all-`d` product-measure singleton-max: `OPEN`/`PROOF SKETCH WITH GAPS`; report β=0.55 repair: `PROVED-CONDITIONAL`, reconciliation `OPEN`; actual 4D SU(2) Wilson and Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
