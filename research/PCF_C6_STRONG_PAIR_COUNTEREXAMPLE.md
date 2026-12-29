# Exact sixth-order leakage coefficient `-1/512` on the canonical block map and refutation of exact orthogonal plaquette-channel factorization (PCF-A)

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (exact finite design-average computation, actual 4D SU(2) Wilson, canonical even-site C-map, BASE cubes, no-wrap torus `M>2n'`, trial `g_P`, `n'=4` and `n'=8`):** for the disjoint-leading-active-plaquette singleton pair `x_A=(-n'+1,-n'+1,-n'+1,-n'+1)` vs `x_B=(-n'+1,2,-n'+1,-n'+1)`, the fourth-order coefficient of `<W_{x_A}(beta_W), W_{x_B}(beta_W)>_beta` is exactly zero: `c4 = 0` (`E[(F1^2/2)h1 h1]=1/256`, `E[A_{x,2}A_{y,2}]=1/256`, all other terms zero).
  2. **`PROVED` (exact finite-torus scalar, actual 4D SU(2) Wilson, canonical C-map, BASE, `n'=4`, small real `beta_W`, trial `g_P`):** for the weak-disjoint singleton pair `T_1=(-3,2,-3,-3)` vs `T_0=(1,2,-3,-3)`, the exact sixth-order coefficient is `c6(T_1,T_0) = -1/512 != 0`.
  3. **`PROVED`:** for the strong-disjoint singleton pair `x_A=(-3,-3,-3,-3)` vs `x_B=(-3,2,-3,-3)` at `n'=4`, the exact sixth-order coefficient is `c6(x_A,x_B) = -1/512 != 0`. The leading active plaquettes `q_A=(0,0,0,0)`, `q_B=(0,1,0,0)` are disjoint and the geometric strong active sets are disjoint (`|A_strong(x_A)|=24`, `|A_strong(x_B)|=36`, intersection `0`).
  4. **`COUNTEREXAMPLE` to exact orthogonal plaquette-channel factorization PCF-A (weak and strong support forms, under PCF-A's stated all-order channel-support property):** the nonzero sixth-order inner product gives `<W_{x_A}(beta_W), W_{x_B}(beta_W)>_beta = -beta_W^6/512 + O(beta_W^8) != 0` for every sufficiently small nonzero `beta_W`; PCF-A disjoint index sets force this inner product to vanish.
  5. **`OPEN`:** the all-order coherence bound PCF-B (`R_coh <= C n'^2`, hence `C n'^3`) is **not** refuted; weighted, mass-gap, continuum and Clay statements remain open.
- **Scope:** actual four-dimensional SU(2) Wilson lattice gauge theory on a finite periodic no-wrap torus, canonical even-site `b=2` straight-path block map, BASE cubes, the gauge-invariant `2x2` coarse-plaquette trace trial `g_P`, `n'=4` (models `n'=4` and `n'=8` for `c4=0`), small real `beta_W`.
- **Constants:** `c6(T_1,T_0) = c6(x_A,x_B) = -1/512`; `c4(x_A,x_B)=0`; `E[(F1^2/2)h1 h1]=1/256`; `E[A_2 A_2]=1/256`; `||Q_1||^2=1/16`; strong active set sizes `24,36`, intersection `0`.
- **One-line public summary:** an exact finite-torus Wilson computation on the canonical block map gives vanishing fourth-order and nonzero sixth-order leakage inner product `-beta_W^6/512` for anchors with disjoint active plaquettes, refuting exact orthogonal plaquette-channel factorization while leaving the all-order coherence bound open.
- **Verification:** deterministic pure-Python standard-library word-algebra engine over the 120-element binary icosahedral 11-design (exact Haar averages for per-link degree at most 11), exact rational reconstruction; sanity check reproduces leading norms `1/16` and the shared-pair inner product `1/16`.

## 1. Setting and definitions

Let `Lambda_M` be a finite periodic four-dimensional torus with even side `M` large enough that cubes of side `n'=2n` and the support of the coarse trial do not wrap (`M > 2n'`). Fine links are `U_{v,mu} in SU(2)`, with product Haar measure `mu_0`. The **canonical even-site `b=2` straight-path block map** assigns to each coarse path `e=(y,mu)` the two fine halves with bases `2y` (first) and `2y+e_mu` (second), with coarse link `C_e = U_{2y,mu} U_{2y+e_mu,mu}`. A fine link is **assigned** iff all its transverse coordinates are even; thus `1/8` of fine links are assigned, and each unit fine plaquette has either `0` or `2` assigned links (never `4`), the two assigned links belonging to a unique unordered pair `S(p)={e,f}` of perpendicular coarse paths when present.

The actual SU(2) Wilson measure is
`dmu_beta = Z(beta)^{-1} exp(beta_W F_1) dmu_0`, `F_1 = (1/2) sum_p chi_{1/2}(U_p)`, `chi_{1/2} = Tr_fund`.
For a coarse observable `g`, `Jg = g o c`, `Q_beta = E_beta[ . | c]`, `P_beta = I - Q_beta`, `P'_{x,beta} = E_beta[ . | ext_x]` (links outside the BASE cube `V_x = x+{0,...,n'-1}^4`), and the leakage is
`W_x(beta) = P_beta P'_{x,beta} Jg in L^2(mu_beta)`.
The trial observable is the gauge-invariant coarse `2x2` plaquette trace `g_P = chi_{1/2}(V_{[0,2]^2})`.

## 2. PCF-A, PCF-B and the kill criterion

For a unit plaquette `p` with two assigned links, let `S(p)={e,f}` be its perpendicular coarse-path pair.

- **Geometric active set `A_geom(x)`:** pairs `S(p)` for which (U) both unassigned links of `p` lie outside `V_x`; (A) at least one assigned link of `p` lies inside `V_x`; (P) no coarse path in `S(p)` has both fine halves inside `V_x`.
- **Leading active set `A_lead(x,g)`:** pairs `S(p)` with nonzero first-order covariance `P_0 Cov_0(Jg, chi_p | ext_x)`.

**PCF-A (exact orthogonal plaquette-channel factorization), strong form:** there exist `C>0`, `epsilon>0`, and closed subspaces `K_S` indexed by two-path pairs `S`, pairwise orthogonal in `L^2(mu_beta)` for `0<|beta_W|<epsilon`, such that for every mean-zero coarse `g`, every cube `x` and every `0<|beta_W|<epsilon`, `W_x^beta(g)` decomposes as a sum of terms in `K_S` over `S in A_geom(x)`, with uniform incidence `sup_S |{x : S in A_geom(x)}| <= C n'^2`. The **weak form** replaces `A_geom(x)` by `A_lead(x,g)`.

**PCF-B (all-order coherence bound):** `R_coh^beta(g) := ||sum_x W_x||_beta^2 / sum_x ||W_x||_beta^2 <= C n'^2` (hence `<= C n'^3`) for all mean-zero coarse `g`, even `n'>=2`, and `beta_W` in the stated range.

Pairwise orthogonal channels imply `PCF-A => PCF-B` by Cauchy-Schwarz and the incidence bound. If `x,y` have disjoint index sets (geometric for strong PCF-A, leading for weak PCF-A), PCF-A forces `<W_x(beta), W_y(beta)>_beta = 0`. Hence an exact nonzero Taylor coefficient `c_m != 0` in `<W_x, W_y>_beta = c_m beta_W^m + O(beta_W^{m+1})` refutes PCF-A for all sufficiently small nonzero `beta_W` by real-analyticity. It does not refute PCF-B.

## 3. Method and parity reduction

Write `f_x(beta) = E_beta[Jg | ext_x]`. Splitting `F_1 = F_in(x) + F_ext(x)` into plaquettes touching and entirely outside cube `x`, `F_ext(x)` factors out and cancels in the ratio `f_x = N_in / D_in`; its Taylor coefficients are connected cumulants
`f_x(beta) = sum_{k>=1} beta^k h_k^x`.
Writing `A_x(beta)=Q_beta f_x(beta)=sum_{k>=2} beta^k A_{x,k}` and `W_x(beta)=f_x - A_x`, the Hilbert-space identity
`<W_x,W_y>_beta = E_0[rho_beta f_x f_y] - E_0[rho_beta A_x A_y]`, `rho_beta = e^{beta F_1}/Z(beta)`,
gives the exact fixed-`mu_0` expansion. A link-sign involution flips every fine plaquette flux while fixing coarse links, so the inner product is even in `beta_W`: all odd coefficients vanish identically.

For the two pairs studied, `c_2=0` and `c_4=0`, so the `Z^{-1}` normalization corrections at order `beta^6` multiply lower vanishing coefficients and the finite-torus `beta^6` coefficient reduces to the scalar
`c_6 = a_6 = sum_{i,j>=1, m>=0, i+j+m=6} E_0[F_1^m W_x^i W_y^j] / m!`,
where `W_x^k = h_k^x - A_{x,k}`. The coefficients `h_k` were generated from parity-valid connected plaquette multisets (`(1/2)^k / prod m_p!` per multiset); `A_2=Q_0(h_1 F_1)` (`Q_0(h_2)=0` verified), `A_3=0` (each `Q_0` piece vanishes), `A_5` drops against `h_1` because `h_1` is orthogonal to all coarse functions, and the `A_4` contributions cancel identically between the `m=0` term `W^2 W^4` and the `m=1` term `F_1 W^1 W^4` via `E[F_1 h_1 A_4] = E[Q_0(h_1 F_1) A_4] = E[A_2 A_4]`, leaving the directly evaluated cross correction `-E[A_2^x h_4^y] - E[h_4^x A_2^y]`, which is zero for both pairs. All expectations are evaluated exactly by the word-algebra engine on the 120-element binary icosahedral 11-design (exact through per-link degree 11; every token degree is checked) and reconstructed as exact rationals. No asymptotic torus-volume polynomial is used: the output is the finite-torus scalar itself.

## 4. Exact results

### 4.1 Fourth-order coefficient for `x_A` vs `x_B`

For `x_A=(-n'+1)^4`, `x_B=(-n'+1,2,-n'+1,-n'+1)` at `n'=4` and `n'=8`:

| Term | `n'=4` | `n'=8` |
|---|---:|---:|
| `E_0[h_1^x h_3^y + h_3^x h_1^y]` | `0` | `0` |
| `E_0[h_2^x h_2^y]` | `0` | `0` |
| `E_0[F_1(h_1^x h_2^y + h_2^x h_1^y)]` | `0` | `0` |
| `E_0[(F_1^2/2) h_1^x h_1^y]` | `1/256` | `1/256` |
| `E_0[A_{x,2} A_{y,2}]` | `1/256` | `1/256` |
| **`c_4`** | **`0`** | **`0`** |

### 4.2 Sixth-order coefficient `T_1` vs `T_0` at `n'=4`

`x = T_1 = (-3,2,-3,-3)` (unique leading active plaquette `((0,1,0,0),0,1)`), `y = T_0 = (1,2,-3,-3)` (unique leading active plaquette `((1,1,0,0),0,1)`):

| Term | Exact value |
|---|---:|
| `T0` (`m=0` `h`-only terms) | `0` |
| `T1` (`m=1`, one `F_1`) | `-17/3072` |
| `T2 h1h3` (`m=2`, `h_1 h_3`) | `+17/3072` |
| `T2 h2h2` | `0` |
| `T2 h2A2` | `-1/2048` |
| `T2 A2A2` | `+11/512` |
| `T3` (`m=3`, `F_1^3`) | `-307/6144` |
| `T4` (`m=4`, `F_1^4`) | `+83/3072` |
| `Delta_A4` (`-E[A_2^x h_4^y]-E[h_4^x A_2^y]`) | `0` |
| **`c_6(T_1,T_0)`** | **`-1/512`** |

Arithmetic: `-17/3072 + 17/3072 - 1/2048 + 11/512 - 307/6144 + 83/3072 = -1/512`.

### 4.3 Sixth-order coefficient `x_A` vs `x_B` at `n'=4`

`x_A = (-3,-3,-3,-3)` (unique leading active plaquette `q_A=((0,0,0,0),0,1)`), `x_B = (-3,2,-3,-3)` (unique leading active plaquette `q_B=((0,1,0,0),0,1)`). The geometric strong active sets (conditions (U),(A),(P)) have sizes `24` and `36` and empty intersection.

| Term | Exact value |
|---|---:|
| `T0` (`m=0` `h`-only terms) | `0` |
| `T1` (`m=1`, one `F_1`) | `-49/6144` |
| `T2 h1h3` | `+49/6144` |
| `T2 h2h2` | `0` |
| `T2 h2A2` | `-1/1024` |
| `T2 A2A2` | `+11/512` |
| `T3` (`m=3`, `F_1^3`) | `-19/384` |
| `T4` (`m=4`, `F_1^4`) | `+83/3072` |
| `Delta_A4` | `0` |
| **`c_6(x_A,x_B)`** | **`-1/512`** |

Arithmetic: `-49/6144 + 49/6144 - 1/1024 + 11/512 - 19/384 + 83/3072 = (-3+66-152+83)/3072 = -6/3072 = -1/512`.

### 4.4 Leading-order sanity values

For both `x_A` and `x_B` at `n'=4,8`: `||Q_{1,x}||^2 = 1/16`, `<Q_{1,x_A},Q_{1,x_B}>_0 = 0`. For the shared-plaquette pair of the earlier cut-path counterexample (`x=(1,2,-n'+1,-n'+1)`, `y=(2,1,-n'+1,-n'+1)`, same active plaquette `((1,1,0,0),0,1)` at `n'=6`), the engine reproduces all three values `1/16`.

## 5. Resulting status of PCF-A and PCF-B

For `x_A,x_B` at `n'=4`: `c_2=0`, `c_3=0` (parity involution), `c_4=0` (exact, also at `n'=8`), `c_5=0` (parity), `c_6=-1/512`. Hence
`<W_{x_A}(beta_W), W_{x_B}(beta_W)>_beta = - beta_W^6 / 512 + O(beta_W^8) != 0` for all sufficiently small nonzero real `beta_W`.

Both the weak index sets (`{q_A}`, `{q_B}`) and the strong geometric active sets (`A_geom(x_A)`, `A_geom(x_B)`) are disjoint. PCF-A would force the inner product to vanish identically. Therefore:

- **PCF-A (weak and strong support forms) is FALSE** for actual 4D SU(2) Wilson gauge theory on the canonical even-site C-map, BASE cubes, trial `g_P`, at `n'=4` and small nonzero `beta_W` (`COUNTEREXAMPLE`).
- **PCF-B (`R_coh^beta(g) <= C n'^2` or `C n'^3` all-order) is untouched and remains OPEN.** A nonzero leakage inner product between two anchors does not contradict a bound on the block-average coherence ratio. No weighted, mass-gap, continuum or Clay claim is made.

## 6. Reproducibility and credits

The computation is deterministic pure Python 3 standard library: a sparse abstract-token word algebra built on the 120-element binary icosahedral 11-design (method credit to the earlier first-order plaquette-Gram computations that introduced this design and SU(2) loop-word integration), an exact repeated-variable tensor normalizer, and a parity-filtered connected-multiset generator. First-order sanity values reproduce the certified `1/16` norms and shared-pair inner product. The fourth-order tables are identical at `n'=4` and `n'=8`; the sixth-order tables are exact finite-torus scalars with all disconnected vacuum pieces cancelled and no torus-volume dependence. No external material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
