# Cross-A Gram identity, exact C=1 saturation, and torus/testbed boundaries for product-Gaussian coherence

**Scope and labels.** All positive results below are exact theorems or exact finite computations for the non-gauge 4D product-Gaussian straight-path block-average testbed (and an explicitly named abstract finite-product cylinder model for §5). They are **not** a proof of actual 4D SU(2) Wilson coherence, seams, common-mode elimination, fibre margin, M2, mass-gap route/II inputs, or the Clay problem; all actual-Wilson targets remain `OPEN`. No toy-to-Wilson inference is made.

---

## 1. Exact cross-A Gram identity and its zero pattern

On the fine 4D torus `Z_M^4`, cube side `n'`, cube `V_x={x,…,x+n'−1}^4 mod M`; a coarse path `e=(b_e,μ_e)` has fine endpoints `a_e=2b_e mod M` and `a_e+ê_{μ_e}`, two iid standard normal half-link variables, and `c_e=(φ_0+φ_1)/√2`, `u_{e,±}=(c_e±d_e)/√2∈{φ_1,φ_0}`. For a Hermite multi-index `α=(m_e)_{e∈S}`, put `p_e=2^{−m_e}`, `p_A=∏_{e∈A}p_e`, `α!=∏m_e!`. The cube leakage of a cut state `(A,σ)` is
\[
W_{A,\sigma}=\Big(\prod_{e\in A}\sqrt{p_e}\,He_{m_e}(u_{e,\sigma_e})\Big)\prod_{f\in S\setminus A}He_{m_f}(c_f)-p_A He_\alpha(c).
\]
For valid states `s=(A,σ)`, `t=(B,τ)` with anchor counts `N_s,N_t`,
\[
K_{s,t}:=\frac{\langle W_{A,\sigma},W_{B,\tau}\rangle}{\alpha!}
=p_{A\cup B}\,\mathbf 1\{\sigma=\tau\text{ on }A\cap B\}-p_Ap_B,
\qquad R_{\rm coh}(He_\alpha)=\frac{\sum_{s,t}N_sN_tK_{s,t}}{\sum_sN_sK_{s,s}}. \tag{1}
\]
**Derivation (`PROVED`).** Exact Gaussian moments in `Q(√2)` polynomials in `(φ_0,φ_1)` give, for all `1≤m,n≤5`, `E[He_m(c)He_n(c)]=δ_{mn}m!`, `E[√p_m He_m(u_s)√p_n He_n(u_t)]=δ_{st}δ_{mn}p_m m!`, `E[He_m(c)√p_n He_n(u_s)]=δ_{mn}p_m m!`, and `E[√p_m He_m(u_+)√p_n He_n(u_-)]=0` (`m,n≥1`). Multiplying edgewise and expanding `(T−C)(T−C')` yields (1). The certificate compares 5,672 state pairs (`k≤3`, masses 1-2) against direct moment products with 0 failures.

**Zero-pattern theorem (`PROVED`).** `K_{s,t}=0` **iff** `A∩B=∅`. Every intersecting pair is nonzero: compatible signs give `p_Ap_B(1/p_{A∩B}−1)>0`, incompatible signs give `−p_Ap_B<0`. Consequently the previously claimed "A-seam orthogonality" (`A≠B ⇒ K=0`) is false for every pair with nonempty cut-set intersection, not merely for one witness; label `COUNTEREXAMPLE`/`ERRATUM`. The smallest witness `m=(1,1)`, `A={e}`, `B={e,f}` gives `K=+1/8` (compatible) or `−1/8` (incompatible); diagonal norms are `K_{e,e}=1/4` and `K_{ef,ef}=3/16`. Exact certificate: 121,240 state pairs, zeros exactly the 9,440 disjoint pairs, 34,524 positive compatible pairs, 77,276 negative incompatible pairs.

**Fixed-A sign-block spectrum (`PROVED`).** For fixed cut set `A` and its `2^{|A|}` sign states, (1) is `K_A=p_A I−p_A^2 \mathbf 1\mathbf 1^T`. Its eigenvalues are `p_A(1−2^{|A|}p_A)` on the all-ones vector (nonnegative since `p_A≤2^{−|A|}`) and `p_A` with multiplicity `2^{|A|}−1` on the sum-zero subspace. Thus `K_A⪰0`; it is singular with a one-dimensional zero mode exactly when all `m_e=1` (the pure first-chaos sign-uniform block), otherwise nonsingular. Certified by exact eigenvector and entry identities for `|A|≤4`.

**Full cross-A Gram PSD/rank (certified).** Exact rational Schur-complement elimination verifies PSD on 51 geometry-enumerated state systems (`n'=2,3,4`, masses `1..3`; single edge, adjacent/gap collinear, transverse, perpendicular, far, 3-chain, L-shape). Single-edge `m=1` Gram is `[[1/4,−1/4],[−1/4,1/4]]` (rank 1, null vector `(1,1)`); `m≥2` rank 2. Disjoint or transverse first-chaos pairs carry one null mode per edge until a mass `≥2` removes it; irreducible supports with a mass `≥2` are nonsingular. Exact ranks/nullities are in `checks.log`.

---

## 2. Exact saturation characterization for the sharp constant `C=1`

Let `M:=n'^3`. For every nonempty signed tag `(T,τ)` of cut edges, the anchor load `W_{T,τ}:=\sum_{s\supseteq(T,\tau)}N_s` is at most `M`: fixing one edge `e∈T` and its sign leaves exactly `n'^3` cube anchors cutting `e` with that sign (valid anchors are a subset). With `r_e=2^{m_e}`, `c_T=∏_{e∈T}(r_e−1)>0`, and `U_{T,\tau}=\sum_{s\supseteq(T,\tau)}N_sp_{A_s}`, `V_{T,\tau}=\sum_{s\supseteq(T,\tau)}N_sp_{A_s}^2`, expanding `r_{A∩B}−1` gives
\[
D=\sum_{(T,\tau)}c_TV_{T,\tau},\qquad
N=\sum_{(T,\tau)}c_TU_{T,\tau}^2-\mathrm{Inc},\qquad
\mathrm{Inc}=\sum_{\mathrm{incompatible}\ s,t}N_sN_tp_{A_s}p_{A_t}r_{\mathrm{Agree}(s,t)}\ge0.
\]
Cauchy-Schwarz gives `U_{T,\tau}≤W_{T,\tau}V_{T,\tau}`; with `W≤M` this yields `N≤MD`.

**Theorem S (`PROVED`, every torus).** `R_coh(He_α)=M=n'^3` iff:
- **(E1)** no two positive states are incompatible;
- **(E2)** on every realised tag `(T,τ)`, all positive states `s⊇(T,τ)` have equal `m(A_s)=∑_{e∈A_s}m_e`;
- **(E3)** every realised tag `(T,τ)` has full load `W_{T,\tau}=M`.

*Proof.* Equality in `N≤Σc_TU^2≤Σc_TWV≤MΣc_TV=D` forces each inequality to be equality: `Inc=0` is (E1); equality in Cauchy-Schwarz with anchor weights is `W=M` (E3) plus equal `p_{A_s}` on each tag (E2). Conversely (E1)-(E3) give `N=MD`. ∎

**No-wrap geometric corollary (`PROVED` for `M_fine>2n'`, `n'≥2`).** Any signed tag of at least two distinct edges has strictly fewer than `n'^3` cutting anchors: distinct axes freeze two longitudinal coordinates (`≤n'^2<n'^3`); parallel edges on different longitudinal cut planes have none, and on one plane their transverse `n'`-arc intersection is at most `n'−1` per differing coordinate (`≤n'^2(n'−1)<n'^3`, no wrap for `M_fine>2n'`). Applying (E3) to `T=A_s` forces every positive state to be a singleton `A_s={e}` with `N_s=n'^3`; (E1) forbids both signs of one edge. Conversely a disjoint union of saturated singleton cut boxes gives `R_coh=M` exactly. So on no-wrap tori with `n'≥2`, **saturation is singleton-only**.

**Exhaustive no-wrap certification** (`M_fine=24`, bases `{0,1}^4 × 4` directions):
- pairs (4,032 configs per `n'`, masses `(1,1),(2,1)`): saturated `0` (`n'=2`), `64` (`n'=3`), `64` (`n'=4`), all singleton adjacent-collinear pairs, **0 mismatches** to (E1)-(E3) and to the singleton predicate;
- triples (11,120 configs: chain universe and 2-direction grid, masses `(1,1,1),(2,1,1)`): saturated `0` (`n'=2`), `16` (`n'=3,4` chain) and `32` (`n'=3,4` 2-dir grid), 0 mismatches.

**Boundary `n'=1,2` (`PROVED`; `n'=2` on even tori).**
- `n'=1`: every cube is a single site and cannot contain both endpoints of an edge, so both `(e,+)` and `(e,−)` are positive incompatible states for every edge; saturation is impossible (2,016 pairs checked, 0 saturated). The supremum is still `1`: single-edge `He_m` gives `R_coh/n'^3=(2^m−2)/(2^m−1)→1`.
- `n'=2`, even `M_fine>4`: any cube cutting `e` has odd longitudinal anchor `2b_{e,μ}±1` and transverse anchors in `{2b_{e,j}−1,2b_{e,j}}`. Such a cube cannot contain both endpoints of another edge `f`: if `f∥e` its longitudinal anchor would need to be even `2b_{f,μ}`; if `f⊥e`, containing `f` would require one of `e`'s odd cut coordinates to equal even `2b_{f,μ_e}`. Hence every cut cube is valid, both signs of every edge are positive incompatible states, and saturation is impossible (0/4,032 pairs, 0/1,120 triples). The supremum remains `1` via `He_m` (`1022/1023` at `m=10`).
- An adjacent collinear pair saturates exactly for `n'≥3` (each unwanted opposite-sign cut slice lies inside a cube containing the other edge fully; two `n'^3` singleton states remain). In the even block map `n'=2n`, the smallest saturating even side is therefore `n'=4`.

---

## 3. Wrapping, odd-torus, and degenerate boundaries

**Theorem T (`PROVED`, wrapping boundary).** Let `M_fine>n'` be any fine torus side, even or odd (for odd `M_fine`, sites `2b mod M_fine` are all residues). For every edge and sign, the cut anchors form one longitudinal value times three transverse arcs of length `n'`, hence exactly `n'^3` anchors (distinct since `n'<M_fine`). Therefore (1), the tag expansion and `W_{T,\tau}≤n'^3` hold verbatim: `R_coh(He_α)≤n'^3` on **every wrapping torus with `M_fine>n'`**, including `L≤n'` where cubes wrap. The single-edge law `R_coh/n'^3=(2^m−2)/(2^m−1)` and cut counts `2n'^3` were verified on 105 wrapping/odd cases (`M=5..12`, `n'=2..4`, `m=1..5`).

**Wrapping saturation is not singleton (`PROVED` + certified).** On `M_fine=6` (coarse side 3), `n'=4`, adjacent collinear edges with endpoints `0,1` and `2,3`: both are cut on the single longitudinal plane `x_0=3` (cube `{3,4,5,0}` wraps around and contains `0` and `3` but not `1` or `2`). All valid anchors share the single state `A={e,f}` with `N=64=n'^3`; as one state with `N=M`, (E1)-(E3) hold, and `R_coh=N=64=n'^3`. Thus the no-wrap singleton predicate is false on wrapping tori while the abstract equality characterization survives. Exhaustive wrapping pairs: `M=6,n'=4` bases `{0,1}^4`: 32/2,016 saturated, all non-singleton, max `R=64`, 0 mismatches; odd `M=5,n'=4` (20-edge universe): 20/190 saturated, all non-singleton, max `R=64`, 0 mismatches.

**Degenerate `M_fine≤n'`.** Every cube covers the entire torus and contains both endpoints of every edge, so all `W_x=0`, `D=0`, and `R_coh` is undefined (`0/0`); checked `(M,n')=(4,4),(2,4),(3,3)`.

---

## 4. What the boundary does and does not imply

The sharp `C=1` mechanism uses only the exact cylinder/Gram structure and per-signed-tag anchor loads `≤n'^3`; it is insensitive to wrapping when `M_fine>n'`, to odd torus parity, and (within the testbed) to the no-wrap condition except through the equality-case classification. It degenerates only when `n'≥M_fine`. These are testbed statements; none transfers to actual 4D SU(2) Wilson block averages, where the Gaussian pathwise product independence is absent.

---

## 5. Finite-product boundary check (toy model class only)

For independent finite-state coordinates `B_i` with exact rational laws, cylinder events `X_s=∏_{i∈A_s}1[B_i=a_i(s)]` and weights `x_s≥0` with atom loads `∑_{s∋(i,a)}x_s≤M`, the exact Bounded-Occurrence Cylinder Variance inequality `Var(∑x_sX_s)≤M∑x_sVar(X_s)` was checked exactly on:
- the tight Bernoulli pair (`M=2`, two identical events: `Var=1`, `ΣwVar=1/2`, ratio `2=M`);
- the load-over-`M` violation witness (load `2>M=1`, ratio `2>1`), proving the load condition is necessary;
- 75 feasible random rational cylinder families on uniform finite alphabets `q=2..6` (including `Z_3,Z_4,Z_5,Z_6`/cardinality-6 models), all satisfying the inequality;
- an explicit `Z_3` example (`Var=50/81≤2·44/81=88/81`).

This shows Gaussianity is not essential for the abstract cylinder variance inequality; it is a finite-product toy boundary, **not** an SU(2) Wilson character-chaos or actual-Wilson theorem.

---

## 6. Canonical claim summary (product-Gaussian testbed)

| Claim | Status | Exact content |
|---|---|---|
| Cross-A Gram (1) | `PROVED` | 5,672 exact moment-pair checks; all cut states |
| A-seam orthogonality `A≠B ⇒ K=0` | `COUNTEREXAMPLE`/`ERRATUM` | false; zero iff `A∩B=∅`; `±1/8` witness; 121,240 checks |
| Fixed-A sign-block spectrum | `PROVED` | `p_A` (mult `2^{|A|}−1`), `p_A(1−2^{|A|}p_A)` (mult 1); zero mode iff all `m_e=1` |
| Full Gram PSD/rank | `PROVED`/certified | PSD 51/51 systems; ranks/nullities in `checks.log` |
| All-chaos `R_coh≤n'^3`, sharp `C=1` | `PROVED` (testbed) | multiple independent proofs; sharpness by collinear adjacent pairs for `n'≥3` |
| Saturation characterization | `PROVED` + certified | Theorem S (every torus); singleton corollary on no-wrap `M_fine>2n'`, `n'≥2`; no saturation at `n'=1` or even-`M` `n'=2`; wrapping non-singleton saturation `R=64` at `M=6,n'=4` |
| `C=2`, `10/9`, aligned pair `→2` | `COUNTEREXAMPLE`/refuted | aligned pair `2(1−2/n')²/(3+10/n')→2/3` (`1/11` at `n'=4`); single edge `(2^m−2)/(2^m−1)` |
| Dense reflection-positive common-mode Gaussian | `COUNTEREXAMPLE` (non-Wilson class) | `R_coh=3M(N−V)/(3N−V)=Θ(n'^4)` |
| Weighted coherence `(W)`, seams, common-mode, `α_D`, M2; actual 4D SU(2) Wilson coherence, mass gap, Clay | `OPEN` | no weighted or Wilson theorem claimed; overlapping-cut-set weighted tables need cross-A terms |

**Labels once:** the exact Gram identity, zero pattern, sign-block spectrum, saturation characterization, wrapping theorem and finite-product cylinder checks are `PROVED` (exact model-class/testbed results); old A-seam orthogonality, `C=2`, `10/9`, and termwise-closure claims are `COUNTEREXAMPLE`/`ERRATUM`; weighted `(W)`, actual 4D SU(2) Wilson coherence and all Clay targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
