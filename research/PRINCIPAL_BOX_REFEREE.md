# report (C03 X2) - Independent replication, referee verdict card, and new principal-box red-team results

**Slot:** report (Campaign C03, Adversarial/Red-Team 2) · **Wave:** report · **Date:** 2026-12-23

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; inherited/external claims are `QUOTE`/`CLAIMED`. Every new result below is either exact reduced-model 2D SU(2) Wilson algebra, abstract positive-transfer/lattice-gauge counterexample, or finite/exact replication - **none is an actual 4D SU(2) Wilson theorem.**

---

## 0. Verdict card

| Item | Verdict | Evidence |
|---|---|---|
| Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, mass gap | **`OPEN`** (no proof, no counterexample; Clay open) | No verified input; all earlier working reports sources agree |
| report Theorem 1: `(CTL) ⇔ (U)+(V) ⇔ (U)+(I)`; atomic limit/`(P)` criterion | **`PROVED`**, independently re-derived and checked | Montel + Blaschke proof valid; `checks.py` S6/S5 |
| report R1-R5 errata/counterexamples and report Theorems 1-5 | **`PROVED`/`COUNTEREXAMPLE`**, replicated independently; **no mathematical error found** | `checks.py` S4-S6; `audit_sources.py` |
| report R3 vs report boxed display | **`ADJUDICATION`** - valid statement-fidelity erratum; the display sits in a subsection headed by `(CTL)_s`, so classify as missing conditional/display repair, not a refutation of the conditional theorem | report §2.2 lines 114-118 |
| report R4 `(FV-LIM)` ambiguity | **CONFIRMED**; adopt explicit split `(FV-LIM)_tr= (CTL)` vs `(FV-LIM)_inf=(CTL)∧(P)` | report Thm 2.1 vs report Result 1(a); `checks.py` |
| report dense-time criterion; report PTE/Thue-Morse/rank-`K`; report all-`L` equivariance and `(U)+(V)`; report prime family | **`PROVED`/`COUNTEREXAMPLE`**, survive replication | `checks.py` S4-S5 |
| report 2D SU(2) asymptotic through `N^-4` | **`PROVED`/`NUMERICAL`**, independently replicated at 40-digit precision | `checks.py` S2 |
| **New:** exact `N^-6` term in 2D SU(2) principal-box asymptotic (and `N^-8` rational polynomial) | **`PROVED`** (2D reduced model; symbolic Fraction + 40-digit numeric) | §1, `checks.py` S2-S3 |
| **New:** actual 2D SU(2) Wilson prime-spike family with all geometric rays converging to the same continuum limit while full `(CTL)_s` fails | **`COUNTEREXAMPLE`** (2D SU(2) Wilson reduced model; not 4D) | §2 |
| **New:** strictly positive reflection-positive 2×2 transfer realization with `(U)`, common all-ray limit, and full-sequence failure | **`COUNTEREXAMPLE`** (abstract positive-transfer class) | §2, `checks.py` S4-S5 |
| External claims (an external public claim Oct/Nov, Cohen, arhancanli, Shoal, 2D/3D comparators) | **`CLAIMED`/`QUOTE`**, no input to `(CTL)_s`/`(P)`/`(FV-LIM)`; licences unchanged (an external public claim Apache-2.0; unlicensed items cite-only, nothing copied) | earlier working reports audit; `audit_sources.log` |

---

## 1. Theorem A - exact next-order 2D SU(2) Wilson principal-box asymptotic (`PROVED` in the 2D reduced model)

In 2D SU(2) Wilson gauge with spatial cycle `L=2Ns`, transfer eigenvalues `r_j=(I_{2j+1}(β_N)/I_1(β_N))^{2Ns}`, and principal tuning `N²[−log(I_2(β_N)/I_1(β_N))]=σ>0`, report proved
`E_j^{(N,s)}=(8σs/3)x_j−(8sσ³/81N⁴)x_j(4x_j−3)+O_j(N^-6)`, `x_j:=j(j+1)`.
Independent symbolic Fraction expansion of the Bessel log-series through `β^-5` and of the tuning equation through `N^-6` gives the new exact next term:
\[
\boxed{\ E_j^{(N,s)}=\frac{8\sigma s}{3}x_j-\frac{8s\sigma^3}{81N^4}x_j(4x_j-3)-\frac{8s\sigma^4}{81N^6}x_j(4x_j-3)+O_j(N^{-8})\ }
\tag{1.1}
\]
(the `N^-2` coefficient vanishes identically for every `j`; the `N^-6` coefficient is the *same* polynomial `x_j(4x_j-3)` with `σ³→σ⁴`). Consequently every sector trace and `X_N(s)` have
\[
L_{e,N}^{(s)}(t)=L_{e,\infty}^{(s)}(t)+\frac{8ts\sigma^3}{81N^4}\sum_j x_j(4x_j-3)e^{-t(8\sigma s/3)x_j}
+\frac{8ts\sigma^4}{81N^6}\sum_j x_j(4x_j-3)e^{-t(8\sigma s/3)x_j}+O_e(N^{-8}),
\tag{1.2}
\]
and
\[
X_N(s)=X_\infty(s)+\frac{A_4(s,\sigma)}{N^4}+\frac{A_6(s,\sigma)}{N^6}+O(N^{-8}),\quad
A_4=\frac{8s^2\sigma^3}{81(1+\theta_\infty)}\sum_{m\ge1}x_m(4x_m-3)e^{-(2\sigma s^2/3)m(m+2)},
\]
with `A_6` the same expression with `σ³→σ⁴`. At `σ=s=1`, `A_4=A_6=C_X=0.0043601889818818…`; this explains the observed `N⁴(X_N−X_\infty)=C_X(1+N^{-2}+O(N^{-4}))` (`checks.py` S2). High-precision values: `N=16`, `E_1=5.333318204026`, `X−X_\infty=6.679176e−8`; `N=32`, `E_1=5.333332390513`, `X−X_\infty=4.162264e−9`; `N^8·residual` stable at `-0.13, 3.57, 24.98` for `j=1,3/2,2` (matching the exact `N^-8` Fraction polynomial through degree 3 in `x`). Scope: 2D SU(2) Wilson benchmark only; no 4D inference.

---

## 2. Theorem B - new counterexample: all-ray convergence to a common continuum limit + uniform tightness does NOT imply full `(CTL)_s` (`COUNTEREXAMPLE`)

**Abstract strong form.** Let `E_N=2` if `N` is prime, `E_N=1` if `N` is composite (`L_N(t)=e^{-tE_N}`). For every ray `N_K=L^K N_0` (`L≥2,N_0≥1`), `N_K` is composite for all `K≥2`; hence every geometric ray converges to the **same** limit `e^{-t}` for every `t>0`, and `(U)` holds (`sup_N L_N(t)≤1`). Yet the full sequence fails `(CTL)`: `L_p(t)=e^{-2t}` on primes vs `e^{-t}` on composites. This strengthens report/037's cofinal-counterexamples to common ray limit + uniform tightness `(U)`.

**Strictly positive matrix realization (RP/positivity-improving).** Both matrices
`A0=½[[1,1],[1,1]]` (spectrum `{1,0}`) and `A1=¼[[3,1],[1,3]]` (spectrum `{1,1/2}`) are symmetric with all entries strictly positive and share top eigenvector `(1,1)/√2`; their unique positive spectral roots `A_m^{1/N}` are strictly positive (for `A1`, `A1^α=½[[1+2^{-α},1−2^{-α}],[1−2^{-α},1+2^{-α}]]>0`). Setting `R_N=A0` on primes and `A1` on composites gives a positivity-improving normalized transfer family with exact root relation, `(U)`, common all-ray limit `(1/2)^t`, and full-sequence failure (`0` vs `(1/2)^t`).

**Actual 2D SU(2) Wilson realization.** Tune `β_N` by `N²[−log(I_2/I_1)] = σ_N`, with `σ_N=2` if `N` prime and `σ_N=1` if `N` composite. Then `E_{1/2}^{(N,s)}=2σ_N s` exactly. Along every ray `N_K=L^K N_0`, `σ_{N_K}=1` for all `K≥2`, so every geometric ray converges to the **same** `σ=1` continuum limit for every `t>0` and every sector (report convergence proof with `σ=1`); yet along primes `σ_N=2` gives the distinct `σ=2` limit: `L_{1,\infty}^{(\sigma=1)}=0.135380683240` vs `L_{1,\infty}^{(\sigma=2)}=0.018315640950` (gap `0.11706504229`), and `X_\infty(1)=0.131211355967` vs `X_\infty(2)=0.018172819539` (gap `0.113038536429`). Thus all-`L` geometric-ray `(RG-LIM)` convergence with a common limit fails to imply full principal-floor `(CTL)_s` even inside actual 2D SU(2) Wilson tuning; full-sequence control requires an explicit no-sparse-exception/uniformity hypothesis. This is consistent with earlier working reports; it is not a counterexample to a fixed-`σ` 2D trajectory (which is `PROVED`) nor to 4D Wilson (where the status remains `OPEN`).

---

## 3. Independent replication and referee audit of campaign results

`checks.py` (**135 PASS / 0 FAIL**) independently reproduces from scratch:
- constants `c=1/8192`, `δ=1.2207776338377108e−4`, `log(1/δ)=9.010852311502`, `s*=2.1225989508`, `X_\infty(1)=0.131211355967372`, `C_X=0.004360188981882`;
- 40-digit Bessel tuning/energies/traces for `N=4,8,16,32` (`σ=1`) and `σ=2` branch, plus exact symbolic Fraction derivation of `L_k(A)`, tuning `y`-series `(2/3, 0, −2/9, 1/9, 1/81)`, vanishing `N^-2`, `N^-4/N^-6` coefficients and `N^-8` polynomial;
- exact PTE(4,3) pair `{1,5,8,12}/13` vs `{2,3,10,11}/13` (traces `2,18/13,14/13`, difference `720/28561` at `t=4`), Thue-Morse `m=2..5`, report's five minimal `M+1` collision pairs (`M=1..5`) with exact differences `4/25,−9/128,720/28561,−63/8000,175/55296`, and Newton elementary-symmetric reconstruction (`e_4=480/28561` vs `660/28561`);
- 2D `Z_2` all-`L` twisted power-trace identity for `L=2..6`, floor-compatibility criterion/density counts, non-straight `Z_5` holonomy shift (`W'=3W mod 5` over all 625 configs);
- report R1-R4 arithmetic and endpoint/floor counterexamples, report endpoint cloud weights `(1/2,1/4)`, `(B_tun)` margin `L_N(1)<3.62e−5<c` and `L_100(1/4)>4.6e9`, and the harmonic-sum divergence in the `(U)+(I)` proof.

`audit_sources.py` (**57 PASS / 0 FAIL**) verifies the presence, labels (`PROVED`/`COUNTEREXAMPLE`/`OPEN`), and target statements of all audited reports, including the exact report Cor. C2 `t≥s` sentence, report Thm 2.1 vague `iff`, report boxed `(P)` display, and report Result 1(a) `(FV-LIM)⇔(CTL)`.

**Errata/verdicts issued.**
1. report R1 (vague + finite Laplace without `(U)`), R2 (boundary `t=s`), R3 (unconditional `(P)⇔(CTL)∧…` display), R5 (floor compatibility) are confirmed. R3 is a statement-fidelity/conditional-display erratum: report §2.2 sits under Theorem 2's `(CTL)_s` heading, so the conditional equivalence is correct; the box should read `(CTL)_s∧(P) ⇔ (CTL)_s∧(k_e=∞)`.
2. report R4 confirms the real `(FV-LIM)` ambiguity: with report Def. 2.1 requiring finite `E_j→∞`, the finite-atom family `E_{N,1}=1, E_{N,j}=\log N+(j-2)` is `(CTL)` but not `(FV-LIM)`; under extended-real padding `E_j=∞` it is `(FV-LIM)` while `(P)` fails. Adopt `(FV-LIM)_tr` vs `(FV-LIM)_inf`; report's proof line claiming Thm 2.1 yields finite `E_j→∞` needs the extended-real qualification.
3. report Theorems 1-5 replicated; no mathematical error found. Its minimal pairs sharpen report's Thue-Morse sizes at `M=4,5`; its endpoint `(ln2,∞)` theorem is consistent with report Cor. 3.2's strict `t*>a` hypothesis; its floor criterion agrees with report Prop. (single-step density vs exact geometric compatibility).
4. report dense-time theorem, report rank-`K`/all-`L` results, report prime counterexample, report `(U)+(V)` and even-`L` equivariance all survive.
5. External survey audit unchanged: an external public claim Oct pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) is existence-only with no unique limit/gap; Cohen/arhancanli/Shoal/2D-3D comparators are `CLAIMED`, no inputs to `(CTL)_s`, `(P)`, `(FV-LIM)`; unlicensed items cited only, nothing copied.

---

## 4. Ledger and OPEN items

| Item | Label | Where |
|---|---|---|
| 2D SU(2) asymptotic `N^-4` (replicated) and **new exact `N^-6` + `N^-8` coefficient**; `X_N` two-term expansion | `PROVED` (2D reduced model) + `NUMERICAL` | §1; `checks.py` S2-S3 |
| **New** abstract + strictly-positive-matrix + actual 2D SU(2) Wilson prime-spike counterexample: `(U)` + common all-ray limit ⇏ full `(CTL)_s` | `COUNTEREXAMPLE` (2D/abstract, not 4D) | §2; `checks.py` S4-S5 |
| Independent replication of report Theorem 1/R1-R5, report Thm 1-5, report baseline results and constants | `PROVED`/`COUNTEREXAMPLE` audit, 135+57 checks pass | §3; logs |
| `(FV-LIM)_tr` vs `(FV-LIM)_inf` split; report conditional-display repair; extended-real qualification for report | `ADJUDICATION` | §3 |
| Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, mass gap | **`OPEN`** | throughout |

**OPEN:** (i) Prove or refute actual 4D SU(2) Wilson principal-tuned `(CTL)_s` - by report Thm 1 equivalent to `(U)+(I)` (uniform exponential tightness at arbitrarily small fractional time + integer-time twisted trace convergence); (ii) prove `(P)`/infinite-atom limit; (iii) prove uniform coarse-action convergence plus the missing UV bound `(U)` (or `(ALIM-mod-C)` + uniform Schatten bounds); (iv) evaluate `X_cont(s)`/`D_cont` for actual Wilson; (v) control principal-floor incompatible tori for generic `s`. No external theorem closes these; no top-tier/a candidate result or Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
