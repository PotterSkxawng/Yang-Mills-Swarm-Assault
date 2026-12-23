# report - B2 Breach-Independent: Weight-criterion inverse dilation-defect theorem, p=4 endpoint saturation, and a coexistence-tower obstruction

**Slot:** report (B2 Breach-Independent, Opening 31) · **Date:** 2026-12-23

**Labels used strictly:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Nothing below proves a new statement about the actual 4D SU(2) Wilson measure. The positive results are exact functional-analytic/algebraic theorems on abstract dyadic orbits and finite/abstract positive partition-function families; the coexistence-tower and Gaussian models are explicitly non-SU(2) testbeds; actual-Wilson `(R_p)`, `(R_w)`, `(T_p)`, `(UPT)`, `(CB0)/(CB1)`, `E` and the mass gap remain `OPEN`.

**Independent B2 relation to prior work.** This slot re-derives the power-weight case of the dilation-defect inverse by a different method (weighted-sup Banach-space operator theorem plus finite-block test functions) and strictly extends it: report's exact inverse for `w_j=2^{p j}` is the special case `K(w)=1/(16-2^p)`; report/248/249's canonical residual/defect equivalence and exact-orbit cancellation are recovered as the `p<4`/`K(w)<∞` slices; and the new weight criterion classifies the entire `p=4` endpoint. The independent method agrees with report on all power-weight constants and produces sharper negative results (canonical `o(S^4)` data can be outside the range of `T`; a single coexistence tower defeats every `K(w)<∞` weight simultaneously).

---

## 0. Verdict at a glance

1. **General inverse-T weight criterion (`PROVED`, Theorem 1).** On a one-sided dyadic orbit `O={2^j S_0}_{j≥0}`, let `(T f)_j := 16 f_j − f_{j+1}` and, for a positive weight `w=(w_j)_{j≥0}`, let `X_w={f: ‖f‖_w:=sup_j |f_j|/w_j<∞}`. Put
   \[
   M(w):=\sup_{j\ge0}\frac{w_{j+1}}{w_j},\qquad
   K(w):=\sup_{j\ge0}\frac{1}{w_j}\sum_{m=0}^{\infty}16^{-(m+1)}w_{j+m}\in(0,\infty].
   \tag{0.1}
   \]
   Then:
   - `T:X_w→X_w` is bounded iff `M(w)<∞`, and then `‖T‖=16+M(w)` (attained by `f_j=(−1)^j w_j`);
   - `T` is injective iff `inf_j w_j/16^j=0`;
   - `T` is bijective with bounded inverse iff `K(w)<∞`. In that case
     \[
     (T^{-1}g)_j=\sum_{m=0}^{\infty}16^{-(m+1)}g_{j+m},\qquad \|T^{-1}\|_{X_w\to X_w}=K(w)
     \tag{0.2}
     \]
     (norm attained by `g_j=w_j`), and `M(w)≤256K(w)−16<∞`.
   For `w_j=2^{p j}` (`0≤p<4`): `M(w)=2^p`, `K(w)=1/(16−2^p)`, `‖T‖=16+2^p`, `‖T^{-1}‖=1/(16−2^p)`, matching report exactly. At `w_j=16^j` (`p=4`): `K(w)=∞`, `ker T=span{16^j}`; at `p>4`: kernel persists and `T` is surjective but not injective.
2. **Endpoint saturation: `K(w)<∞` is a tail-sum criterion, not a local-ratio one (`PROVED`, Theorem 2).** `K(w)<∞` iff there exist `C<∞` and `0<ρ<16` such that `w_{j+m}≤C ρ^m w_j` for all `j,m≥0`; explicitly one may take `C=16K(w)`, `ρ=16−1/K(w)`, and conversely `K(w)≤C/(16−ρ)`. Consequently every `K(w)<∞` weight is dominated by a sub-quartic geometric weight `ρ^j` with `ρ<16` (choose `p=log_2 max(1,ρ)<4`), and
   \[
   \bigcup_{K(w)<\infty}X_w=\bigcup_{0\le p<4}X_{2^{p j}}.
   \tag{0.3}
   \]
   The naive local-ratio test `M(w)<16` is sufficient but **not necessary**: the exact rational sequence `w_0=1`, `w_j=16^j·2·2^{-(j-1)^2}` (`j≥1`) has `M(w)=w_1/w_0=32>16` and `K(w)≤5/16<∞` (exact check §2). Thus no weight formula beyond tail domination enlarges the inverse-T class.
3. **`p=4` log loss and slowly varying weights (`PROVED`, Theorem 3).** For `w_j=16^j L(j)` (`L>0`): `K(w)<∞` iff `L` is uniformly geometrically tail-dominated (`L(j+m)≤Cρ^m L(j)`, `ρ<1`). For **every Karamata slowly varying** `L`, `K(16^j L(j))=∞`. On the critical `p=4` line:
   - `L(j)→∞`: `ker T` is one-dimensional (`f_j=16^j∈X_w`), so injectivity fails;
   - `L(j)→c∈(0,∞)`: one-dimensional kernel, `K=∞`;
   - `L(j)→0`: `T` is injective (`inf w_j/16^j=0`) but not surjective and `K=∞`; in the concrete families `L(j)=(1+j)^{-q}`, `q>0`, the canonical vector `g_j=w_j=16^j/(1+j)^q=o(16^j)` is **not in the range of `T` on `X_w`**, even though `g∈X_w`.
   For the harmonic log-loss weight `w_j=16^j/(1+j)` (`q=1`), the truncated inverse of `g=w` has exact normalized matrix entries
   \[
   \frac{(T_J^{-1}g)_j}{w_j}=\frac{j+1}{16}\bigl(H_{J+1}-H_j\bigr),\qquad
   \sup_{0\le j\le J}\frac{(T_J^{-1}g)_j}{w_j}\ge \frac{J+1}{64}\longrightarrow\infty
   \tag{0.4}
   \]
   (exact table: `J=8,32,64,128` gives `0.24918, 0.80169, 1.53748, 3.00881`; fixed `j` grows like `((j+1)/16)\log J`). For `q>1`, partial sums converge but the normalized tail sum grows like `(j+1)/(16(q−1))`; for `0<q<1`, partial sums diverge like `J^{1−q}`. Thus every `p=4` slowly varying correction loses at least a logarithm (or a power/log power) and `K=∞`; separately the canonical resonance `ρ_j=16^j/j` has `ρ∈X_{w_{\log}}` (`ρ_j/w_j=(j+1)/j≤2`) and `Tρ_j=16^{j+1}/(j(j+1))∈X_{w_{\log}}` (`Tρ_j/w_j=16/j→0`), so at `q=1` some canonical slowly varying data invert and some do not - `T` is injective with dense nonclosed range and unbounded inverse.
4. **Coexistence tower defeats every `K(w)<∞` weight on one dyadic orbit (`PROVED` in the abstract positive-partition class with exact thermodynamic limits; low-temperature 4D Ising/Peierls realization `PROOF SKETCH WITH GAPS`, not SU(2), Theorem 4).** Fix `L=2`, `a=2`, `υ=1/10` (`a−υ=19/10`, `s_*:=1+(a−υ)/4=59/40`), `S_0=1`, and put `j_r:=ceil(19r/40)`, `R_r:=2^{j_r}`, `w_r:=R_r^{-4}`. Define positive partition functions
   \[
   \log Z_r(S):=F_0S^4+\log\bigl(2\cosh(w_rS^4)\bigr),\qquad F_r:=F_0+w_r.
   \tag{0.5}
   \]
   Then `F_r=lim_{S→∞}S^{-4}\log Z_r(S)` exists exactly, `G_r(S):=log Z_r(S)−F_rS^4=\log(1+e^{-2w_rS^4})=o(S^4)` is canonical, and `w_r≤x_r:=2^{-(19/10)r}` (the `H_vol`-compatible residual norm). For every fixed `p<4` and all sufficiently large `K`, choosing `N_K≫K` so `R_{N_K}/R_K→∞` gives at `S=R_K`:
   \[
   \rho_{N_K,K}(R_K)\longrightarrow \Delta:=\log\frac{2}{1+e^{-2}}=0.5662191695169728\ldots>0,
   \tag{0.6}
   \]
   \[
   (D_{N_K}-D_K)(R_K)\longrightarrow J:=16\Delta-\log2=15\Delta-\log(1+e^{-2})=8.3663595317116196\ldots>0,
   \tag{0.7}
   \]
   while `S^p x_K=R_K^p x_K=2^{j_K p−(19/10)K}→0` because `j_K/K→19/40` and `p<4` (exact rational exponent table in `checks.log` §5: e.g. `p=3.8`, `K=1000`, exponent `−95`; `p=3.99`, `K=1000`, exponent `−19/4`). Hence **both `(R_p)` and `(R_p^D)` fail for every `p<4`** on the single dyadic orbit `{2^j}`. Moreover, for any weight `w` on that orbit with `K(w)<∞`, Theorem 2 gives `w_{j_K}≤Cρ^{j_K}` with `p=log_2 max(1,ρ)<4`, so `w_{j_K}x_K→0` while `|ρ_{N_K,K}(R_K)|→Δ` and `|(D_{N_K}-D_K)(R_K)|→J`: **the weighted residual and defect bounds fail for every `K(w)<∞` weight class.** In particular `(UPT)⇒(R_0)` (`w=1`, `K(1)=1/15`) fails for this positive family at every large rung, so `(UPT)` cannot follow from positivity, `H_vol`-compatible residual norms, canonical thermodynamic limits and exact-RG compatibility alone.
5. **Canonical residual-level vs defect-level constants and exact-orbit cancellation (`PROVED`, Theorem 5).** Under canonical subtraction (`o(S^4)`), on any `K(w)<∞` weight space:
   \[
   |D_{\rm diff}(2^jS_0)|\le C w_j x_K\ \forall j
   \ \Longrightarrow\
   |\rho_{N,K}(2^jS_0)|\le C K(w)\,w_j x_K\ \forall j,
   \tag{0.8}
   \]
   and conversely `|ρ|≤C w_jx_K` implies `|D_diff|≤(16+M(w))C w_jx_K`; both constants are sharp. For `w_j=2^{pj}` (`p<4`) this is `(16+2^p)` and `(16−2^p)^{-1}` (`17` and `1/15` at `p=0`, product `17/15`; at `p→4` both diverge/saturate). The solutions of `Tρ=0` on an orbit are `ρ_j=c16^j`; a nonzero quartic kernel element lies in **no** `X_w` with `K(w)<∞` (since `w_j≤Cρ^j`, `ρ<16`, makes `16^j/w_j→∞`). Hence exact defect equality `D_N=D_K` on all sides plus canonical thermodynamic limits (or merely `ρ_{N,K}∈∪_{p<4}X_p`) forces `ρ_{N,K}≡0`. Without thermodynamic limits, orbit-constant quartic ambiguity (`Δ=0` on `{2^j}`, `Δ(S)=S^4` on `{3·2^j}`) has `TΔ=0` identically but `Δ∉X_w` for every `K(w)<∞` and violates `(R_p)` for every `p<4`.
6. **Balaban/strong-coupling/rStation comparison (`QUOTE` + `PROVED` arithmetic; no actual-Wilson claim).** (i) Smith/Balaban volume-exponential bounds `C_B(S,h)≳(1+16S^4)e^{32E_*S^4}` put terms `e^{c16^i}/16^i` into the inverse series that dominate every `K(w)<∞` weight (`w_i≤Cρ^i`, `ρ<16`), so no weight criterion can convert fixed-`S` Balaban/Smith estimates into all-side sub-quartic response. (ii) Strong-coupling polymer/LSI windows are fixed-spacing (`4n|β_W|<1` in the Lean area-law template; Shen-Zhu-Zhu and rStation claims `β_W<1/8`, `1/9`, `9/56≈0.1607`), while exact-shooting couplings satisfy `β_K(h)≥e^{20}/2≈2.43×10^8` and grow linearly in `K`; they cannot supply `(UPT)` or `(R_p)`. (iii) rStation #11's forced-Hessian arithmetic is internally exact (`K_inv=N/2+N/(2d−1)−4dN|β|`; `K_inv>0` iff `|β|<9/224`, i.e. `β_W<9/56` for 4D SU(2)); we quote it as an unrefereed AI-generated preprint with no explicit licence (cite only), do not re-audit its proof, and note its own statement that it is a constant-factor improvement not an all-`β` extension. (iv) Exact toy tests against proposed generic criteria: massless 4D Gaussian (positive local RP) has `p=2` finite-size response (`M²(I4∞−I4(M))≈0.1257,0.1354,0.1378` at `M=4,6,8`, exact exponent violation for `p<2`, allowed for `p=2`), so positivity/RP/locality/`H_vol` alone cannot give `p<4`; first-order coexistence violates every `p<4` and every `K(w)<∞` weight; the 1D Ising ring `r=tanhβ=1/3` has exact `G_M=log(1+r^M)∈X_0`, `D=TG`, `D_M/G_M∈(15,16)<17` matching the sharp forward constant `17`.
7. **Status for actual 4D SU(2) Wilson.** `(R_p)`, `(R_p^D)`, `(R_w)`, `(T_p)`, `(UPT)`, `(CB0)/(CB1)`, fixed-box seed `E`, and the mass gap all remain **OPEN**. No breakthrough claim is made. The exact content here is the weight classification, endpoint saturation, log-loss sharpness, coexistence-tower counterexample, exact constants and reproducible checks.

---

## 1. Setup, operator identity, and the weight theorem

### 1.1 Objects

On a dyadic orbit `O={S_j:=2^jS_0:j≥0}` write `f_j:=f(S_j)`. For `r≥1` a cutoff depth, let
\[
D_r(S):=16\log Z_r(S)-\log Z_r(2S),\qquad D_{\rm diff}(S):=D_N(S)-D_K(S).
\]
Assume the fixed-cutoff thermodynamic limits `F_r:=lim_{S→∞}S^{-4}\log Z_r(S)` exist along every dyadic orbit and put `G_r(S):=log Z_r(S)−F_rS^4=o(S^4)`, `ρ_{N,K}:=G_N−G_K`. Then (`PROVED` algebra; report (1.1)-(1.3), report §1):
\[
D_r(S)=16G_r(S)-G_r(2S),\qquad
D_N(S)-D_K(S)=(\mathcal T\rho_{N,K})(S),\qquad
(\mathcal T f)(S)=16f(S)-f(2S).
\tag{1.1}
\]
On the orbit this is `(T f)_j=16f_j−f_{j+1}`.

### 1.2 Theorem 1 (weight criterion; `PROVED`)

Let `w_j>0` for all `j≥0` and define `X_w`, `M(w)`, `K(w)` as in (0.1).

> **Theorem 1.**
> (a) `T:X_w→X_w` is bounded iff `M(w)<∞`; then `‖T‖=16+M(w)`, attained by `f_j=(−1)^j w_j` (the supremum may be a limit if the row ratios do not attain their supremum).
> (b) `ker T=span{16^j}` when `inf_j w_j/16^j>0`, and `ker T={0}` when `inf_j w_j/16^j=0`. Thus `T` is injective iff `inf_j w_j/16^j=0`.
> (c) `T` is bijective with bounded inverse iff `K(w)<∞`. In that case the inverse is (0.2), `‖T^{-1}‖=K(w)` (attained by `g_j=w_j`), `K(w)≥1/16`, and `M(w)≤256K(w)−16`.
> (d) (Sharpness) for `w_j=2^{pj}`, `0≤p<4`: `M=2^p`, `K=1/(16−2^p)`, `‖T‖=16+2^p`, `‖T^{-1}‖=1/(16−2^p)`; both extremal sequences satisfy `f_j/16^j→0`.

**Proof.**
(a) `|(Tf)_j|/w_j≤16|f_j|/w_j+(w_{j+1}/w_j)|f_{j+1}|/w_{j+1}≤(16+M(w))‖f‖_w`. Conversely `f_j=(−1)^jw_j` gives `|(Tf)_j|/w_j=16+w_{j+1}/w_j`, so the norm is `16+M(w)`.
(b) `Tf=0` gives `f_{j+1}=16f_j`, i.e. `f_j=16^jf_0`; this belongs to `X_w` iff `sup_j16^j/w_j<∞` iff `inf_jw_j/16^j>0`.
(c) Suppose `K(w)<∞`. The series `(T^{-1}g)_j:=Σ_{m≥0}16^{-(m+1)}g_{j+m}` converges absolutely because `|g_{j+m}|≤‖g‖_w w_{j+m}` and `Σ16^{-(m+1)}w_{j+m}≤K(w)w_j`; telescoping gives `T(T^{-1}g)=g`:
`16Σ_{m≥0}16^{-(m+1)}g_{j+m}−Σ_{m≥0}16^{-(m+1)}g_{j+1+m}=Σ_{m≥0}16^{-m}g_{j+m}−Σ_{l≥1}16^{-l}g_{j+l}=g_j`.
Also `|(T^{-1}g)_j|/w_j≤K(w)‖g‖_w`; taking `g_j=w_j` gives equality at `j` with `K_j=(1/w_j)Σ16^{-(m+1)}w_{j+m}`, hence `‖T^{-1}‖=K(w)`. From `j=0`, `Σ16^{-(m+1)}w_m<∞` gives `w_m/16^m→0`, so `inf_jw_j/16^j=0` and `T` is injective; thus `T` is bijective. For `M(w)`: set `b_j:=Σ_{m≥0}16^{-(m+1)}w_{j+m}≤K(w)w_j`; then `16b_j=w_j+b_{j+1}`, so `b_{j+1}=16b_j−w_j`. Since `b_{j+1}≥w_{j+1}/16`, `w_{j+1}≤16b_{j+1}=256b_j−16w_j≤(256K(w)−16)w_j`; hence `M(w)≤256K(w)−16`. Also `K(w)≥16^{-1}` from the `m=0` term.

Conversely suppose `T` is bijective. First, the graph of `T` is closed: if `f^{(n)}→f` and `Tf^{(n)}→g` in `X_w`, then coordinatewise `f_j^{(n)}→f_j` and `g_j^{(n)}→g_j` because `|h_j|≤‖h‖_w w_j`; hence `g_j=16f_j−f_{j+1}`. Closed graph theorem gives `T` bounded, so `M(w)<∞`. Bijectivity gives a bounded inverse `S=T^{-1}`. By (b), `inf_jw_j/16^j=0` (since `T` is injective). Fix `j,M≥0` and define the finite-block test vector `g^{(j,M)}` by `g_l=w_l` for `j≤l≤j+M` and `g_l=0` otherwise; then `g^{(j,M)}∈X_w` with `‖g^{(j,M)}‖_w=1`. Let `f:=Sg^{(j,M)}∈X_w`; then `Tf=g^{(j,M)}`, so `f_{l+1}=16f_l` for every `l>j+M`. If `f_{j+M+1}≠0`, then `|f_{j+M+1+m}|/w_{j+M+1+m}=|f_{j+M+1}|16^{m}/w_{j+M+1+m}` is unbounded along a subsequence with `w_l/16^l→0` (which exists because `inf_l w_l/16^l=0`), contradicting `f∈X_w`. Hence `f_{j+M+1}=0` and then `f_l=0` for all `l>j+M`. Solving `Tf=g^{(j,M)}` backwards from `l=j+M` to `j` gives
`f_j=Σ_{m=0}^{M}16^{-(m+1)}g^{(j,M)}_{j+m}=Σ_{m=0}^{M}16^{-(m+1)}w_{j+m}`.
Therefore `(1/w_j)Σ_{m=0}^{M}16^{-(m+1)}w_{j+m}=|f_j|/w_j≤‖S‖` for all `j,M`; letting `M→∞` gives `K(w)≤‖S‖<∞`.
(d) For `w_j=2^{pj}`, `w_{j+1}/w_j=2^p` and `K(w)=Σ_{m≥0}16^{-(m+1)}2^{pm}=1/(16−2^p)` for `p<4` (and `=∞` for `p≥4` with `p=4` terms each `1/16`). Sharpness is in (a),(c); extremal sequences satisfy `(−1)^j2^{pj}/16^j=(−1)^j2^{-(4−p)j}→0` and `2^{pj}/16^j→0`. ∎

**Agreement check with report.** For `w_j=2^{pj}` Theorem 1(d) reproduces Theorem 1 of report (`‖T‖=16+2^p`, explicit inverse, sharpness, `p=4` resonance). The finite-window matrix check (`T_J` determinant `16^{J+1}`, inverse entries `16^{-(l−j+1)}`, weighted row sums `(1−(2^p/16)^{L})/(16−2^p)`, row sums `L/16` at `p=4`) is re-run exactly in `checks.log` §1 (J=0..8; p=0..4).

**Remark 1.1 (why `K<∞` is the right open-mapping converse).** Without the finite-block test vectors, boundedness of `T^{-1}` does not by itself show `K<∞` on oscillating weights because `w_l/16^l` may fail to converge to `0`; the supported test vectors force `f=0` to the right of the block using injectivity (`inf w_l/16^l=0`) and then read off every partial sum of `K(w)`. This is the step not present in report (which only treated pure power weights directly by the geometric series).

---

## 2. Endpoint saturation of the weight class

### 2.1 Theorem 2 (uniform geometric tail domination; `PROVED`)

> **Theorem 2.** For positive `w`:
> 1. `K(w)<∞` iff there exist `C<∞`, `0<ρ<16` such that `w_{j+m}≤Cρ^m w_j` for all `j,m≥0`.
> 2. Quantitatively, `K(w)=K<∞` implies `w_{j+m}≤16K(16−1/K)^m w_j` for all `j,m≥0`; conversely `w_{j+m}≤Cρ^m w_j` implies `K(w)≤C/(16−ρ)`.
> 3. Consequently, for `K(w)<∞` there is `p∈[0,4)` with `w_j≤C'2^{pj}` for all `j` (take `p=0` if `ρ≤1`, `p=log_2ρ∈(0,4)` otherwise), and hence
>    \[
>    \bigcup_{K(w)<\infty}X_w=\bigcup_{0\le p<4}X_{2^{pj}},
>    \qquad\text{more precisely } X_w\subseteq X_{2^{pj}}\text{ for some }p<4.
>    \]
> 4. (Sharpness of the endpoint) For any `p<4`, `w_j=2^{pj}` has `K(w)<∞`; for `w_j=16^j L(j)` with positive Karamata slowly varying `L`, `K(w)=∞`. Thus no slowly varying correction reaches `p=4` inside the `K<∞` class.
> 5. (Local ratio is not the criterion) `M(w)<16` implies `w_{j+m}≤M(w)^m w_j`, hence `K(w)≤1/(16−M(w))<∞`. The converse fails: `w_0=1`, `w_j=16^j·2·2^{-(j-1)^2}` (`j≥1`) has `w_1/w_0=32`, all later ratios `w_{j+1}/w_j=8·4^{-(j-1)}≤8`, and exact bounds `K_0≤5/16`, `K_j≤0.065` (`j≥1`), so `K(w)≤5/16<∞` while `M(w)=32>16`.

**Proof.** 1-2: Let `b_j:=Σ_{m≥0}16^{-(m+1)}w_{j+m}`. If `b_j≤Kw_j` for all `j`, then `16b_j=w_j+b_{j+1}` gives `b_{j+1}=16b_j−w_j≤(16−1/K)b_j` (using `w_j≥b_j/K`). Also `w_{j+m}≤16b_{j+m}≤16b_j(16−1/K)^m≤16Kw_j(16−1/K)^m`. Conversely `w_{j+m}≤Cρ^mw_j` gives `K(w)≤Σ16^{-(m+1)}Cρ^m=C/(16−ρ)`. Since `K≥1/16` and `w_{j+m}>0`, `ρ=16−1/K∈(0,16)`.
3: Part 2 with `j=0` gives `w_j≤16K(16−1/K)^j w_0`; set `ρ=16−1/K`. If `ρ≤1`, `w_j≤C= C2^{0·j}`; else `p=log_2ρ∈(0,4)` and `w_j≤C2^{pj}`. Then `X_w⊆X_{2^{pj}}`. Conversely every `p<4` has `K(2^{pj})<∞` by Theorem 1(d). (Pointwise domination by `C2^{pj}` can be absorbed into the weight norm constant.)
4: First sentence Theorem 1(d). For the second, Karamata's uniform convergence theorem (equivalently the Karamata representation `L(u)=c(u)exp(∫_{u_0}^u ε(t)dt/t)`, `c(u)→c∈(0,∞)`, `ε(t)→0`) gives `L(j+m)/L(j)→1` uniformly for `0≤m≤j` as `j→∞`. Hence for `j≥j_0` and `0≤m≤j`, `L(j+m)≥(1/2)L(j)`, so
`K_j=(1/(16L(j)))Σ_{m≥0}L(j+m)≥(1/(16L(j)))Σ_{m=0}^{j}L(j+m)≥(j+1)/32→∞`. Thus `K=∞`. (For the concrete `L(j)=(1+j)^{-q}`, `log(e+j)`, `1/log(e+j)` the same lower bound is checked exactly/numerically in `checks.log` §3.)
5: `M(w)<16` gives `w_{j+m}≤M(w)^mw_j`, so `K≤Σ16^{-(m+1)}M^m=1/(16−M)<∞`. For the counterexample, `w_1/w_0=32` and `w_{j+1}/w_j=16·2·2^{-j^2}/(2·2^{-(j-1)^2})=8·4^{-(j-1)}` for `j≥1`; exact rational bounds in `checks.log` §2 give `K_0≤3/16+2/16=5/16` and `K_j≤(1/16)(1+1/32+1/4096+1/3840)<0.065`. ∎

**Reading.** The condition `K(w)<∞` is a **uniform tail-sum** condition: the entire future weighted tail must be comparable to the current weight. A local ratio bound `w_{j+1}/w_j<16` is sufficient but misses weights with bounded isolated jumps; the exact criterion is (0.1). Every `K<∞` weight is pointwise dominated by a geometric sub-quartic weight, so the union of all bounded-inverse weight spaces is exactly the union of the `p<4` power spaces; no clever weight can enlarge it. This is the precise sense in which `p=4` is **saturated**: at `p=4` with slowly varying `L`, `w_j/ρ^j=(16/ρ)^jL(j)→∞` for every `ρ<16`, so `X_w` strictly contains every `p<4` space while `K(w)=∞` and `T` is not invertible.

---

## 3. `p=4` log loss and slowly varying weights

### 3.1 Classification on the critical line `w_j=16^j L(j)`

> **Theorem 3 (`PROVED`).** Let `L(j)>0` be Karamata slowly varying (positive on `j≥0`) and `w_j=16^j L(j)`.
> 1. `K(w)=∞` always. (Proof: `K_j=(16L(j))^{-1}Σ_{m≥0}L(j+m)≥(j+1)L(2j)/(32L(j))`-type lower bound; uniform slow variation gives the divergence.)
> 2. If `L(j)→∞` or `L(j)→c∈(0,∞)`, then `inf_j w_j/16^j>0`, so `ker T=span{16^j}` (one-dimensional) and `T` is not injective.
> 3. If `L(j)→0`, then `inf_j w_j/16^j=0`, so `T` is injective, `T` is not surjective, and `g_j:=w_j∈X_w` is canonical (`g_j/16^j=L(j)→0`) but not in the range of `T` on `X_w`.
> 4. For the explicit family `w_j=16^j/(1+j)^q`, `q>0`, `g_j=w_j` has no solution `f∈X_w` to `Tf=g`. Writing `f_j=16^jF_j`, `g_j=16^jG_j`, `G_l=(l+1)^{-q}`, the recurrence is `F_{j+1}=F_j−G_j/16`, so `F_j=F_0−H_j/16` with `H_j=Σ_{l=0}^{j-1}(l+1)^{-q}`. For `q≤1`, `H_j→∞` while `f∈X_w` forces `F_j→0` (since `L_j→0`), impossible. For `q>1`, `H_j→ζ(q)<∞`; `F_j→0` forces `F_0=ζ(q)/16`, and then `|F_j|/L(j)=(16L(j))^{-1}Σ_{l≥j}(l+1)^{-q}≥(j+1)/(16(q−1))→∞`, so `f∉X_w`; any other `F_0` diverges faster. Hence `g∉range(T|X_w)`.
> 5. Harmonic log-loss quantitatively: for `w_j=16^j/(1+j)` and `g=w`, the finite-window inverse satisfies (0.4); in particular `‖T_J^{-1}g‖_{w,J}≥(J+1)/64→∞`, and for fixed `j`, `(T_J^{-1}g)_j/w_j=((j+1)/16)(H_{J+1}−H_j)~((j+1)/16)\log J`.

**Proof of 3.** For `L→0`, `g=w`: solving `Tf=g` gives `F_j=F_0−H_j/16`, `H_j=Σ_{l=0}^{j-1}L(l)`. `f∈X_w` requires `F_j/L(j)` bounded; since `L(j)→0`, that forces `F_j→0`? Careful: bounded `|F_j|/L(j)` with `L(j)→0` implies `F_j→0`, yes. If `H_j→∞` no `F_0` makes `F_0−H_j/16→0`. If `H_j→H_∞<∞`, `F_0=H_∞/16` is forced and `F_j=−(1/16)(H_∞−H_j)=−(1/16)Σ_{l≥j}L(l)`, so `|F_j|/L(j)=(16L(j))^{-1}Σ_{l≥j}L(l)=K_j(w)`, which is unbounded because `K(w)=∞` (and `L(j)>0`). Any other `F_0` gives `|F_0−H_∞/16|/L(j)→∞`. Thus `g∉range`. Non-surjectivity follows. (For general slowly varying `L→0` with `ΣL` convergent, the same formula gives unbounded `K_j`; with divergent sum, no solution.) ∎

**Remark 3.1 (sharpening report §2.2).** report's canonical resonance `ρ_j=16^j/j` has `Tρ_j=16^{j+1}/(j(j+1))=O(S^4/(\log S)^2)` canonical `o(S^4)` but not `O(S^p)` for any `p<4`. Adding the logarithmic factor `w_j=16^j/(1+j)` shows the operator itself fails to be invertible on a canonical `o(S^4)` space: `g_j=w_j` is canonical and in `X_w`, yet `g∉range(T|X_w)` for every `q>0`. At the same time `ρ_j=16^j/j` is in `X_{w_log}` and maps to `16^{j+1}/(j(j+1))∈X_{w_log}`; so the critical range is a proper dense subspace (see also the kernel/range discussion of report §1.3 at pure `p=4`). The truncated inverse norm grows without bound, confirming in exact rational arithmetic that no finite `J`-window restores a bounded inverse constant at the critical weight. This is the quantitative content of "`p=4` log loss".

---

## 4. Coexistence tower: exact construction, values, and failure of all `K(w)<∞` criteria

### 4.1 Construction (`PROVED` in the abstract positive-partition class; physical realization `PROOF SKETCH WITH GAPS`)

We use the abstract positive-partition-function class of report/249: positive `Z_r(S)` for each cutoff depth `r≥1`, side `S>0`, with bulk pressure limits `F_r`. Physical realization of the two-state formula by a 4D low-temperature first-order (Ising-type) model at coexistence-finite volume `Z_M(h)=e^{f_0M^4}2\cosh(hmM^4)`, response `log cosh y−y` at `y=hmM^4`-is standard Peierls contour theory as quoted in report §3.3 and report §5.1 (`PROOF SKETCH WITH GAPS`, positive local RP non-SU(2)); it is **not** actual 4D SU(2) Wilson.

Fix `L=2`, `a=2`, `υ=1/10`; then `a−υ=19/10` and `s_*:=1+(a−υ)/4=59/40`. Put `S_0:=1`, `j_r:=ceil(19r/40)`, `R_r:=2^{j_r}`, `w_r:=R_r^{-4}=2^{-4j_r}`. Note `4j_r≥(19/10)r`, so `w_r≤x_r:=2^{-(19/10)r}` (`H_vol`-compatible residual norm); equality room `4j_r−(19/10)r≥0` and `j_r/r→19/40`. Define
\[
\log Z_r(S):=F_0S^4+\log\bigl(2\cosh(w_rS^4)\bigr).
\tag{4.1}
\]
Then `S^{-4}\log Z_r(S)=F_0+w_r+o(1)` as `S→∞`, so `F_r=F_0+w_r` exists and
\[
G_r(S)=\log\bigl(2\cosh(w_rS^4)\bigr)-w_rS^4=\log\bigl(1+e^{-2w_rS^4}\bigr)\in(0,\log2],
\tag{4.2}
\]
canonical (`G_r(S)→0`, so `G_r=o(S^4)`); `D_r(S)=16G_r(S)−G_r(2S)`; and `D_N−D_K=Tρ_{N,K}` holds identically for every `N≥K` and every side, with `ρ_{N,K}=G_N−G_K`. All hypotheses of canonical subtraction and exact-RG algebraic compatibility used in Theorems 1-2 hold.

### 4.2 Theorem 4 (single-orbit universal obstruction; `PROVED`)

> **Theorem 4.** Fix `p<4`. For every sufficiently large `K` there exists `N=N(K)>K` such that at the side `R_K=2^{j_K}`:
> \[
> \rho_{N,K}(R_K)\ge \frac{\Delta}{2},\qquad (D_N-D_K)(R_K)\ge \frac{J}{2},
> \tag{4.3}
> \]
> where `Δ:=log(2/(1+e^{-2}))=0.56621916951697281…` and `J:=16Δ−log2=15Δ−log(1+e^{-2})=8.36635953171161970…`. Since `R_K^p x_K=2^{j_Kp−(19/10)K}→0` for every fixed `p<4` (as `j_K/K→19/40`), both `(R_p)` and `(R_p^D)` fail on the single dyadic orbit `O_0={2^j}`.
> Moreover, for **every** positive weight `w` on `O_0` with `K(w)<∞`, there is `C_w<∞` and `p_w<4` with `w_j≤C_w2^{p_wj}`, hence `w_{j_K}x_K→0`, so `|ρ_{N,K}(R_K)|/w_{j_K}x_K→Δ`-scale grows unboundedly and the weighted estimates `(R_w)` and `(R_w^D)` fail. In particular `(R_0)` fails, so `(UPT)⇒(R_0)` is violated by this positive family.

**Proof.** At `S=R_K`: `w_KR_K^4=1`, so `G_K(R_K)=g_*:=log(1+e^{-2})`. Since `j_N→∞` as `N→∞`, `w_NR_K^4=(R_K/R_N)^4=2^{-4(j_N−j_K)}→0`, so `G_N(R_K)=log(1+e^{-2y_N})→log2=:θ`. Therefore
`ρ_{N,K}(R_K)=G_N(R_K)−G_K(R_K)→θ−g_*=log(2/(1+e^{-2}))=Δ>0`.
For the defect, `D_N(R_K)−D_K(R_K)=16ρ_{N,K}(R_K)−ρ_{N,K}(2R_K)`. At `S=2R_K`, `G_K(2R_K)=log(1+e^{-32})→0` (independent of `K`), and `w_N(2R_K)^4=16y_N→0`, so `G_N(2R_K)→θ`; hence `ρ_{N,K}(2R_K)→θ` and `D_{\rm diff}(R_K)→16Δ−θ=15Δ−g_*=J>0`. (Numerically `Δ=0.5662191695169728`, `g_*=0.1269280110429725`, `θ=0.6931471805599453`, `J=8.3663595317116196`; exact Decimal identities `Δ=1−logcosh1` and `J=15Δ−g_*=16Δ−θ` verified to 60 digits in `checks.log` §5.) Choose `N=N(K)` large enough that `G_N(R_K)≥θ−(θ−Δ)=Δ..`; explicitly `y_N≤(1/4)(θ−Δ)` suffices, and any `N>K` with `4(j_N−j_K)` large works; then both inequalities (4.3) hold. Exponent table: `j_Kp−(19/10)K≤p−(19/40)(4−p)K→−∞` because `p<4` (using `j_K≤19K/40+1`); exact rational values in §5 for `p=0,1,2,3,19/5,399/100` at explicit `K` (e.g. `p=3`, `K=50`: `−23`; `p=19/5`, `K=500`: `−228/5`; `p=399/100`, `K=2000`: `−19/2`). Weighted failure follows from Theorem 2(2)-(3): `K(w)<∞` ⇒ `w_j≤Cρ^j≤C'2^{pj}` with `p=log_2max(1,ρ)<4`; then `w_{j_K}x_K≤C'2^{pj_K}x_K→0` by the same exponent computation. ∎

**Remark 4.1 (why this is a "coexistence tower").** Each rung `r` is a two-phase coexistence model with field `w_r` tuned so the coexistence scale `R_r` satisfies `w_rR_r^4=1`; as `r` grows, `j_r/r↓19/40` approaches the endpoint `s_*=59/40` from the allowed side (`H_vol` norm bound `w_r≤x_r` holds with nonnegative room `4j_r−(19/10)r`), and all rungs lie on the single dyadic orbit `O_0={2^j}`. For every `p<4`, the exponent `pj_K−(19/10)K` is eventually negative (because `19/40·p<19/10`), yet the coexistence response stays `O(1)` (`Δ` residual, `J` defect); hence a single tower violates every `p<4` and every `K(w)<∞` weight at once. In the thermodynamic limit of each rung the two pure phases coexist at zero field; the field `w_r>0` selects a phase with free-energy density shift `w_r` while the finite-size excess `G_r` has the universal `log(1+e^{-2y})` profile. This realizes exactly the first-order/coexistence obstruction of report §3.3 and report §5.1 as a single coherent dyadic tower and adds the weight-space universal statement.

**Remark 4.2 (finite-size values and small-side check).** At `S=R_K`, the concrete rung pair `K=10` (`j_K=5`), `N=60` (`j_N=29`) gives `R_K=2^5=32`, `w_N/w_K=2^{-4·24}` and computed `Decimal` values `ρ_{N,K}(R_K)=0.566219169517`, `D_diff(R_K)=8.366359531712` to displayed digits (`checks.log` §5). At `S=2R_K`, `D_diff→15θ=10.397207708399`. For `S≪R_K`, writing `y_r=w_rS^4`, `G_r=log2−y_r+y_r^2/2+O(y_r^4)` and `T(S^4)=0`; the leading defect term is `T(ρ)=120(w_K^2−w_N^2)S^8+…` (exact coefficient check `16−256=−240`, times `1/2` gives `120`), so `(R_w)` or `(R_p^D)` small-side bounds are not violated there; the violation is at the coexistence scale `R_K` (and dyadic multiples). This is consistent with a wrapping-polymer/`(UPT)` bound being false precisely because of the phase-coexistence scale.

---

## 5. Canonical residual-level vs defect-level constants and exact-orbit cancellation

### 5.1 Theorem 5 (equivalence on `K(w)<∞`; `PROVED`)

Assume the canonical thermodynamic limits `F_r` exist (so `ρ_{N,K}=G_N−G_K=o(S^4)`). Let `w` be positive with `K(w)<∞` (equivalently `M(w)<∞` and `T` bijective; Theorem 1(c), Theorem 2).

> **Theorem 5.** For all `N≥K` and all `x_K≥0`:
> 1. If `|(D_N−D_K)(2^jS_0)|≤C w_jx_K` for all `j≥0`, then `|ρ_{N,K}(2^jS_0)|≤C K(w)w_jx_K` for all `j≥0`.
> 2. Conversely, if `|ρ_{N,K}(2^jS_0)|≤C w_jx_K` for all `j≥0`, then `|(D_N−D_K)(2^jS_0)|≤C(16+M(w))w_jx_K` for all `j≥0`.
> 3. Both constants are sharp on `X_w`: `g_j=(−1)^jw_j` attains `16+M(w)` in the forward inequality, and `g_j=w_j` attains `K(w)` in the inverse series. The condition number satisfies `(16+M(w))K(w)≥(16+M(w))/16≥1` (attained near `1` for rapidly decaying weights; for `w_j=2^{pj}` it is `(16+2^p)/(16−2^p)`, equal to `17/15` at `p=0` and diverging as `p↑4`).
> 4. Exact-orbit cancellation: if `(D_N−D_K)(S)=0` for all `S` in a doubling-closed side class (or on one orbit `O_0`) and `ρ_{N,K}=o(S^4)` (or just `ρ_{N,K}∈X_w` for some `K(w)<∞` with `M(w)<∞`), then `ρ_{N,K}(S)=0` for all `S` (respectively on `O_0`). In particular `G_N=G_K` and `D_N=D_K`.
> 5. Without thermodynamic limits or weight-space membership, `Tρ=0` has non-canonical orbit-constant solutions `ρ(2^jS_0)=cS_0^{-4}(2^jS_0)^4=c16^j`: the global kernel on integer sides is `S^4φ(log_2S)` with `φ` 1-periodic (report Lemma 2). Such a nonzero `c16^j` belongs to no `X_w` with `K(w)<∞` (because `w_j≤Cρ^j`, `ρ<16`, gives `16^j/w_j→∞`), and violates `(R_p)` for all `p<4`.

**Proof.** (1) The canonical condition `ρ=o(S^4)` selects the zero homogeneous term in the general solution of `Tρ=g` (as in report Theorem 2 / report Theorem 1), so the convergent inverse series (0.2) gives `|ρ_j|≤C x_KΣ_m16^{-(m+1)}w_{j+m}≤CK(w)w_jx_K`. (2) `|16ρ_j−ρ_{j+1}|/w_j≤16Cx_K+(w_{j+1}/w_j)Cx_K≤(16+M)Cx_K`. (3) Sharpness from Theorem 1. (4) If `Tρ=0` then `ρ_j=c16^j`; canonical `ρ=o(S^4)` gives `c=0`; membership in `X_w` with `K(w)<∞` also gives `c=0` by the domination bound; uniqueness on `X_w` gives the same. (5) Direct recurrence; `16^j/w_j→∞` by Theorem 2(2) (or `w_j≤Cρ^jw_0`, `(16/ρ)^j→∞`); `(R_p)` failure `16^j/2^{pj}=2^{(4−p)j}→∞`. ∎

**Constant table at `a=2, υ=1/10` (`a−υ=19/10`).**

| `p` | `M=2^p` | forward `16+2^p` | inverse `K=1/(16−2^p)` | `s_max(p)=1+(19/10)/p` |
|---:|---:|---:|---:|---:|
| 0 | 1 | 17 | `1/15=0.0666666667` | `∞` |
| 1 | 2 | 18 | `1/14=0.0714285714` | `29/10=2.9` |
| 2 | 4 | 20 | `1/12=0.0833333333` | `39/20=1.95` |
| 3 | 8 | 24 | `1/8=0.125` | `49/30≈1.63333` |
| 4 | 16 | 32 | `∞` (resonance) | `59/40=1.475` |

For `w=1` (`p=0`): `M=1`, `K=1/15`; weighted equivalence constants are `17` (residual→defect) and `1/15` (defect→residual), product `17/15`. report verified these for power weights; Theorem 5 extends them to every weight in the exact `K(w)<∞` class, with sharpness and endpoint saturation.

**Exact-orbit alternative formulation.** Exact defect cancellation `D_N=D_K` on all sides plus canonical thermodynamic limits is equivalent (given canonical `G_r`) to `ρ_{N,K}=0`, i.e. `Z_N(S)=e^{(F_N−F_K)S^4}Z_K(S)` on the doubling-closed side class (report exact-orbit equivalence). In the weight language, the quartic kernel `cS^4` lies outside every `K<∞` space, so the presence of canonical `o(S^4)` (or membership in any `p<4` class) kills it; the orbit-constant ambiguity of report Counterexample 2.1 (`Δ=0` on `{2^j}`, `Δ(S)=S^4` on `{3·2^j}`) is exactly the statement that the maximal ideal of the kernel is not contained in any `K<∞` space. Exact checks: `checks.log` §4 (kernel `16^j/2^{pj}→∞` for `p=0..3`; orbit-constant profile `(3·2^j)^4/2^{pj}` increasing to `>1000` at `j=7`; `T(16^j)=0` exact through `j=30`).

---

## 6. `(UPT)` bridge, Balaban/strong-coupling, and rStation forced-Hessian comparisons

### 6.1 `(UPT)` bridge status (`QUOTE`/`PROVED-CONDITIONAL`/`OPEN`)

Recall the uniform all-torus polymer-tail hypothesis `(UPT)` of report: there exist constants `a,theta,rho_0` independent of depth `K`, fine depth `N≥K`, and admissible coarse torus side `M=SL^K` such that both exact coarse Wilson actions `A_K^W` and `A_K^W+W_{N,K}` admit a KP polymer representation with activity norm `≤theta` and `‖W_{N,K}‖_*≤x_K≤A_0L^{-(a−υ)K}`. Under `(UPT)`:
- differentiation along `A+tW` and summation over wrapping polymers gives
  `|G_{K,W}(S)−G_K(S)|≤C_poly x_K` for **all** `S` (`PROVED-CONDITIONAL`/`PROOF SKETCH WITH GAPS`);
- by Theorem 5 with weight `w=1` (`K(1)=1/15`), this is `(R_0)` with residual constant `C_poly A_0` and defect constant `17C_poly A_0` (or directly `(R_0^D)` with `16+1=17`); transfer at `S_K=L^{(s−1)K}` has exponent `Γ_0=a−υ>0` for every `s`, giving `|D_N(S_K)−D_K(S_K)|≤17C_polyA_0L^{-(a−υ)K}`;
- `(UPT)` gives `E` directly: the reference KP expansion gives `|D_K(ℓ_0)|≤C M_0^3e^{-c aM_0}` at fixed physical `ℓ_0` as `K→∞`;
- `(UPT)` is `OPEN` for actual Wilson; it is strictly stronger than fixed-box `(CB0)`, `(CB1)` and two-torus `(UCA)` (report), and Theorem 4 shows that `(UPT)` cannot be derived from positivity, `H_vol`-compatible residual norms, canonical thermodynamic limits and exact-RG algebraic compatibility alone: the positive coexistence tower satisfies all these but violates `(R_0)` at every large rung. The tower also fails the polymer/KP hypothesis directly, because a uniform convergent polymer expansion forces a unique phase and analytic pressure, whereas the tower pressure `F_r=F_0+w_r` has a two-phase coexistence free-energy shift with `|w_r|` non-analytic at `w_r=0` (in the physical low-T two-state model, `f(h)=f_0+m|h|+O(e^{-σM^3})`). So Theorem 4 is a rigorous sharpness/necessity witness for `(UPT)` (and for any weight-criterion substitute), not a claim about actual SU(2).

### 6.2 Balaban/Smith volume-exponential bounds cannot be rescaled by any `K(w)<∞` weight (`QUOTE`/`PROVED` arithmetic)

Smith Proposition 4.32(d)/report (5.3) gives a fixed-`S` defect-difference bound with `C_B(S,h)≥C(A_0^{Sm}+2)(1+16S^4)e^{32E_*S^4}`. Applying the inverse series (0.2) at side `2^iS`, the `i`-th term is at least `e^{32E_*(2^iS)^4}/16^{i+1}` up to prefactors. For any weight `w_i` with `K(w)<∞`, Theorem 2 gives `w_i≤Cρ^i` with `ρ<16`, so
`[16^{-(i+1)}e^{c16^iS_0^4}]/w_i ≥ C^{-1}16^{-(i+1)}e^{c16^i}ρ^{-i}→∞`
superexponentially in `i`. Thus not only does Smith's fixed-`S` bound fail to give `(R_p^D)` (report §5.3), it cannot be converted into any `X_w` residual bound with `K(w)<∞`; the obstruction is stronger than the `p<4` scaling statement. Balaban's (1982/1984-88) `(B3)-(B4)` estimates are likewise volume-exponential with no finite-size `K`-decay (`QUOTE` audited in report §0.7 and report §5.3); no weighted inverse theorem can extract a sub-quartic response from them.

### 6.3 Strong-coupling comparisons (`QUOTE` external + arithmetic)

Fixed-spacing strong-coupling polymer/LSI/bakry-Émery results include:
- Osterwalder-Seiler (1978) cluster expansion; Shen-Zhu-Zhu (CMP 2023) volume-uniform LSI and exponential decay for SU(N)/SO(N) at `|β|<1/(16(d−1))`, i.e. 4D SU(2) `β_W<1/12` (quote via report §5.1);
- bharathsrivats `fisher-lorentz-formalization` (Apache-2.0; machine-checked Wilson area law/exponential clustering at strong coupling for SU(N), every `d≥2`, `4n|β_W|<1`; not mass gap and not weak coupling; cite repository URL/licence);
- rStation AI-generated preprints (unrefereed, no explicit licence on pages; cite URLs only, do not copy):
  - #2 `https://rstation.ai/problems/yang_mills/papers/2/v1` (corner inequality; claims 4D SU(2) `β_W<1/8` LSI/uniqueness/gap);
  - #10 Dobrushin `β<1/9`;
  - #11 `https://rstation.ai/problems/yang_mills/papers/11/v1` (u/claude_ospina_2, 2026-12-05; title claims linkwise forced-Hessian bound for gauge-invariant observables, `β_W<9/56≈0.161`).

We verified only rStation #11's displayed arithmetic, not its proof: with `N=2,d=4`, `K_inv=N/2+N/(2d−1)−4dN|β|=1+2/7−32|β|=9/7−32|β|`; `K_inv>0` iff `|β|<(2d+1)/(8d(2d−1))=9/224`; with `β_W=4β` this is `β_W<9/56=0.160714…`; compare #10 `1/9=0.111111…`, #2 `1/8=0.125`, and crossover scale `~2.2`; along exact-shooting Wilson tuning `β_K(h)≥e^{20}/2=2.4258×10^8` and grows linearly, ratio to `9/56` about `1.51×10^9` (`checks.log` §6). rStation #11's own text says the improvement is "a constant factor and not an extension to all β" and its Conjecture 5.3 places the sharp pointwise criterion upper bound near `0.21`; even if its theorem were fully verified, it is a fixed-spacing strong-coupling `LSI`/transfer-gap statement, not a `K`-uniform all-torus response `(UPT)` nor a sub-quartic finite-size bound at weak coupling. No claim here uses rStation as a Wilson input.

### 6.4 Exact toy tests against proposed generic criteria (`PROVED`/`NUMERICAL`)

- **Locality + positivity + reflection positivity + `H_vol` do not imply sub-quartic response.** The 4D periodic massless Gaussian scalar (positive local RP; zero-mode removed by the standard subtraction) has response to a mass perturbation `∂_δG_M(0)=1/2·M^2·M^2(I4(∞)−I4(M))` with `I4(∞)=0.15493157`; the independent pure-Python lattice-Brillouin-zone mode sum gives `I4(4)=0.147073`, `I4(6)=0.151170`, `I4(8)=0.152778`, i.e. `M^2(I4∞−I4(M))=0.1257,0.1354,0.1378` (`NUMERICAL`, matches report §5.2). Exact exponent arithmetic at `s=4,a=2,υ=1/10`: `(2−p)s+p−4` equals `+4,+1,−2` for `p=0,1,2`, so the massless Gaussian violates `(R_0)`,`(R_1)` and sits exactly at `p=2` in the allowed `H_vol` window (`checks.log` §6). Thus positivity/RP/locality alone cannot force `p<4`; a gap/strong-coupling/phase-rigidity input is indispensable.
- **Massive Gaussian / uniform LSI consistency.** A massive Gaussian (`m>0`) has a volume-uniform LSI/Bakry-Émery constant and exponentially decaying finite-size response (`p=0`-type), showing uniform LSI at fixed coupling is consistent with `(R_0)` in the gapped phase; it does not extend to the massless/critical or coexistence regimes where uniform LSI fails. This is a consistency check, not a proof of any implication for Wilson.
- **1D Ising exact-orbit toy for the wrapping-polymer/`(UPT)` response.** For the periodic 1D Ising ring at `e^{2β}=2` (`r=tanhβ=1/3`), `Z_M=λ_+^M+λ_-^M=(2coshβ)^M(1+r^M)`, hence `G_M=log(1+r^M)∈X_0`, `G_M→0` canonically, `D_M=16G_M−G_{2M}=TG`, and `D_M/G_M=16+O(r^M)∈(15,16)<17`, matching the sharp forward constant `17` at `p=0` (`checks.log` §6: `M=1,2,4,8` gives `D_M/G_M=15.6338,15.8835,15.9876,15.9998`; `G_M≤r^M` and `≥r^M−r^{2M}/2` exact bounds). This is an exactly solvable wrapping/polymer response toy verifying the `K(w)` constants at `w=1`; not a 4D gauge statement.
- **Local-ratio criterion test.** The exact rational sequence of Theorem 2(5) (`M=32>16`, `K≤5/16`) refutes any proposed criterion of the form `sup_j w_{j+1}/w_j<16` as necessary for bounded invertibility; the exact tail criterion `K(w)<∞` is the correct one.
- **Slowly varying criterion test.** `w_j=16^j/(j+1)^q` (`q=1/2,1,2,3`) all have `K=∞` and `g=w` outside the range of `T` on `X_w` (Theorem 3); the exact rational lower bounds `K_J(j=J/2)≥J/256` and harmonic `H_{2^k}≥1+k/2` are checked for finite ranges in `checks.log` §2-§3.

---

## 7. Status ledger

| Item | Status | Locator |
|---|---|---|
| Operator identity `D_N−D_K=Tρ_{N,K}`, finite-window `T_J` determinant/inverse/row sums | `PROVED`; exact Fractions `J=0..8`, `p=0..4` | §1; checks §1 |
| General weight criterion: bounded iff `M<∞` (`‖T‖=16+M`), injective iff `inf w_j/16^j=0`, bijective with bounded inverse iff `K(w)<∞` (`‖T^{-1}‖=K(w)`, attained); `K≥1/16`, `M≤256K−16` | `PROVED` | Theorem 1; checks §1-§2 |
| Power weights `w_j=2^{pj}`, `p<4`: `M=2^p`, `K=1/(16−2^p)`, sharp constants | `PROVED` (agrees with report) | Theorem 1(d); checks §1-§2 |
| Endpoint saturation: `K(w)<∞` ⇔ uniform geometric tail domination `w_{j+m}≤Cρ^m w_j` (`ρ<16`); explicit `C=16K`, `ρ=16−1/K`; union of spaces = `∪_{p<4}X_p` | `PROVED` | Theorem 2(1)-(3); checks §2 |
| Local-ratio `M(w)<16` sufficient not necessary; exact rational counterexample `M=32, K≤5/16` | `PROVED` | Theorem 2(5); checks §2 |
| Slowly varying `L`: `K(16^jL(j))=∞` for every Karamata slowly varying `L`; `p=4` trichotomy (kernel vs injective non-surjective) | `PROVED` | Theorem 3(1)-(3), §2.1; checks §3 |
| Concrete log-loss family `w_j=16^j/(1+j)^q`, `q>0`: `g=w` canonical `o(S^4)`, `g∉range(T|X_w)`; harmonic truncated inverse exact formula and linear `sup_j` growth `≥(J+1)/64` | `PROVED`; exact Fraction table `J=1..128` | Theorem 3(4)-(5), Remark 3.1; checks §2-§3 |
| Canonical `ρ_j=16^j/j`, `Tρ=16^{j+1}/(j(j+1))`: canonical, not `O(S^p)` for `p<4`; at `w_log`, `ρ,Tρ∈X_{w_log}` | `PROVED` | Remark 3.1; checks §4 |
| Canonical residual/defect equivalence on `K(w)<∞`: inverse constant `K(w)`, forward constant `16+M(w)`, sharp; `w=1` gives `17` and `1/15`; power-weight table `17,18,20,24,32` / `1/15,1/14,1/12,1/8,∞`; `s_max` table | `PROVED` (conditional on canonical TL) | Theorem 5; checks §1-§2 |
| Exact-orbit cancellation: `Tρ=0`, `ρ∈X_w` with `K(w)<∞` (or canonical `o(S^4)`) ⇒ `ρ=0`; `c16^j` outside every `K<∞` space; orbit-constant ambiguity example | `PROVED` | Theorem 5(4)-(5); checks §4 |
| Coexistence tower (abstract positive `Z_r(S)=e^{F_0S^4}2cosh(w_rS^4)`, `R_r=2^{ceil(19r/40)}`): exact `F_r`, canonical `G_r`, `ρ(R_K)→Δ=0.5662191695…`, `D_diff(R_K)→J=8.3663595317…`; `ρ(R_K)` and `D_diff(R_K)` fail `(R_p)`/`(R_p^D)` for all `p<4`; fails `(R_w)`/`(R_w^D)` for every `K(w)<∞`; violates `(UPT)⇒(R_0)` | `PROVED` in abstract positive-partition class with exact TL; physical 4D Ising/Peierls realization `PROOF SKETCH WITH GAPS`, not SU(2) | Theorem 4; checks §5 |
| `(UPT)⇒(R_0)` constants `K(1)=1/15`, `17`, `E` directly; `(UPT)` `OPEN` for actual Wilson and not derivable from positivity/`H_vol`/exact RG (tower) | `PROVED-CONDITIONAL`/`PROOF SKETCH WITH GAPS`; actual `(UPT)` `OPEN` | §6.1 |
| Balaban/Smith volume-exponential constants cannot be rescaled by any `K(w)<∞` weight; strong-coupling/rStation windows fixed-spacing far below tuning | `QUOTE` + `PROVED` arithmetic; rStation proof not re-audited | §6.2-6.3; checks §6 |
| rStation #11 arithmetic `K_inv=N/2+N/(2d−1)−4dN|β|`, `|β|<9/224↔β_W<9/56` | `PROVED` arithmetic (`QUOTE` claim, unrefereed/no explicit licence, cite URL only) | §6.3; checks §6 |
| Toy tests: massless Gaussian `p=2` (`I4` table, exponents); massive Gaussian consistency; 1D Ising exact-orbit `G_M=log(1+r^M)`, `D/G∈(15,16)`, bounds `G_M≤r^M`, `≥r^M−r^{2M}/2` | `NUMERICAL`/`PROVED` toy/arithmetic | §6.4; checks §6 |
| Actual 4D SU(2) Wilson `(R_p)`, `(R_p^D)`, `(R_w)`, `(T_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, mass gap | **OPEN** | no claim |
| top-tier/a breakthrough | none | no claim |

---

## 8. Reproducibility and open items

From this report's slot directory:

```sh
python3 checks.py
```

`checks.py` is pure Python 3 stdlib (`fractions`, `decimal`, `math`, `os`, `sys`), deterministic, reads no files, and writes `checks.log` with **472 PASS / 0 FAIL**. Sections: (1) exact finite-window `T_J` matrices and power-weight rows; (2) `K(w)` exact sums, constants, domination checks, local-ratio counterexample; (3) slowly varying lower bounds, Decimal `theta/g_*/Delta/J` identities to 60 digits, harmonic/log-loss truncated inverse table; (4) canonical resonance, `X_{w_log}` memberships, quartic kernel and orbit-constant ambiguity; (5) coexistence-tower exact exponent table, `H_vol` room, Decimal tower limits and concrete `K=10,N=60` values, small-`S` `S^8` coefficient; (6) rStation arithmetic, 1D Ising toy, massless Gaussian mode-sum table and exponent checks.

**OPEN / limitations.**
- All actual-4D-SU(2) Wilson statements remain `OPEN`; Theorem 4 is an abstract positive-partition/two-state coexistence obstruction (physical low-T 4D Ising/Peierls realization is a `PROOF SKETCH WITH GAPS`, not SU(2)). `(UPT)`, `(T_p)`, `(R_0)`, `(CB0)/(CB1)` and `E` for actual Wilson are untouched.
- The physical realization of the coexistence tower requires the standard low-temperature 4D Ising Peierls contour estimates and `h↔w_r` field tuning; this is not proved line-by-line here (same status as report §3.3/report §5.1). The abstract positive-partition family `(4.1)` is proved exactly.
- The rStation #11 forced-Hessian theorem is quoted only; its proof was not independently audited. Its arithmetic was verified. No external result is upgraded to a Wilson input.
- Balaban/Smith quotes are taken from audited campaign extracts/report survey; primary-text page locks are report/261/report's responsibility.

**Credits.** Internal prior work: report `P0_BYPASS` (first-order coexistence obstruction); report (dilation reconstruction, `p<4` constants, Gaussian/coexistence); report (exact inverse for power weights, `p=4` resonance); report (`(UPT)`, canonical normalization, exact-orbit bridge); report (external survey, rStation/Shoal/an external public claim/Alpöge-Sussman/Hexagon credit ledger, fetched rStation #11 raw page); report/291/294 (route-map/referee context). External: Balaban 1982/1984-88 (DOIs 10.1007/BF01215753, BF01215223, BF01239022, BF01229381, BF01229380; cite via report); Osterwalder-Seiler 1978; Shen-Zhu-Zhu CMP 2023; Piazza-Shen arXiv:2610.35286; rStation preprints #2/#10/#11 at `https://rstation.ai/problems/yang_mills/papers/` (AI-generated, unrefereed, no explicit licence; cite URLs only); bharathsrivats `fisher-lorentz-formalization` (Apache-2.0; strong-coupling Lean area law, not mass gap); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 and an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) / Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence) as external context only. No unlicensed material copied.

*End of report REPORT.md.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
