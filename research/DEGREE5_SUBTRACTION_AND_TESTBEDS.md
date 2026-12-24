# E3 Certified Computation: exact degree-5 OPE subtraction quotient, channel/floor testbeds, and Ward-reconstruction finite-matrix checks

**Role:** Campaign C19, Computation/Certification 3 · **Date:** 2026-12-23
**Reproducibility files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic, reads no files), `checks.log`.
**Labels (strict):** `PROVED` = complete proof or exact finite/representation/rational computation certified here; `PROVED-CONDITIONAL` = proved from explicitly named unproved source inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE`; `OPEN`. Every actual-Wilson statement below remains `OPEN`.

---

## 0. Verdict

1. **New exact OPE-subtraction result (PROVED, finite B₄ representation theory).** For the Smith degree-5 dictionary `V₅` (dim 120), the divergence subspace `DF = ∂(V₄)` (dim 84), and the quotient `Q = V₅/DF` (dim 36), exact character integration over all 384 elements of `B₄` gives:
   ```
   Hom_{B4}(Sym^m R⁴⊗R⁴, V4, V5, DF, Q),  m=0..7:
     V4: (0, 3, 0, 12, 0, 31, 0, 63)
     V5: (3, 0, 26, 0, 89, 0, 212, 0)
     DF: (3, 0, 22, 0, 71, 0, 164, 0)
     Q : (0, 0, 4, 0, 18, 0, 48, 0).
   ```
   Consequently (i) `Hom_{B4}(R⁴,Q)=0` and `Hom_{B4}(R⁴,DF)→Hom_{B4}(R⁴,V5)` is an isomorphism between 3-dimensional spaces: every `B₄`-equivariant degree-5 map `R⁴→V₅` lands in the total-derivative subspace `DF`, independently certifying Smith's degree-5 integration-by-parts step (`sec07.tex:2152-2160`); (ii) at even Taylor orders `m=2,4,6` there are **non-zero** equivariant maps into `Q` (`4,18,48` channels) that are *not* total derivatives. The by-parts reduction is therefore specific to the linear-in-`χ` (order-zero Taylor `m=0`) structure of `K_j`; any higher-`χ`/quadratic extension must subtract the 36-dimensional quotient `Q` explicitly. Labels: `PROVED` (exact finite character computation).
2. **Exact channel/subtraction and endpoint certification (PROVED algebra; 1,260 integer + 960 fractional exact sum identities).** Independent reproduction confirms `Raw(d,w;κ)=a^{w-7}Σ_j s_j^{d-w-κ}(1+log(1/s_j))^P`, `σ=max(7−w,7−d+κ)`, unique minimal connected subtraction `{4,5}` (`{0,4,5}` if the constant channel is retained), `m_min(κ)=floor(5+κ)`, first-order parity `w=6` term `raw σ=2` (`d=4`) vs `σ=1` (`d≥5`, log at `d=5`), and exact `P=1,2` polynomial log sums. **Erratum flagged:** A prior report §0 item 5's unqualified endpoint `η∈(0,1−κ]` (and `(0,1]` at `κ=0`) is false when `P>K` (at `P=1,K=0,η=1`, the exact ratio `1+N log L→∞`); the corrected piecewise endpoint of a prior report stands (`(0,1−κ]` iff `P≤K`, else `(0,1−κ)`; at `κ=0` Smith's `η∈(0,1)` excludes 1 anyway).
3. **Finite-filtration `(I1)` testbed (PROVED finite identities).** Exact rational partitions, coarse-weight constants, single-atom spike attainment, strict supermartingale `p_j`, maximal martingale `q_{j,N}=E[p_N|F_j]=ν(A)CP_{j,N}≤p_j`, martingale tower identity and floor optimum `C_opt=max b_j/q_{j,N}` are all re-verified exactly; the tower test gives `q_{j,3}=1/8` at every atom vs `p=(1/2,1/4,1/8)`, `C_opt(1/100)=2/25`.
4. **Gaussian/OS/Ward finite-matrix and finite-group testbed (PROVED finite identities; not a Wilson theorem).** For the massive 1D Gaussian chain `G_{ij}=q^{|i−j|}` (`q=1/2,1/3,2/3`, `2n=4,6,8`), the OS half-space kernel `M_{ij}=G_{i,2n−1−j}=q^{2n−1}q^{−i}q^{−j}` is explicitly rank-one PSD with exact rational quadratic forms; interior rows satisfy the exact Ward/Green identity `(q+q^{−1})G_{ij}−G_{i+1,j}−G_{i−1,j}=(q^{−1}−q)δ_{ij}`; the time-two-point Hankel matrix `q^{t+s}` is rank-one PSD. The Z₂ transfer matrix `[[t,t^{−1}],[t^{−1},t]]` has nonnegative eigenvalues `t±t^{−1}` for rational `t≥1`. These certify the finite-chain algebra behind OS reconstruction/Ward positivity on a solvable testbed; they do not prove Wilson OS/Ward.
5. **Finite-volume Wilson bare-link density audit (PROVED arithmetic; qualifies a prior report).** A `n'^4` block touches at most `24(n'+1)^4≤384 n'^4` plaquettes; with Wilson plaquette action in `[0,2]`, the bare-link density w.r.t. Haar is bounded below by `e^{-1536β n'^4}` (also `Z≥e^{-768β n'^4}`). Hence `κ_eff=log(1/floor)/log(1/a) ≥ (768/5)n'^4/(n'−1)` (at `β=1/10`, `a=1/n'`), which diverges super-polynomially (`n'^4`). This lower bound is **too small** to satisfy the polynomial/log floor `κ<1` required by the density-floor criterion; it cannot supply Wilson `(I1)` or `(I1')_varpi`. Actual Wilson `(I1)`, density floor, `(I2)`, `E`, mass gap remain `OPEN`.
6. **Conditional chain unchanged:** `(H-I1-ext)+(H-OPE-ext)+exact d_C≤5 subtraction+floor κ<1 (+endpoint P≤K)` ⇒ `(IB_η)` ⇒ `(FT1)` ⇒ Ward/stress ⇒ `F3` ⇒ (with `E`) scalar `E1` ⇒ scalar-`D₀` Wightman reconstruction. Actual Wilson premises: `OPEN`. No breakthrough actual-Wilson result.

---

## 1. Degree-5 quotient theorem and proof

**Setup (Smith `s05:def:dictionary`, `sec07.tex:2150-2160`).** `B₄⊂O(4)` is the order-384 signed permutation group. The weighted-degree-4 gauge-invariant dictionary is `V₄=Sym²(Λ²R⁴)` (dim 21); the frame space `F` is 21-dimensional; `V₅` is the degree-5 invariant space (dim 120, modeled as `Λ²R⁴⊗[(R⁴⊗Λ²R⁴)/Λ³R⁴]`); `DF=∂(V₄)` is the 84-dimensional total-derivative subspace; `Q=V₅/DF` has dim 36. Constants: `V₄(-I)=+21`, `V₅(-I)=−120`, `DF(-I)=−84`, `Q(-I)=−36` (central inversion).

**Theorem 1 (`PROVED`).** With characters `χ_W(g)=tr_W(g)` integrated exactly over the 384 signed permutation matrices:
```
(1) dim(V5)=120, dim(DF)=84, dim(Q)=36;
(2) (V4)^{B4}=1, (V5)^{B4}=0, Q^{B4}=0;
(3) Hom_{B4}(Sym^m R⁴⊗R⁴, W) = <χ_{Sym^m⊗R⁴}, χ_W>:
    m:        0   1   2   3   4   5    6    7
    W=V4:     0   3   0  12   0  31    0   63
    W=V5:     3   0  26   0  89   0  212    0
    W=DF:     3   0  22   0  71   0  164    0
    W=Q :     0   0   4   0  18   0   48    0
(4) Hom_{B4}(R⁴,Q)=0 and Hom_{B4}(R⁴,DF)→Hom_{B4}(R⁴,V5) is an isomorphism (both dim 3);
(5) for m=2,4,6, Hom_{B4}(Sym^m R⁴⊗R⁴,Q) has dimension 4,18,48 respectively.
```
**Proof.** The finite group `B₄` is semisimple in characteristic 0, so `Hom_{B4}(U,W)=<χ_U,χ_W>_{B4}=|B₄|^{-1}Σ_g χ_U(g)χ_W(g)`. Enumerate the 384 signed permutation matrices `g`; compute `tr₁(g)=tr(g)`, `tr₂(g)=tr(g²)`, `det(g)`, `Λ²χ=(tr₁²−tr₂)/2`, `Λ³χ=det·tr₁`, `χ_{V₄}=(χ_{Λ²}²+χ_{Λ²}(g²))/2`, `χ_L=tr₁·χ_{Λ²}−χ_{Λ³}`, `χ_{V₅}=χ_{Λ²}χ_L`, `χ_{DF}=tr₁·χ_{V₄}`, `χ_Q=χ_{V₅}−χ_{DF}`. `Sym^m` traces are computed exactly from Newton's recurrence `(h₀,…,h₇)` on `tr(g^k)`. All inner products are exact integers (`checks.py §B`, `checks.log`); `D F⊂V₅` is automatic from the dictionary (`∂:V₄→V₅`), and `DF+Q=V₅` is verified character-wise in every degree `m`. `q.e.d.`

**Interpretation for C19.** Smith's `K_j` is linear in `χ^{(ν)}`; its order-zero Taylor coefficient at a cell is a `B₄`-equivariant map `R⁴→V₅` (`sec07.tex:2156-2160`), hence by (4) lies in `DF` and integrates by parts onto `∇χ`. This closes the degree-5 bookkeeping exactly. However, at order `m=2` in the Taylor expansion of `χ` (or if `K_j` were quadratic in `χ`), the domain is `Sym²R⁴⊗R⁴` and `Hom(·,Q)=4≠0`: four independent degree-5 channels are *not* total derivatives and cannot be removed by parts; they must be explicitly identified/subtracted as `d_C≤5` channels. This is a quantitative warning that "degree-5 is automatically a divergence" is a linear-in-`χ`/order-zero statement, not an all-order theorem. Whether such `m≥2` terms occur in the actual `R_ν`-frame OPE remains part of `OPEN` `(H-OPE-ext)`.

---

## 2. Channel power, exact coincident subtraction, parity and endpoint audit

Let `a=L^{-N}`, `s_j=aL^j` (`j=0,…,N−1`). The Ward-normalized residual pairing with channel dimension `d`, floor-loss exponent `κ≥0` and extra suppression `a^θ` is
```
Raw = a^{w-7-θ} Σ_j s_j^{d-w-κ}(1+log(1/s_j))^{P-K},   S(q)=Σ_j s_j^q=(1-L^{-Nq})/(L^q−1) (q≠0), S(0)=N.
```
**Theorem 2 (`PROVED` algebra; exact rational checks).** For `p=d−w−κ`, `Raw = a^{w-7-θ}S(p)`, and with `σ(w,d;κ,θ)=max(7−w−θ, 7−d+κ−θ)` one has `Raw=a^{−σ}Q(a)` with `Q` bounded above and below by explicit `L`-constants (or `N` at `p=0`). Exact tables verified for integer `L∈{2,3,4,5,7,16}`, `N=1..6`, `w=4..8`, `d∈{0,4,5,6,7,8,9}` and fractional `κ∈{0,1/4,1/2,3/4,1}`, `L∈{16,81}` (1,260 + 960 identities).
- **Minimal subtraction (`κ=θ=0`):** among downward-closed sets, `σ<2` for all remaining channels iff `w≥6` and all `d≤5` are subtracted; unique inclusion-minimal pass set `{0,4,5}` unconnected, `{4,5}` for connected covariance (`d=0` constant channel cancels). Leaving `d=4` gives `σ=3`; leaving `d=5` gives `σ=2`; `w=5` gives `σ=2`.
- **Weight loss `κ`:** `m_min(κ)=floor(5+κ)` is the largest dimension that must be subtracted (`m=5` for `κ<1`, `m=6` for `1≤κ<2`, etc.); `σ<2` iff `w≥6` and `m≥floor(5+κ)`. Hence `κ<1` is necessary and sufficient for the unweighted subtraction set `{4,5}` to leave margin.
- **First-order parity term (`w=6`, factor `L^{j+1-N}=Ls_j`):** exact lattice sum `β_N a L S(d−5)`. If unsubtracted: `d=4` gives raw `σ=2` (geometric, no log; `raw·a²=L a S(−1)→L/(L−1)`); `d=5` gives raw `L N/a` (`σ=1` with log); all `d≥6` give raw `O(a^{−1})` (`σ=1`, no log). Thus the generic `w=6,d=5` `σ=2` is weakened to `σ=1` for the first-order term alone; the order-zero `w=7,d=5` term still forces `d=5` subtraction. Reconciled with a prior report §0 item 5.
- **Log powers:** exact `P=1` closed form `Σ_j s_j^p(1+(N−j)M)=S₀(p)+M(N S₀(p)−Σ_j j s_j^p)` with `Σ_j j s_j^p = a^p[(L^p−N L^{Np}+(N−1)L^{(N+1)p})/(1−L^p)²]`, `M=log L`; critical `d=w` sums `Σ_j(1+(N−j)M)=N(N+1)M/2+…` (exact polynomials verified for `P=1,2`, `N≤7`).
- **Endpoint window:** with `δ=1−η−κ`, the per-step ratio is `R_j(η)=q_j^{-1}a^{δ}L^{-j(η+κ)}(1+log(1/s_j))^{P-K}` (worst `d=6,w=7`). Exact criterion: `δ>0` bounded for every fixed `P−K`; `δ=0` bounded iff `P≤K`; `δ<0` diverges. Hence window `(0,1−κ]` if `P≤K`, `(0,1−κ)` if `P>K`; nonempty iff `κ<1`. **Erratum:** A prior report §0 item 5 states `(0,1−κ]` unqualified and `(0,1]` at `κ=0`; at `η=1,P=1,K=0` the exact ratio is `1+N log L→∞`, so the endpoint must be open when `P>K` (and `η=1` lies outside Smith's `(0,1)` anyway). A prior report's correction is confirmed.

---

## 3. Finite-filtration `(I1)` / density-floor testbed

For `F_j⊂F_l` and `F_l`-measurable `w`, sharp weighted pointwise constant is `C_WPD(w)=max_ω w(ω)/p_j(ω)` with `p_j(ω)=ν(A_j(ω))`; attained by the atom spike `h=1_A/p_A`; unique maximal weight `p_j` (`C=1`); coarse `H⊂F_j` weight has `C=max_Z w_Z/min_{A⊂Z}p_j(A)`. On a refining tower, `p_j` is a strict supermartingale `E[p_{j+1}|F_j]=p_j CP_{j,j+1}≤p_j`; the maximal martingale with terminal bound `p_N` is `q_{j,N}=E[p_N|F_j]=ν(A)CP_{j,N}`; the exact floor optimum is `C_opt(b)=max_{j,A} b_j(A)/q_{j,N}(A)`, attained by `W=Cq`. Exact rational partitions and an 8-leaf 3-level split (atom masses `1/2,1/4,1/8`) re-verify all identities (`checks.py §D`): `q_{j,3}=1/8` at all atoms, strict `q<p` at splitting atoms, martingale tower identity exact, `C_opt(1/100)=2/25`. These are finite/atomic theorems (`PROVED`); they do not supply the Wilson density floor.

---

## 4. Gaussian / OS / Ward and finite-group exact testbed

- **1D massive Gaussian chain** length `2n`, covariance `G_{ij}=q^{|i−j|}`, rational `q∈{1/2,1/3,2/3}`: reflection geometry `i↦2n−1−i`; OS half-space kernel `M_{ij}=q^{2n−1}q^{−i}q^{−j}` is exactly rank-one PSD (`x^T M x=q^{2n−1}(Σ x_i q^{−i})²≥0`); for every interior row `1≤i≤2n−2`, `(q+q^{−1})G_{ij}−G_{i+1,j}−G_{i−1,j}=(q^{−1}−q)δ_{ij}` (exact Ward/Green identity); the time-Hankel `H_{ts}=q^{t+s}` is rank-one PSD. All checked with exact Fractions (`checks.py §E`).
- **Finite-group Z₂ transfer matrix** `T=[[t,t^{−1}],[t^{−1},t]]`, rational `t∈{2,3,3/2}`: `tr=2t`, `det=t²−t^{−2}`, eigenvalues `t±t^{−1}≥0` (for `t≥1`). This is the finite-chain positivity shadow of OS reconstruction; no continuum or Wilson claim.
- **Scope:** these are solvable testbeds certifying the finite-matrix algebra of reflection positivity, Ward/translation covariance and Wightman positivity; the actual Wilson `E`, `(I2)`, `F3`, scalar `E1`, and Wightman reconstruction remain conditional/`OPEN`.

---

## 5. Finite-volume Wilson bare-link density audit and caveat

For a block of `n'^4` sites in 4D, the number of touching plaquettes is at most `24(n'+1)^4≤384 n'^4` (exact for `n'≥1`). The Wilson action `S=βΣ_p(1−½tr U_p)` has `0≤S≤2β N_P≤768β n'^4`, so the bare-link measure `ν_β=Z^{-1}e^{−S}dU` satisfies `Z≥e^{−768β n'^4}` and density `dν_β/dU ≥ e^{−1536β n'^4}` uniformly. Thus any bare-link atom carries probability at least `e^{−1536β n'^4}×` (reference cell). For `a=1/n'`, `κ_eff≥1536β n'^4/log n'≥(768/5)n'^4/(n'−1)→∞` (at `β≥1/10`); in particular `κ_eff>1` and grows super-polynomially. The density-floor criterion `w_j≥c s_j^{κ}` with `κ<1` requires a **lower** bound on atom probability of order `s_j^κ`, i.e. a floor not smaller than `a^κ`; the bare-link bound is *far smaller* than `a^κ`, so it is not a usable floor and cannot prove `(I1)`/`(I1')_varpi`. This qualifies the finite-volume arithmetic of a prior report B; actual Wilson density/operator-representative floor is `OPEN`.

---

## 6. Consumer chain, Lean-ready statements, and labels

**Lean-ready implications (all constants explicit in §§2-3):**
```
(H-I1-ext) extended dictionary with W_7=a^{-7}R_nu, lower-mixing partners, (I1)
(H-OPE-ext) R_nu-frame OPE, channels d_C, |C^C(r)|<=C r^{d_C-11}(log)^P
(H-SUB5) exact coincident subtraction/identification of all d_C<=5 channels (d=0 by connectedness)
(Floor_kappa) w_j >= c s_j^kappa (log)^K with kappa<1; at eta=1-kappa require P<=K
  => sigma_max = 1+kappa < 2  => (IB_eta) for every eta in (0,min(1,1-kappa)) [closed endpoint iff P<=K]
  => (FT1) => (FT) => Ward/stress (scalar-sector probes) => F3
  => [with E=Hyp.10.16] scalar E1 on D_0, S_{n,neq}
  => [with E + existence chain] scalar-D_0 Wightman reconstruction (Thm 11.5)
```
`(H-I1-ext)`, `(H-OPE-ext)`, `(H-SUB5)`, `(Floor_kappa)` for actual Wilson, `E`, actual `(I1)`, `(I2)`, mass gap: all `OPEN`. No actual 4D SU(2) Wilson theorem is claimed. The Q-quotient result (§1) is `PROVED` finite representation theory and sharpens the scope of the degree-5 subtraction step.

---

## 7. Reproduction, checks, errata, credits

- Run from `the working archive`: `python3 checks.py > checks.log 2>&1`. Pure stdlib; deterministic; reads no files. Sections: A constants/endpoint; B B₄ modules/Hom; C channel sums/thresholds/parity/log powers; D finite filtration/tower; E Gaussian/OS/Ward/Z₂ testbed; F Wilson density exponent. See `checks.log` for the printed Hom table; final result **TOTAL PASS 5921 FAIL 0**.
- **Errata / discrepancies:** (i) a prior report §0 item 5 unqualified endpoint `(0,1−κ]` and `(0,1]` at `κ=0` fails for `P>K` (exact ratio `1+N log L`); a prior report correction stands. (ii) a prior report's phrase "even-dimensional `d_C=6` channel" conflates representation dimension (Λ²R⁴, dim 6) with weighted dimension `d_C`; the parity minima table `(7,6,7,6,7)` itself is correct and allows first-order `w=6` channels. (iii) a prior report B's bare-link finite-volume lower bound is an *upper* limitation on usable density (`κ_eff→∞`), not a proof of a power floor. (iv) a prior report first-order parity sums independently reconfirmed (`d=4 σ=2` no log; `d=5 σ=1` log; `d≥6 σ=1`).
- **Credits (read-only inputs, no external copying):** Smith TeX `sec05.tex`, `sec06.tex`, `sec07.tex` (locators above); a prior report, prior reports; a prior report, a prior report, a prior report, a prior report, a prior report; a prior report, a prior report (audited, cited). External credits unchanged from a prior report: the external public package `yang-mills-group/YM` commit `319ecd52…` (Apache-2.0, existence only, no gap), Shoal issues #8/#11, Alpöge-Sussman cite-only (no licence), Smith Zenodo 24094979; no external result closes `(I1)/(I2)/E`.

**Final labels:** degree-5 quotient theorem and Hom table: `PROVED` (finite exact representation computation); channel/subtraction/endpoint algebra and first-order sums: `PROVED` algebra (with `ERRATUM` to a prior report endpoint); finite-filtration `(I1)`/tower identities: `PROVED` finite; Gaussian/OS/Ward/Z₂ testbed: `PROVED` finite identities (not Wilson); Wilson bare-link density audit: `PROVED` arithmetic obstruction to using it as a `κ<1` floor; conditional consumer chain: `PROVED-CONDITIONAL`; actual Wilson `(I1)`, density floor, `(H-OPE-ext)`, `(I2)`, `E`, scalar `E1`, Wightman reconstruction, mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
