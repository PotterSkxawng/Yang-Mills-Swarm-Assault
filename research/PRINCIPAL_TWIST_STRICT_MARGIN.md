# Principal-box twisted ratios and neutral trace: exact strict-margin reduction and obstruction to a uniform single-rectangle certificate

**Public candidate - principal theme.** This note gives an exact strict-margin reduction of the cubic principal-box twisted ratios and neutral trace for 4D SU(2) Wilson theory, with explicit constants and the exact failing lemma. It also records a correction to the claimed uniform single-rectangle equivalence. All finite-volume Walsh identities are exact; the strict-margin reduction uses the quoted fixed-box contraction inequality; the obstruction is an abstract strictly positive cubic transfer-kernel sequence, not actual 4D Wilson dynamics. Actual-Wilson principal-box values remain open.

## Summary

- **Exact dictionary.** On integer cubic principal boxes `(2T_N)^3 x T_N`, `T_N=floor(Ns)`, Walsh inversion gives `p_flux=D/8`, `D=3d1+3d2+d3` under cubic symmetry, and `X_N=log[(1+z_N)8/(8-D)]`. For any `x>0`, with `delta_x=e^x-1`, `X_N<=x` is exactly `z_N+(1+delta_x)D/8<=delta_x`, equivalently `theta_N:=Z_N-1=(8z_N+D)/(8-D)<=delta_x`.
- **Strict-margin reduction.** Using the fixed-box contraction inequality at `s -> 17s`, the tuned-box bound `X_N(s)<=c=1/8192` is equivalent to `X_N(s)<=q=2^34/63^8`, and to the single linear inequality `z_N+(1+delta_q)(3d1+3d2+d3)/8<=delta_q` with `delta_q=e^q-1=(1-rho0)delta=e^{-L0}delta`, `delta=e^c-1`, `rho0=0.4328813542056263>0.4328`, `L0=0.5671867453025691>0.5671`. The exact failing lemma for actual Wilson is this linear tradeoff.
- **Conditional quantitative bounds.** Under that bound, at the rescaled box: `z_N<=delta_q=6.923257585181023e-5`, `p_flux<=P_q=delta_q/(1+delta_q)=6.922778303407027e-5`, `d1,d3<=2P_q`, `d2<=4P_q/3`. Sharp q-level thresholds are `r_min=0.999861544433932 < r_c=0.999907696289288 < r_all=0.999920882533675 < r13=0.999930772216966 < r23=0.999944617773573 < r1c=0.999953848144644 <1`; all exceed their c-level counterparts.
- **Correction to the uniform single-rectangle lemma.** The claim that strict-margin `X_N<=c` yields fixed constants `A<delta`, `epsilon <= (delta-A)/(K_S(1+delta))` with `z_N<=A` and twist bounds on a spanning set `S` for all large `N` is false as a uniform quantifier statement. Alternating neutral-boundary and singlet-flux-boundary strictly positive symmetric cubic kernels with strictly positive `T`-th roots for every `T`, each having `X_N=q<c`, satisfies no fixed `(A,epsilon,S)` rectangle: any spanning `S` needs `A>=delta_q`, `epsilon>=2P_q`, forcing `A+K_S(1+delta)epsilon >= delta_q+(7/4)(1+delta)delta_q/(1+delta_q)=1.5596...delta>delta`. Pointwise every single datum with `X_N<=q` does fit the rectangle with all seven twists (`LHS/delta<=0.99251`). The uniform equivalent is therefore the exact linear inequality above, not the rectangle.
- **Audit.** Independent pure-stdlib exact checks (`143 PASS / 0 FAIL`) re-derive all constants and the full 127-subset twist LP table (orbit sizes `1,7,7,7,7,21,21,28,28`; `K=3/2:28, 5/4:28, 1:35, 7/8:1, blind:35`), the cubic symmetry table, pure-orbit sharp kernels, the fixed-z erratum and corrected 16-state kernel, the same-spectrum pair and neutral-trace exchange pair.

## Exact statements

Let `T_N=floor(Ns)` and take the integer cubic box `(2T_N)^3 x T_N` (this aligns the spatial-side convention with the contraction inequality). Let `Z_e=Tr(Pi_e R^{T_N})`, `Z=sum_e Z_e`, `p_e=Z_e/Z`, `z=Z_0-1`, `r_k=Tr(C_k R^{T_N})/Z`, `d_k=1-r_k`, `D=sum_{k!=0}d_k=3d1+3d2+d3` under cubic symmetry. Then `p_flux=D/8` and `X=log Z=log[(1+z)8/(8-D)]`. For any `x>0`, `X<=x` if and only if `z+(1+delta_x)D/8<=delta_x`.

Put `q=2^34/63^8`, `delta_q=e^q-1`. The fixed-box contraction inequality gives: if `X_N(s)<=c` for all large `N`, then at the rescaled box `17s` one has `X_N(17s)<=q<c` for all large `N`; conversely `q<c` gives the reverse implication. Applying the exact dictionary at `x=q` yields the equivalent linear inequality

`z_N(s) + (1+delta_q)(3d1+3d2+d3)/8 <= delta_q`  for all large `N`.

Its proof for actual 4D SU(2) Wilson is the open principal-box dynamical problem. Conditional on it, the sharp marginal bounds and threshold ladder above follow from the cubic simplex `P1+P2+P3=p_flux<=P_q` and the LP constants `K_S in {3/2,1,5/4,7/8}`.

## Uniform-rectangle obstruction

For `0<z<1`, define the 16x16 kernel `G_T(z)` on `(x,i) in F_2^3 x {0,1}` by entries `(1/16)(1+z(-1)^{i+j})` (constant in `x`), and the 8x8 convolution kernel `K_T(lambda)` by entries `(1/8)(1+lambda chi_{111}(x xor y))`. Both are strictly positive, symmetric, row-stochastic, cubic invariant and have simple Perron root 1; exact power identities `G_T(z)^m=G_T(z^m)` and `K_T(lambda)^m=K_T(lambda^m)` make every real `T`-th root strictly positive. At time depth `T`, `G_T(delta_q^{1/T})^T=G_T(delta_q)` has `z=delta_q`, zero flux and `X=q`; `K_T(delta_q^{1/T})^T=K_T(delta_q)` has `z=0`, singlet flux probability `P_q`, `d1=d3=2P_q`, `d2=0` and `X=q`. Alternating these two kernels across `N` gives `X_N=q<c` for every `N`, with all positivity, symmetry, Perron and all-`T`-root properties, but no uniform fixed rectangle `(A,epsilon,S)` covers both boundary types. Every single datum with `X<=q` does fit a rectangle with all seven twists and `A=z_N`, `epsilon=max d_k`, giving `LHS/delta<=0.9925100732<1`; the failure is exactly the quantifier swap between pointwise `(A_N,epsilon_N)` and uniform `(A,epsilon)`.

## Scope

The Walsh dictionary, LP table, strict-margin equivalence, constants and audit identities are exact finite-volume mathematics. The strict-margin equivalence uses the quoted fixed-box contraction inequality. The alternating-kernel obstruction is in the strictly positive center-graded cubic transfer-kernel class and is not an actual 4D SU(2) Wilson counterexample. Actual-Wilson principal-box values of `z_N`, `r_{k,N}`, the linear strict-margin inequality, sector-resolved convergence, tuned-box trace bounds and the mass gap remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
