# Sharp product-Gaussian coherence constant `C*=1`: proof via a cylinder-event variance inequality

**Scope:** finite product-Gaussian straight-path testbed and conditional coherence-to-M2 algebra only. Nothing here is an actual 4D SU(2) Wilson theorem.
**Labels:** `PROVED` (exact finite algebra and the abstract inequality), `COUNTEREXAMPLE` (exact per-term normalization witness), `OPEN` (actual Wilson coherence and all conditional inputs).

## 0. Verdict

1. **Abstract cylinder-event variance inequality (`PROVED`, Theorem 1).** Let `(Omega,P)=prod_e Omega_e` be a product probability space, let `A_i` be nonempty finite coordinate sets, let `E_i={omega: omega_e=a_i(e) for all e in A_i}` be cylinder events with atom probabilities `p_{e,a}`, and let `x_i>=0` satisfy the atom-capacity condition
   `sum_{i: e in A_i, a_i(e)=a} x_i <= 1` for every `e` and atom `a`.
   Then
   `Var(sum_i x_i 1_{E_i}) <= sum_i x_i Var(1_{E_i}).`
   The proof is a martingale-difference expansion in coordinates followed by Cauchy-Schwarz on each atom class and a telescoping identity; it needs no geometry beyond the capacity condition.

2. **Sharp product-Gaussian coherence constant (`PROVED`).** For every mean-zero coarse `g`, every Hermite multi-index superposition, every chaos degree, and every no-wrap legal torus in the product-Gaussian straight-path model,
   `R_coh(g) = ||sum_x w_x(g)||^2 / sum_x ||w_x(g)||^2 <= n'^3`,
   hence `C_*^{prodG} = 1` exactly. The upper bound follows by applying Theorem 1 to each Hermite monomial `He_alpha`: the cut-state Gram is `alpha!` times the covariance of product cylinder events, and each fixed cut sign `(e,sigma)` has at most `n'^3` cube anchors (the exact cut-face count). Orthogonality of distinct coarse multi-indices makes `R_coh(g)` a weighted average over `alpha`.
   Sharpness is exact: a collinear adjacent pair gives `R_coh = n'^3` identically for all Hermite degrees, and single-path `He_m` gives `R_coh/n'^3 = (2^m-2)/(2^m-1) -> 1` from below.

3. **Kernel-reduction audit (`COUNTEREXAMPLE` + normalization correction).** The exact sign-kernel decomposition of the companion product-Gaussian Gram audit has numerator `sum_B W_B <v_B,K_B v_B>` with `v_B` grouped by sign patterns on `B`, and denominator `sum_B W_B Q_B` with `Q_B = sum_x p_{A(x)\setminus B}^2`. The denominator ratio `rho_B` must therefore be `<v_B,K_B v_B>/Q_B`, not `<v_B,K_B v_B>/||v_B||^2` for the sign-grouped norm. At `n'=4`, `alpha=(1,1)` on an aligned transverse pair, `W_B Q_B (q_B/||v_B||^2) = 8` while the exact numerator contribution is `256` (factor `32` mismatch). The companion claim that termwise `B` bounds fail is confirmed: at `n'=6`, shift 2, `alpha=(1,1)`, the `B={0,1}` term has `q_B/(n'^3 Q_B) = 4/3 > 1` while single-`B` terms with zero numerator balance it to the exact total `R_coh/n'^3 = 4/21`. The global proof above bypasses termwise bounds.

4. **Consumer bridge (`PROVED-CONDITIONAL`, unchanged Wilson status).** Combining the proved product-Gaussian bound `R_coh <= n'^3` with a uniform fibre margin `alpha_D = O(1)` yields the conditional transport `kappa <= alpha_D/n'`, and with the exact block algebra `(1-kappa)D <= S_V <= D`, `alpha_D <= alpha <= alpha_D/(1-kappa)`. Actual Wilson `R_coh`, weighted coherence `(W)`, fibre margin `alpha_D`, `M2`, `(H2)`, and mass gap remain `OPEN`.

## 1. Setup and exact Gram formula

Fine product Gaussian: for each coarse straight path `e`, `phi_{e,0},phi_{e,1}` are iid `N(0,1)`, and
`c_e = (phi_{e,0}+phi_{e,1})/sqrt(2)`, `d_e = (phi_{e,1}-phi_{e,0})/sqrt(2)`.
A coarse Hermite monomial is `He_alpha(c) = prod_e He_{alpha_e}(c_e)` with nonempty finite support `S`, `alpha_e>=1`, and `alpha! = prod_e alpha_e!`. Let `p_e = 2^{-alpha_e}`, `p_A = prod_{e in A} p_e`.

For a cube anchor `x`, let `A=C(x) cap S` be the paths cut by the cube and `I=I(x) cap S` those with both endpoints inside; if `I` is nonempty then `w_x(He_alpha)=0`. Otherwise `w_x(He_alpha)=W_{A,sigma}(alpha)` with exterior cut signs `sigma`, where (companion Gram audit, re-derived here)
\[
\langle W_{A,\sigma}(\alpha),W_{A',\sigma'}(\alpha)\rangle
= \alpha!\, p_{A\cup A'}\left(\mathbf 1_{\{\sigma=\sigma'\ \mathrm{on}\ A\cap A'\}} - p_{A\cap A'}\right).
\tag{1.1}
\]
This was re-derived by expanding `W_{A,sigma}(alpha)` in the fine orthonormal Hermite basis `M_{a,b} = prod_e He_{a_e}(c_e) He_{b_e}(d_e)`, and independently checked in exact rational arithmetic (`checks.py` section 1).

Writing `n_{A,sigma}` for the number of anchors `x` with nonzero state `(A,sigma)`, the coherence quotient is
\[
R_{\mathrm{coh}}(\mathrm{He}_\alpha)=\frac{\sum_{i,j} n_i n_j G_{ij}}{\sum_i n_i G_{ii}},\qquad G_{ij}=\langle W_i,W_j\rangle .
\tag{1.2}
\]

## 2. The cylinder-event variance inequality (`PROVED`)

**Theorem 1.** Let `(Omega,P)=prod_{e in E} Omega_e` be a product probability space, `I` a finite index set, `A_i` nonempty finite subsets of `E`, and `a_i(e) in Omega_e` with `p_{e,a}=P(omega_e=a)>0`. Put `E_i={omega: omega_e=a_i(e) for all e in A_i}` and `x_i>=0`. Assume for every `e` and `a in Omega_e`:
\[
\sum_{i:\, e\in A_i,\ a_i(e)=a} x_i \le 1. \tag{2.1}
\]
Then
\[
\mathrm{Var}\Big(\sum_i x_i \mathbf 1_{E_i}\Big) \le \sum_i x_i\,\mathrm{Var}(\mathbf 1_{E_i}). \tag{2.2}
\]

**Proof.** Enumerate the finite set of coordinates as `e_1,...,e_m` and let `F_r` be the sigma-field of `omega_{e_1},...,omega_{e_r}`, `F_0` trivial. Put `Y=sum_i x_i 1_{E_i}` and `D_r=E[Y|F_r]-E[Y|F_{r-1}]`. Martingale increments are orthogonal, so
\[
\mathrm{Var}(Y)=\sum_{r=1}^m E[D_r^2].
\]
For `r` fixed write `e=e_r` and `p_{a}=p_{e,a}`. A state `i` contributes to `D_r` only if `e in A_i`, and then with
\[
c_i(e)=\prod_{s>r,\ e_s\in A_i} p_{e_s,a_i(e_s)},\qquad
D_r=\sum_{i:\,e\in A_i} x_i\, c_i(e)\,\mathbf 1_{M_i^{(r)}}\,(1_{\{\omega_e=a_i(e)\}}-p_{a_i(e)}),
\]
where `M_i^{(r)}` is the event that `omega_{e_s}=a_i(e_s)` for all `s<r` with `e_s in A_i`. For any two states `i,j`, the indicator product obey `E[1_{M_i^{(r)}}1_{M_j^{(r)}}] <= sqrt(P(M_i^{(r)})P(M_j^{(r)}))` by Cauchy-Schwarz. At coordinate `e`,
\[
E\big[(1_{\{\omega_e=a\}}-p_a)(1_{\{\omega_e=b\}}-p_b)\big]
= \begin{cases} p_a(1-p_a), & a=b,\\ -p_a p_b, & a\ne b. \end{cases}
\]
Dropping the nonpositive `-p_a p_b` terms and applying the preceding Cauchy-Schwarz bound gives
\[
E[D_r^2]\le \sum_{a\in\Omega_e} p_a(1-p_a)\Big(\sum_{i:\,e\in A_i,\ a_i(e)=a} x_i c_i(e)\sqrt{P(M_i^{(r)})}\Big)^2.
\]
By (2.1) the total weight in each atom class is at most `1`; Cauchy-Schwarz in the form `(sum_i x_i u_i)^2 <= (sum_i x_i)(sum_i x_i u_i^2)` yields
\[
E[D_r^2]\le \sum_{a} p_a(1-p_a)\sum_{i:\,e\in A_i,\ a_i(e)=a} x_i\, c_i(e)^2 P(M_i^{(r)})
= \sum_{i:\,e_r\in A_i} x_i\, v_{r,i},
\]
with `v_{r,i}=p_{e_r,a_i(e_r)}(1-p_{e_r,a_i(e_r)})\big(\prod_{s>r,\,e_s\in A_i}p_{e_s,a_i(e_s)}^2\big)\big(\prod_{s<r,\,e_s\in A_i}p_{e_s,a_i(e_s)}\big)`.

It remains to telescope. For a fixed state `i` with support `e_{r_1},...,e_{r_d}` and `P(E_i)=prod_{l=1}^d p_{r_l}`, let `C_k = prod_{l>k} p_{r_l}`. Then the `k`-th summand of `sum_r v_{r,i}` is
`p_{r_k}(1-p_{r_k}) C_k^2 prod_{l<k}p_{r_l} = P(E_i) C_k(1-p_{r_k}) = P(E_i)(C_k - C_{k-1})`, where `C_0=P(E_i)` and `C_d=1`. Summing over `k` gives `P(E_i)(1-P(E_i)) = Var(1_{E_i})`. Therefore
\[
\mathrm{Var}(Y)=\sum_r E[D_r^2]\le \sum_i x_i\sum_{r:\,e_r\in A_i} v_{r,i}=\sum_i x_i\,\mathrm{Var}(\mathbf 1_{E_i}).
\]
This proves (2.2). `square`

## 3. Application to product-Gaussian coherence (`PROVED`)

Fix `alpha` with support `S`. To each edge `e in S` attach `alpha_e` independent Rademacher coordinates, so `Omega_e={+1,-1}^{alpha_e}` with uniform atoms. For a sign `sigma in {+,-}` let `a_e(sigma)` be the constant atom `(sigma,...,sigma)`, of probability `p_e=2^{-alpha_e}`. For a state `(A,sigma)` let `E_{A,sigma}` be the cylinder event fixing `omega_e=a_e(sigma_e)` for `e in A`. Then
\[
P(E_{A,\sigma})=\prod_{e\in A}2^{-\alpha_e}=p_A,\qquad
P(E_{A,\sigma}\cap E_{A',\sigma'})=p_{A\cup A'}\,\mathbf 1_{\{\sigma=\sigma'\ \mathrm{on}\ A\cap A'\}} .
\]
Hence the right side of (1.1) equals `alpha! Cov(1_{E_{A,sigma}},1_{E_{A',sigma'}})`.

Let `x_{A,sigma}=n_{A,sigma}/n'^3`, where `n'` is the cube side. For fixed edge `e` and cut sign `sigma`, an anchor `x` in state `(A(x),sigma(x))` with `e in A(x)` and `sigma_x(e)=sigma` lies in the cut face of `e` with sign `sigma`. That face has exactly `n'^3` lattice anchors (`1` fixed coordinate and `n'` choices in each of three transverse coordinates); anchors that also cut other paths, or that are excluded because another path is inside the cube, only reduce the count. Therefore
\[
\sum_{(A,\sigma):\,e\in A,\ \sigma(e)=\sigma} x_{A,\sigma}\le 1,
\]
which is hypothesis (2.1). Applying Theorem 1 and (1.1),
\[
\frac{R_{\mathrm{coh}}(\mathrm{He}_\alpha)}{n'^3}
=\frac{\mathrm{Var}(\sum_{A,\sigma}x_{A,\sigma}\mathbf 1_{E_{A,\sigma}})}
        {\sum_{A,\sigma}x_{A,\sigma}\mathrm{Var}(\mathbf 1_{E_{A,\sigma}})}
\le 1.
\tag{3.1}
\]
The equality `R_coh/n'^3 = Var/sum x Var` is exact after the `n'^{-3}` rescaling of (1.2); it is checked in exact rational arithmetic on every test configuration in `checks.py` section 2.

For a general mean-zero coarse `g=sum_{alpha != 0} c_alpha He_alpha`, the fine Hermite expansions of `w_x(He_alpha)` for distinct `alpha` are orthogonal because every fine monomial `M_{a,b}` appearing in `w_x(He_alpha)` has total degree `a_e+b_e=alpha_e` on each edge. Hence
\[
R_{\mathrm{coh}}(g)=\frac{\sum_\alpha |c_\alpha|^2\|\sum_x w_x(\mathrm{He}_\alpha)\|^2}
                        {\sum_\alpha |c_\alpha|^2\sum_x\|w_x(\mathrm{He}_\alpha)\|^2}
\]
is a weighted average of the monomial values, so `R_coh(g)<=n'^3` for all chaos degrees and all superpositions. This is exactly the `C=1` upper bound left open by the earlier sign-Gram proof gap.

## 4. Sharpness (`PROVED`)

1. **Single path.** For `g=He_m(c_e)` on a single coarse path, the two cut faces each contribute `n'^3` anchors with opposite signs. The exact Gaussian calculation gives
   `R_coh(He_m(c_e)) = n'^3 (2^m-2)/(2^m-1)`, so `R_coh/n'^3 = 1 - 1/(2^m-1) -> 1` from below.
2. **Collinear adjacent pair, exact equality.** Take two coarse paths along axis 0 separated by one coarse step. Their active cut faces are disjoint: one face of the first path has the second path outside its cube (`n'^3` anchors, state `(e,-)`), and one face of the second has the first outside (`n'^3` anchors, state `(f,+)`); the opposite faces have the other path inside the cube and contribute zero. Thus the two cylinder events concern disjoint edges and are independent, `x=1` on each, and `Var(Y)=Var(1_{E_1})+Var(1_{E_2})=sum x_i Var(1_{E_i})`. Hence `R_coh = n'^3` exactly for all `alpha_e,alpha_f>=1`, `n'>=4`. This proves `C_*^{prodG}=1`.

## 5. Audit of the sign-kernel reduction; per-term failure witness

The companion product-Gaussian audit reduced (1.2) to a sum over nonempty fibre supports `B`. With sign-grouped vectors
`v_B(sigma_B) = sum_{x: B subset A(x), sigma_x|_B=sigma_B} p_{A(x)\setminus B}` and `K_B = tensor_{e in B} [[1,-c_e],[-c_e,1]]`, `c_e=1/(2^{alpha_e}-1)`, the exact algebra is
\[
\text{numerator}=\sum_{B\ne\emptyset} W_B\, q_B,\quad q_B=\langle v_B,K_B v_B\rangle,\qquad
\text{denominator}=\sum_{B\ne\emptyset} W_B\, Q_B,\quad Q_B=\sum_{x:\,B\subset A(x)} p_{A(x)\setminus B}^2,
\]
with `W_B=alpha! prod_{e in B} p_e^2(2^{alpha_e}-1)`. The companion display wrote `rho_B = <v_B,K_B v_B>/||v_B||^2`; if `||v_B||^2` is the sign-grouped norm this is inconsistent, and `rho_B` must be `q_B/Q_B`. Exact witness (`n'=4`, aligned transverse pair, `alpha=(1,1)`, `B={0,1}`): `v_B(--)=v_B(++)=32`, so `||v_B||^2=2048`, `Q_B=64`, `q_B=4096`, `W_B=1/16`; then `W_B q_B=256` (equals the total numerator), `W_B Q_B=4` (denominator contribution), while `W_B Q_B(q_B/||v_B||^2)=8`.

The companion statement that a termwise `B` bound fails is correct. Exact witness: `n'=6`, two aligned parallel paths transversely shifted by 2, `alpha=(1,1)`, `B={0,1}`. Then `v_B(--)=v_B(++)=144` and `K_B` has all entries `+1` on this support, so `q_B=144\cdot 288=82944`; `Q_B=288`; hence `q_B/(n'^3 Q_B)=4/3>1`. The single-edge `B={0}`, `B={1}` terms have `q_B=0` and `Q_B=216`, `W_B Q_B=54` each. Total `sum W_B q_B=5184`, `sum W_B Q_B=54+54+18=126`, giving `R_coh/n'^3 = 5184/(126*216) = 4/21`, in agreement with direct Gram evaluation. Thus the single-`B` excess is balanced by zero-numerator single-edge terms; Theorem 1 proves the global inequality without requiring termwise control.

Independently rechecked exact values: aligned transverse pair `R_coh/n'^3 = 1/11, 4/21, 9/34` at `n'=4,6,8`; cross-`A` coupling value `+1/8`; collinear pair equality `R_coh=n'^3`; single-path `He_m` formula.

## 6. Consumer bridge, reproducibility, and status

- **Conditional consumer chain (unchanged, `PROVED-CONDITIONAL`).** In the product-Gaussian model the proved bound is `R_coh<=n'^3` (sharp constant `1`). Coupled with a uniform fibre margin `alpha_D=O(1)` it gives `kappa<=alpha_D/n'` and dyadic summability of the `M2` input; without a Wilson-specific proof of `(W)`/coherence or of `alpha_D`, this remains conditional. Actual 4D SU(2) Wilson all-`g`/all-order coherence and every Wall-condition input are `OPEN`.
- **Transferable abstract statement.** Theorem 1 applies to any cut-state coherence system whose Gram is a product covariance of cylinder events and whose cut-sign capacities are at most `1`; geometry only enters through the `n'^3` anchor count. It does not by itself apply to non-Gaussian Wilson leakage, whose `w_x` is not a covariance of indicator events.
- **Reproducibility.** `checks.py` runs under pure Python 3 stdlib and exits with `CHECKS PASSED: 506 assertions` (`checks.log`). It verifies: the Gram formula by exact fine Hermite expansion; the exact identity `R/n'^3 = Var/sum x Var` and the bound on geometric cases (`n'=4,6`, single paths, aligned/collinear pairs, stars, L-shapes, random supports); exact collinear equality; aligned-pair values; the abstract inequality on random feasible weights; the normalization and per-term witnesses above; and the general-`g` weighted-average identity.
- **Status ledger.** Theorem 1 and product-Gaussian `R_coh<=n'^3` with sharp `C_*^{prodG}=1`: `PROVED`. Sign-kernel display normalization and per-term excess: `COUNTEREXAMPLE` to the printed normalization/termwise reading. Actual Wilson coherence, weighted coherence, fibre margin, `M2`, `H2`, mass gap: `OPEN`.

*No external material was copied. Internal inputs: companion product-Gaussian Gram audit and prior product-Gaussian coherence testbed notes, all exact algebra re-derived and independently checked here.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
