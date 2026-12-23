# (P4 synthesis): Harmonic (not Cesàro) Tauberian criterion, shortest C16 renormalization chain, and exact residual

**Campaign:** C16 (existence-side renormalization: O4c/LOC2, complex-B, 23-pairing/N_b, `c_2^∞=B_L`, history, `B_eff`) · **Role:** P4 (fourth method / synthesis proof thread).
**Reproducibility files:** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic); `checks_output.txt` (**SUMMARY: PASS=34 FAIL=0 TOTAL=34**).
**Labels:** `PROVED` = complete proof/exact algebra here or quoted finite algebra; `PROVED-CONDITIONAL` = from explicitly named inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite computation; `COUNTEREXAMPLE` = exact model-class construction; `OPEN`. Labels are stated once in the final ledger (§5).

---

## 0. What is new and what it changes

1. **New sharp harmonic Tauberian result (`PROVED` + `COUNTEREXAMPLE`; §1).** The exact-shooting logarithmic coefficient is controlled by the terminal-weighted harmonic sum
   `W_N(Δ) = Σ_{j=0}^{N−1} Δ_j/(h+A(N−j))`.
   Pointwise convergence `Δ_j→δ` and, more generally, bounded partial sums of `Δ_j−δ` imply `W_N(Δ)=(δ/A)log N+O_h(1)`. But **Cesàro convergence `(1/N)Σ_{j<N}Δ_j→δ` alone does not**: an explicit bounded block sequence has Cesàro mean `→0` while `W_{N_k}/log N_k→1/A`. Thus time-averaged `B_eff` is not the shooting `B_eff`; even `c_2(j)≥B_L` pointwise with time-average deviation `→0` can produce a positive tuning slope `+1/A_L`. This is proved analytically and confirmed by exact-rational harmonic sums and exact shooting (`checks.py` §C-D).
2. **Erratum in a prior report Lemma 1 (`PROOF` erratum, statement survives; §1.4).** Its displayed split assigns `O(ε log N)` to the late boundary `(1−ε)N≤j<N`, but that boundary contributes `(1/A)log(εN)+O_h(1)` (verified: `7.40` vs `0.25·log N=2.30` at `N=10^4, ε=1/4`). Its bulk-uniform hypothesis in fact implies pointwise convergence (choose `N=2j, ε=1/4`), so it is **not** a strict weakening of pointwise convergence and does not cover its own period-2 neutral-cycle witness. The corrected sufficient criteria are Theorem 1(i)-(ii).
3. **Shortest rigorous C16 chain and exact residual (§2).** Combining the current proof threads yields a compressed dependency chain with only **three** independent residual inputs:
   - **(R1)** the tree-localized two-background-derivative reading `(RW2)+(LOC5)` (or the equivalent a prior report readings `(W),(H),(A),(TL),(B5')`), which gives `(O4c)` with exact `463` ordered monomials (weighted `271`) and `N_b^2 L_N^3` bounds;
   - **(R2)** actual tail dynamics with a terminal-harmonic limit `B_eff` independent of history (stronger sufficient conditions: total contraction or pointwise/bounded-partial-sum convergence);
   - **(R3)** the single scalar value/sign `B_eff=B_L` (or `≤B_L`), equivalently `c_2^0+L(R_*^G)+Q(R_*^G)=B_L` on the conditional affine/contracted cascade.
   Complex-B holomorphy `(A1-C)` is **not** an independent analytic residual once printed Smith B3(b) is accepted (or from RG2 real-analyticity by the complexification lemma). Structural inputs (P1)-(P4) do not imply (R3): exact analytic contracting models and finite-jet examples realize both signs and equality.
4. **Certified arithmetic (§3).** Independent `Fraction` intervals confirm `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `B_L/A_L=17/(11π²)`, `B_L(3)`, `B_L(13)`, `A_L(3)`; exact polynomial Gaussian check of the 23-pairing Wick formula (`z_2=40669/24` for the rational test tensors); exact Laurent conjugation `C'=C+Bc_0−Ac_1`; exact finite-jet straddle of `B_L(13)`.

---

## 1. Harmonic Tauberian theorem and the Cesàro counterexample

Fix `A>0`, `h>0`. For a real sequence `Δ_0,Δ_1,…` define
\[
W_N(\Delta):=\sum_{j=0}^{N-1}\frac{\Delta_j}{h+A(N-j)}. \tag{1.1}
\]
This is the exact leading functional in the shooting identity (a prior report (d), a prior report (1.2)):
\[
e_N:=\beta_N(h)-h-A_LN=O_h(1)+\sum_{j<N}\frac{c_2^{(N)}(j)}{u_j},\qquad u_j=h+A_L(N-j)+o(N),
\]
so for `Δ_j=c_2(j)−B_L` the tuning deviation is `e_N−(c_Gγ_2)log N=(1? ) W_N(Δ)+O_h(1)`: precisely the excess over the tuned baseline is `W_N(Δ)+O_h(1)` (up to the harmless `O_h(1)` replacement `u_j↔h+A_L(N−j)`). The kernel is singular at the **terminal** index `j=N`; it is not the Cesàro kernel.

### 1.1 Theorem 1 (harmonic Tauberian criteria; `PROVED`)

Let `|Δ_j|≤C` and `δ∈R`.

**(i) Pointwise criterion.** If `Δ_j→δ` as `j→∞`, then
\[
W_N(\Delta)=\frac{\delta}{A}\log N+O_h(1). \tag{1.2}
\]
*Proof.* Let `d_j=Δ_j−δ` and `|d_j|≤C'`. Fix `J`; for `j<J`, `|d_j|/(h+A(N-j))≤C'/(A(N-J))`, sum `≤C'J/(A(N-J))→0`. For `j≥J`, `|d_j|≤ε` eventually, so
\[
|W_N(d)|\le o(1)+\varepsilon\sum_{m=1}^{N}\frac1{h+Am}\le o(1)+\frac{\varepsilon}{A}\log N+O_h(1).
\]
Divide by `log N`, let `N→∞`, then `ε→0`. The `δ` part gives `δ Σ_{m=1}^N(h+Am)^{-1}=(δ/A)\log N+O_h(1)`. ∎

**(ii) Bounded-partial-sum criterion.** Put `S_j:=Σ_{i=0}^j(Δ_i−δ)` and `M:=sup_j|S_j|<∞`. Then
\[
W_N(\Delta)=\frac{\delta}{A}\log N+O_h(1),\qquad
W_N(\Delta-\delta)=S_{N-1}w_{N-1}+\sum_{j=0}^{N-2}S_j(w_j-w_{j+1}), \tag{1.3}
\]
where `w_j=(h+A(N−j))^{-1}`, hence `|W_N(Δ−δ)|≤2M/(h+A)`. In particular every periodic sequence has harmonic log slope equal to its cycle mean `δ`, with an `O_h(1)` oscillatory constant. ∎

*Derivation of (1.3).* With `S_{−1}=0`, `d_j=S_j−S_{j−1}`, telescoping gives
`W_N(d)=S_{N−1}w_{N−1}+Σ_{j=0}^{N−2}S_j(w_j−w_{j+1})`; since `w_j<w_{j+1}` and `Σ_{j=0}^{N−2}(w_{j+1}−w_j)=w_{N−1}−w_0≤w_{N−1}=1/(h+A)`, the bound follows. ∎

### 1.2 Theorem 2 (Cesàro convergence is insufficient; `PROVED` + `COUNTEREXAMPLE`)

There is a bounded sequence `Δ_j∈{0,1}` such that
\[
\frac1N\sum_{j=0}^{N-1}\Delta_j\longrightarrow0
\qquad\text{but}\qquad
\lim_{k\to\infty}\frac{W_{N_k}(\Delta)}{\log N_k}=\frac1A. \tag{1.4}
\]
More generally, multiplying `Δ` by `θ∈R` gives harmonic slope `θ/A` with time average `→0`.

*Construction.* Set `N_k:=2^{k^2}` and `L_k:=⌊N_k/k⌋` (`k≥2`), and let
\[
\Delta_j:=1\quad\text{if }j\in I_k:=\{N_k-L_k,\dots,N_k-1\}\text{ for some }k\ge2,\qquad \Delta_j:=0\text{ otherwise.} \tag{1.5}
\]
The `I_k` are disjoint since `N_k−L_k>N_{k−1}` for `k≥2`.

*Proof of (1.4).* For `N∈[N_k,N_{k+1})`, `Σ_{j<N}Δ_j=Σ_{i≤k}L_i≤Σ_{i≤k}N_i`; because `N_{k−1}/N_k=2^{−2k+1}` and `L_k≤N_k/k`, the last term dominates and
`(1/N)Σ_{j<N}Δ_j≤(1/k)(1+o(1))→0` (at `N=N_k`, it is `(1+o(1))/k`). For the harmonic sum at `N=N_k`:
- block `I_k` contributes `Σ_{m=1}^{L_k}(h+Am)^{-1}=(1/A)\log L_k+O_h(1)=(1/A)(\log N_k−\log k)+O_h(1)`;
- earlier blocks contribute at most `Σ_{i<k}L_i/(h+A(N_k−N_{k−1}))=O_h(1)` since `Σ_{i<k}N_i=O(N_{k−1})=o(N_k)`.

Hence `W_{N_k}(Δ)=(1/A)(\log N_k−\log k)+O_h(1)`, and `log k/log N_k=log k/(k^2 log2)→0`. ∎

**Consumer consequence for tuning/history.** If `c_2(j)=B_L+θΔ_j` with `θ>0` and `Δ` as in (1.5), then `c_2(j)≥B_L` for every `j`, the time average of `c_2−B_L` tends to `0`, yet the exact-shooting `D_N=e_N−(B_L/A_L)\log N` has `D_{N_k}−D_{N_k}^{\text{tuned}}∼(θ/A_L)\log N_k→+∞`. Thus **no time-average (Cesàro) criterion, and no pointwise `c_2≥B_L` alone, implies upper tuning or history-independent `B_eff`**; the relevant limit is the harmonic terminal-window one (1.1) (or a statement forcing it, such as pointwise convergence or bounded partial sums). Numerically (`checks.py` §C, `h=A=1`, `θ=1`):

| `k` | `N_k` | `L_k` | Cesàro avg `(1/N_k)ΣΔ` | `W_{N_k}/log N_k` | `1−log k/(k^2 log2)` |
|---:|---:|---:|---:|---:|---:|
| 2 | 16 | 8 | 0.50000 | 0.65966 | 0.75000 |
| 3 | 512 | 170 | 0.34766 | 0.75946 | 0.82389 |
| 4 | 65536 | 16384 | 0.25272 | 0.83713 | 0.87500 |

The finite-`h` offset is `O(1/log N_k)`; exact shooting with `L=3`, `h=100`, `A_L(3)=0.4081465573` at `N=65536` gives `D_N(Δ)−D_N(0)=10.2735`, matching `W_N=10.3353` to `0.6%` (the exact-shooting/harmonic difference is `O(1/N)`-type finite-N error), while the baseline `D_N` is bounded (`−0.82822, −0.85283, −0.85965, −0.86141` at `N=1024,4096,16384,65536`).

### 1.3 Why `W_N` is not a Cesàro average; correct replacement

Theorem 1(ii) covers all periodic oscillations (including the period-2 neutral cycle `c_j=1+(−1)^j` of a prior report §2 and any rational-rotation cycle): partial sums of the mean-zero part are bounded, so `W_N=δ/A log N+O_h(1)` even without pointwise convergence. The correct sufficient conditions on an actual tail history are therefore:
- **(H-point)** `c_2(j)→B_eff` pointwise (or in density);
- **(H-bounded)** bounded partial sums of `c_2(j)−B_eff` (periodic/oscillatory tails);
- **(H-total-contraction)** A prior report Lemma 2: two histories with `||R_{j+1}−R̃_{j+1}||≤(1−c_j)||R_j−R̃_j||`, `Σc_j=∞`, share the same `B_eff`; this gives pointwise decay of `P_j` and hence (i);
- **(H-harmonic)** directly `lim W_N(c_2−B_L)/log N=Δ_*` exists and is independent of history.
Cesàro convergence `(1/N)Σ(c_2(j)−B_L)→Δ` is **not** a sufficient substitute (Theorem 2).

### 1.4 Erratum: A prior report weighted-harmonic Toeplitz lemma

A prior report Lemma 1 claims: if for every `ε>0`, `sup_N sup_{εN≤j≤(1−ε)N}|Δ_j^{(N)}−δ|→0`, then `Σ_{j<N}Δ_j/u_j=(δ/A_L)\log N+O_h(1)`. Two corrections:

1. **Proof error at the late boundary.** Their proof splits at `εN` and `(1−ε)N` and says “the two boundary ranges contribute `O(ε log N)`.” With `m=N−j`, the late range `j>(1−ε)N` is `m<εN`, whose weight sum is
\[
\sum_{m=1}^{\lfloor\varepsilon N\rfloor}\frac1{h+Am}=\frac1A\log(\varepsilon N)+O_h(1),
\]
which is `Θ(log N)`, not `O(ε log N)`. (`checks.py` C6: at `N=10^4,ε=1/4,h=A=1`, late sum `7.4019` vs `ε log N=2.3026`; early range is `0.2878=O(ε)`.) The statement is nevertheless true because of point 2.
2. **Hypothesis is stronger than pointwise and excludes the period-2 witness.** Taking `N=2j`, `ε=1/4`, gives `j=N/2∈[N/4,3N/4]`, so the bulk-uniform hypothesis immediately implies `Δ_j→δ`. Its conclusion is therefore the elementary pointwise theorem 1(i), not a strict weakening of pointwise convergence; and the period-2 neutral cycle advertised right after the lemma violates the bulk hypothesis. The period-2 conclusion is valid by Theorem 1(ii) instead. Corrected replacement: state Theorem 1(i)-(ii); keep the bulk lemma only as a corollary of (i).

---

## 2. Shortest rigorous C16 chain

### 2.1 Inputs and exact status

Let `(P1)-(P5)` be the following compressed input bundle.

- **(P1) Complex-B holomorphy (`PROVED` from printed B3(b), or `PROVED-CONDITIONAL` on printed RG2 analyticity).** Smith `B3(b)` states that `V_U,W_U` are holomorphic on the complex polydisc `{|z(b)|<ε_1}` (`z=gB`), real for real arguments. Alternatively RG2 Lemmas 1-2 state real-analyticity of `V'_k,V_k(Y,U,J,B)` in the product space; by the complexification lemma (joint holomorphy in `(U,J)` and real-analyticity in real `B` extends holomorphically to a smaller product polydisc), `(A1-C)` follows with some `ε_1'>0` and enlarged constants. The only residual textual item is the absent secondary note for the constant `2C_1`, absorbable into `a'`; it is not a mathematical gap in the chain.
- **(P2) Tree localization (`PROVED-CONDITIONAL` on `(RW2)+(LOC5)` or on a prior report `(W),(H),(A),(TL),(B5')`).** On `D_{r_0/4}` the base factors `C_A(i,j), a_i, v_{ijk}, q_{ij}, r_{ijkl}` are holomorphic, have uniform row sums, obey the tree bound `|D_B F|≤A_0 e^{−δ_0 τ(B∪F_i)}` for `|B|≤2`, and have torus locality `|F^{(T_ℓ)}−F^{Z^4}|≤A_0e^{−κ_0ℓ}` on the `ℓ/4` ball. Use `δ<1/4` in row-sum splitting, `r_0/4` for Cauchy-min, and `cℓ`-small domains with `c<1/3` for torus comparison (a prior report).
- **(P3) Exact Wick/tail algebra (`PROVED` finite algebra).** With the ordered symmetric convention `W_{A,1}=a_iB_i+(1/6)v_{ijk}B_iB_jB_k`, `W_{A,2}=q_{ij}B_iB_j+(1/24)r_{ijkl}B_iB_jB_kB_l` (parity from Smith `B3(b)`/O4B Lemma §3), exact Gaussian Wick expansion gives
  \[
  z_2(A)=\tfrac1{24}r_{ijkl}K_{ijkl}+\tfrac1{72}v_{ijk}v_{lmn}\!\!\sum_{\pi\in\Pi_6}\prod C +\underbrace{q_{ij}C_{ij}+\tfrac12a_ia_jC_{ij}+\tfrac16a_iv_{jkl}K_{ijkl}}_{\text{history/tail part}}, \tag{2.1}
  \]
  where `K_{ijkl}=C_{ij}C_{kl}+C_{ik}C_{jl}+C_{il}C_{jk}` and `|\Pi_6|=15`. Pairings `1+3+1+3+15=23`; all are connected factor graphs; `D_0D_x` yields `4+27+9+48+375=463` ordered monomials, Wick-weighted sum `4+27+9/2+48+375/2=271`; at most 6 fluctuation legs and 5 base factors. The tail enters only via `(a,q)`, giving the exact quadratic law `c_2^{(N)}(j)=c_2^0+L(R_j)+Q(R_j)` with `R_j` the normalized old-tail state.
- **(P4) Tail dynamics and shooting (`PROVED-CONDITIONAL` on exact-shooting split (1.1)-(1.2) + any of (H-point),(H-bounded),(H-total-contraction),(H-harmonic)).** With `e_N=β_N(h)−h−A_LN`, `B_eff` defined by the harmonic limit `W_N(c_2−B_L)=(Δ_*/A_L)\log N+O_h(1)` with `Δ_*=B_eff−B_L`, one has
  \[
  e_N-c_G\gamma_2\log N=\frac{\Delta_*}{A_L}\log N+O_h(1). \tag{2.2}
  \]
  Under affine or contracted quadratic cascade `R_{j+1}=M_0R_j+R_G+O(u_j^{-1})`, `R_∞=(I−M_0)^{-1}R_G`, `B_eff=c_2^0+L(R_∞)+Q(R_∞)`; scheme transformations preserve `B_eff−B_L` (`u→u+c_0+c_1/u` preserve `A,B`; `u→u+a\log u` sends `B→B+aA`, `B_L→B_L+aA_L`; tail coboundary vanishes at fixed points). `(SI+)` (`c_{2,k}≡c_2` across steps) is needed to identify `c_2(j)` with a single step-independent `c_2`; without it, Theorem T fails in the local-Gaussian step-dependent model (`3/10` vs `4/5`).
- **(P5) Scalar tuning value/sign (`OPEN` for actual 4D Wilson).** `Δ_*≤0` (upper tuning), `Δ_*=0` (two-sided pinning), `Δ_*>0` (failure) - equivalently `B_eff≤B_L`, `=B_L`, `>B_L`.

### 2.2 Compressed Master Chain (`PROVED-CONDITIONAL`)

Assume (P1)-(P4) (with any one history criterion in (P4)) and the exact-shooting split. Then:

1. **`(O4c)` and `c_2` existence.** `(P2)` implies `(LOC2_T)⇒(O4c)` by the tree-localization proof: by (2.1) at most `463` differentiated monomials (weighted `271`) each factor-graph connected; summing at most 6 fluctuation indices gives
   `|Π^{(2)}_{μν}(x)|≤C_5^{(2)}e^{−δ_1^{(2)}|x|}`, `Σ_x|x|^2|Π^{(2)}_{μν}(x)|<∞`; torus comparison splits into good (`F⊂B_∞(0,ℓ/4)`, `|B_∞|=(ℓ/2+1)^4`, at most `(ℓ/2+1)^{24}` choices, `(L3_T)` telescoping over ≤5 factors) and bad (`y` outside `ℓ/4` has torus distance `>ℓ/4` from origin, giving `e^{−δ_0ℓ/4}`; winding walks `≥ℓ/2`), yielding `|Π^{(T_ℓ),2}−Π^{(2)}|≤C_V^{(2)}e^{−κ_V^{(2)}ℓ}`.
   Under the Gaussian-moment input of O4AB §2 (Takagi factorization + max-coordinate subgaussian), `N_b^3` improves to `N_b^2 L_N^3` (`L_N=log(2d_GN_b)`) in `|F_2|,|Z_T−1|,|e_T|`, with `N_b^2L_N^3→N_b^4L_N^6` in the two-loop/log remainders; under Smith's summation `N_b≤4L^8c_\ell^4\log^4(1/g)` the O4a exponent improves `14→13` and O4b two-loop `32→30` (a prior report).
2. **Exact tail and tuning identity.** From (2.1), `c_2(j)=c_2^0+L(R_j)+Q(R_j)`; under (P4), `e_N−c_Gγ_2\log N=(Δ_*/A_L)\log N+O_h(1)` with `O_h(1)` uniform in `N` and histories when the history criterion is uniform. Moreover `Δ_*` is scheme-invariant. If the cascade is a contraction with fixed point `R_*` (or the affine map above), `B_eff=c_2^0+L(R_*)+Q(R_*)` is a **single scalar** condition; changing any history that converges to the same `R_*` changes only the `O_h(1)` constant (cohomology `a(δ)=−Σ(C(F^nδ)−B_eff)`).
3. **What is not derived.** (P1)-(P4) do not determine (P5). Three exact analytic contracting models in the same structural class realize `Δ_*<0`, `=0`, `>0` by choosing the free constant `B_0` or `R_*`; finite-jet families agree through any prescribed order `M` and straddle `B_L`; the C∞ flat family agrees to all orders; and even the time-averaged `c_2−B_L` can be `0` while `Δ_*=θ>0` (Theorem 2). Hence (P5) is logically independent of the entire structural chain; no gauge/Wick/scheme/contraction/analyticity argument in the audited corpus forces it.

### 2.3 The shortest residual list and exact constants

The campaign objective reduces to the following three residual inputs, in decreasing order of analytic content:

- **(R1) Actual localization reading.** Prove `(RW2)+(LOC5)` from literal printed Balaban RG2/PBG + Smith lines (second coarse-background derivative of `(U_A,J_A,C_A)` with tree bound; localized differentiable `g`-Taylor/torus activity coefficients), or accept a prior report's named readings. Everything algebraic downstream (463/271, tree sums, `N_b` bounds, torus split, `(O4c)`) is closed. Label: `PROVED-CONDITIONAL` on (R1); `PROOF SKETCH WITH GAPS` for a literal print-only derivation.
- **(R2) Actual tail history/harmonic limit.** Prove for the actual 4D block map either a contraction/invariant ball, total contraction divergence, pointwise convergence, bounded partial sums, or directly the harmonic limit defining `Δ_*`. The abstract theorems are complete; Cesàro or bulk-average substitutes are insufficient (§1). Label: `OPEN` for actual Wilson; local/model implications `PROVED`.
- **(R3) Actual scalar inequality.** Compute/bound `B_eff=c_2^0+L(R_*^G)+Q(R_*^G)` against `B_L=17/(3π^4)\log L`; prove `≤0` for upper tuning or `=0` for two-sided pinning. Label: `OPEN` for actual Wilson (independent dynamical/two-loop value).

Exact constants used (all independently certified in `checks.py` §A):
`c_G=11/(3π^2)=0.371511006688...`, `γ_2=51/121`, `c_*=c_G^2γ_2=17/(3π^4)=0.058173899443...`, `A_L=c_G\log L`, `B_L=c_*\log L`, `B_L/A_L=17/(11π^2)=0.156587283810...`, `B_L(3)=0.063910560808...`, `B_L(13)=0.149213105997...`, `A_L(3)=0.408146557323...`. Exact rational relation `(11/3)^2·(51/121)=17/3` verified.

---

## 3. Red-team audit and certified computation

`checks.py` (pure stdlib; run `python3 checks.py`) passes **34/34** checks.

1. **Constants (§A).** `Fraction` Machin/atanh intervals: `π` width `6.05×10^{-44}`; `c_G`, `c_*`, `B_L/A_L`, `A_L(3)`, `B_L(3)`, `B_L(13)` all match the audited corpus; exact `149/1000<B_L(13)<3/20`. No stale constant found; `17/(11π^2)` confirmed, rejecting the stale `17/(22π^2)`.
2. **23-pairing / 463 / 271 (§B).** Direct polynomial expansion of `z_2=E[W_2+½W_1^2]` for rational symmetric `N=2` tensors with `C=diag(2,3)` gives `40669/24`, equal to the 23-pairing formula (2.1) with ordered symmetric sums. Exact matchings `1,3,15`; `vvCCC` splits `9` one-cross + `6` three-cross; `avCC` all 3 cross-connected; monomial count `463`, weighted count `271`. Sharp pointwise `N_b` arithmetic: O4AB bound `200`, true supremum `150`, invalid a prior report expression `√3·100^{3/2}=1732.05>200` (confirms a prior report correction).
3. **New Tauberian tests (§C-D).** Alternating exact `|W_N|≤2M/(h+A)`; period-4 `W_N−log N` bounded (`−0.208` at `N=2×10^5`); block counterexample table (§1.2); pointwise `1/(j+2)` has `W_N/log N=9.65×10^{-6}` at `N=2×10^5`; a prior report boundary split numerically `late=7.40` vs `ε log N=2.30`; exact shooting at `N=65536` matches the harmonic prediction and shows bounded baseline.
4. **Scheme covariance (§E).** Exact truncated power-series conjugation on four rational tuples gives `A'=A`, `B'=B`, `C'=C+Bc_0−Ac_1` in 4/4 (e.g. `A=2/5,B=3/10,C=7/100,c_0=1/3,c_1=1/5`: `C'=9/100`), confirming prior reports and the `C2_UNIFORM` §2 display erratum; minimal witness `φ=u+1/u^2` leaves `C'=C`.
5. **Finite-jet straddle (§F).** For `f_θ(v)=v/2+8/5+θv^{M+1}`, `v_*=3201/1000`, `θ_M=(1/2000)(1000/3201)^{M+1}>0`, exact checks for `M=0..6` and `M=100`: identical coefficient arrays through degree `M`, derivative `<3/5` on `[3,v_*]`, fixed points `16/5` and `v_*`, `B_eff(0)=149/1000<B_L(13)<3/20=B_eff(θ_M)`.
6. **Errata recorded.** (E1) a prior report Lemma 1: late-boundary proof error and bulk-hypothesis scope (§1.4); statement true by pointwise convergence, period-2 witness valid by Theorem 1(ii). (E2) Already-known `C2_UNIFORM` displayed `C'` and a prior report C14 corrected expressions re-confirmed; a prior report oscillatory-rate corrections (a prior report) are consistent with our bounded-partial-sum theorem.

---

## 4. Reproducibility, credits, limits

- Reproduce: `cd` to this report's directory and run `python3 checks.py`; output saved as `checks_output.txt` (**PASS=34 FAIL=0**). Exact `Fraction` arithmetic except the labelled finite shooting/block tables (float) and periodic/pointwise checks.
- External credits (context only; no external theorem used as a proof input): the external public October package `yang-mills-group/YM` (pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; existence from Wilson lattice, no unique infinite-volume limit, no mass gap); Alpöge-Sussman (no licence; cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification protocol, no gap); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) / Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0; 3D abelian Higgs, not 4D pure Yang-Mills); KITP statements 3/4; Smith Zenodo 24094979; Balaban/Smith primary sources audited in prior reports. No unlicensed material copied.
- Limitations: all new results in §1 and the certified checks are exact theorems/algebra in the abstract shooting/block-map class or finite local models. They are not a proof of actual 4D SU(2) Wilson `(O4c)`, `c_2^∞=B_L`, history independence, `B_eff≤B_L`, Smith `E`, or mass gap, and no breakthrough claim is made; actual 4D Wilson remains `OPEN`.

---

## 5. Final label ledger

- **`PROVED`:** Theorem 1(i)-(ii) (harmonic Tauberian criteria); Theorem 2 and block counterexample (1.4)-(1.5); a prior report Lemma 1 proof-erratum diagnostics; exact 23-pairing Wick formula, matching/connectivity counts, `463`/`271`; exact Laurent scheme conjugation; finite-jet straddle; certified constants and all 34 checks.
- **`PROVED-CONDITIONAL`:** compressed C16 Master Chain (2.1)-(2.2) on `(P1)-(P4)` (with R1 localization reading and R2 history criterion); `(LOC2_T)⇒(O4c)`; `B_eff=c_2^0+L((I−M_0)^{-1}R_G)+Q((I−M_0)^{-1}R_G)`; N_b improvements `N_b^2L_N^3`; tuning trichotomy.
- **`COUNTEREXAMPLE`:** abstract shooting/analytic/C∞/neutral-mode/finite-jet models refuting Cesàro sufficiency, bulk-weakening claims, and structural determination of `B_eff≤B_L` or history independence; not actual 4D Wilson.
- **`OPEN`:** actual 4D SU(2) Wilson inputs (R1) literal-print localization reading, (R2) tail dynamics/harmonic uniformity, (R3) scalar `B_eff≤B_L`/`=B_L`; `c_2^∞=B_L`; Smith `E`; mass gap; Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
