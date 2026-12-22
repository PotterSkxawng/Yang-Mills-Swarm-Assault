# Referee verdict: coarse-action membership at the crossover

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Abstract/finite-spectrum counterexamples are not actual-SU(2) counterexamples. No breakthrough claim is made.

---

## 0. Verdict card

**Target (UCM for Opening 3).** Find an explicit class `K` of positive gauge-invariant actions on the fixed coarse torus `(2p)^3×p` and `p∈N` such that for all large `N` the exact `N`-fold straight-path pushforward `A_p^(N)` of the tuned 4D SU(2) Wilson measure at `β_N` lies in `K`, and every `A∈K` satisfies `X_(2p)^3(p;A)≤1/8192` (or the full FVC trace/gap/flux datum).

**VERDICT: `OPEN` - neither proved nor refuted/killed for actual 4D SU(2) Wilson.**
- The exact transfer/boundary-Hamiltonian reduction is valid and zero-defect (`PROVED`): `X_(2Np)^3(Np;β_N)=X_(2p)^3(p;A_p^(N))`, `T_{A_p^(N)}` has nonzero spectrum `{r_j(β_N)^N}`, and spatial blocking preserves the transfer spectrum. Hence `(UCM)` ⇒ `(B°)` at `T_N=Np` ⇒ `(B_tun)` ⇒ Smith `E` (`PROVED-CONDITIONAL`). What is missing is exactly `(UCM)` membership - equivalently terminal landing `(CB0)` - for the exact non-Wilson, nonlocal, `N`-dependent pushforward. No actual-SU(2) counterexample exists.
- **Killed families (`PROVED` formal-series / finite algebra; not actual-SU(2) counterexamples):** single-Wilson closure `C_W`; two-coupling single-plaquette exponential closure `C_W2`; every finite character-density-degree closure `C_N^dens`; every fixed-`N` positive character truncation uniformly along `β_N→∞`; and (abstractly only) gap/RP/gauge/local-only classes.
- **Surviving candidate:** the exact trajectory itself (tautological), or a genuinely non-Wilson class carrying the higher-character/multi-plaquette/global-thermal data with a scale-growing positivity certificate. No such class theorem exists for 4D SU(2) at `β_eff=O(1)`.
- **Independent referee replication agrees with the authoritative corrected one-step series and preserves the headline `C_W2` kill; it identifies two live series/fusion errors and one gap-scaling erratum that must be patched before public integration (§2).**

| Candidate class | Definition | Status | Basis |
|---|---|---|---|
| `C_W` | single Wilson action at some `β_eff(N)` | **KILLED** | `a_2^exact/a_2^Wilson=8/27` at `β^8`; mismatch `19β^8/884736` (`PROVED`, exact) |
| `C_W2` | single-plaquette `exp(λ_1χ_1+λ_2χ_2)` | **KILLED** | matched to `m_1,m_2` through `t^12` predicts `E[χ_3]=-5/13824 t^12` vs exact `+1/82944 t^12` (ratio `-30`, mismatch `-31/82944`) (`PROVED`, survives corrected series + fusion fix) |
| `C_N^dens` | nonnegative density of character degree `≤N` | **KILLED** (all finite `N`) | orthogonality forces `E[χ_{N+1}]=0`, exact leading disk moments nonzero (`PROVED`) |
| `C_N^exp` | fixed-`N` action/log-density truncation, positivity required | **KILLED as uniform-in-`β` class** | every fixed `N` loses positivity at finite `β_fail(N)`; at `β_eff=2.2` only `N≤3` are positivity-dead; `N≥4` remains `OPEN` at 2.2 (`PROVED` large-`β` limit + `NUMERICAL` thresholds) |
| `C_gap/RP` | gap + reflection positivity + gauge invariance only | **KILLED abstractly** | multiplicity `M=3,b=1,s=10`: `X=1.3619e-4>c`; FVC `M=1600`: `D=0.0146797>2/137`; 8 states `X=log8` (`COUNTEREXAMPLE`, abstract) |
| `C_exact` | `{A_p^(N)}` trajectory / explicit exact class | trivially contains trajectory; **effective membership `OPEN`** | terminal landing `(CB0)` open; 2D testbeds show non-Wilson exact classes can land |

---

## 1. Independent replication (all in `checks.py` / `checks.log`)

**Exact series and spin networks (independent code; not imported from earlier working reports).**
- Exact `Fraction` Bessel/character series: `c_0=1+β²/8+β⁴/192+…`, `c_1=β/4+β³/48+…`, `r_1=c_1/c_0=β/4−β³/96+β⁵/1536−…`, `r_2=β²/24−β⁴/384+…`.
- `a_1=2r_1^4` (planar `2×2`, integral `1/8`) `+32r_1^8` (16 bumped area-8 surfaces, each `1/128`) gives `β⁴/128−β⁶/768+β⁸/1536`; planar piece at `β⁸` is `1/6144`, bumped extra `1/2048`.
- `a_2=3r_2^4+…` gives `β⁸/110592`; matching `a_1=2r_1(β_eff)` gives `β_eff=β⁴/64−β⁶/384+β⁸/768+…`, Wilson prediction `a_2=β⁸/32768`; `actual/predicted=8/27`, mismatch `19/884736`. **EXACT MATCH.**
- Independent 4D fine-surface enumeration and two independent exact SU(2) evaluators: my direct ε-cycle evaluator (planar rectangles `I(1,1)=1, I(2,1)=1/2, I(2,2)=1/8, I(3,2)=1/32, I(3,3)=1/256`; flat `1/8`; 16 bumps `1/128`) plus a separate S³-monomial integral/tensor-contraction evaluator (`eval_general_loops`) for degree-4 links.
- **Cube-closed connected-to-boundary supports** (boundary-anchored cores plus toggling closed unit 3-cubes through support links): counts `{area4:1, area8:16, area10:96, area12:308}`; amplitudes `{4: 1/8}`, `{8: 1/128×16}`, `{10: 1/512×16, 1/128×80} = 21/32`, `{12: 1/2048×308} = 77/512`. Area-12 max-degree histogram `{2:300, 4:8}`. **EXACT MATCH with earlier working reports and public `BL_SERIES` counts; contradicts report area-10 count (36) and report area-12 amplitudes (8×5/6144 instead of 1/2048).**
- Authoritative one-step fundamental marginal:
  `E[χ_1]=1/8 t^4+1/8 t^8+21/32 t^10+77/512 t^12+89/64 t^14+O(t^16)`, `t=2I_2/I_1`,
  `=β⁴/128−β⁶/768+β⁸/1536+509β¹⁰/1105920−165277β¹²/849346560+1515833β¹⁴/11890851840+O(β¹⁶)`.
  The β-series was **exactly verified by substitution** from the amplitude sums `(1/8,1/8,21/32,77/512,89/64)`; area-14 amplitude `89/64` is quoted from earlier working reports/earlier working reports (not re-enumerated here). Area ≤12 is independently exact.
- `m_2(t)=3r_2(β(t))^4=1/432 t^8+1/1296 t^10+31/155520 t^12+O(t^14)` and `m_3(t)=4r_3(β(t))^4=1/82944 t^12+O(t^14)`; `β(t)=2t+t³/3+t⁵/12+t⁷/45+77t⁹/12960+283t¹¹/181440+…`. **MATCH.**
- Corrected `C_W2` closure (correct SU(2) fusion `χ_aχ_b=Σ_{c=|a−b|,step2}^{a+b}χ_c`): `λ_1=1/8 t^4+1/8 t^8+21/32 t^10+2093/13824 t^12`, `λ_2=−19/3456 t^8+1/1296 t^10−2399/155520 t^12`; predicted `E[χ_3]=−5/13824 t^12` vs exact `+1/82944 t^12` (`ratio −30`, mismatch `−31/82944`). Kill survives every correction.

**Exact transfer identities and 2D benchmarks (independent).**
- Explicit symmetric positive `5×5` transfer matrices (spectra `{1,.82,.55,.21,.07}`): `Tr((T^b)^M)=Σλ_j^{bM}` (`b=2,3,5`, `M=1,2,3,4,10`), `X_fine(bs)=X_coarse(s)`, `h_c=b h_f`; 2D Z₂ gauge spatial/isotropic identities verified. **PASS.**
- 2D SU(2) exact block-RG benchmark (`r_n→r_n⁴`): fine couplings one-step landing at `β_eff=0.3626,1,2.2` are `2.824215,4.644705,8.301778`; one-box `T0min=2,2,3` with `X=4.365e-9,1.108e-5,1.012e-6 < 1/8192`; non-Wilson `Δ_2(2.2)=0.02395`. Non-Wilson-ness does not obstruct 2D terminal landing. **MATCH.**
- Threshold/FVC arithmetic: `δ=1.220777633837711e-4`, `log(1/δ)=9.010852311502`, `D*=2/137`, `D*/30=1/2055` exact, `η*=4.867364226148e-4`; residual budgets `log10 w=−94.31/−124.02` (`m=57`) and `−1173.55/−1563.02` (`m=811`); additive budgets `2.142e-6`, `1.505e-7`. **MATCH.**

**Obstructions / truncation boundary (independent, numerical where stated).**
- Gap-only: `(M,b,s)=(3,1,10)`: `X=1.36190515e-4>c`, `M*=2.6889`; `M=1` passes; FVC `(1600,3,5)`: `D=0.01467972>2/137`, `M*=1591.1501`; 8 degenerate states `X=log8=2.07944`. **MATCH.**
- Strong-coupling vs crossover: `2.2/0.3626=6.067`, `2.2/(109/300)=6.055`, `2.2/β_*=51.837`; required fine/box scale ratios `p≈141` (`β=0.3626`) and `333` (`β_*`) one-loop heuristics; `r_1(0.3626)=0.090157`, `r_1(1)=0.240194`, `r_1(2.2)=0.464479`. **MATCH.**
- Linked-cluster β¹⁴ vs t-truncation (areas≤14): relative difference `0.0058` (`β=1`), `0.0418` (`1.2`), `0.1922` (`1.4`), `0.3576` (`1.5`), `3.14` (`2.0`), `5.85` (`2.2`); last-term/value `0.31` (`1.4`), `0.47` (`1.5`), `1.06` (`2.0`). Control is lost near `β_W~1.4-1.5`, below crossover `2.2`. **MATCH.**
- Character positivity: `β_fail(N)` grid values `N=1:1.044457` (exact threshold `4r_1=1`), `N=4:3.0381`, `N=8:4.6284`, `N=12:6.3257`, `N=20:9.8048`; `β=2.2,N=1` minimum `1−4r_1(2.2)=−0.857916`; `N_pos` grid/tol `1e-10`: `1,1,2,4,10,16,22,36,56` at `β=0.5,1,2,3,5,8,10,20,50` (grid/tolerance-dependent; strict-positivity analysis in report gives larger cutoffs ~`2.2β`; qualitative growth `N_pos→∞` unchanged); `N_99=1,2,3,4,7,16` at `β=0.3626,1,2.2,4.6447,10,50`. **MATCH** to earlier working reports/report at this precision.

---

## 2. Referee findings / errata

1. **report (`TRANSFER_RENORM`) gap-scaling erratum (`ERROR` in notation; trace/X identity and `OPEN` verdict survive).** report defines `γ=E_1=−a⁻¹log r_1` physically, then Lemma 2.2/Thm 2.3 also writes `γ_c=bγ_f` and (if `γ_fine` means physical `E_f`) `γ_fine=γ_coarse/N`. With fine `a_f=1/N` and coarse `a_c=1`: dimensionless `h_f=−log r`, `h_c=−log(r^N)=N h_f`; physical energies `E_f=N h_f=h_c=E_c` are **equal** (physical gap invariant). Witness `N=10,r_f=0.9`: `h_f=0.10536052`, `h_c=E_f=E_c=1.05360516`; the erroneous `N E_f=10.536` is not physical. Correct statement: coarse physical gap `b` ⇒ fine physical gap `≥b`, fine lattice-unit (dimensionless `h`) gap `≥b/N`. `X`, `ψ`, normalized transfer spectra and conditional `(B°)⇒(B_tun)⇒E` are unaffected.

2. **Authoritative one-step series vs `BL_SCALING`/`BL_SERIES`/`LANDING_RG` (`PROVED` exact; independent check through area 12).**
   - Correct: `E[χ_1]=1/8t^4+1/8t^8+21/32t^10+77/512t^12+89/64t^14+…`, β-series β¹² `−165277/849346560`, β¹⁴ `1515833/11890851840`.
   - report `BL_SCALING` / `BL_SERIES`: right at area 10/β¹⁰, but its single-pairing degree-4 evaluator mis-evaluates the 8 degree-4 area-12 supports as `5/6144` instead of `1/2048`, giving wrong `t^12=235/1536`, `t^14=1651/1152`, `β^12=−164737/849346560`, `β^14=1542923/11890851840`, and stale KP root `1.2062`. Area-12/β¹²-β¹⁴ and higher claims are superseded pending re-evaluation (consistent with earlier working reports/report).
   - report `LANDING_RG`: evaluator and pair-covariance retraction correct at area 12 (all 308 `1/2048`), but boundary-only DFS missed all 60 cube-attached degree-4 area-10 supports; its `t^10=3/16`, `β^10=11/4423680`, `β^12=−3277/849346560` and control tables are incomplete. Correct `t^10=21/32`, `β^10=509/1105920`.
   - report `COARSE_ACTION_BOUNDARIES.md` / `research/report.md`: quotes mixed stale `t^10=3/16` and `t^12=77/512`; its positivity table, single-Wilson kill, density-degree kill and abstract counterexamples survive, and its `C_W2` kill headline survives.
   - report item 5: its series re-evaluation and interval positivity certificates are right, but its printed `λ_1=1/8t^4+(15/128)t^8+(21/32)t^10+(943/6912)t^12`, `λ_2=…−(4483/311040)t^12` are stale fusion-bug values. Correct values are in §1; report's `λ` values additionally mix the incomplete `m_1`.

3. **SU(2) fusion parity + corrected `C_W2` coefficients.** `the working archive:chi_mul` sums `range(abs(a-b),a+b+1)` step 1 instead of step 2; report caught this and the resulting wrong `λ` coefficients, but its “`m_1` matches report” check misses the 60-support correction. Combining both fixes: `λ_1=1/8t^4+1/8t^8+21/32t^10+2093/13824t^12`, `λ_2=−19/3456t^8+1/1296t^10−2399/155520t^12`. Leading predicted `E[χ_3]=−5/13824 t^12`, ratio `−30`, mismatch `−31/82944 t^12` are unchanged, so the `C_W2` kill is **robust**.

4. **Pair-activity retraction.** report's adjacent/diagonal `t^8/288` claim is stale (retracted in report §3 and report `check_pair`: full joint supports `{8:1,12:32}` sum to `{1/64,1/32}`, equal to the product of corrected marginals; covariance zero through `t^12`). My initial `11/576−1/64=1/288` quote is withdrawn; first connected pair term starts at cost `≥14` (`OPEN`).

5. **Minor wording.** “Seven degenerate flux vacua give `X=log8`” means seven excited states plus the vacuum (eight states), or eight degenerate sectors; arithmetic `log8` is right.

---

## 3. Statement fidelity, quantifiers, and consumer chain

- `(UCM)` must specify `K` intrinsically (norm/polymer/fusion conditions on the action), not extensionally by the desired trace bound. report Thm 3.1 as written assumes both `A_p^(N)∈K_sc` and `X≤1/8192` (or FVC data); the `X` clause is the target itself by the exact identity. The non-circular split is `(M)` intrinsic membership + `(U)` a class spectral/thermal theorem (report).
- Fixed-`p` formulation loses no generality: `(B_tun)⇔∃p≥3∀N≥N0: X_(2Np)^3(Np;β_N)≤1/8192` (`QUOTE`/`PROVED` report using v4 Thm 13(a)).
- No actual-Wilson step is closed. The 2D exact RG and 2D Z₂ testbeds show non-Wilson exact classes can land (`PROVED` toy / `NUMERICAL` 2D), so positivity/RP/non-Wilson-ness alone is not a no-go; conversely no SU(2) counterexample to `(UCM)` exists. The missing ingredient is a controlled non-Wilson class theorem or direct continuum one-box bound (or CB1 bulk-subtracted residual `<1/4097`).
- A surviving class must accommodate: non-Wilson `χ_2,χ_3` and higher characters; multi-plaquette/nonlocal terms (first connected pair `≥cost14`, `OPEN`); positivity/tail certificates whose cutoff grows with `β` (fixed degree non-uniform; positivity kills `N≤3` in `[2.2,2.44]`, not `N≥4` at 2.2); global thermal/multiplicity/flux/twist data; exact pushforward matching without free boundary gluing.

---

## 4. What would change the verdict

1. Cost-14/16 multi-plaquette and mixed-spin coarse terms, and a concrete finite-dimensional/non-Wilson normed class containing them uniformly in `N`.
2. Test of positivity/truncation closure at fixed `β_eff≈2.2` for `N≥4` (not killed by positivity alone).
3. A direct continuum/fixed-box one-box trace/gap theorem for tuned Wilson (mass-gap route), or a CB1 residual telescope with summed free-energy error `<1/4097`.
4. A genuine actual-SU(2) counterexample to `(UCM)` would kill the family; none is currently known.

---

## 5. Reproducibility

From the working archive:
```sh
python3 checks.py > checks.log    # exits 0, prints ALL CHECKS PASSED (~31 s)
```
`checks.py` sections: 1 thresholds; 2 exact Bessel/coarse marginal + authoritative β-series; 3 independent surface enumeration/integrals to area 12; 3b corrected `t`-series and `C_W2` closure; 4 transfer identities + report errata; 5 2D SU(2) benchmark; 6 gap-only/FVC counterexamples; 7 strong-coupling ratios; 8 linked-cluster truncation control; 9 positivity/UV table; 10 monotonicity/purity/residual budgets. No shared files modified.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
