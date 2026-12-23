# report - B1 Breach-Direct, Opening 16: Direct `X_avg` via `(LD)+(SC)`

**Slot:** report (B1 Breach-Direct). **Wave:** report. **Date:** 2026-12-23.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson `(LD)`, `(SC)`, `(X_avg)`, `(BL)` remain `OPEN` at every `β_W>0` and along tuning. No top-tier/a candidate result/Clay claim.** All non-Wilson testbeds below are labelled as such.
2. **New `PROVED` theorem (d=1 product-measure sector covering, all subsets, all legal aspects).** In the faithful v7 base-in-cube geometry, for product coarse measures on a 1D torus, **single-link is exactly extremal** for `(SC)`:
   \[
   C_{\rm sec}(A)\le C_{\rm sec}(\{e\})=\frac{n'M_e}{T}
   \quad\text{for every nonempty link set }A,
   \]
   with exact `T=(n'+1)`, `G_r=n'-2r-1`, `M_e=T-(1-\rho)\sum_{r\ge1}G_r\rho^{r-1}`. Proof: tail-sum identity plus a 1D interval-erosion union inequality (Lemma 2.1) applied to the intervals `T_r(e)=T(e)` eroded by `r+1` on each side. This closes the `d=1` case of the single-link extremality conjecture left `OPEN` in report/096/098/099 and report Attack A3.
3. **New `PROVED` theorem (all-`d` collinear chains).** For any `d≥2`, any aspect large enough for the chain, and `A` = `m≥2` collinear consecutive coarse links in one direction,
   \[
   \frac{G_A(r)}{N_A}-\frac{G_r}{T}
   =\frac{n'^{d-1}\cdot 4(m-1)(r+1)}
          {(n'+2m-1)(n'+1)\,T}\ge0
   \quad\text{for all }r\ge1,
   \]
   using `G_A(r)=(n'+2m-2r-3)(n'-2r)^{d-1}`, `N_A=(n'+2m-1)n'^{d-1}`. Hence single-link strictly beats every collinear chain.
4. **Pointwise density lemma `(PD)` in general `d≥2` is `OPEN`.** `(PD)`: `G_A(r)/N_A ≥ G_r/T` for all `A`, `r≥1`. It implies single-link extremality. New checks: exhaustive **all `2^8-1=255`** subsets at `d=1, L=8, n=4`; exhaustive **all `2^{18}-1=262143`** subsets at `d=2, L=3, n=2`; 60 random/structured sets at `d=4, L=4, n'=6`; 4,195 structured + 1,500 random pairs at `d=4, L=4, n'=6`; all 17,525 pairs + random subsets at `d=4, L=3, n'=2`. No counterexample; `(PD)` held in every pointwise-tested case. We do not claim `(PD)` or `d=4` extremality proved.
5. **Convention/aspect constants settled for the v7 geometry.** The faithful v7 single-link constant is
   \[
   C_{\rm sec}^{(1)}(n',d,\rho)=\frac{n'M_e}{T}
   \longrightarrow \frac{2(d+1-\rho)}{1-\rho},
   \]
   independent of torus aspect `L≥n'+4`; at `d=4, ρ=1/2` the limit is **18**, with exact values `79/20=3.95` (`n'=4`), `101/18=5.6111` (`n'=6`), `4019/576=6.9774` (`n'=8`), `730531/69632=10.4913` (`n'=16`). report's `C_d=4d` (`C_1=4`) statement uses the simplified coarse-site cube toy, not the v7 fine-cube geometry, and its own displayed limit `4d/(1-\rho)` evaluates to `8d` at `ρ=1/2`, not `4d`; it must not be used as a v7 constant. (report independently reconciles the closed-link report convention; our numbers agree with report/147.)
6. **`ERRATUM` to report §0(5)/§3.2 (independent derivation; concurrent report reports the same).** The exact 1D periodic massive-Gaussian `(SC)` witness does **not** grow like `3.3√V` and does **not** refute uniform `(SC)` in the long-correlation regime. With `N=2V`, `Q=m^2I+\Delta_{\rm cycle}`, `m^2=\gamma/V^2`, `n'=2V`,
   \[
   C_{\rm sec}(V)=\frac{2V\sum_r\rho^r(H_{V-2r}-H_{V-2r-2})}{H_V}
   \xrightarrow[V\to\infty]{}\frac{4}{1-\rho}\,
   \frac{\tanh^2(\sqrt\gamma/2)}{1-(2/\sqrt\gamma)\tanh(\sqrt\gamma/2)},
   \]
   finite in `(4/(1-\rho),12/(1-\rho))`; at `γ=1,ρ=1/2` the limit is `22.5487055974…` while finite values `11.297, 15.490, 18.599, 20.466, 21.480` (`V=8,16,32,64,128`) increase to it. Exact `Fraction` identities reproduce report's `4966/697` (`V=4`) and `11.297219…` (`V=8`).
7. **All-layer `(LD)` obstruction sharpened (`PROVED` finite-formula).** In the nonlocal constrained hidden-fibre Gaussian of report §5.1 / report §3.1 (`N=2V`, `u~N(0,I-J/N)`, `v~N(0,I)`, `c=u+v`), we derive the exact residual covariance `2I_L+b_LJ_L`, `b_L=b_0-kb_0^2/(2+b_0k)`, `b_0=-2/(3V)`, layer norms `H_{V-2r}-H_{V-2r-2}` (reproducing report's `32/15,16/5` at `V=4` and `64/33,128/55,128/45,32/9` at `V=8`), and the exact `D_x` layer ratios. The deepest layer satisfies `Σ a_r = 3(2V+1)/(2(V+1)) → 3`, `H_2→4`, `δ=1/(3V)`, so `ldr2_last ~ 3/(4V)`, and
   \[
   \max_{r}\operatorname{ldr2}_r\,\rho^{-2r}\ \ge\ \operatorname{ldr2}_{\rm last}\,\rho^{-(V-2)}
   \ \sim\ \frac{3}{4V}\rho^{-(V-2)}\xrightarrow[V\to\infty]{}\infty
   \quad\text{for every fixed }\rho\in(0,1).
   \]
   Hence `(LD)` with any fixed `ρ<1` and `n'`-uniform `C_L` fails in this nonlocal class. Taking `ρ_V=1-c/V` makes `C_L` bounded but sends `1/(1-\rho_V)` in `B_dir` to infinity; it does not help the direct route. This is not an SU(2) Wilson counterexample.
8. **rStation #2/#11 finite-matrix reproduction (`CLAIMED` external testbeds, unrefereed, no explicit licence, cite only).** We extracted the two papers' exact matrix statements and reproduced, in exact/rational and finite-difference form: Theorem 4.1 corner inequality on 300 random `SU(2)` quadruples; the four exact nonnegative circulant eigenvalues `4(1±cosτ)(1∓ρ cosτ)`, `4(1±sinτ)(1±ρ sinτ)` on a 12×12 angle grid; `V=-I` sharpness `16||X||^2`; the `π`-flux staggered-vector identity; the 2D `L=2` `SU(2)` torus Hessian `=4d|v|^2` (`127.999998` vs `128`, `h=10^{-4}`); thresholds `β_W<1/8` (#2) and `β_W<9/56` (#11, from `K_inv=1+2/7-32|β|>0`, `β_W=4|β|`); linkwise `c_e=4C_G/(4d-2)=2/(2d-1)`. These are fixed-spacing strong-coupling LSI comparators only; they give **no** input to `(LD)`, `(SC)`, `(X_avg)`, or weak coupling.
9. **Hidden-block/hidden-island `(SC)` counterexample (`COUNTEREXAMPLE`, non-Wilson toy).** For `m≥2` blocks of length `n` with i.i.d. block signs `Z_b` and `F=Σ_bZ_b`, aligned cubes give `Q_0=Q_1=m`, `λ=1`, `C_{\rm sec}=n'=2n`; exact for `m=2..5`. Extended to arbitrary aspect and `d=2` by report/147; it confirms no formal `(SC)` bound follows from product/finite-support structure without scale-`n'` mixing.

---

## 1. Objects and exact state

Notation as in report `XAVG_DIRECT.md`, report, report §1.1: fine measure `μ'`, coarse law `μ^c=c_*μ'`, cube translates `x∈X'`, `T(x)` coarse links with straight path meeting the fine cube `V'_x`, depth `d_x(e)=0` on cut paths and `=D_x(e)-1` for fully inside paths, `T_x^{≥r}={e∈T(x):d_x(e)≥r}`, conditional projections `P_{x,-1}=P_T`, `P_{x,r}=E_{μ^c}[·|c_{e∉T_x^{≥r+1}}]`, `Δ_{x,r}=P_{x,r}-P_{x,r-1}`. Then `g_x=(I-P_T)F=Σ_rΔ_{x,r}F`, `||g_x||²=Σ_r||Δ_{x,r}F||²`. With `D_x=M_x-P_T≥0`, `S=Σ_xD_x`, `A=Σ_x(I-P_T)`:
- `(X_avg) p=1`: `S≤(B/n')A`;
- `(LD)`: `||P'_x(h∘c)||≤C_Lqρ^r||h||` for all `h∈RanΔ_{x,r}`;
- `(SC)`: `Σ_{x,r}ρ^r||Δ_{x,r}F||²≤(C_sec/n')Σ_x||g_x||²` for all real `F`.

`(LD)+(SC)⇒(X_avg)` with `B_dir=C_L²q²C_sec/(1-ρ)` is `PROVED` algebra (report Thm 3.2; report; report §1.1). `q=ξ/(1-ξ)`, `ξ=9|β_W|/2<1` (SU(2)), `(BP_f)` holds in `|β_W|<64/357` (`QUOTE` v7 Thm 72(i)). Actual Wilson status: `r=0` `(LD)` `PROVED` (`C_L=1`, v7 Thm 119(i)); single-link/deep-support depth decay `PROVED` (`qξ^{D-1}`, v7 Lemma 117(ii), report); general `r≥1` `(LD)` (`(D2-op)`/`(UFD)`/`(LLD)`) is `OPEN`; Wilson `(SC)` is `OPEN`; `(X_avg)` and `(BL)` `OPEN`. Every claim in §§2-5 below concerns the geometric/sector-covering side, non-Wilson testbeds, or external comparator matrices only.

---

## 2. Product-measure sector covering `(SC)` in the v7 geometry

### 2.1 Exact geometry and tail-sum reformulation (`PROVED`/`QUOTE`)

For a coarse link `e=(u,μ)` with path bases `0,e_μ`, the set `T(e)` of fine cube starts meeting the path has size `T=(n'+1)n'^{d-1}`. For `r≥1`, `G_r:=|T_r(e)|=#\{x:d_x(e)≥r\}=(n'-2r-1)(n'-2r)^{d-1}` (zero if `2r+1>n'-1`). Therefore for any nonempty coarse-link set `A`:
\[
N_A:=|{\textstyle\bigcup_{e\in A}}T(e)|,\qquad G_A(r):=|{\textstyle\bigcup_{e\in A}}T_r(e)|=#\{x:r_A(x)\ge r\},
\]
and the tail-sum identity gives
\[
M_A(\rho):=\sum_{x\in\cup T(e)}\rho^{r_A(x)}
=N_A-(1-\rho)\sum_{r\ge1}\rho^{r-1}G_A(r),\qquad
C_{\rm sec}(A)=\frac{n'M_A(\rho)}{N_A}.
\]
For a single link `T=(n'+1)n'^{d-1}`, `M_e=T-(1-\rho)Σ_{r\ge1}G_rρ^{r-1}`, and
\[
C_{\rm sec}^{(1)}=\frac{n'M_e}{T}\to\frac{2(d+1-\rho)}{1-\rho}
\quad(n'\to\infty).
\]
Asymptotically `G_r/T=(1-2r/n')^{d-1}(1+O(1/n'))`; for fixed `ρ` only `r=O(1)` matters, giving the limit. `C_sec^{(1)}` does not depend on the torus side `L` once `L≥n'+4` (the local depth histogram has no `L`). This is the faithful v7 base-in-cube convention (`BL_COVARIANCE` §3.1; report §1; report §2.1). report's `C_d=4d` (`C_1=4`) came from its coarse-site toy `T_x={x,...,x+n-1}` on `Z_L` (no cut-path/`2n+1` geometry) and also mis-evaluated its own `4d/(1-\rho)` limit (which equals `8d` at `ρ=1/2`).

### 2.2 Pointwise density criterion and interval-erosion lemma

Call `(PD)` the statement
\[
{\rm (PD)}\qquad \frac{G_A(r)}{N_A}\ \ge\ \frac{G_r}{T}
\qquad\text{for all nonempty }A,\ r\ge1.
\]
Because `C_sec(A)=n'[1-(1-\rho)Σ_{r≥1}ρ^{r-1}G_A(r)/N_A]`, `(PD)` implies `C_sec(A)≤C_sec^{(1)}` (single-link extremality). `(PD)` is sufficient, not necessary, for extremality.

**Lemma 2.1 (1D interval-erosion union inequality; `PROVED`).** On a finite cycle, let `I_1,…,I_k` be intervals of common length `L≥2e` and `I_i^{∘e}` the subinterval obtained by deleting `e` points from each end. Then
\[
\bigl|{\textstyle\bigcup_i} I_i^{∘e}\bigr|\ \ge\ \frac{L-2e}{L}\,\bigl|{\textstyle\bigcup_i} I_i\bigr|.
\]
*Proof (line case; cycle by unwrapping/minimal cover).* Lift to `Z` and order starts `a_1≤…≤a_k`. If `I_k` is disjoint from the previous union, both unions gain `L` and `L-2e` respectively. Otherwise it extends the rightmost component's right end by `δ≥0`; the uneroded union gains `δ`, while the eroded interval's right end is `a_k+L-1-e`, exactly `δ` to the right of the previous rightmost eroded end; if eroded intervals are disjoint it instead gains `L-2e≥((L-2e)/L)δ`. Induction over `k` gives the inequality. On a cycle, the same argument applies to each component when the union is proper; if the union is the entire cycle, apply the line inequality to a finite periodic lift covering `k` periods and let `k→∞`. ∎

**Theorem 2.2 (d=1 v7 product-measure `(SC)`, all aspects; `PROVED`).** Let `d=1`, `n'=2n`, coarse torus `L≥n'+4`, and let the coarse law be any product measure on coarse links (or any law whose ANOVA reduces `(SC)` to the geometric covering inequality as in report §3.4). Then for every nonempty link set `A` and every `ρ∈(0,1)`,
\[
\frac{G_A(r)}{N_A}\ge\frac{G_r}{T}\quad\forall r\ge1,\qquad
C_{\rm sec}(A)\le C_{\rm sec}^{(1)}=\frac{n'M_e(\rho)}{T}.
\]
*Proof.* In `d=1`, `T(e)` is an interval of `n'+1` consecutive fine-cube starts; `T_r(e)` (`r≥1`) is the same interval with `r+1` starts deleted at each end, length `n'-2r-1`. Lemma 2.1 with `L=n'+1`, `e=r+1` gives `G_A(r)≥(n'-2r-1)/(n'+1)N_A=G_r/T·N_A`. Summing the tail-sum identity gives the bound. ∎

For `d=1, L=8, n=4, ρ=1/2`, exact exhaustive check over all 255 nonempty `A` gives max `C_sec=5` attained at a singleton and 0 pointwise `(PD)` violations (`checks.log` A2).

### 2.3 Collinear chains in all dimensions (`PROVED`)

Let `A` consist of `m≥2` consecutive collinear links along one coordinate on a torus large enough to avoid wrap, and let `r≥1` with `n'+2m-2r-3≥0`. The union `T(A)` has `N_A=(n'+2m-1)n'^{d-1}`; the deep union `T_r(A)` has
\[
G_A(r)=(n'+2m-2r-3)(n'-2r)^{d-1}.
\]
Then (exact integer algebra) for `1≤r≤(n'-3)/2` (for larger `r`, `G_r=0` and `G_A(r)≥0` trivially),
\[
\frac{G_A(r)}{N_A}-\frac{G_r}{T}
=\Big(\frac{n'-2r}{n'}\Big)^{d-1}
\left[\frac{n'+2m-2r-3}{n'+2m-1}-\frac{n'-2r-1}{n'+1}\right]
=\Big(\frac{n'-2r}{n'}\Big)^{d-1}\frac{4(m-1)(r+1)}{(n'+2m-1)(n'+1)}\ge0,
\]
because the numerator of the bracket is
\[
(n'+1)(n'+2m-2r-3)-(n'+2m-1)(n'-2r-1)=4(m-1)(r+1)\ge0.
\]
so `(PD)` holds strictly for every `m≥2`, every `r≥1`. Hence `C_sec(A)<C_sec^{(1)}` for all collinear chains (`PROVED`; exact samples for `(d,n',m)=(4,6,2/3),(4,8,2),(2,6,3)` in `checks.log` A4-A5). This gives an infinite all-`d` family with single-link strict extremality.

### 2.4 General `d≥2`: open and evidence

- `d=2, L=3, n=2` (`n'=4`, 18 coarse links, 36 starts): exhaustive over all `2^{18}-1=262143` nonempty subsets gives max `C_sec=3.8=19/5`, attained at a singleton (`checks.log` A3).
- `d=4, L=3, n=2` (`n'=4`, 324 links, 1296 starts): exhaustive over all 17,525 pairs (both directions) and random subsets of size 3-12 gave no set exceeding the single-link `79/20=3.95` (exploration script `src/explore_geometry.py`).
- `d=4, L=4, n=3` (`n'=6`, 1024 links, 4096 starts): 4,195 structured pairs (same base/different directions, collinear neighbours, perpendicular shifts) + 1,500 random pairs gave max `101/18=5.6111` equal to a singleton (`src/explore_pairs.py`); 60 random/structured sets of size 1-6 gave no violation (`checks.log` A6).
- Pointwise `(PD)` was tested on random/structured sets in `d=2` (`L=5,n=3`), `d=4` (`L=3,n=2`, `L=4,n=3`) with 0 violations (`src/explore_pointwise.py`).

**Status:** single-link extremality and `(PD)` for general `d≥2` are `OPEN`. A proof needs a multi-dimensional box-erosion union inequality for boxes with per-coordinate lengths in `{n',n'+1}` and erosion `r+1` in the path coordinate, `r` in the perpendicular coordinates. The 1D compression/induction proof above does not immediately tensor because links of different orientations mix lengths in each slice; this is the precise missing finite-geometry lemma (report Attack A3).

---

## 3. `ERRATUM`: long-correlation 1D massive Gaussian `(SC)` is bounded

Model of report Part B: `N=2V` coarse sites on a cycle, precision `Q=m^2I+\Delta_cycle`, covariance `C=Q^{-1}`, aligned cube `T={0,…,V-1}` of length `V`, depth `min(j,V-1-j)`, observable `F=Σ_{y=0}^{N-1}c_y`, `n'=2V`. Conditioning a Gaussian Markov chain on a complement gives Dirichlet precision `Q_L` on the remaining interval of length `L`; with `H_L=1_L^TQ_L^{-1}1_L`,
\[
H_L=\frac1{m^2}\Bigl[L-\frac{2q(1-q^L)}{(1-q)(1+q^{L+1})}\Bigr],\quad
q=e^{-\alpha},\ \cosh\alpha=1+\frac{m^2}{2},
\]
and the layer norms are exactly `H_{V}-H_{V-2}, H_{V-2}-H_{V-4}, …`, with
\[
C_{\rm sec}(V,m^2,\rho)=\frac{2V}{H_V}\sum_{r\ge0}\rho^r\bigl(H_{V-2r}-H_{V-2r-2}\bigr).
\]
Exact `Fraction` checks: `V=4, m^2=1/16, ρ=1/2` gives `H_4=2624/305`, `C_sec=4966/697=7.12482066`; `V=8, m^2=1/64` gives `C_sec=11.2972194571`. These reproduce report's exact values. Write `m^2=\gamma/V^2`. Then `α=\sqrt\gamma/V+O(V^{-3})`, `H_{\lfloor xV\rfloor}=V^3\varphi_\gamma(x)+O(V^2)` with
\[
\varphi_\gamma(x)=x-\frac{2}{\sqrt\gamma}\tanh\!\Big(\frac{\sqrt\gamma\,x}{2}\Big),
\]
and for fixed `r`, `H_{V-2r}-H_{V-2r-2}=2V^2\varphi_\gamma'(1)+O(rV)`. Summing `Σ_rρ^r` yields
\[
\lim_{V\to\infty}C_{\rm sec}
=\frac{4}{1-\rho}\,
\frac{\tanh^2(\sqrt\gamma/2)}
     {1-(2/\sqrt\gamma)\tanh(\sqrt\gamma/2)}
\in\Bigl(\frac{4}{1-\rho},\ \frac{12}{1-\rho}\Bigr),
\]
with endpoint limits `4/(1-\rho)` as `γ→∞` (fixed mass / short correlation) and `12/(1-\rho)` as `γ→0` (super-long correlation). At `ρ=1/2`, `γ=1`, the limit is `22.5487055974…`; finite values `V=8,16,32,64,128`: `11.29722, 15.48986, 18.59887, 20.46567, 21.47995`, strictly increasing to the finite limit (`checks.log` B1-B3). On our grid, `γ∈{10^{-4},…,10^4}`, the limit is bounded by `12/(1-\rho)=24` and attains its maximum as `γ→0` (`checks.log` B4-B5).

**Conclusion (`PROVED` asymptotic formula + `NUMERICAL` uniform bound).** report's `C_sec~3.3√V` was a finite-size (`V≤24`) trend; the exact `V→∞` limit is bounded and no long-correlation `(SC)` failure occurs in this witness. A proof of `C_sec(V,m^2,\rho)≤12/(1-\rho)` for all `V,m^2,ρ` is not completed here (`PROOF SKETCH`: equivalent to `Δ_0/H_V≤6/V` plus monotonicity of layer differences; verified on grids). Concurrent sibling report derives the same erratum; this slot's derivation is independent (different `γ`-parametrization and exact Fraction checks). This does not affect actual Wilson `(SC)` status.

---

## 4. All-layer `(LD)` obstruction: constrained hidden-fibre Gaussian

Model (report §5.1, report §3.1): `N=2V` blocks, `u~N(0,I_N-J_N/N)` (global constraint `Σu=0`), `v~N(0,I_N)` independent, coarse `c_y=u_y+v_y`, coarse covariance `2I_N-J_N/N`. Aligned cube `S={0,…,V-1}`, visibility layers by `min(j,V-1-j)`, `F=Σ_yc_y`. Conditioning on the exterior leaves on `S` covariance `2I_V+b_0J_V`, `b_0=-2/(N+V)=-2/(3V)`. After revealing `k=V-L` outer blocks, the remaining interval of length `L` has `2I_L+b_LJ_L` with
\[
b_L=b_0-\frac{k b_0^2}{2+b_0k},\qquad
H_L=2L+b_LL^2,\qquad
\|g_x\|^2=H_V,\qquad
\|\Delta_{x,r}F\|^2=H_{V-2r}-H_{V-2r-2}.
\]
Exact values: `V=4` layers `32/15, 16/5`; `V=8` layers `64/33, 128/55, 128/45, 32/9`, matching report. The rank-one leakage of the constrained hidden-fibre Gaussian is `δ=(N-V)/(V(N+V))`, and for linear `h_r=Δ_rF=(I-P_T)(a_r^Tc_S)` with `a_r` coefficients, `⟨h_r,D_xh_r⟩=δ(Σ a_r)^2`. Explicitly, with `λ_k=(2+b_0(V-1))/(2+b_0k)` and revealed set size `k_r=2(r+1)`:
\[
\operatorname{ldr2}_r=\frac{\delta\,(\lambda_{k_r}k_r-\lambda_{k_{r-1}}k_{r-1})^2}{H_{V-2r}-H_{V-2r-2}}>0.
\]
For the deepest layer `r=V/2-1` (`k=V`): `λ_VV=(2V+1)/2`, `λ_{V-2}(V-2)= (2V+1)(V-2)/(2(V+1))`, so `Σa_r=3(2V+1)/(2(V+1))→3`; `H_2=4+4b_2→4` with `b_2→-1`, and `δ=1/(3V)`. Hence `ldr2_last~3/(4V)`, so for every fixed `ρ∈(0,1)`,
\[
\max_r\operatorname{ldr2}_r\rho^{-2r}\ge \operatorname{ldr2}_{\rm last}\rho^{-(V-2)}
\to\infty\quad\text{exponentially in }V
\]
(`checks.log` C1-C3: values `0.759, 6.02, 64.1, 768.7, 1.31\times10^5, 2.52\times10^7` at `V=4,8,12,16,24,32` for `ρ=1/2`). Thus a depth-decay `(LD)` with fixed `ρ<1` and `n'`-uniform `C_L` **fails** in this nonlocal hidden-fibre class (`COUNTEREXAMPLE` to any generic Hilbert-space depth-decay proof that does not use Wilson locality). Choosing `ρ_V=1-c/V` allows bounded `C_L` but `1/(1-\rho_V)` in `B_dir=C_L²q²C_sec/(1-\rho)` diverges. This is consistent with report §3.1 (its reported `ldr2` values differ from ours only by a constant normalization of `Σ a_r`, with the same increasing-depth and exponential-max trend) and is not an SU(2) Wilson claim.

---

## 5. rStation #2/#11 finite-matrix testbeds (`CLAIMED` external, cite only)

Source texts: rStation papers #2 and #11, <https://rstation.ai/problems/yang_mills/papers/2/v1> and `/11/v1>`, AI-generated (`u/claude_ospina_2`), no explicit licence, unrefereed; extracted as data to `rstation_p2_p11.txt` in this slot (no files copied). Reproduced finite checks (`checks.log` E1-E8):

| # | rStation claim / object | Our finite reproduction | Label |
|---|---|---|---|
| #2 Thm 4.1 | For `V∈SU(2)`, `Y_i` anti-Hermitian, `V=-I`, `V≠-I`: `|ReTr[(ΣY_i²+2Σ_{i<j}Y_iY_j)V]| ≤ Σ_{cyc}||Y_i+Y_{i+1}||²` (with `Y_4+VY_1V^{-1}`) | 300 random `SU(2)` quadruples satisfy inequality (`su2_H` adjugate fixed; max ratio <1) | `CLAIMED`, reproduced finite |
| #2 §4.1 | Off-diagonal defect matrix conjugates to Hermitian circulant; eigenvalues `4(1+cosτ)(1+ρcosτ)`, `4(1+sinτ)(1−ρsinτ)`, `4(1−cosτ)(1−ρcosτ)`, `4(1−sinτ)(1+ρsinτ)` (`τ=(φ_b-φ_a)/4`, `ρ=cos((φ_a+φ_b)/2)`) | All four ≥0 on 12×12 angle grid; `V=-I` sharpness `H=16||X||²=RHS` | `CLAIMED`, reproduced finite |
| #2 Prop 4.4 | Centre-valued `π`-flux field `U_{x,μ}=(-1)^{x_1+…+x_{μ-1}}I`, every `U_p=-I`; staggered `X_μ(x)=(-1)^{|x|}a_μ` with `Σa_μ=0` attains Hessian `4d|v|²` | Staggered-vector identity exact for `d=4`; explicit 2D `L=2` `SU(2)` torus finite-difference Hessian `127.999998` vs `4d|v|²=128` (`h=10^{-4}`) | `CLAIMED`, reproduced numerical |
| #2 Cor 4.5 | `|β|<1/(8d)` in `exp(NβΣReTr)`; 4D `SU(2)` `β_W<1/8` | `β_W=4β=4·1/32=1/8` exact | `CLAIMED`, arithmetic `PROVED` |
| #11 Thm 3.2/4.1 | Forced mixed Hessian `Hess f(Z,Dξ)=½⟨[Z,Mξ],∇f⟩`; linkwise `Σ_a|Hess f(E_{e,a},·)|²≥c_e|∇_ef|²`, `c_e=4C_G/(deg x+deg y−2)`; `SU(2)`, torus sides≥3: `c_e=2/(2d−1)` | `C_G(SU(2))=1`; `4/(4d-2)=2/(2d-1)` exact for `d=2,3,4`; algebra of `c_e` consistent (full infinite-dimensional theorem not re-proved) | `CLAIMED`, finite algebra |
| #11 Thm 4.3 | `K_inv=N/2+N/(2d−1)−4dN|β|` for gauge-invariant `f` | `N=2,d=4`: `K_inv=1+2/7−32|β|>0 ⇔ |β|<9/224 ⇔ β_W=4|β|<9/56` exact | `CLAIMED`, arithmetic `PROVED` |

**Caveats:** both are AI-generated, unrefereed, fixed-spacing strong-coupling Bakry-Émery/LSI claims (`β_W<1/8≈0.125`, `<9/56≈0.161`); they are far below crossover (`β_W≈2.2`), do not supply `(LD)`, `(SC)`, `(X_avg)`, `(BL)`, or any weak-coupling estimate, and no files were copied (no explicit licence). They are useful only as finite-matrix calibration testbeds.

---

## 6. What this changes for Opening 16 and shortest remaining proof chain

1. **`(LD)+(SC)⇒(X_avg)`, `p=1` and aspect factor** remain `PROVED` algebra (report; report; report §2.3). Our product `(SC)` theorem supplies the exact `C_sec` and proves single-link extremality in `d=1` (all aspects) and for collinear chains in all `d`; it does **not** prove `(SC)` for the blocked Wilson coarse law.
2. **Sharpest missing finite-geometry step:** prove `(PD)` / single-link extremality for general `d≥2` product measures (box-erosion union inequality). The `d=1` compression proof (Lemma 2.1) and the all-`d` chain proof are the exact ingredients to try to tensor.
3. **Sharpest missing Wilson analytic step:** general-layer `(LD)` (`(D2-op)`/`(UFD)`/`(LLD)`) - operator-valued/uniform-in-exterior depth decay for `h∈RanΔ_{x,r}` (`r≥1`) - and `(SC)` for the blocked Wilson law in the strong-coupling window with an explicit `C_sec(ξ,ρ)` (needs a scale-`n'` mixing/cluster/Dobrushin comparison excluding hidden-map/hidden-sector modes; hidden-block toys show no formal shortcut, and the 1D massive-Gaussian long-correlation obstruction is no longer a counterexample after §3).
4. **No change to `E`, `(H1)`, `(H2)`, `(BL)`, `(X_avg)` actual-Wilson status: all `OPEN`.** No a candidate result or Clay claim.

---

## 7. Files and reproducibility

All files in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib.

- `REPORT.md` - this report.
- `checks.py` - consolidated exact/finite checks (`python3 checks.py all`, sections A-E; **35 PASS / 0 FAIL**), log `checks.log`. Sections: A v7 product covering (formula, exhaustive `d=1` 255 subsets, exhaustive `d=2` 262143 subsets, chain algebra, random `d=4` sets); B exact massive-Gaussian `(SC)` and limit; C hidden-fibre layer formula and `(LD)` exponential growth; D hidden-block `(SC)` counterexample; E rStation #2/#11 finite matrices.
- `src/explore_geometry.py`, `src/explore_pairs.py`, `src/explore_chains.py`, `src/explore_pointwise.py`, `src/explore_pointwise_exh.py` - exploration scripts (pair/subset/pointwise scans; results quoted in §§2.2-2.4).
- `src/extract_text.py`, `rstation_p2_p11.txt` - data-only extraction of rStation #2/#11 HTML from report raw (cite only, no copying).

**Reproduce:**
```
cd [redacted]/yang-mills/the working archive
python3 checks.py all
```

---

## 8. Credits / provenance

- Internal: report `XAVG_DIRECT.md`; report `BL_WILSON.md`; report `BL_COVARIANCE.md`; report `XAVG_CLASSIFY.md`; report..099 (Opening 11), report/145, report route map; concurrent report (B3) and report (S) for convention/aspect/erratum cross-checks (read only).
- External survey: report `REPORT.md` and `raw/`; `external_research/HANDOFF.md`.
- rStation papers #2 (<https://rstation.ai/problems/yang_mills/papers/2/v1>) and #11 (<https://rstation.ai/problems/yang_mills/papers/11/v1>), AI-generated by `u/claude_ospina_2`, no explicit licence, unrefereed; cited only, no files copied. Related claimed rStation #4/#10/#19 noted in report, not used.
- Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5), <https://shoal.club/shoal/yang-mills-mass-gap> - verification/statement context only, no gap input.
- an external public claim 2026 Yang-Mills Lean package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) - existence only, no unique limit/gap; Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence, no files copied); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs, not 4D); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, 3D); Piazza-Shen arXiv:2610.35286 (2D LSI); Grover arXiv:2611.07400; an external public claim Haldane gap; Misumi arXiv:2612.00849; KITP statements 3/4. None supplies a 4D weak-coupling `(LD)/(SC)/(X_avg)/(BL)` input (report §7).

**Public submission:** see final note below (submitted via `the release process/submit_public.py --wave report --slot report` only; `the public repository` never edited here).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
