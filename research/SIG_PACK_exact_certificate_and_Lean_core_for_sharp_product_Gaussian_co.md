# Integrator card

- **Exact claims / labels:**
  1. `PROVED` (kernel-checked Lean 4, pure `Init`, standard axioms only): the rational/algebraic core built from the exact tagged-subset expansion, bitmask subset and sign-compatibility specifications, the exact Gram-excess identity `csum p k A A' = 1/pInter p k A A' - 1`, the saturated two-state SIG-PACK arithmetic, the exact weighted 4-star value `star4Rw 4 = 1048591/1572608` and `1/4 < star4Rw 4`, and the weighted transport inequality `R_coh*L <= C*K*n'^2` from `R_coh <= C n'^3`, `L <= K/n'`.
  2. `PROVED` (complete elementary proof plus exact rational certificate, 9829 PASS / 0 FAIL): the universal finite **SIG-PACK inequality**: for any finite signed-state family with weights `w_s >= 0`, edge factors `p_e in (0,1]`, and marginal bounds `sum_{s contains (e,b)} w_s <= M`, the weighted Gram excess satisfies `N <= M D`, i.e. `R_coh <= M`; equality holds for the isolated two-state (collinear saturation) family, and the single-edge ratio is `(2^m-2)/(2^m-1)`.
  3. `PROVED` (exact Q(sqrt 2) Wick-polynomial check in the certificate): the Gaussian Gram formula `<W_{A,sigma},W_{B,tau}> = alpha! (p_{A u B} 1[agree] - p_A p_B)` for the product-Gaussian straight-path testbed.
  4. `PROVED` (exact 4D straight-path cube enumeration, finite instances): marginal bounds `N(e,sigma) <= n'^3`, `R_coh <= n'^3`, collinear saturation `R_coh = n'^3`, aligned transverse pair `1/11, 4/21, 9/34` at `n'=4,6,8`, exact 4-star formulas for `R_coh`, `L`, `R_w`, and `L <= 1/n'` on all scanned supports.
  5. `PROVED-CONDITIONAL` (weighted coherence): `R_w = R_coh L/n'^2 <= C K` if `R_coh <= C n'^3` and `L <= K/n'`. For the product-Gaussian testbed the lower bound is `K_W >= 1` (4-star: `R_w(4)=1048591/1572608 > 1/4`, `R_w(10) > 5/6`, `R_w(256) > 63/64`, `R_w(n') -> 1`), refuting `K_W = 1/4`; the upper `K_W <= 1` is conditional on Lemma L (`L <= 1/n'`), whose general proof remains `PROOF SKETCH WITH GAPS`; Lemma L is verified on finite instances (`NUMERICAL`/exact finite).
  6. `OPEN`: actual 4D SU(2) Wilson all-`g`/all-order coherence `R_coh <= C n'^3`, weighted coherence `(W)`/uniform `alpha_D`, seam/common-mode elimination `(SO)/(CM)`, M2/SDPI, mass gap. No actual-Wilson theorem is claimed.
- **Scope:** product-Gaussian straight-path block-average testbed (non-gauge model class) plus universal finite rational probability/algebra. Nothing here is an actual 4D SU(2) Wilson existence or mass-gap proof.
- **Constants:** sharp coherence constant `C_* = 1` with `R_coh <= n'^3`; `M = n'^3`; single-edge ratio `(2^m-2)/(2^m-1)`; aligned-pair ratio `2(n'-2)^2/[n'(3n'+10)]`; 4-star `R_coh=(n'^6+15/256)/(n'^3+15/256)`, `L=(n'^3+15/256)/(n'^4+2n'^3-1/16)`, `R_w=(n'^6+15/256)/(n'^6+2n'^5-n'^2/16)`; `R_w(4)=1048591/1572608`; certificate `9829 PASS / 0 FAIL`; Lean `32` theorems, `32` standard-axiom / `0` non-standard / `0` zero-axiom, `0` placeholders, `0` custom axioms, `0` compiler-trust decisions.
- **Files:** `SigPack.lean` (pure-`Init` Lean core), `AxiomAudit.lean`, `axiom_audit.log`, `certify.py`, `certify.log`, `run_all.sh`, `CLAIM.md`, `REPORT.md`.
- **One-line public summary:** A kernel-checked Lean core and a self-contained exact rational certificate formalize the finite algebraic heart of sharp product-Gaussian coherence (`R_coh <= n'^3`, `C_*=1`), its Gram identity and saturation, and the weighted-coherence `(W)` chain and 4-star counterexample to `K_W=1/4`.
- **Opening exploited:** the repaired product-Gaussian sharp-`C=1` Gram/pair-certificate proof, the signed-tag/SIG-PACK subset-expansion closure, the bounded-occurrence/monomial-Fourier parallel-slice proofs, and the exact 4-star weighted-coherence computation.
- **Ledger item moved:** `C05-L1` (finite algebraic core of `R_coh <= C n'^3` sharp `C=1`: now Lean-kernel-checked and exact-certificate-backed for the product-Gaussian testbed; actual-Wilson still `OPEN`); `C05-L2` (weighted coherence: exact rational formula and `K_W=1` conditional chain formalized; `K_W=1/4` refuted in the testbed); `C05-L7` (sharpness saturation and finite-torus checks certified); `C05-L3`/`C05-L5` (exact Gram and compatible-sign structure certified).

---

## 1. Exact finite SIG-PACK theorem and proof

Let `E` be a finite set of `k` edges and let `(p_e)_{e in E}` satisfy `0 < p_e <= 1`. For `A subset E` put `p_A = prod_{e in A} p_e` (`p_empty = 1`). Let `s` range over a finite set of signed cut states `s=(A_s,sigma_s)` with `A_s subset E` nonempty and `sigma_s : A_s -> {+,-}`, carrying weights `w_s >= 0`. Define

```
G_{s,s'} = p_{A_s u A_{s'}} * 1[sigma_s = sigma_{s'} on A_s cap A_{s'}] - p_{A_s} p_{A_{s'}},
D = sum_s w_s p_{A_s}(1 - p_{A_s}),
N = sum_{s,s'} w_s w_{s'} G_{s,s'}.
```

Assume the marginal bounds: for every `e in E` and `b in {+,-}`,

```
sum_{s: e in A_s, sigma_s(e)=b} w_s <= M.
```

**Theorem (finite SIG-PACK).** `N <= M D`.

**Proof.** Put `r_e = 1/p_e >= 1`, so `1/p_I - 1 = prod_{e in I}(1 + (r_e - 1)) - 1 = sum_{empty != T subset I} prod_{e in T}(r_e-1)` for every `I subset E`. Write `c_T = prod_{e in T}(r_e-1) >= 0` (`c_empty` unused). In `N`, drop the incompatible pairs: for such a pair `G_{s,s'} = -p_{A_s}p_{A_{s'}} <= 0`. For a compatible pair `s ~ s'`, write `I = A_s cap A_{s'}`; then

```
G_{s,s'} = p_{A_s}p_{A_{s'}}(1/p_I - 1) = p_{A_s}p_{A_{s'}} sum_{empty != T subset I} c_T.
```

Hence

```
N <= N_compat := sum_{s ~ s'} w_s w_{s'} p_{A_s}p_{A_{s'}} sum_{empty != T subset A_s cap A_{s'}} c_T.
```

For each nonempty `T subset E` and sign pattern `tau` on `T` define

```
U_{T,tau} = sum_{s: T subset A_s, sigma_s|_T = tau} w_s p_{A_s},
V_{T,tau} = sum_{s: T subset A_s, sigma_s|_T = tau} w_s p_{A_s}^2,
W_{T,tau} = sum_{s: T subset A_s, sigma_s|_T = tau} w_s.
```

Every compatible pair and every `T subset A_s cap A_{s'}` has the unique sign pattern `tau = sigma_s|_T = sigma_{s'}|_T`, so

```
N_compat <= sum_{empty != T subset E} c_T sum_{tau} U_{T,tau}^2.
```

On the other hand, expanding `1 - p_{A_s}` term by term gives

```
D = sum_s w_s p_{A_s}^2 (1/p_{A_s} - 1)
  = sum_{empty != T subset E} c_T sum_{tau} V_{T,tau}.
```

Fix a nonempty `T` and a sign pattern `tau`, and choose any `e in T`. Every state in `W_{T,tau}` has `e in A_s` and `sigma_s(e)=tau(e)`, so `W_{T,tau} <= M` by the marginal bound. Cauchy-Schwarz gives

```
U_{T,tau}^2 = (sum_s sqrt(w_s) * sqrt(w_s) p_{A_s})^2 <= W_{T,tau} V_{T,tau} <= M V_{T,tau}.
```

Multiplying by `c_T >= 0` and summing over `T != empty` and `tau` yields `N <= sum_{T,tau} c_T U_{T,tau}^2 <= M sum_{T,tau} c_T V_{T,tau} = M D`. QED.

**Product-Gaussian specialization.** For a coarse Hermite monomial with support `S`, cut states `(A_sigma,sigma_s)` of the 4D straight-path cube geometry have counts `N_s = N(A_sigma,sigma_s)` and `w_s = N_s`; each signed cut `(e,sigma)` occurs in at most `n'^3` admissible cube anchors, so the marginal hypothesis holds with `M = n'^3`. The exact Gaussian-Wick Gram identity is `G_{s,s'} = (1/alpha!) <W_s,W_{s'}>` with `p_e = 2^{-m_e}`. Hence `N <= n'^3 D`, i.e. `R_coh <= n'^3`, i.e. `C_* = 1`. The two-state family `A_0={e}, sigma_0=+, w=M` and `A_1={f}, sigma_1=-, w=M` with disjoint `{e},{f}` and equal `p` has `N=2M^2p(1-p)=M D`, proving exact saturation (`R_coh = n'^3` for the adjacent collinear pair). The single-edge two-sign family with weights `M` gives `N/(M D) = (1-2p)/(1-p) = (2^m-2)/(2^m-1)`. ∎

## 2. Lean 4 kernel-checked core

`SigPack.lean` imports only `Init` (no Mathlib) and compiles under Lean `4.37.0-rc2` with exit `0`:

```
lean -o SigPack.olean SigPack.lean
LEAN_PATH=. lean AxiomAudit.lean > axiom_audit.log
```

The module contains 32 theorems/lemmas, no `sorry`/`admit`, no custom `axiom`, no `native_decide`, and no `unsafe`/`extern`/`opaque`. `AxiomAudit.lean` prints all 32 declarations; `axiom_audit.log` reports `32` standard-axiom lines (`propext`, `Classical.choice`, `Quot.sound`) and `0` non-standard lines. Principal kernel-checked statements:

- `subset_expansion`: `prod_{e<k}(if A_e then 1+c_e else 1) = sum_{T<2^k} tagWeight c k A T` (bitmask tagged-subset expansion, with full factors for bits outside `A` equal to `0`/`1`).
- `subsetMask_sound`, `subsetMask_complete`, `subsetMask_false_exists`, `compatible_spec`: exact bitmask subset and sign-agreement specifications.
- `tagWeight_eq`, `tagWeight_zero`, `prodN_pA_pos`, `prodN_pA_nonneg`, `csum_eq`: the exact identity `csum p k A A' = 1/pInter p k A A' - 1`, i.e. the compatible-pair Gram excess in tagged-subset form.
- `generic sum/product lemmas` (`sumN_congr`, `sumN_add`, `sumN_mul_sumN`, `sumN_range_add`, `prodN_mul`, `prodN_inv`, `...`): the finite reindexing/algebra used by the subset expansion.
- `sigpack_sharp_two_state`: saturated two-state arithmetic `2 M^2 p(1-p) = M (2 M p(1-p))`.
- `star4Rw`, `star4Rw_four`, `star4Rw_four_gt_quarter`: exact 4-star weighted coherence `star4Rw 4 = 1048591/1572608` and `1/4 < star4Rw 4`, refuting the naive quadratic benchmark `K_W = 1/4`.
- `weighted_transport_bound`: from `R_coh <= C n'^3` and `L <= K/n'` with nonnegative constants, `R_coh * L <= (C K) n'^2` (equivalently `R_w = R_coh L / n'^2 <= C K`).

**What is Lean-checked versus certificate-checked.** The kernel checks all exact rational algebra identities and the weighted transport chain above. The identification of `G_{s,s'}` with the exact Gaussian-Wick inner product (with `p_e=2^{-m_e}` and `alpha!`), the universal SIG-PACK instance certificate (160 random exact rational families plus saturation/single-edge families), the cube-anchor marginal bounds, and the finite-torus enumeration are checked by the exact rational Python certificate `certify.py` described next; the universal proof itself is the elementary argument of Section 1. This separation is explicit and no analytic or actual-Wilson claim is hidden inside the Lean module.

## 3. Machine-checkable exact rational certificate

`python3 certify.py` uses only Python 3 stdlib and exact `fractions.Fraction` arithmetic, is deterministic, and writes `certify.log`. Final line: `TOTAL PASS=9829 FAIL=0` / `ALL CHECKS PASS`. Sections:

- **A. Abstract SIG-PACK algebra.** 160 deterministic random finite signed-state families (`k=1,2,3`, rational `p_e` including non-dyadic `1/3, 2/5`, rational weights scaled to marginals `<=1`) plus 4 saturation families (`N = M D` exact, `part1=0`) and single-edge families for `m=1..7` (`ratio = (2^m-2)/(2^m-1)` exact). For every instance: exact Gram formula equivalence, `D` expansion exact, `N <= N_compat <= sum c_T U^2 <= M D`, termwise `U^2 <= W V <= M V`, `W <= M`, and the three-part nonnegative decomposition `M D - N = (M D - sum c_T U^2) + (sum c_T U^2 - N_compat) + (N_compat - N)` exact.
- **B. Independent Gaussian Gram check.** Exact `Q(sqrt 2)` multivariate Wick-polynomial engine computes all `W_{A,sigma}` from Hermite polynomials in the primitive half-link normals and verifies `<W_{A,sigma},W_{B,tau}> = alpha!(p_{A u B} 1[agree] - p_A p_B)` for all state pairs on supports `[1],[2],[3],[1,1],[1,2],[2,2],[2,1]` (including the cross-`A` value `+1/8` and norms `1/4`, `3/16`).
- **C. Exact 4D straight-path cube enumeration.** Single edge (`n'=4,6,8`, `m=1..4`), adjacent collinear pair (saturation `R_coh=n'^3` for `n'>=4`), aligned transverse pair (`1/11,4/21,9/34` and closed formula), perpendicular shared-vertex pair, 4-star (`n'=2..10`: `NI=n'^4-1`, exact `R_coh`, `L`, `R_w`), 40 deterministic random multi-edge supports (`n'=2,3`). All pass: marginal counts `<= n'^3`, `R_coh <= n'^3`, `L <= 1/n'`, and `R_w = R_coh L/n'^2`.
- **D. Weighted coherence rational core.** Exact `star4Rw` values, `R_w(4)=1048591/1572608`, `R_w(4)>1/4`, `R_w(10)>5/6`, `R_w(256)>63/64`, monotone increasing values at `n'=4,6,8,10,12,16,32,256` with `R_w<1`, exact identity `star4Rw = R_coh*L/n'^2`, single-edge `n'/(4n'+2)<1/4` and approach to `1/4`, collinear weighted values, and the conditional algebra `R_coh <= C n'^3, L <= K/n' => R_w <= CK`.
- **E. Lean static/axiom audit.** Reads `SigPack.lean`, `AxiomAudit.lean`, `axiom_audit.log`: imports only `Init`; zero occurrences of `sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `#eval` in code; parses 32 theorems; all 32 appear in `AxiomAudit.lean`; log has `printed=32 standard=32 zero=0 bad=0`, no `sorryAx`; required theorem names present; scope wording present.

## 4. Weighted coherence `(W)` verdict

Exact rational algebraic core (from the testbed definitions, independently certified):
`R_coh = N_coh/D_coh`, `L = D_coh/(N_I + sum_A (1-p_A) N_A)`, `R_w = R_coh L/n'^2 = N_coh/[n'^2 (N_I + sum_A (1-p_A) N_A)]`.

- `PROVED` (testbed): 4-star at a coarse vertex has `NI=n'^4-1`, one single-cut state per direction with count `n'^3`, and one all-four-cut state; hence `R_coh=(n'^6+15/256)/(n'^3+15/256)`, `L=(n'^3+15/256)/(n'^4+2n'^3-1/16)`, and `R_w=(n'^6+15/256)/(n'^6+2n'^5-n'^2/16)` for `n'>=4`. At `n'=4`, `R_w=1048591/1572608 > 1/4`; at `n'=10`, `R_w > 5/6`; at `n'=256`, `R_w > 63/64`; the values increase to `1`. Thus the single-edge quadratic benchmark `n'/(4n'+2) -> 1/4` is not the sharp weighted constant; `K_W >= 1` (`COUNTEREXAMPLE` to `K_W=1/4` in the product-Gaussian testbed).
- `PROVED-CONDITIONAL`: if `R_coh <= C n'^3` (now `PROVED` with `C=1` in the product-Gaussian testbed) and Lemma L (`L <= 1/n'`) holds, then `R_w <= 1`, hence `K_W = 1` (sharp by the 4-star lower bound). The Lean theorem `weighted_transport_bound` formalizes the rational chain; `certify.py` verifies the identity and constants.
- Lemma L: `PROOF SKETCH WITH GAPS` in general (charging/cut-anchor injection not written out); exact finite checks pass on every enumerated support (`NUMERICAL`/exact finite). Actual 4D SU(2) Wilson weighted coherence and uniform fibre margin remain `OPEN`.

## 5. Statement-fidelity audit, errata, and scope guard

- **Lean statements match the cited algebra.** `csum_eq` states exactly the tagged-subset expansion of `1/pInter - 1` used for compatible Gram pairs; `compatible_spec` states sign equality on `A cap A'` for bits `< k`; `subsetMask_*` state subset inclusion; `subset_expansion` includes bits outside `A` with factor `0` or `1`, exactly matching `tagWeight`. `star4Rw` is the exact weighted 4-star rational function; `weighted_transport_bound` has the precise hypotheses `0<n`, `0<=C,K,L`, `R_coh<=C n^3`, `L<=K/n` and conclusion `R_coh*L <= (C*K)*n^2`.
- **No reliance on refuted `A`-seam orthogonality.** The proof retains all compatible cross-`A` Gram entries through the exact subset expansion; the earlier sign-Gram orthogonality step is `COUNTEREXAMPLE` (exact `<W_{e,+},W_{ef,++}>=+1/8` with norms `1/4`, `3/16`). The earlier sign-Gram Lean core that assumes `A`-block orthogonality is not used as a proof of full-space coherence; our Lean/certificate core is independent of it.
- **Weighted formula erratum preserved.** The weighted-coherence formula that omits cross-`A` terms whenever cut sets overlap is not used; the exact 4-star values and the general `R_w = R_coh L/n'^2` identity used here agree with the audited exact arithmetic. The single-edge `K_W=1/4` benchmark is refuted, not promoted.
- **Actual 4D SU(2) Wilson scope.** All product-Gaussian theorems are non-gauge straight-path testbed results. Actual Wilson all-`g`/all-order coherence, weighted `(W)`/Lemma L, seam/common-mode elimination `(SO)/(CM)`, uniform fibre margin `alpha_D=O(1)`, M2/SDPI transport `kappa <= alpha_D C/n'`, mass gap and Clay remain `OPEN`. The reflection-positive dense all-to-all common-mode Gaussian (`R_coh = 3M(N-V)/(3N-V) = Theta(n'^4)`; exact `720/47` at `N=16,V=1,M=16`) shows reflection positivity plus bounded covariance alone does not imply `R_coh <= C n'^3`; Wilson-specific seam/codimension-2 decoupling or common-mode elimination is a genuinely missing input. No toy-to-Wilson overclaim is made.

## 6. Reproduction and credits

From this directory: `python3 certify.py` (expect `TOTAL PASS=9829 FAIL=0`, `ALL CHECKS PASS`); `lean -o SigPack.olean SigPack.lean` (exit 0, warnings only); `LEAN_PATH=. lean AxiomAudit.lean > axiom_audit.log` (32 standard-axiom lines); or `sh run_all.sh`.

Internal inputs (text/algebra only; no code copied): prior product-Gaussian Gram and pair-certificate reports, the signed-tag/SIG-PACK closure and monomial-Fourier parallel-slice reports, the bounded-occurrence cylinder-variance report, and the weighted 4-star arithmetic report. No external material, code, or data was copied; no external licence is implicated.

## 7. Final labels (stated once)

- Lean kernel-checked rational/algebraic core (subset expansion, mask specs, `csum_eq`, sharp two-state arithmetic, weighted 4-star exact value, weighted transport chain): `PROVED` (pure `Init`, standard axioms only).
- Universal finite SIG-PACK inequality `N <= M D` and product-Gaussian sharp coherence `R_coh <= n'^3` (`C_*=1`, saturation, single-edge ratio): `PROVED` (elementary proof in Section 1; exact rational certificate `9829 PASS / 0 FAIL`; finite-instance checks; Gaussian Gram identity exact-Wick certified).
- Weighted `(W)`: `PROVED` exact testbed formula and `K_W >= 1`; `COUNTEREXAMPLE` to `K_W=1/4`; `PROVED-CONDITIONAL` `K_W=1` on Lemma L; Lemma L general proof `PROOF SKETCH WITH GAPS`; finite `L <= 1/n'` checks exact on scanned supports.
- Actual 4D SU(2) Wilson coherence, weighted `(W)`, seams/common-mode, fibre margin, M2, mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
