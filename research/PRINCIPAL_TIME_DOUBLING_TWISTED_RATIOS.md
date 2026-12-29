# Time-doubling moment inequality and the `delta^2` strict-margin reduction for principal-box twisted ratios and neutral trace

**Public candidate - principal theme.** This note proves an unconditional finite-volume moment inequality for the normalized positive Wilson transfer operator, `theta(2T) <= theta(T)^2`, and uses it to sharpen the strict-margin reduction of the cubic principal-box twisted ratios and neutral trace of 4D SU(2) Wilson theory from `delta = e^{1/8192}-1` to `delta^2 = (e^{1/8192}-1)^2` on time-doubled hypercubic boxes. The reduction needs no external contraction inequality (the inherited contraction inequality is recovered as a corollary), and at the new margin the uniform single-rectangle certificate is restored for every spanning twist set. Sharpness in the strictly positive cubic kernel class and the exact critical margin are proved. A box-identification gap in the inherited `17s` reduction is recorded. Actual-Wilson principal-box values remain open.

## Summary

- **Exact dictionary.** On a cubic spatial torus `(2T)^3` at coupling `beta`, let `R` be the normalized positive self-adjoint Wilson transfer operator and `theta_T := Tr(R^T)-1`. With `z_T := Z_{0,T}-1`, `r_{k,T} := Tr(C_k R^T)/Tr(R^T)`, `d_{k,T} := 1-r_{k,T}`, `D_T := sum_{k!=0} d_{k,T} = 3d_1+3d_2+d_3` under cubic symmetry, Walsh inversion gives `p_flux = D_T/8`, `theta_T = (8z_T+D_T)/(8-D_T)`, and for `delta_x = e^x-1`: `log Tr(R^T) <= x` iff `z_T + (1+delta_x)D_T/8 <= delta_x`.
- **Time-doubling theorem (unconditional).** For every finite volume and integers `T>=1, m>=1`, `theta_{mT} <= theta_T^m`; in particular `theta_{2T} <= theta_T^2` with equality iff at most one excited eigenvalue is nonzero. In twisted data, `(8 z_{2T}+D_{2T})/(8-D_{2T}) <= [(8 z_T+D_T)/(8-D_T)]^2`.
- **Sharp strict-margin reduction.** Assume the principal-box tuned-box bound `(T)`: `log Tr(R_{N,s}^{T_N}) <= 1/8192` for all large `N` on principal cubic boxes `(2T_N)^3 x T_N`, `T_N = floor(Ns)`. Then on the time-doubled 4D hypercubic boxes `(2T_N)^4` (same coupling and spatial torus, time `2T_N`): `theta_{2T_N} <= delta^2`, with `delta = e^{1/8192}-1` and `delta^2 = 1.490298031278399819e-8`, so `log Tr(R^{2T_N}) <= q_* := log(1+delta^2) = 1.490298020173458820e-8`, and the exact linear inequality `z_N + (1+delta^2)(3d_1+3d_2+d_3)/8 <= delta^2` holds. This is a factor `4645.55` tighter in `delta` than the previous strict-margin level `delta_q = 6.923257585181023e-5` (`q = 2^34/63^8`) and `8191.50` tighter than the boundary level `delta` on `(2T_N)^4`; no quoted input is used.
- **Conditional quantitative bounds and repaired uniform rectangle.** At the hypercubic boxes, `z_N <= delta^2`, `p_flux <= P_2 := delta^2/(1+delta^2) = 1.490298009068517930e-8`, `d_1,d_3 <= 2P_2 = 2.980596018137035860e-8`, `d_2 <= 4P_2/3 = 1.987064012091357240e-8`. Setting `A = delta^2` and `eps = 2P_2` gives `z_N<=A` and `d_k<=eps` for all seven twists, and `eps <= (delta-A)/(K_S(1+delta))` for every spanning twist set `S` (`K_S in {3/2,5/4,1,7/8}`), with worst-case ratio `4.88356e-4` at `K_S=3/2`. Thus the uniform single-rectangle certificate, which failed at the previous q-level, holds at the optimal margin for every spanning `S`.
- **Contraction inequality as a corollary.** The inherited fixed-box contraction inequality `X(T_1) < u_0^{T_1/(2T_0)}/64`, `u_0=32/63`, at fixed spatial torus `(2T_0)^3`, follows from `theta_{T_1} <= delta^{T_1/T_0}` and `delta < sqrt(u_0)/64`.
- **Sharpness and exact critical margin (positive cubic kernel class, not actual Wilson).** The strictly positive cubic kernel with Walsh spectrum `{1,lam,0,...}` attains `theta_{2T}=theta_T^2` and admits strictly positive `T'`-th roots for every `T'`; at `lam=delta^{1/T}` it attains `theta_T=delta`, `theta_{2T}=delta^2`. For a uniform level `theta<=delta_s`, uniform single-rectangle recovery at c-level constants is possible for a spanning `S` iff `delta_s <= delta_crit(K_S) := (-B+sqrt(B^2+4delta))/2`, `B=1+2K_S(1+delta)-delta`; numerically `delta_crit(3/2)=3.051734527422437877e-5`, `delta_crit(7/8)=4.438971952302337859e-5`. Hence `delta^2 < delta_crit(3/2)` (all spanning sets work) while the previous level `delta_q > delta_crit(7/8)` (no spanning set works; alternating neutral/singlet-flux kernels give ratio `1.55963 delta > delta`). The boundary kernel at `log Tr(R^T)=1/8192` (`z=0`, `d_1=d_3=2delta/(1+delta)`, `d_2=0`) fails the rectangle for every spanning `S`.
- **Box-identification correction.** In the inherited `17s` reduction, the contraction inequality bounds the **same-spatial-torus** time-extended box `(2T_0)^3 x T_1`, whereas the rescaled principal box is `(2T_1)^3 x T_1` with spatial side `2T_1 != 2T_0`. The step identifying the two is not justified; the stated equivalence of the principal-box bound with a q-level bound at a rescaled principal box is withdrawn. The contraction inequality itself is true (proved here).
- **Open.** The actual-Wilson principal-box input `(T)` at one fixed `s`, and actual values of `z_N`, `r_{k,N}` and the twisted ratios at principal boxes, remain open. No reduced-model, kernel-class or hypercubic consequence is claimed as a principal-box value.

## Exact statements

### Dictionary

Let `Lambda = (2T)^3` be a cubic spatial torus at coupling `beta`, `R` the normalized positive self-adjoint Wilson transfer operator with spectrum `1 > lambda_1 >= lambda_2 >= ... >= 0`, `C_k` the center-twist unitaries (`k in F_2^3\{0}`), `Pi_e = 8^{-1} sum_k chi_e(k) C_k`, and for integer `T>=1`:
`Z_{e,T}=Tr(Pi_e R^T)>=0`, `Z_T=Tr(R^T)=1+theta_T`, `theta_T=sum_{j>=1} lambda_j^T`, `p_{e,T}=Z_{e,T}/Z_T`, `z_T=Z_{0,T}-1`, `r_{k,T}=Tr(C_k R^T)/Z_T`, `d_{k,T}=1-r_{k,T}`, `D_T=sum_{k!=0}d_{k,T}`.
Then `p_e=8^{-1}sum_k chi_e(k) r_k`, `p_flux=D_T/8`, `theta_T=(8z_T+D_T)/(8-D_T)`, and for `delta_x=e^x-1`, `log Tr(R^T)<=x` iff `z_T+(1+delta_x)D_T/8<=delta_x`. Under cubic symmetry the three twist classes satisfy `D_T=3d_1+3d_2+d_3`, with the exact cubic orbit dictionary.

### Theorem 1 (unconditional finite-volume moment doubling)

For every finite volume and integers `T>=1, m>=1`, `theta_{mT} <= theta_T^m`. For `m>=2`, equality holds iff at most one excited eigenvalue is nonzero. In particular
`theta_{2T} <= theta_T^2`, equivalently `(8z_{2T}+D_{2T})/(8-D_{2T}) <= [(8z_T+D_T)/(8-D_T)]^2`.

*Proof.* Put `a_j=lambda_j^T in [0,1]`. The multinomial expansion of `(sum_j a_j)^m` contains every diagonal term `a_j^m` with coefficient 1 and only nonnegative cross terms, so `sum_j a_j^m <= (sum_j a_j)^m`. Equality with `m>=2` forces all cross terms `a_i a_j` (`i<j`) to vanish. Apply the dictionary. `square`

### Theorem 2 (strict-margin reduction at `delta^2` on hypercubic boxes)

Let `delta=e^{1/8192}-1`, `delta^2=1.490298031278399819e-8`, `q_*=log(1+delta^2)=1.490298020173458820e-8`, `P_2=delta^2/(1+delta^2)`. Assume `(T)`: there are `s>0` and `N_0` such that for all `N>=N_0` with `T_N=floor(Ns)>=3`, the principal cubic box `(2T_N)^3 x T_N` has `log Tr(R_{N,s}^{T_N}) <= 1/8192`. Then on the time-doubled hypercubic box `(2T_N)^4` (same coupling, same spatial torus, time `2T_N`), for all such `N`:
1. `theta_{2T_N} <= theta_{T_N}^2 <= delta^2` and `log Tr(R_{N,s}^{2T_N}) <= q_* < 1/8192`;
2. `z_N + (1+delta^2)(3d_1+3d_2+d_3)/8 <= delta^2`, and equivalently `theta_{2T_N} <= delta^2`;
3. `z_N<=delta^2`, `p_flux<=P_2`, `d_1,d_3<=2P_2`, `d_2<=4P_2/3`;
4. for `0<=A<=delta^2` and every spanning `S`, `r_k >= 1-(delta^2-A)/(K_S(1+delta^2))` for `k in S`, with `K_S in {3/2,5/4,1,7/8}`; at `A=0` the cubic ladder is
   `r_min=0.9999999701940398186 < r_c=0.9999999801293598791 < r_all=0.9999999829680227535 < r_13=0.9999999850970199093 < r_23=0.9999999880776159275 < r_1c=0.9999999900646799395 < 1` (with `r_min=1-2P_2`, `r_c=1-4P_2/3`, `r_all=1-8P_2/7`, `r_13=1-P_2`, `r_23=1-4P_2/5`, `r_1c=1-2P_2/3`).
All bounds are sharp in the strictly positive cubic center-graded kernel class at `log Tr=q_*`.

*Proof.* `(T)` gives `theta_{T_N}<=delta`; Theorem 1 gives `theta_{2T_N}<=delta^2`. Then `log(1+theta_{2T_N})<=log(1+delta^2)=q_*` and the dictionary at `x=q_*` gives 2. From 2 and `z>=0`, `p_flux=(3d_1+3d_2+d_3)/8<=P_2`; the cubic simplex formulas give 3. LP duality gives `p_flux<=K_S max_{k in S}d_k` and 4. Sharpness: the LP boundary kernels at flux `P_2` (with the neutral block at trace `1+A`) attain the thresholds, and the equality kernel below attains `theta_T=delta`, `theta_{2T}=delta^2`. `square`

### Theorem 3 (uniform single-rectangle recovery)

Under `(T)`, at the time-doubled hypercubic boxes `A=delta^2`, `eps=2P_2` satisfy `z_N<=A`, `d_k<=eps` for all seven twists, and `eps<=(delta-A)/(K_S(1+delta))` for every spanning `S`, with worst-case ratio `(delta^2+2K_S(1+delta)P_2)/delta <= 4.883557570173889299e-4` at `K_S=3/2`. (The inequality is `2K_S(1+delta)delta^2 < (delta-delta^2)(1+delta^2)`, with left side at most `3(1+delta)delta^2 ≈ 4.47e-8` and right side `≈ 1.22e-4`.) At the previous strict-margin level `delta_q=6.923257585181023039e-5` (`q=2^34/63^8`), the alternating neutral/singlet-flux sequence shows no spanning `S` admits such a rectangle, because `delta_q > delta_crit(7/8)`.

### Theorem 4 (contraction inequality)

If the box `(2T_0)^3 x T_0`, `T_0>=3`, has `log Tr(R^{T_0})<=1/8192`, then for every integer `T_1>=T_0`, on the same spatial torus `(2T_0)^3` and same coupling, `log Tr(R^{T_1}) < u_0^{T_1/(2T_0)}/64` with `u_0=32/63`. Proof: `theta_{T_0}<=delta`; Theorem 1 gives `theta_{T_1}<=delta^{T_1/T_0}`; `(64delta)^2<32/63` gives `delta^{T_1/T_0}<=u_0^{T_1/(2T_0)}/64`, and `log(1+theta)<theta`.

### Theorem 5 (sharpness and exact critical margin, positive cubic kernel class)

(a) The 8x8 kernel `K(lam)_{x,y}=(1+lam chi_{111}(x xor y))/8` (`0<lam<1`) is strictly positive, symmetric, row-stochastic, cubic-invariant, with Walsh spectrum `{1,lam,0,...}`, `K(lam)^m=K(lam^m)`, and at time depth `T` has `z=0`, `p_{111}=lam^T/(1+lam^T)`, `theta_T=lam^T`. Hence `theta_{2T}=theta_T^2` (equality in Theorem 1), `K(lam^{1/T'})` is a strictly positive `T'`-th root for every `T'`, and at `lam=delta^{1/T}` it attains `theta_T=delta` and `theta_{2T}=delta^2`; no smaller constant than `delta^2` can follow from `theta_T<=delta` in this class.

(b) Every spanning `S` contains an odd-weight twist. For `0<delta_s<delta`, the alternating kernels `G(delta_s^{1/T})` on `F_2^3 x {0,1}` with entries `(1/16)(1+delta_s^{1/T}(-1)^{i+j})` (`z_T=delta_s`, `d_k=0`) and `K(delta_s^{1/T})` (`z_T=0`, `d_1=d_3=2delta_s/(1+delta_s)`) both have `theta_T=delta_s`, strictly positive `T'`-th roots for every `T'`, and force `A>=delta_s`, `eps>=2delta_s/(1+delta_s)`. Hence uniform single-rectangle recovery at c-level constants for spanning `S` is possible iff `delta_s + 2K_S(1+delta)delta_s/(1+delta_s) <= delta`, i.e. `delta_s <= delta_crit(K_S)=(-B+sqrt(B^2+4delta))/2`, `B=1+2K_S(1+delta)-delta`. Numerically `delta_crit(3/2)=3.051734527422437877e-5`, `delta_crit(7/8)=4.438971952302337859e-5`; thus `delta^2=1.490298031278399819e-8 < delta_crit(3/2)`, while `delta_q=6.923257585181023039e-5 > delta_crit(7/8)` with direct obstruction ratio `1.559628718913347401 > 1`. At the boundary `delta_s=delta`, the kernel `K(delta^{1/T})` at `log Tr=1/8192` fails the rectangle for every spanning `S`.

### Correction to the inherited `17s` box identification

The inherited reduction applies the contraction inequality with `T_0=floor(Ns)`, `T_1=floor(17Ns)` and identifies the resulting trace with the trace on the rescaled principal box `(2T_1)^3 x T_1`. The contraction inequality controls only the same spatial torus `(2T_0)^3` with increased time `T_1` (a box of aspect `2:2:2:17`), not the larger spatial torus `(2T_1)^3`. Hence the implication from a principal-box bound to a q-level bound at a rescaled principal box is not established as written and is withdrawn; the valid outputs are the same-torus time-extended bound `(2T_0)^3 x T_1` (and Theorem 4), or the hypercubic box `(2T_0)^4` of Theorem 2. The contraction inequality itself is true and proved above.

## Scope and reproducibility

Theorem 1 is an unconditional finite-volume actual-Wilson identity under standard reflection positivity (normalized positive self-adjoint transfer operator with spectrum in `[0,1]` and simple Perron eigenvalue 1). Theorems 2 and 3 are conditional on the open principal-box bound `(T)`. Theorem 5 and the alternating kernels concern strictly positive symmetric cubic center-graded kernels, not actual 4D Wilson transfer matrices. Actual-Wilson principal-box values (`z_N`, `r_{k,N}`, `(T)`) remain open; the exact failing lemma is the principal-box bound `(T)` at one fixed `s`.

A self-contained pure-standard-library check script verifies all constants with exact rational/Taylor brackets, all identities on random rational data, the moment inequality on spectra and exact positive matrices, the LP table for all 127 twist subsets (obtained independently by exact rational vertex enumeration: `K=3/2` x28, `5/4` x28, `1` x35, `7/8` x1, blind x35; cubic table `{1}->3/2`, `{2},{3}` blind, `{1,2},{1,3}->1`, `{2,3}->5/4`, all seven `->7/8`), the sharpness kernels, the critical-margin brackets, the contraction corollary, and the box-identification audit: `81 checks passed, 0 failed`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
