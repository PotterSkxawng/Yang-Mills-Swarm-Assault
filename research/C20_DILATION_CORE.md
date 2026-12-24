# report - Formalization/reproducibility core for C20 (dilation defect, (UPT), positive towers)

## 0. Deliverables

| File | Content |
|---|---|
| `DilationCore.lean` | self-contained Lean 4 module (`import Init` only) formalizing the finite/rational core: finite telescoping inverse, kernel, sharp constants table, `p=4` one-log defect identity/bound, symbolic coexistence-tower defect table, `(R_4)` constants, endpoint identity, literal-`(UCA*)` rational bound, and the exact `w_j=32^j` erratum witness. |
| `DilationCoreAudit.lean` | `DilationCore.lean` plus `#print axioms` for all 18 declarations. |
| `lean_build.log` | raw `lake env lean DilationCore.lean` output (exit 0). |
| `axiom_audit.log` | 18 `#print axioms` lines; every declaration depends only on `[propext, Classical.choice, Quot.sound]`. |
| `certify_c20.py` → `checks.log` | pure-Python-3-stdlib exact `Fraction` certificate, deterministic, reads no files: **980 PASS / 0 FAIL**, sections S1-S5. |
| `AxiomAudit.lean` / `audit_tail.txt` | audit source/tail used to assemble `DilationCoreAudit.lean`. |

Reproduce from the workspace root:

```sh
# from the workspace root
(cd lean && lake env lean ../the working archive)   # exit 0
(cd the working archive && python3 certify_c20.py > checks.log)       # 980 PASS / 0 FAIL
```

(The Lean command was run from the shared `lean/` workspace with `lake env lean`; no shared Lean/workspace files were edited.)

## 1. New audit result: counterexample to the over-strong weighted "not onto" claims

**Finding (ERRATUM / COUNTEREXAMPLE).** Two claims in the report C20 input chain are false for general positive weights:

- report Theorem A(c): "suppose `w_j=16^j a_j>0` and `T:X_w→X_w` is bijective (equivalently onto); then `a_j→0` and `K(w)<∞`." The parenthetical equivalence and the onto implication are false.
- report Theorem 1(b): "for every positive weight `w` with `K_q(w)=∞`, `T_q` is not surjective." False.

**Exact rational witness (q=2, one-sided orbit).** Take
\[
w_j:=32^j=16^j\,a_j,\qquad a_j:=2^j,\qquad
F_j:=\frac{16^j(1-2^j)}{16}.
\]
Then:

1. `R(w)=sup_j w_{j+1}/w_j=32<∞`, so `T f_j=16f_j-f_{j+1}` is bounded on `X_w` (norm `≤16+R=48`; sharp `16+R` from report A(a)). This is therefore not an unbounded-operator pathology.
2. `K(w)=\sup_j\frac1{16}\sum_{m\ge0}\frac{w_{j+m}}{16^m w_j}
   =\frac1{16}\sum_{m\ge0}2^m=∞`; finite partial sums are `(2^J-1)/16`.
3. `T F=w` exactly: `16F_j-F_{j+1}=16^j[(1-2^j)-(1-2^{j+1})]=16^j2^j=32^j=w_j`.
   Moreover `|F_j|/w_j=(2^j-1)/(16\cdot2^j)\le 1/16`, so `F∈X_w`.
4. `T` is **surjective**: for any `g_j=32^j c_j` with `|c_j|\le M`, set `F_0=0` and `F_{j+1}=16F_j-g_j`; then `16F_j-F_{j+1}=g_j` and
   `F_j/w_j=-(1/16)\sum_{l<j}2^{l-j}c_l`, so `\|F\|_w\le M/16`. (Python S1b checks a deterministic 60-term instance.)
5. `T` is **not injective**: `K16_j:=16^j` satisfies `T K16=0` and `|16^j|/w_j=2^{-j}\le1`, so `K16∈X_w\setminus\{0\}`.
6. `a_j=2^j\not\to0`.

The algebra `T F=w` and `T K16=0` is formalized in Lean as `YM.W38_338.w32_preimage`, `YM.W38_338.kernel16` (with `pow32_eq`), kernel-checked with only standard axioms. Python S1b verifies the exact preimage identity, the `1/16` norm bound, linear growth of the `K` partial sums, the kernel membership, and the general surjectivity recursion.

**Corrected theorem (PROVED; repairs the criterion).** Let `w_j=16^j a_j>0` and `R(w)<∞`. Then `T:X_w→X_w` is bijective (with bounded inverse) iff `K(w)<∞`. The `K(w)<∞` direction is report Theorem A(b). For the converse, suppose `K(w)=∞`. Then `K_{j0}(w)=∞` at some `j0`, so `S_j:=\sum_{l<j}a_l→∞`. If `inf_j a_j=0`, suppose `T` is onto and let `f∈X_w` solve `Tf=w` with `M=\|f\|_w`; with `v_j:=a_j f_j/w_j`, the equation `16f_j-f_{j+1}=w_j` is `v_j-v_{j+1}=a_j/16`, hence `v_j=v_0-S_j/16`. Then `|v_j|\le M a_j` forces `a_j\ge |S_j/16-v_0|/M→∞`, contradicting `inf a_j=0`. Hence `T` is not onto. If `inf_j a_j=c>0`, then `f_j=16^j` lies in `X_w` (`|f_j|/w_j=1/a_j\le1/c`) and is a nonzero kernel vector, so `T` is not injective. Thus `K(w)=∞` always destroys bijectivity. This fixes the proof gap in report A(c) (where the limsup step bounded `|v_j|\le M a_j` by `Mε` at `a_j\geε`, and the telescoping product `a_{j+M+1}/a_j` was claimed to vanish before `a_j→0` was established); it also repairs report Theorem 1(b) by replacing "not surjective" with the dichotomy "non-injective if `inf a_j>0`, non-surjective if `inf a_j=0`". The `K(w)<∞` theorems, the `p=4` log-loss theorem, and all coexistence/endpoint/tower/separations results audited below are unaffected.

## 2. Lean core: statements formalized and audit

`DilationCore.lean` contains 18 kernel-checked declarations (all `#print axioms` outputs in `axiom_audit.log` are `[propext, Classical.choice, Quot.sound]`; no `sorry`, no `axiom`, no `native_decide`, no Mathlib import; build exit 0):

- `inv_mul_eq`: `(a*b)⁻¹=a⁻¹*b⁻¹` in `Rat`.
- `telescope`: `16·invF g j J - invF g (j+1) J = g j - g(j+J)/16^J`, with `invF g j J = Σ_{m<J} g(j+m)/16^{m+1}` (finite telescoping inverse).
- `finite_inverse`: if `g(j+J)=0`, then `T(invF g · J)j = g j`.
- `kernel_geometric`: `(∀j, T f j=0) ⇒ ∀j, f j=16^j f 0`.
- `forward_extremal`: `(16w_p(0)+w_p(1))/w_p(0)=16+2^p` for monomial weights `w_p(j)=(2^p)^j`.
- `sharp_table`: exact products `(16+2^p)/(16-2^p)=17/15,9/7,5/3,3` for `p=0,1,2,3`.
- `p4_defect_identity`: `16 w_1(j)-w_1(j+1)=16 w_2(j)\,(j+1)/(j+2)` for `w_\alpha(j)=16^j/(j+1)^\alpha`.
- `p4_sharp_ratio`: `16 w_1(j)-w_1(j+1)≤16 w_2(j)`, i.e. the `p=4` one-log loss has sharp factor `1` at ratio level.
- `coexistence_defect_before/mid/end/after`: exact symbolic rational table for `G_r(2^k)=d·1_{k≥r}`, `ρ=G_N-G_K`, `D_N-D_K=16ρ(k)-ρ(k+1)`: values `d` at `k+1=K`, `-15d` for `K≤k`, `k+1<N`, `-16d` at `k+1=N`, `0` after; this matches report with `d=Δ(1)<0` (so the numerical entries are `-|Δ|,+15|Δ|,+16|Δ|`; magnitudes agree with the report).
- `coexistence_R4_constants`: `15(5663/10000)<10`, `16(5663/10000)<10`, `5663/10000<10/16` (combining with the certified `|Δ(1)|<5663/10000` gives the `(R_4)` constant `C_4=10`).
- `endpoint_identity`: `2^{4K}·2^{-4K}=1` (`S_K^4x_K=1` at `S_K=2^K`, `x_K=2^{-4K}`).
- `literal_UCA_counterexample`: `1592/625 > 2/137` (rational lower bound `256 log(101/100)≥256(1/100-1/20000)`).
- Erratum witness: `pow32_eq`, `w32_preimage`, `kernel16` as in §1.

The infinite-sequence/sup-norm statements (weighted inverse theorem, off-orbit kernel `S^4φ(log_2 S)`, `p=4` operator norm `1/[16(γ-1)]`, `(UPT)⇒(R_0)⇒E`) are not encoded in Lean; their finite rational cores are formalized above and their analytic proofs are audited in `certify_c20.py` and the source reports. No actual 4D SU(2) Wilson object is formalized or claimed.

## 3. Exact rational certificate (`certify_c20.py`, 980 PASS / 0 FAIL)

- **S1 (finite `T_J`):** exact `Fraction` matrices for `J=1..8`: `T_J M_J=I=M_J T_J` with `(M_J)_{jk}=16^{-(k-j+1)}1_{k≥j}`; exact row sums `K_J(j)=(1-(2^p/16)^{J-j})/(16-2^p)` for `p=0..3`; bounds by `1/(16-2^p)`; forward extremals `16+2^p`; products `17/15,9/7,5/3,3`; weighted factorial example `16^j/j!` with rational bracket `e/16`; kernel geometric recurrence.
- **S1b (erratum witness):** exact `w_j=32^j` preimage identity and `|F_j|/w_j≤1/16` for `j≤30`; `K` partial sums `(2^J-1)/16`; kernel `16^j∈X_w`; general surjectivity recursion and norm `≤M/16` on 60 terms.
- **S2 (`p=4` log loss):** exact identity and bound `0<16w_1(j)-w_1(j+1)≤16w_2(j)` for `j≤40`; sharp ratio `(j+1)/(j+2)`; exact harmonic bound `H_{2^r}≥1+r/2` for `r≤12`; `γ=1` recurrence `ρ_j/16^j=c-H_j/16` and no canonical primitive; exact rational bracket for `ζ(2)=π²/6` via `H_{2000}+1/2001≤ζ(2)≤H_{2000}+1/2001+1/2001²`, and `C_j=(j+1)/16·(ζ(2)-H_j^{(2)})` bracketed by the integral sandwich `1/(j+1)≤Σ_{n≥j+1}n^{-2}≤1/(j+1)+1/(j+1)^2` (`1/16≤C_j≤(1/16)(1+1/(j+1))` for `j≤59`).
- **S3 (coexistence/endpoint):** exact rational interval arithmetic certifies `cosh 1` via 12 positive Taylor terms plus geometric tail, and `log cosh 1=2\operatorname{atanh}((\cosh1-1)/(\cosh1+1))` via 40 positive terms plus tail; hence
  `-5663/10000 < Δ(1)=\log\cosh1-1 < -5662/10000` (actual `−0.5662191695…`) and `|Δ(1)|<5663/10000`. Exact defect table checked for six `(K,N)` pairs; `(R_4)` bound with `C_4=10`; `p<4` ratio grows as `2^{(4-p)K}`; endpoint `s_max(4)=2` saturation; sign-convention check.
- **S4 (threshold endpoint):** for `p=2`, `L=3,a=2,\upsilon=1`, `s_max=3/2`, subsequence `K=2t` with `Q=3^t`, `x_K=3^{-2t}`: `Q^2x_K=1`, defect at `Q` equals `1` and at `2Q` equals `0` (all integral `Q_n` are odd powers of `3`); `Γ_p=a-\upsilon-p(s_{\max}-1)=0`; `p=0` has no endpoint.
- **S5 (separations):** literal-`(UCA*)` bound `D=16n_0^4\log(1+u)\ge 1592/625>2/137`; `E+(R_3)\not\Rightarrow(R_0)` exact witnesses `3^K>17C_0` at `(C_0,K)=(1,3),(10,5),(100,7),(10^6,16)`; two-box `(CB_0)` sides `{1,2}` disjoint from `{3^K}`; canonical constants table; kernel `16S^4-(2S)^4=0`; `\log2>2/137`.

## 4. Source-chain audit and consumer bridge

Audited inputs: report (`K(w)` inverse theorem, `p=4` log loss, coexistence/endpoint towers), report (`q`-general criterion, index-4 weight phase boundary, kernel erratum, sharp one-log norm), report (independent replication, coexistence exponents, separations, `(UPT)` label hardening), report (terminal landing `(CB0)/(CB1)/(UPT)/(UCA*)` common specification), and report/376 synthesis. The sign table of report §3.2 is correct once `Δ(1)<0` and `ρ=G_N−G_K=−Δ(1)>0` on `K≤k<N` are kept; the report's `(R_4)` constant `C_4=10`, `p<4` failure, `s_{\max}(4)=2` saturation, threshold profile and `(UPT)` separation all replicate exactly. The only substantive correction found is the weighted-criterion erratum of §1.

Consumer bridge: the corrected weighted criterion keeps the implication chain used by C20: `(UPT)⇒(R_0)⇒E` (via the KP wrapping Lipschitz response), `(CB0)⇒E`, `(CB1)⇒E`, `(UPT)⇒(UCA*)`, and the abstract separations `(R_0)\not\Rightarrow E`, `E+(R_3)\not\Rightarrow(R_0)`, `(CB0)\not\Rightarrow(R_0)`, `(UCA*)\not\Rightarrow(UPT)`. The `p=4` obstruction is unchanged: no logarithmic weight `w^{(\gamma)}_j=16^j(j+1)^{-\gamma}` has finite `K`; `α>1` loses exactly one log with sharp constant `1/[16(α-1)]`. None of these supplies an actual 4D SU(2) Wilson defect bound or seed.

## 5. Credits and labels

Internal inputs: report, report, report, report, report, report (campaign reports; cited not copied). External context only (no external files used or copied): report verified survey (Clay status unsolved; KITP statements 3-4; `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, existence only; Alpöge-Sussman cite-only; `marikgoldstein/qed3-mass-gap` Apache-2.0 / `balaban-lean`; Shoal issues #8/#11; rStation and arhancanli cite-only). No external theorem is used as a 4D weak-coupling input.

**Status labels (final):** Lean finite/rational core, exact rational certificate, corrected weighted criterion, and the `w_j=32^j` counterexample - `PROVED`; conditional bridge arrows - `PROVED-CONDITIONAL` on their named KP/Mayer inputs; actual 4D SU(2) Wilson `(R_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, and mass gap - `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
