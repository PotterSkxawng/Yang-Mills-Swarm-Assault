# Integrator card

- **Exact claims / labels:**
  1. **PROVED (finite B4 representation theory; repairs a seed inference gap):** the ambient weight-6 dictionary has `Hom_{B4}(Sym^1 R4 x R4 x V4, V_{6,big}) = 1373`, while the **actual** weight-6 dictionary has `dim Hom_{B4}(Sym^1 R4 x R4 x V4, V_6) >= 3 > 0`. The valid proof uses `Hom_{B4}(S_1, 1) = 3` and the nonzero B4-invariant scalar word `C_6 = tr(F_{mu nu} F_{nu rho} F_{rho mu})` (`C_6(F_0)=6`, invariant under all 384 B4 matrices) in `V_6`. The seed's inference from ambient `1373` to actual `V_6` is **ERRATUM**: a surjection `V_{6,big} -> V_6` does not carry nonzero Hom to the quotient; `1373` is certified only as an ambient multiplicity, and exact actual multiplicity beyond `>=3` is OPEN.
  2. **PROVED (finite/kinematic):** order-zero B4 selection `Hom_{B4}(R4 x V4, V6big)=0`, `Hom_{B4}(R4 x V4, V5)=53`, `Hom(R4 x V4, Lambda^2)=0`; exact raw identity `raw(m=1,w=6,d_C=6) = raw(m=0,w=7,d_C=6) = a^{-1} L(1-a)/(L-1)`; channel exponent `sigma(w,d;kappa,theta)=max(7-w-theta, 7-d+kappa-theta)`; unique inclusion-minimal subtraction `{0,4,5}` (`{4,5}` connected); fixed `d_C<=5` worst margin `sigma=1`, weight-loss threshold `kappa<1`; adaptive minimal cutoff `m_min(κ,θ)=floor(4+κ-θ)+1`. Because the first-order channel is nonvanishing, the seed `sigma=0, kappa<2` upgrade is rejected for the full Ward source (valid only for order-zero residual).
  3. **PROVED (finite-volume obstruction):** for the 4D SU(2) Wilson measure on a block of `n'^4` sites, the conditional density w.r.t. Haar obeys `rho_B >= exp(-768 beta n'^4)`; along dyadic scales this is `exp(-c s^{-4})`, i.e. `kappa=infinity`, so bounded-action positivity alone cannot supply a finite-`kappa` density floor. Finite tower-martingale collision data cost `+log_L M` in exponent, so they do not weaken the required atom floor for `M>=L`.
  4. **PROVED abstract / COUNTEREXAMPLE separators:** only the `L^1 -> L^infty` weighted conditional-expectation norm yields a pointwise atom-mass floor; finite-`q` averaged norms fail (`m=k^2` family with `w=1/k`); cap-1 weights (`w<=1`) cannot rescue any unremoved `d_C<=5` channel; non-atomic spaces admit no positive admissible weight; scale-adaptive `kappa(m)=1-1/m` fails every fixed `eta>0`.
  5. **PROVED-CONDITIONAL on named open Wilson inputs:** Ward/F3 from `(I2)` only; scalar `E1` and scalar Wightman reconstruction on `H_0` from `(I2)+H`; `(I1)` is not an ancestor of Ward/F3/reconstruction; frame `E1` has a 7-dimensional noncanonical contact gap; seed constants `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`, `m>=ell_0^{-1}log(3425/3416)`, `log(3425/3416)=0.002631195787865213...`.
  6. **OPEN (actual 4D SU(2) Wilson):** `(I1)`/weighted density or operator-representative floor; `(H-OPE-ext)` and exact coincident subtraction of `d_C<=5`; exact actual `V_6` multiplicity; dynamic removal/subtraction of first-order `d_C=6`; `(I2)`; `E`/Hyp. 10.16; actual Ward/F3, scalar reconstruction, frame `E1`, mass gap, Clay problem.
- **Scope:** finite representation theory, exact rational algebra, finite-volume/abstract obstructions, and implications conditional on explicitly named open Wilson hypotheses. No actual 4D SU(2) Wilson theorem, reconstruction, or mass gap is claimed. No toy/finite/conditional result is exported as an actual-Wilson proof.
- **Constants:** ambient `dim V6big=780`; ambient first-order multiplicity `1373`; `Hom(S1,1)=3`; actual first-order channel dim `>=3`; `C_6(F_0)=6`; order-zero `d_C=5` multiplicity `53`; low subtraction space dim `142` (`141` connected); `N_P(B)<=24(n'+1)^4<=384 n'^4 => 768`; `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`; `m_imp/m_*=625/256`.
- **Files:** `checks.py` (pure Python 3 stdlib, deterministic), `checks.log` (`TOTAL PASS 25 FAIL 0`); seed reruns `98/0`, `781/0`, `2413/0`.
- **One-line public summary:** The actual weight-6 first-order OPE channel is nonvanishing (dimension at least 3, repairing the ambient 1373 argument), fixing the full-source channel margin at `sigma=1, kappa<1`; positivity-only density floors are obstructed at `kappa=infinity`, and all actual-Wilson OPE/density/Ward/reconstruction inputs remain open.
- **Opening exploited:** seed weight-6 B4 selection (`Hom(R4 x V4,V6)=0`, `Hom(R4 x V4,V5)=53`) versus first-order ambient multiplicity `1373`, exact channel/subtraction theorem, finite-volume density bound, and the Ward/F3/reconstruction consumer DAG; the Chief gap analysis separated ambient from actual `V_6` and closed the nonvanishing question via the invariant scalar `C_6`.
- **Ledger items moved:** C14-L2 (B4 weight-6 selection / first-order channel / multiplicity qualification), C14-L3 (first-order `d_C=6` decision, margin `sigma=1`, `kappa<1`, minimal adaptive subtraction), C14-L1/C14-L5 (weighted floor obstructions), C14-L4/C14-L8 (consumer DAG and conditional chain), C14-L6/L7 (finite-volume and separator certificates).

---

## 1. Final verdict

The campaign closes its finite, kinematic, and conditional obligations on the actual-Wilson OPE/Ward/reconstruction chain and leaves every actual-Wilson analytic input **OPEN**. Its decisive new content is a correction and repair of the central first-order `d_C=6` decision:

- The order-zero selection rule is confirmed: no `d_C=0,4,6` channel at Taylor order `m=0`; `d_C=5` occurs with multiplicity `53`.
- At first Taylor order `m=1` (weight `w=6`), the ambient weight-6 space has multiplicity `1373`. The seed argument that this automatically yields an actual-`V_6` channel is invalid because `V_6` is a quotient of `V_{6,big}`. A valid proof is given here: `Hom_{B4}(S_1,1)=3` and `V_6` contains the nonzero B4-invariant scalar `C_6`, hence `dim Hom_{B4}(S_1,V_6) >= 3 > 0`. Thus an actual first-order `d_C=6` channel exists; the full-source margin is `sigma=1` and the fixed-subtraction weight-loss threshold is `kappa<1`, not `sigma=0, kappa<2`.
- The exact raw identity `raw(m=1,w=6,d_C=6) = raw(m=0,w=7,d_C=6)` is proved symbolically and checked on an exact rational grid.
- On density floors, the finite-volume Wilson bound `exp(-768 beta n'^4)` is an exact finite-volume statement but gives `kappa=infinity`; positivity alone cannot close `(I1)`. Exact norm/floor/cap-1 non-atomic separators rule out the obvious shortcuts.
- Ward/F3 and scalar reconstruction are proved conditional on `(I2)` and `H`, with `(I1)` off the Ward/F3/reconstruction path; frame `E1` remains obstructed by a 7-dimensional contact gap.

## 2. Erratum and repair: first-order weight-6 channel

### 2.1 Ambient computation (PROVED)

Let `B_4` be the 384 signed permutation matrices on `R^4`. With `p_k(g)=tr(g^k)`:

```
chi_R4 = p1
chi_L2 = (p1^2 - p2)/2,                                 dim 6
chi_L3 = (p1^3 - 3 p1 p2 + 2 p3)/6,                     dim 4
chi_DF = chi_R4 chi_L2 - chi_L3,                         dim 20
chi_V4 = (chi_L2(g)^2 + chi_L2(g^2))/2,                  dim 21
chi_V5 = chi_L2 chi_DF,                                  dim 120
chi_Sym2 = (p1^2 + p2)/2
chi_C3 = (chi_L2^3 - 3 chi_L2 chi_L2(g^2) + 2 chi_L2(g^3))/6,  dim 20
chi_V6big = chi_C3 + chi_L2 * chi_Sym2 * chi_L2 + chi_DF^2,    dim 780
chi_Sym^m via Newton recurrence: m h_m = sum_{k=1}^m p_k h_{m-k}.
```

Exact averaging `(1/384) sum_g chi_A(g) chi_B(g)` (independent implementation from trace-power formulas; `checks.py`) gives:

```
Hom_{B4}(Sym^m R4 x R4, V4)          = (0, 3, 0, 12, 0, 31, 0)   m=0..6
Hom_{B4}(Sym^m R4 x R4, Lambda^2)    = (0, 1, 0, 3, 0, 8, 0)
Hom_{B4}(R4 x V4, V6big)             = 0
Hom_{B4}(R4 x V4, V5)                = 53
Hom_{B4}(R4 x V4, Lambda^2)          = 0
Hom_{B4}(Sym^m R4 x R4 x V4, V6big)  = (0, 1373, 0, 6841, 0, 19142, 0)
Hom_{B4}(Sym^m R4 x R4 x V4, 1)      = (0, 3, 0, 12, 0, 31, 0)
```

The value `1373` is an exact dimension for the ambient `V_{6,big}` only.

### 2.2 Why the seed inference fails, and the valid lower bound

Write `S_1 = Sym^1 R4 x R4 x V4 = R4 x R4 x V4`. The actual weight-6 dictionary `V_6` is a quotient of `V_{6,big}`. If `V_{6,big} -> V_6` has kernel `K`, exactness of `Hom(S_1,-)` (B4 is finite, hence semisimple) gives

```
dim Hom(S_1,V_6big) = dim Hom(S_1,V_6) + dim Hom(S_1,K) = 1373.
```

Nonzero `Hom(S_1,K)` is possible, so `1373` does not lower-bound `dim Hom(S_1,V_6)`. This is the seed erratum.

For the repair, `Hom(S_1,1) = 3` is exact. The scalar

```
C_6(F) = sum_{mu,nu,rho} <F_{mu nu} x F_{nu rho}, F_{rho mu}>
```

is nonzero: for `F_{01}=(1,0,0)`, `F_{12}=(0,1,0)`, `F_{02}=(0,0,-1)` (all others skew-symmetric or zero), `C_6(F_0)=6`. It is invariant under all 384 B4 transformations and is a genuine scalar weight-6 gauge-invariant local word, i.e. a nonzero trivial-representation vector in `V_6`. Composing the three independent invariant functionals `ell_i: S_1 -> 1` with the inclusion `1·C_6 -> V_6` gives three linearly independent B4-equivariant maps `s |-> ell_i(s) C_6`. Hence

```
dim Hom_{B4}(S_1, V_6) >= dim Hom_{B4}(S_1,1) * dim(V_6)^{B4} >= 3 * 1 = 3 > 0.
```

This is a valid proof of an actual-dictionary first-order `d_C=6` channel, even under the full B4 symmetry of the selection rule (and the SO(4)-invariant contraction to the scalar sector is nonempty as well). Exact actual multiplicity beyond `>=3` is OPEN; the ambient number `1373` is not an actual multiplicity.

### 2.3 Raw factor and margin consequence

For `L>=2`, `N>=1`, `a=L^{-N}`, `s_j=aL^j`:

```
raw(m=1,w=6,d_C=6) = a^{-1} L sum_{j=0}^{N-1} s_j
                   = a^{-1} L (1-a)/(L-1)
raw(m=0,w=7,d_C=6) = sum_{j=0}^{N-1} s_j^{-1}
                   = a^{-1} sum_{j=0}^{N-1} L^{-j}
                   = a^{-1} L (1-a)/(L-1).
```

Checked with exact `Fraction` arithmetic for `L in {2,3,5,7,16}`, `N in {1,2,3,5,8}` (`checks.py` D1). Therefore the first-order weight-6 contribution supplies raw `O(a^{-1})`, giving `sigma=1`; after fixed `d_C<=5` subtraction, `(IB_eta)` survives iff `kappa<1`. The seed `sigma=0, kappa<2` conclusion is valid only for the order-zero residual alone and is rejected for the full first-order Ward source.

## 3. Channel/subtraction theorem and minimal sets

With `s_j=aL^j`, weight floor `w_j >= c s_j^kappa (log(1/s_j))^{-K}`, and channel damping `a^theta`, exact geometric/Faulhaber summation gives

```
sigma(w,d;kappa,theta) = max(7-w-theta, 7-d+kappa-theta).
```

At `w=7, kappa=theta=0`: `d=0,4,5,6,7 -> sigma=7,3,2,1,0`. From allowed dimensions `{0,4,5,6,...}`, the downward-closed passing subsets of `{0,4,5,6,7,8}` are `{0,4,5}`, `{0,4,5,6}`, `{0,4,5,6,7}`, `{0,4,5,6,7,8}` (and `{0,4,5}` is the unique inclusion-minimal; connected `{4,5}`). Fixed `m=5` gives `sigma_worst=1+kappa`, so `sigma<2` iff `kappa<1`. Adaptive subtraction of all `d<=m` leaves `sigma_worst=max(7-w,6+kappa-m)`, hence the minimal integer cutoff is `m_min = floor(4+kappa)+1`; at that cutoff `sigma=1+frac(kappa)` and the exact `(IB_eta)` window is `(0,1-frac(kappa)]` if net log power `P-K<=0`, else open. At fixed `m=5`, the window is `(0,1-kappa]` if `P<=K`, else `(0,1-kappa)`.

Distributional finite-part poles occur only at `d_C=5` (`Delta-delta` contact residue) and `d_C=7` (`delta`), so `d_C=5` subtraction is load-bearing and `d_C=0,4,6` are non-poles (they still affect power counting if unremoved).

## 4. Weighted norms, density floor, and separators

- **Exact norm dictionary (abstract, PROVED):** with `P_G` conditional expectation and atom mass `p_G`, `||w P_G||_{L1->Linf}=ess sup w/p_G`; `||w P_G||_{L1->Lq}=ess sup w p_G^{1/q-1}`; `||w P_G||_{L2->L2}=ess sup w`; `||w P_G||_{L2->Lq}=ess sup w p_G^{1/q-1/2}`. Only `L1->Linf` produces the pointwise atom floor `w<=C p_G`. Counterexample: `m=k^2` equal atoms, `w=1/k` gives `L1->L2` norm `1` for all `k`, while `C_WPD=k->infinity`.
- **Finite-volume Wilson density (PROVED finite volume):** with `s_p=1-1/2 Tr U_p in [0,2]`, `0<=S_B<=2 beta N_P(B)`, so `rho_B in [e^{-2 beta N_P(B)}, e^{2 beta N_P(B)}]`. For a block of `n'^4` sites, `N_P(B)<=24(n'+1)^4<=384 n'^4` (`n'>=1`), hence `rho_B >= exp(-768 beta n'^4)`. Along `n'=2n`, `a~1/n'`, this is `exp(-12288 beta n^4)=exp(-c s^{-4})`, `kappa=infinity`; at `s->0` the coarsest channel ratio diverges faster than any power, so bounded-action positivity alone cannot give finite `kappa`.
- **Tower-martingale loss (PROVED finite tower):** `q_{j,N}=E[p_N|F_j]=p_j CP_{j,N}` obeys `CP_{j,N}>=M^{-(N-j)}` when atoms split into at most `M` children, so `q>=p_j M^{-(N-j)}`; a floor exponent `kappa` becomes `kappa_q=kappa+log_L M`. For `M>=L`, any `kappa_q<1` forces `kappa_p<=0`: no power saving.
- **Cap-1 no-go (PROVED abstract):** if `0<=w_j<=1`, then `e_j=1/w_j>=1`; every unremoved `d<=5` (`p=7-d>=2`) gives weighted sum `T>=1+sum_{j>=1}L^{-pj}>1`, while `a^{p-2+delta}->0`; no cap-1 profile can rescue an unremoved `d_C<=5` channel.
- **Non-atomic no-go / floor purity:** non-atomic `F_j` admits no positive universal-admissible weight; on a finite `M`-cell partition `min_A p_A<=1/M`; a floor `p_A>=f` on mass `>=1-eps` forces `f<=kappa_j/(1-eps)`.
- **Scale-adaptive criterion (PROVED-CONDITIONAL):** for physical-scale profiles `kappa(m),P(m),K(m)`, uniform `(IB_eta)` holds iff `sup_{m>=1}[m(kappa(m)+eta-1)+(P(m)-K(m)) log_L(1+m log L)]<infinity`. `kappa(m)=1-1/m` fails every fixed `eta>0`; finitely many finite-exponent anomalies are harmless.
- **Minimax correction:** `U_2(1)=(101-14 sqrt7)/108 in (9/16,19/32)`, `U_N<=V^N<=4/(N+4)`; the literal universal `E[w_N]<=V^N(1)` is false.

## 5. Ward/F3, reconstruction, and consumer bridge

- **Base two-branch DAG (PROVED source-location audit):** `(I1)` reaches only `OPE`; `(I2)` reaches `FT`, Ward/stress `T=xA+yδD+zδS`, F3; `H=hyp:terminal` reaches gap/AN/clustering/E1 and with F3 scalar Euclidean covariance; `(I2)+H` gives scalar Wightman reconstruction on `H_0` for fields `D_0`. `(I1)` is **not** an ancestor of Ward/F3 or scalar reconstruction. `E=Hyp.10.16` enters at F4/E1 and is not an ancestor of Ward/F3.
- **Optional refinement:** `(I1_ext)+(OPE_ext)+SUB(d_C<=5)+FLOOR(kappa<1) => (IB_eta) => (I2)`. This augmented DAG is acyclic (26 nodes); it is a sufficient route to `(I2)` only.
- **Frame obstruction:** `Hom_{B4}(Lambda^2, End(V19))` has dimension `10=3+5+1+1`; the canonical `dD` orbit has dimension `3`, leaving a 7-dimensional noncanonical contact gap that scalar F3 does not constrain. Frame `E1` needs extra two-frame `(SD)`, Ward on frame lists, and `(AN)`; sharp-time fields and spatial-coincidence contacts remain OPEN.
- **Seed constants:** exact rational checks `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`, `1-C_*s_*=9/3425`, `3/274+1/274=2/137`, `26311/10^7<log(3425/3416)<26312/10^7`. Mass-gap constants from Wall-II branch `m_*=16ϖ/(625e^2 ell)`, improved `m_imp=ϖ/(16e^2 ell)`, ratio `625/256`.

## 6. Reproducible checks

- `python3 checks.py` (with `checks.log`): **TOTAL PASS 25 FAIL 0**. Covers independent B4 character algebra (`V4=21`, `V5=120`, `V6big=780`, `Lambda^3 Lambda^2=20`), ambient Hom table `(0,1373,0,6841,0,19142,0)`, order-zero selection `0/53`, `Hom(S1,1)=3`, `C_6(F_0)=6` and B4 invariance, actual channel lower bound `>=3`, exact raw-factor grid, sigma/minimal-subtraction/adaptive-cutoff checks, and `24(n'+1)^4<=384 n'^4`.
- Seed certificate reruns: **98/0** (weight-6 B4 certificates, explicit `C_6` and `Lambda^2` witness, raw identities), **781/0** (order-zero B4 selection and channel sums), **2413/0** (exact channel sums, adaptive window, cap-1 impossibility, B4 characters, DAG acyclicity).
- Pure Python 3 standard library (`fractions`, `itertools`), deterministic, no third-party imports, no file reads.

## 7. Scope and remaining OPEN items

This is not an actual 4D SU(2) Wilson proof. Still OPEN: actual Wilson `(I1)`/weighted density or operator-representative floor with finite `kappa<1`; `(H-OPE-ext)` with exact coincident subtraction of `d_C<=5`; exact actual `V_6` quotient and multiplicity `dim Hom(S1,V6)` (only `>=3` proved); dynamic vanishing/subtraction of the first-order `d_C=6` channel; `(I2)`; `E`/Hyp. 10.16; seed `D_N<=2/137`; frame `E1` 7-dimensional contact gap; actual Ward/F3, scalar Wightman reconstruction, mass gap; Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
