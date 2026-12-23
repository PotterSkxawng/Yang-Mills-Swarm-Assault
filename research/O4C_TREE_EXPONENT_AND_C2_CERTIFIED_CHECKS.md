# Certified Tree-Localization Exponent, Weighted-Harmonic Counterexample, and Exact Wick/Plaquette Checks for the Existence-Side Chain

**Role:** the current campaign Campaign C16 (O4c/LOC2, `c2^∞=B_L`, history independence, `B_eff`) - Computation/Certification 1 (E1)
**Date:** 2026-12-23
**Scope rule:** all writes confined to `the working archive`; no shared-file or the public repository edits; no auxiliary workers; pure Python 3 stdlib; no network.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Bottom line

1. **New sharp theorem (`PROVED`): the fixed-rate six-leg tree-localization sum has exact polynomial exponent `p0=24` (not `6`).** For `x=(D,D,D,D)`, the bare six-leg weight `S_6(x)` has lower bound `C(D+6,6)^4 e^{-4δD}` and upper bound `C_{δ/6}^6 (1+|x|_1)^{24} e^{-δ|x|_1}`. Hence `p0=6` at fixed rate `δ` is false, `p0=24` is sharp, and the prior reports disagreement is resolved: `24` is the exact worst-case exponent when the exponential rate `δ` is preserved; if the rate is allowed to drop to `δ'<δ`, polynomial factors are absorbable (`p=0`). This changes no `(O4c)` conclusion, but gives the exact combinatorics behind the constant `C_5^{(2)}`.
2. **Erratum E1 (`COUNTEREXAMPLE` to a stated implication; repaired statement `PROVED`).** Lemma 1 of a prior report (weighted-harmonic Toeplitz) claims that bulk convergence (2.1) alone gives `Σ_{j<N}Δ_j/u_j=(δ/A_L)log N+O_h(1)`. False: for `Δ_j=c(log(e+j))^{-q}`, `W_N(Δ)=(c/A)(log N)^{1-q}(1+o(1))`; at `q=1/2` bulk convergence holds with `δ=0` yet `W_N ~ (c/A)√log N → ∞`. Bulk convergence gives only `o(log N)`; `O_h(1)` needs the stronger weighted boundedness (or `q≥1` for the slow-log family). This is consistent with a prior report §2.2 and corrects a prior report Lemma 1's proof step.
3. **Erratum E2 (`COUNTEREXAMPLE` to an interpretive bullet in a prior report Theorem 2(b); formula (3.3) correct).** The bullet "for linear `ℓ` (`Q=0`) `B_eff` is completely independent of all unit-circle initial data **and forcing**" is false: for `R_{j+1}=-R_j+G`, `G=1`, `R_0=0`, `c_2=c_0+ℓR`, `B_eff=c_0+ℓ/2`, while `G=0` gives `c_0`. Unit-circle forcing enters through `C_rot=(I-M_rot)^{-1}G_rot∈V_*` (already in formula (3.3) and a prior report Theorem A); only the homogeneous amplitude `A_rot=R_0^{rot}-C_rot` is invisible to linear `ℓ`.
4. **Exact certified computations (all reproduce inherited claims):**
   - 23 Wick pairings `1+3+1+3+15`, all connected (`9+6` one/three-cross for `vvCCC`); exact differentiated count `463` (`4+27+9+48+375`); independent exact rational Gaussian Wick oracle agrees with the 23-channel formula for `D=3` (two seeds) and `D=4` (one seed), e.g. `60674935945280363926141/289284170757120000000` at `D=4, seed=47`. Erroneous counts `63` and `437` reproduced as the known mistakes.
   - `N_b` arithmetic: `|z_2|≤15A_0^5D` coefficient sum `1+3+1/2+3+15/2=15`; sharp linear row-sum family `F_2=D/2`; `E|W_1|^2≤22A_0^5D` (improving the safe `25`); log exponents `12+2+6=20` and `24+2+6=32`.
   - Certified rational interval enclosures for `π` (width `1.11×10^{-60}`), `log3/log13` (width `<10^{-40}`), `γ_2=51/121`, `B_L(3)=0.063910560808055`, `B_L(13)=0.149213105997897`, `A_L(3)=0.408146557323525`, `A_L(13)=0.952906917895741`, `B_L/A_L=17/(11π^2)=0.156587283810886`, and exact separation `c_*∈(0.058173,0.058174)` from the `0.058` one-box seed threshold.
   - Independently reimplemented exact rational single-plaquette SU(2) Wilson `m^2=1` computation reproduces `c_2^{pure}=1507/6144`, `L_{S_W}=-167/384`, `Q_{S_W}=1/8`, `L_{S_W^2}=5/8`, `Q_{S_W^2}=0`, `z_2(τ=1)=-397/6144` (finite local model only, not 4D Balaban/Wilson).
   - Exact Laurent scheme covariance on 4 tuples: `A'=A`, `B'=B`, `C'=C+Bc_0-Ac_1`; cohomology coefficients `a_1..a_4=(-4/3,-88/315,-176/11025,-1144/826875)`, plus `a_5=-12496/128165625`, `a_6=-357104/40372171875`, identity through degree 15; exact order-4 rotation average `Q_rot(A)=tr(Q)|A|^2/2` (`5/4` example); 80-digit `B'=B+aA` check.
5. **Campaign chain status unchanged at the open roots:** `(LOC2*)⇒(O4c)` is `PROVED-CONDITIONAL` on `(W),(H),(A),(TL),(B5')`; `(LOC2*)` from literal print is `OPEN`/`PROOF SKETCH WITH GAPS`; complex-`B` analyticity is printed at RG2 Lemma 1-2 OCR level (no explicit complex superscript, `BP_RG2_COMPLEX_B.md` absent from workspace), so strict print-only `(A1-C)` is `OPEN`; `c_2^∞=B_L`, history independence, `B_eff=B_L` and `B_eff≤B_L` for actual 4D SU(2) Wilson remain `OPEN` (no structural sign theorem; exact feedback testbed realizes both signs). No breakthrough, mass-gap, or 4D Wilson claim is made.

---

## 1. Theorem 1 - sharp fixed-rate tree-localization exponent `p_0=24` (`PROVED`)

Let `T(S)` be the number of edges of a smallest connected tree in `Z^4` spanning `S`, `|x|_1=Σ_μ|x_μ|`, and
`B(x)=Π_μ [min(0,x_μ), max(0,x_μ)]∩Z^4`.

**Lemma 1.1 (three-terminal Steiner identity).** For all `x,y∈Z^4`,
`T({0,x,y}) = (|x|_1+|y|_1+|x-y|_1)/2 = |x|_1+dist_1(y,B(x))`.

*Proof.* Any tree spanning `{0,x,y}` has length at least half the sum of pairwise distances (`sum of pairwise distances in a tree = 2·total length`; ambient distances are no larger), and the coordinatewise median `p` satisfies `|p|_1+|x-p|_1+|y-p|_1 = (|x|_1+|y|_1+|x-y|_1)/2 = |x|_1+dist_1(y,B(x))`; a star at `p` is a spanning tree. The final identity is coordinatewise: for `x_μ≥0` (other signs symmetric), `x_μ+|y_μ|+|x_μ-y_μ|=2(x_μ+dist(y_μ,[0,x_μ]))`. ∎

For `δ>0` define
`C_δ := Σ_{z∈Z^4} e^{-δ|z|_1} = ((1+e^{-δ})/(1-e^{-δ}))^4`
(so `C_{ln2}=3^4=81`) and
`S_s(x):=Σ_{y_1,…,y_s∈Z^4} exp(-δ T({0,x}∪{y_i}))`.

**Theorem 1.2 (sharp exponent).** For every `x∈Z^4` and `s≥1`,
```
S_s(x) ≤ C_{δ/s}^s |B(x)|^s e^{-δ|x|_1} ≤ C_{δ/s}^s (1+|x|_1)^{4s} e^{-δ|x|_1}.
```
For `s=6` and diagonal `x=(D,D,D,D)` (`D≥1`),
```
S_6(x) ≥ C(D+6,6)^4 e^{-4δD}.
```
Consequently, among bounds `C(1+|x|_1)^p e^{-δ|x|_1}` with the **same rate `δ`**, the exact optimal polynomial exponent for `s=6` is `p0=24`; `p0=6` is false. If any rate drop `δ'<δ` is allowed, `p=0` already suffices by absorbing `D^{24}` into `e^{(δ-δ')D}`.

*Proof.* Adding terminals cannot shorten a Steiner tree, so `T({0,x}∪{y_i}) ≥ max_i T({0,x,y_i}) = |x|_1+max_i dist_1(y_i,B(x)) ≥ |x|_1+(1/s)Σ_i dist_1(y_i,B(x))` using Lemma 1.1 and `max≥average`. Hence
`S_s(x) ≤ e^{-δ|x|_1} Π_i [Σ_{y∈Z^4} e^{-(δ/s)dist_1(y,B(x))}]`.
For each `y` choose its coordinatewise clip `b∈B(x)`; then `dist_1(y,B(x))=|y-b|_1`, so `Σ_y e^{-η dist_1(y,B)} ≤ |B|Σ_{z∈Z^4}e^{-η|z|_1}=|B|C_η`. With `η=δ/s` and `|B(x)|=Π(|x_μ|+1)≤(1+|x|_1/4)^4≤(1+|x|_1)^4`, the upper bound follows. For lower bound take `y_1≤…≤y_6` coordinatewise in `B(x)`; a monotone path `0→y_1→…→y_6→x` has length `4D`, and `T≥dist(0,x)=4D`, so `T=4D`; the number of coordinatewise nondecreasing six-tuples from `D+1` values in each of 4 coordinates is `C(D+6,6)^4`. ∎

**Exact certificates:** at `D=10`, `C(16,6)=8008`, `C(16,6)^4=4,112,408,592,388,096`, versus `(1+|x|_1)^6=41^6=4,750,104,241` (ratio `8.658×10^5`); leading lower count `C(D+6,6)^4 ∼ D^{24}/(6!)^4 = D^{24}/268,738,560,000`. The exact 3-terminal identity was checked over test `(x,y)` and the ratio table for `D=1..10` is `table_tree_exponent.csv`.

**Consequences for the campaign.** A prior report's `(1+|x|_1)^6 e^{-δ|x|_1}` claim (and a prior report's advice to "quote the sharper 6") is false if the rate `δ` is held fixed; the valid fixed-rate crude bound is `(1+|x|_1)^{24}e^{-δ|x|_1}` (prior reports). Since `(O4c)` only needs finiteness of `C_5^{(2)}` after absorbing a polynomial into `e^{-δ_1^{(2)}|x|}` with `δ_1^{(2)}<δ_0`, the `(LOC2*)⇒(O4c)` proof and all constants' existence remain valid; `p0` does not enter any exponent in `g` or `N_b`.

---

## 2. Erratum E1 - weighted-harmonic Toeplitz `O_h(1)` claim is false (`COUNTEREXAMPLE`; repaired `PROVED`)

Fix `A,h>0` and `W_N(f):=Σ_{m=1}^N f(N-m)/(h+Am)`, `S_N:=Σ_{m=1}^N 1/(h+Am)=(1/A)log N+O_h(1)`.

**Statement audited (a prior report Lemma 1).** If `Δ_j^{(N)}` is uniformly bounded and for every `ε>0`,
`sup_N sup_{εN≤j≤(1-ε)N}|Δ_j^{(N)}-δ|→0`, then `W_N(Δ)=(δ/A)log N+O_h(1)`.

**Theorem 2.1 (`PROVED` counterexample family).** For `c>0`, `0<q<1`, let `Δ_j=c(log(e+j))^{-q}` (independent of `N`). Then `Δ_j→0` uniformly on every bulk interval `[εN,(1-ε)N]`, yet
```
W_N(Δ) = (c/A)(log N)^{1-q}(1+o(1)) → +∞.
```
For `q=1`, `W_N(Δ)→c/A`; for `q>1`, `W_N(Δ)=O((log N)^{1-q})→0`.

*Proof.* Split at `m=⌊N/2⌋`. For `m≤N/2`, `N-m≥N/2`, so `(log(e+N-m))^{-q}=(log N)^{-q}(1+o(1))` uniformly and `Σ_{m≤N/2}1/(h+Am)=(1/A)log N+O_h(1)`; this gives `(c/A)(log N)^{1-q}(1+o(1))` (for `q<1`; `c/A` for `q=1`). For `m>N/2`, put `j=N-m<N/2`: the contribution is at most `c/(h+AN/2)·Σ_{j<N/2}(log(e+j))^{-q}=O(N(log N)^{-q}/N)=O((log N)^{-q})`, negligible for `q≤1` and giving `0` for `q>1` together with the first region. ∎

**Special case `q=1/2` (`COUNTEREXAMPLE`).** `Δ_j=1/√log(e+j)` satisfies the bulk hypothesis with `δ=0`, yet `W_N∼(1/A)√log N→∞`; so the claimed `O_h(1)` is false. Numerical confirmation (`h=A=1`; `table_weighted_counterexample.csv`): `W_N(0.5)=2.05086, 2.52296, 2.92982, 3.29211` at `N=10^2,10^3,10^4,10^5`, while `√log N=2.14597, 2.62826, 3.03485, 3.39307` (ratio→1); `q=1` values `1.0135,0.9853,0.9782,0.9779→1`; `q=2` values `0.2626,0.1537,0.1098,0.0865→0`. Exact rational anchor: `Σ_{m=1}^8 1/(1+m)=4609/2520`.

**Repaired statement (`PROVED`).** Under the bulk hypothesis alone, `W_N(Δ)=(δ/A)log N+o(log N)` (the proof in a prior report gives only `o(log N)`, since the boundary split contributes `O(ε log N)` before letting `ε→0`). The logarithmic coefficient is still `δ/A`; upper tuning requires boundedness of `W_N(Δ-δ)+O_h(1)` (equivalently `sup_N|W_N(Δ-δ)|<∞`), not `O_h(1)` from bulk convergence alone. For monotone `Δ_j↓0` of the slow-log form `c(log(e+j))^{-q}`, the exact frontier is `q=1`: `q>1` bounded (limit `0`), `q=1` bounded nonzero `c/A`, `q<1` divergent `(c/A)(log N)^{1-q}`. This agrees with a prior report §2.2; a prior report's numerical `q=0.5` "S_N" in its §3 is a different two-history object and is not affected.

---

## 3. Erratum E2 - unit-circle forcing enters `B_eff` (`COUNTEREXAMPLE` to a prior report bullet; formula correct)

In a prior report Theorem 2(b), `R_{j+1}=M R_j+G`, `c_2(j)=c_0+ℓ(R_j)+Q(R_j,R_j)`, with unit-circle semisimple modes and `P_1G=0`, formula (3.3) correctly gives
`B_eff=c_0+ℓ(V_*)+Q(V_*,V_*)+Q_rot(A_rot)`, `V_*=V_0+P_1R_0+C_rot`, `C_rot=(I-M_rot)^{-1}G_rot`, `A_rot=R_0^{rot}-C_rot`.
However, the bullet after (3.6) claims "for linear `ℓ` (`Q=0`) `B_eff` is completely independent of all unit-circle initial data **and forcing**."

**Exact counterexample (`COUNTEREXAMPLE`, finite-dimensional model class).** Take `M=-1` on `R`, `G=1`, `R_0=0`, `c_0=0`, `ℓ(R)=R`, `Q=0`. Then `R_j=(1-(-1)^j)/2` (`0,1,0,1,…`), `c_2(j)=R_j`, and the weighted average has mean `1/2`: `B_eff=1/2`. With `G=0` (same `M,c_0,ℓ,Q`) one gets `R_j=0` and `B_eff=0`. Thus unit-circle forcing changes `B_eff` through `C_rot=G/(1-M)=G/2` even when `Q=0`. The formula (3.3) already accounts for this through `ℓ(V_*)`; a prior report Theorem A likewise includes `ℓ(V_osc)=ℓ((I-M_osc)^{-1}R_G^osc)`. Exact rational checks at `N=200` (`h=A=1`) confirm `W_{200}-B_eff S_{200}` bounded (`0.15219` for `G=1,R_0=0`; `0.05073` for `G=1,R_0=1/3`; `0` for `G=0`). **Corrected reading:** for linear `ℓ`, `B_eff` is independent of the homogeneous unit-circle initial vector `R_0^{rot}` (zero weighted mean), but depends on `G_rot` via `C_rot`; for nonlinear `Q`, `B_eff` depends on the amplitude `A_rot=R_0^{rot}-C_rot` through `tr(Q|_{rot})|A_rot|^2/2` (phase-forgotten), verified exactly for the order-4 rotation `M=[[0,-1],[1,0]]`, `Q=[[1,1/2],[1/2,-1/2]]`, `A=(2,1)`: average `5/4=tr(Q)|A|^2/2`.

---

## 4. Exact Wick/23-pairing/N_b certification (`PROVED` algebra; exact rational code)

Write `W_1=a_iB_i+v_{ijk}B_iB_jB_k`, `W_2=q_{ij}B_iB_j+r_{ijkl}B_iB_jB_kB_l` (symmetric tensors). The exact matching enumeration gives:

| channel | base factors `s` | pairings | ordered `D_0D_x` monomials `s^2` each | total |
|---|---:|---:|---:|---:|
| `qC` | 2 | 1 | 4 | 4 |
| `rCC` | 3 | 3 | 9 | 27 |
| `aaC` | 3 | 1 | 9 | 9 |
| `avCC` | 4 | 3 | 16 | 48 |
| `vvCCC` | 5 | 15 | 25 | 375 |
| total | | 23 | | 463 |

Independent exact rational Gaussian oracle: build the full polynomial `W_2+½W_1^2`, evaluate every monomial's exact centered-Gaussian Wick moment (recursive pairings of `C`), and compare with the explicit 23-channel contraction formula. Exact equalities at `D=3` seeds `11,29` and `D=4` seed `47`; `D=4` value `60674935945280363926141/289284170757120000000`. Connectedness: `vvCCC` splits `9` one-cross + `6` three-cross, all connected; `avCC` all 3 one-cross. Exact differentiated count `463`; a prior report's `63` and a prior report's `437` are reproduced as known erroneous sums. The `F≠∅` boundary (every base factor has `|F|∈{1,2,3,4}`) and Cauchy-min exponent/constant extremals from prior reports remain valid.

`N_b` checks: `N_b≤g^{-1/8}` gives `N_b^3g^2≤g^{13/8}`, `N_b^6g^4≤g^{13/4}`; row-sum bound `|z_2|≤15A_0^5D` (`D=d_GN_b`, coefficient `1+3+½+3+15/2=15`), `|F_2|≤30A_0^5D`; sharp linear row-sum family `C=I`, `q_{ii}=A_0A_b`, `A_b=1/2` gives `z_2=F_2=D/2` (so `N_b^1` is exact under row sums); `E|W_1|^2≤22A_0^5D` (sharper than the safe `25`); `O4b+` log exponents `12+2+6=20` (`N_b^3` route, with `(LOC2*)` row sums) and `24+2+6=32` (`N_b^6` route). No change to conditional statuses.

---

## 5. Certified constants, scheme/cohomology, and exact plaquette replication

**5.1 Certified rational interval constants.** Using exact rational interval arithmetic: `π` via Machin (`width 1.110×10^{-60}`), `log 3` via `2 atanh(1/2)`, `log 13=3log2+2atanh(5/21)`, all with `width<10^{-40}`. The exact Fractions are stored in `table_certified_constants.csv`; decimal projections:
- `π∈[3.141592653589793,3.141592653589793]` (to 15 digits)
- `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`
- `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`
- `B_L/A_L=17/(11π^2)=0.156587283810886`
- `c_G=11/(3π^2)`, `c_*=17/(3π^4)`, `γ_2=c_*/c_G^2=51/121` exactly; `(11/3)(51/121)=17/11`; `c_*∈(0.058173,0.058174)` (strictly distinct from the `0.058` one-box seed value).

**5.2 Scheme covariance and cohomology (`PROVED` algebra).** Exact Laurent-series conjugation `v=u+c_0+c_1/u+c_2/u^2+c_3/u^3` on `T(u)=u-A-B/u-C/u^2-D/u^3+O(u^{-4})` for 4 rational tuples verifies `A'=A`, `B'=B`, `C'=C+Bc_0-Ac_1`; `D'` changes (`-2/7→-254/105` for `(0,1/3,-2/5,7/11)`), so only `A,B` are scheme invariants at this order, while `C` is fixed by the displayed formula. The log change `v=u+a log u` gives `B'=B+aA` (80-digit check at `u=10^{30}` with `A=0.4,B=0.06,a=0.05`: zero error at precision), so `B_eff-B_L` is invariant under transported target. Formal cohomology `a(Fδ)-a(δ)=ℓδ+Qδ^2` for `Fδ=λδ+μδ^2`, `(λ,μ,ℓ,Q)=(1/2,1/20,2/3,1/7)` gives exactly `a_1=-4/3,a_2=-88/315,a_3=-176/11025,a_4=-1144/826875`, plus new `a_5=-12496/128165625`, `a_6=-357104/40372171875`; identity holds mod `δ^{15}`.

**5.3 Independent exact rational single-plaquette SU(2) Wilson tail (`PROVED` finite local model; not 4D).** Reimplemented from scratch with exact `Fraction` dual-number jets in two background links `A_0,A_1`, `m^2=1`, 12 fluctuation coordinates, quaternion product `U_0U_1U_2U_3` expanded to B-degree 4, exact covariance inverse jets `C_A=(H_2(A)+I)^{-1}`, and exact Gaussian moments:
`c_2^{pure}=1507/6144=0.245279947917`; for `O=S_W`: `c_2(τ)=1507/6144-(167/384)τ+(1/8)τ^2`; for `O=S_W^2`: `c_2(τ)=1507/6144+(5/8)τ` (`Q=0`). `τ=1` recomputation equals `-397/6144`; all exact. This confirms the finite local gauge-invariant feedback testbed admits positive linear feedback `ℓ=5/8` (so no structural sign `Δ_j≤0`); it is a one-plaquette regulator model, not a Balaban 4D block covariance and not comparable to `B_L`.

---

## 6. Chain/consumer status (exact residual)

| Item | Status | Residual / reason |
|---|---|---|
| Sharp fixed-rate six-leg tree exponent `p0=24` | `PROVED` | Theorem 1; `p0=6` false at fixed rate; rate-drop makes polynomial absorbable |
| 23 pairings / 463 monomials / `F≠∅` / Cauchy-min | `PROVED` | exact enumeration + exact rational Wick oracle; errata 63, 437 |
| `N_b` row-sum `15A_0^5D`; `O4b+` `N_b^3`; log `20` vs `32` | `PROVED` algebra / `PROVED-CONDITIONAL` on `(LOC2*)` | `N_b` exponent `1` sharp in row-sum class; `N_b³` unconstrained ball vs `N_b¹` row-sum distinction remains |
| Weighted-harmonic Toeplitz `O_h(1)` from bulk | **false** (`COUNTEREXAMPLE`); repaired `o(log N)`/boundedness criterion `PROVED` | Erratum E1; `q=1` frontier; agrees a prior report §2.2 |
| Unit-circle forcing bullet in a prior report | **false** as worded (`COUNTEREXAMPLE`); formula (3.3) correct | Erratum E2; `C_rot=(I-M_rot)^{-1}G_rot` enters `V_*`; linear ℓ depends on forcing, not homogeneous initial data |
| `(LOC2*)⇒(O4c)` | `PROVED-CONDITIONAL` on `(W),(H),(A),(TL),(B5')` | constants unchanged; `p0=24`; no print-only proof |
| Complex-`B` holomorphy | `PROVED-CONDITIONAL` at RG2 Lemma 1-2 OCR reading; print-only `OPEN` | line 190/226 OCR no explicit complex superscript; `BP_RG2_COMPLEX_B.md` absent |
| `c_2^∞=B_L`, history independence, `B_eff=B_L`/`≤B_L` | `OPEN` for actual 4D Wilson | scheme covariance/cohomology/forced-limit testbeds only; independent coefficient/sign input; no structural sign theorem |
| Exact single-plaquette tail values | `PROVED` finite local model | independent exact rational replication; not 4D |
| Existence, UV transfer, mass gap, breakthrough | `OPEN` | nothing in this report closes a 4D SU(2) Wilson input |

**Exact labels:** Theorems 1.2, 2.1 (repaired statement), E2 formula/correction, 23-pairing/463/N_b arithmetic, interval constants, scheme covariance/cohomology, plaquette exact values are `PROVED` (finite algebra/combinatorial/exact rational model claims); the two errata are `COUNTEREXAMPLE` to the stated implications (finite-dimensional/model class, not actual Wilson); `(LOC2*)⇒(O4c)`, `O4b+` improved bounds, complex-`B` from RG2 OCR are `PROVED-CONDITIONAL`; `(LOC2*)` line-by-line print derivation is `PROOF SKETCH WITH GAPS`; all actual 4D SU(2) Wilson `O4c`, `c_2^∞=B_L`, history-independence, `B_eff` values are `OPEN`.

---

## 7. Files, reproducibility, credits, limits

**Reproducibility files in `the working archive`:**
- `REPORT.md` (this report)
- `w38_261_checks.py` → `w38_261_checks_output.txt` / `run.log`: **43 PASS / 0 FAIL** (pure stdlib, deterministic, writes `table_certified_constants.csv`, `table_wick_oracle.csv`, `table_tree_exponent.csv`, `table_weighted_counterexample.csv`, `table_forcing_counterexample.csv`, `table_scheme_cov.csv`).
- `plaquette_exact.py` → `plaquette_exact_output.txt`: **4 PASS / 0 FAIL** (independent exact rational plaquette replication, `table_plaquette_exact.csv`).
Run:
```sh
cd the working archive
python3 w38_261_checks.py
python3 plaquette_exact.py
```
Runtime ~10 s and ~14 s locally.

**Credits/read-only internal inputs:** prior reports O4C/LOC2 reports; a prior report `C2_ATTRACTOR.md`; prior reports reports; prior reports reports and global errata; Smith `sec03.tex` and Balaban RG2 OCR extract `rg2.txt` (read-only locator context); no external files copied, no network used. External context remains as in the prior report survey and is not used as a proof input here.

**Limits.** All new claims are finite-dimensional/combinatorial/exact-rational/mathematical model statements. No actual 4D SU(2) Wilson theorem, no `(O4c)` unconditional proof, no `c_2^∞=B_L`/`B_eff=B_L` evaluation, no Smith `E`, v4 `(P)`, `(I1)/(I2)`, mass gap, existence, or intermediate claim is made. The single-plaquette values are a one-plaquette `m^2=1` local model; the forcing/weighted-average counterexamples are scalar/model-class obstructions to overstated general lemmas, not Wilson counterexamples.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
