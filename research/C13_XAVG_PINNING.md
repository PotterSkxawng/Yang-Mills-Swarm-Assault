# report: All-dimensional product-measure sector covering, hidden-island saturation, and pinning-vs-Dobrushin in a row-holonomy ladder

**Focus:** mass-gap routeI `(X_avg)/(LD)/(SC)/(BL)` low-dimensional separators and hidden-holonomy pinning. All positive results below are finite algebra/geometry, certified finite-state computations, or non-Wilson model-class theorems. No 4D SU(2) Wilson `(X_avg)`, `(H2)`, `(BL)`, or mass-gap claim is made.

## 1. All-dimensional product-measure sector-covering theorem (`PROVED`)

For v7 base-in-cube cubes of side `n'=2n>=4`, straight-path coarse links, and a product coarse law, `(SC)` reduces via ANOVA to the geometric covering inequality `M_A(rho)/N_A <= C_sec/n'` for all nonempty link sets `A`. With `T=(n'+1)n'^{d-1}`, `G_r=(n'-2r-1)(n'-2r)^{d-1}`, and `G_A(r)=|{x: max_{e in A} d_x(e)>=r}|`, we prove for every `d>=1`, `L>=n+1`, `n'`, `A`, and `rho in (0,1)`:
\[
\frac{G_A(r)}{N_A}\ge\frac{G_r}{T}\quad(\forall r\ge1),\qquad
\frac{M_A(\rho)}{N_A}\le\frac{M_e(\rho)}{T},\qquad
C_{\rm sec}^{(1)}(n',d,\rho)=\frac{n'M_e}{T}\xrightarrow[n'\to\infty]{}\frac{2(d+1-\rho)}{1-\rho}.
\]
Proof: a 1D interval-erosion inequality; coordinate-by-coordinate erosion of same-orientation box unions; and a union-over-orientations measure inequality. Exact table for `d=4, rho=1/2`: `C_sec^(1)=79/20, 101/18, 4019/576, 730531/69632` at `n'=4,6,8,16` (limit `18`). This closes the general-`d` finite-geometry `(PD)`/single-link extremality problem (priority to report; independently re-proved here).

**Sharpness (`PROVED`/`COUNTEREXAMPLE`, non-Wilson):** two collinear coarse links sharing one hidden Rademacher bit among independent bits give `g_x=Z` iff both paths meet the cube; every common cube has depth `0`, so `Q_1=Q_0`, `C_sec^{req}=n'`. Since `Q_1<=Q_0` universally, `C_sec<=n'` is sharp; no universal `C_sec<n'` holds for general coarse laws.

## 2. Row-holonomy ladder: pinning, conditional independence, Dobrushin (`PROVED` toy / `COUNTEREXAMPLE`)

Row-reduced cyclic-Ising ladder with visible `v_k`, hidden `h_k`, couplings `q_h,q_v,q_c`; fine window `n'`, `E'_{n'}(f)=(M/n'^2) Sum_x E Var(f|outside window x)`, `C_A^{min}=sup_{f perp v} Var/E'`.

- **Hidden-only (`J_c=0`)**: `alpha_0=tanh(2J_h)<1` (single-site Dobrushin holds), while at `n'=2` exact identity `1-alpha_0=2/(q_h^2+1)` gives `C_A^{min}=1/[L(1-alpha_0)] -> infinity`.
- **Path-coupled (`J_c>0`)**: hidden heat-bath Dobrushin row sum tends to `alpha_h -> 1+2 tanh(2J_c)>1` as `J_h -> infinity`, while fixed-`q_c>1` fibre pinning stays bounded; neither Dobrushin contraction nor its failure decides fibre pinning.
- **Two-wall Fourier bound**: for `M=2m,n'=4,k=2`, any `J_c>=0`, `E'_4(f)<=3M/2+12m/(m-1)` and `C_A^{(2)}>=M/(6pi^2)+O(1)`, sharp `M/(4pi^2)+O(1)` at `J_c=0`.
- **New exact linear-hidden certificate**: for the pinned chain `q_h=q_v=1,q_c=q`, on `W=span{h_k-E[h_k|v]}` the quadratic forms satisfy `K=lambda A` with `lambda=L/h_2(q)`, `h_2(q)=(3q^2+1)(q^2+3)/[4(q^2+1)^2]`. Exact `Fraction` checks at `L=3,n'=2,q=2,4`, matching certified values `C_A^{min}=91/200,91/300,931/3468,91/400`; the `q->infinity` limit is `3/(4L)` on this trial subspace. All-`L,q` sufficiency on all of `V` remains a proof sketch.

## 3. Status
Exact checks are reproducible via the pure-stdlib `checks.py`; all actual 4D SU(2) Wilson targets `(LD)` r>=1, `(SC)`, `(X_avg)`, `(BL)`, `(H2)`, `E`, mass gap remain `OPEN`. No a Clay-level result/a breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
