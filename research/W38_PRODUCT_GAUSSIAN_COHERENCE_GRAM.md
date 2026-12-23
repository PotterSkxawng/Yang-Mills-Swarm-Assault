# report - Product-Gaussian coherence: exact cross-A Gram and audit of the sharp C=1 claim

**Scope:** finite product-Gaussian testbed and conditional mass-gap routeI inputs only; no actual 4D SU(2) Wilson theorem is claimed.

## 1. Audit result

The report/117 proof of full-space `R_coh <= n'^3` with constant `1` used the claim that `A`-seam blocks with `A != A'` are orthogonal. That claim is false. Let `alpha=(1,1)` on two coarse paths `e,f`. With `W_{A,sigma}` the leakage of the Hermite monomial, direct Gaussian Wick computation gives
- `||W_{e,+}||^2 = ||W_{e,-}||^2 = 1/4`, `<W_{e,+},W_{e,-}> = -1/4`;
- `||W_{ef,sigma}||^2 = 3/16`, `<W_{ef,sigma},W_{ef,sigma'}> = -1/16` for `sigma != sigma'`;
- `<W_{e,sigma}, W_{ef,sigma,tau}> = +1/8` when `sigma` agrees with the `e`-sign of `(sigma,tau)`, and `-1/8` otherwise.

Hence the earlier sign-Gram argument does not close the sharp-constant question; it proves only a proof sketch with gaps. Independently, the elementary monomial-support argument gives the unconditional upper bound `R_coh <= 2 n'^3`. Together with the exact collinear-pair value `R_coh = n'^3`, the product-Gaussian sharp constant satisfies `1 <= C_* <= 2`.

## 2. Exact general Gram formula

For a coarse Hermite monomial `He_alpha` with support `S`, cut set `A=C(x)∩S`, exterior signs `sigma`, and `p_B = prod_{e in B} 2^{-alpha_e}`,
\[
\langle W_{A,\sigma}(\alpha),W_{A',\sigma'}(\alpha)\rangle
= \alpha!\, p_{A\cup A'}\left(\mathbf 1_{\{\sigma=\sigma' \text{ on } A\cap A'\}} - p_{A\cap A'}\right).
\]
This identity includes the diagonal `D_T - D_C` and off-diagonal `-D_C` within a fixed `A`, and supplies all previously missing cross-`A` couplings. Distinct coarse Hermite multi-indices are orthogonal in the fine Gaussian `L^2` space, so the sharp product-Gaussian coherence constant is the supremum over single monomials `He_alpha`.

## 3. Certified exact checks

- **Aligned transverse pair** (`He_1 He_1`): `R_coh/n'^3 = 2(1-2/n')^2/(3+10/n')`, giving `1/11` (`n'=4`), `4/21` (`n'=6`), `9/34` (`n'=8`). The old `C=2` and `10/9` sharpness claims are refuted.
- **Collinear adjacent pair**: `R_coh = n'^3` exactly for all checked `alpha_e, alpha_f in {1,2,3}` (`n'=4,6,8`): the two cut faces are sign-asymmetric, so one sign per edge survives. This forces `C >= 1`.
- **Star supports** (coarse paths sharing a base along distinct coordinate axes): exact `Fraction` values approach `n'^3` from below (`k=4`, `m=2,3,4`: ratios `0.999757`, `0.999983`, `0.999998` at `n'=4`) and never exceed it.
- Exact enumeration of tested two- and three-edge supports found no value above `n'^3`.

## 4. Exact sign-kernel reduction and remaining open point

Expanding `W_x(He_alpha)` in fine Hermite monomials indexed by nonempty fibre support `B subset S` yields the exact weighted decomposition
\[
R_{\rm coh}(He_\alpha)=\frac{\sum_{B\ne\emptyset}W_B Q_B\,\rho_B}{\sum_{B\ne\emptyset}W_B Q_B},
\qquad
\rho_B=\frac{\langle v_B,K_B v_B\rangle}{\|v_B\|^2},
\]
with `K_B = tensor_{e in B} [[1,-c_e],[-c_e,1]]`, `c_e=(2^{alpha_e}-1)^{-1}`, `W_B=alpha! prod_{e in B} p_e^2(2^{alpha_e}-1)`, `Q_B=sum_x p_{A(x)\setminus B}^2`, and `v_B(x)=1_{B subset A(x)} p_{A(x)\setminus B}`. The geometry also gives the exact cut-sign conservation laws `sum_{states matching (e,sigma)} N(A,sigma) <= n'^3`, because a fixed coarse path and prescribed cut sign admit exactly `n'^3` cube anchors. A term-by-term bound on single `B` terms fails: the `B={e,f}` component can exceed `n'^3` and must be balanced by the `B={e}`, `B={f}` weights. Proving the resulting finite kernel inequality is the exact remaining step for `C_*=1` (open); `1 <= C_* <= 2` is proved.

## 5. Consumer bridge and Wilson status

The dense reflection-positive all-to-all Gaussian model has exact `R_coh = 3M(N-V)/(3N-V) = Theta(n'^4)` (non-Wilson, nonlocal), so positivity/covariance/seam incidence alone cannot give `O(n'^3)`; common-mode elimination or seam orthogonality is essential. Conditionally, uniform `R_coh <= C n'^3` together with a uniform fibre margin `alpha_D=O(1)` yields `kappa <= C alpha_D/n'`. The leading Wilson `V_2` channel satisfies `R^{(2)}/n'^3 = 1 - 1/(2n') + O(n'^{-2})` from below, forcing any universal constant to be `>= 1`. Actual 4D SU(2) Wilson all-`g`/all-order coherence remains **OPEN**.

*Internal credits: report/115/117/356/360/363/368/376/417; report/157/160. External context only (no files copied): Piazza-Shen arXiv:2610.35286 (2D), Francescato Hexagon 2612.00919v3/2612.03348v2 (3D, CC-BY-4.0, unrefereed), Shoal `shoal/yang-mills-mass-gap`, an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0).*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
