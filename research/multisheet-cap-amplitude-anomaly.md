# Topological amplitude classification of multi-sheet polymer caps and the two-doubled sector at F=18

## Scope

Fixed-coupling 4D SU(2) strong-coupling sheet/polymer combinatorics. All statements below are exact finite combinatorics and rational arithmetic for capped multi-sheet supports; they are not a proof of the 4D SU(2) Wilson mass gap, a continuum limit, or crossover positivity.

## 1. One-doubled-plaquette cap state table

For a connected sheet support `S` with sheet numbers `k_p>=1`, links `L(S)`, link half-sums `m_l=1/2 * sum_{p containing l} k_p`, and monodromy cycles `cyc(mu_p)`, the exact weight of a surface state `(pi,mu)` is

\[
w(\pi,\mu)=\prod_{p\in S}\frac{k_p+1}{k_p!\,2^{\mathrm{cyc}(\mu_p)}}\;\prod_{l\in L(S)}\frac{2^{m_l}}{(m_l+1)!}\;2^{\chi(\pi,\mu)}.
\]

Take a single doubled plaquette `q` (`k_q=2`, others `k=1`) attached to a closed single-sheet base support `S0` (`chi0 = V0-E0+F0`). Each link of `q` meets `S0` in an even number `b_l` of plaquettes (`b_l in {2,4}` at F<=18). The per-state weight factors as `U(mu) 2^{chi}` with `U(mu)` independent of the link pairing `pi`.

For embedded caps (all four `q`-links have `b_l=2`, no degree-4 base links) there are 32 states (16 link pairings times 2 monodromies of `q`) and exactly two topological classes:

| class | base `chi0` | state counts `(mu,ncomp,chi): n` | connected weight | total weight |
|---|---:|---|---:|---:|
| normal (sphere) | 2 | `(0,1,0):2,(0,1,2):12,(0,2,4):2,(1,1,0):8,(1,1,2):8` | `260/27` | `12` |
| anomalous (torus) | 0 | `(0,1,-2):2,(0,1,0):12,(0,1,2):2,(1,1,-2):8,(1,1,0):8` | `3` | `3` |

**Term-by-term anomaly theorem.** Mapping every normal state `(mu,ncomp,chi)` to `(mu,ncomp',chi-2)`, where the two normal disconnected `(2,4)` states become connected `(1,2)` and all others keep their component count, is a bijection onto the anomalous table, separately for each monodromy. Thus the anomaly is exactly a genus-1 defect (`chi` drop by 2) of the base surface plus loss of the two disconnected-sphere channels. The connected-weight ratio is exactly `(260/27)/3=260/81` and the total-weight ratio is `4`.

The same state-table method classifies seam caps with degree-4 base links:
- one degree-4 base link off `q`: `(conn,tot,states)=(1040/81,48,96)`;
- two degree-4 base links off `q`: `(6320/243,464/9,288)`;
- one degree-4 base link on `q` (`q`-profile `(2,2,2,4)`): `(592/27,152/3,192)`.

## 2. F=14/16/18 one-doubled cap census

Exhaustive classification over the boundary-deduplicated cube-animal support cache (sizes 10, 12, 14, 16 plus 192 five-cube-completion classes at 16) yields:

| F | base size | class | `chi0` | caps | `conn_w` | `tot_w` | states | through-link aggregate connected |
|---:|---:|---|---:|---:|---:|---:|---:|---:|
| 12 | 10 | normal | 2 | 36 | 260/27 | 12 | 32 | 5200/3 |
| 14 | 12 | - | - | **0** | - | - | - | 0 |
| 16 | 14 | normal | 2 | 888 | 260/27 | 12 | 32 | 538720/9 |
| 18 | 16 | normal | 2 | 960 | 260/27 | 12 | 32 | 665600/9 |
| 18 | 16 | anomalous | 0 | 24 | 3 | 3 | 32 | 576 |
| 18 | 16 | seam classes (three subgroups) | 3 | 3072 | 1040/81, 6320/243, 592/27 | 48, 464/9, 152/3 | 96, 288, 192 | 8467712/27, 1011200/27, 587264/9 |

Totals at F=18: **4,056 caps = 960 normal + 24 anomalous + 3,072 seam**, aggregate through-link connected coefficient **`11491264/27`** and total coefficient `1246272`, with link-count decomposition

\[
R_{\mathrm{caps18}} = a_1 u^{16} q_{\mathrm{eff}}^{17}\left[\frac{670784}{9}\Psi^{32}+\frac{8467712}{27}\Psi^{31}+\frac{1011200}{27}\Psi^{30}\right].
\]

Every cap at F=14 (none) and F=16 (888) has sphere base `chi0=2`; the 24 anomalous caps at F=18 are exactly those with torus base `chi0=0`. Hence **F=18 is the sharp first order of the anomaly**, and the profile-only weight gap at identical link-degree profiles is exactly `260/81`. No disconnected base (`6+6` at base size 12, `6+10` at base size 16) can close a doubled plaquette (exhaustive translation check over the cached component classes gives zero pairs).

## 3. Exact F=18 two-doubled-plaquette sector

Two distinct doubled plaquettes `q1,q2` (`k=2` each) on a size-14 single-sheet base `S0` give support size 16 and `F=14+2+2=18`. Since the doubled sheet numbers are even, `S0` is mod-2 closed; each of its 468 cached classes is connected with `chi0=2` and base profile `{2:28}`. Exhaustively, admissible pairs split into three topological classes, and all 540 pairs were evaluated exactly (1,019,904 surface states total; every pair in a class has identical state statistics):

| class | pairs | k0-sum | links `L` | states | `conn_w` | `tot_w` | per-support conn sum | per-support tot sum |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| full-disjoint | 108 | 756 | 28 | 1024 | 16900/729 | 36 | 67600/27 | 3888 |
| full-shared (one covered link) | 336 | 2352 | 28 | 2560 | 7580/243 | 124/3 | 848960/81 | 13888 |
| near-shared (one uncovered link) | 96 | 696 | 29 | 512 | 2788/243 | 12 | 89216/81 | 1152 |
| **total** | **540** | **3804** | - | **1,019,904** | - | - | **1140976/81** | **18928** |

The new through-link contribution at F=18 (support size 16; 14 unit plaquettes and two doubled plaquettes) is

\[
R_{\mathrm{caps18}}^{\mathrm{two}} = a_1^2 u^{14} q_{\mathrm{eff}}^{16}\left[\frac{7362320}{81}\Psi^{28}+\frac{646816}{81}\Psi^{29}\right],
\qquad \frac{7362320}{81}+\frac{646816}{81}=\frac{889904}{9}.
\]

Its total through-link coefficient is `0.232` of the one-doubled coefficient and it carries `a1^2` in place of `a1 u^2`, so it is numerically well below the one-doubled F=18 cap term and far below the fixed-coupling certificate margins.

## 4. Open items

The one-tripled-plaquette (`k_q=3`) and all other `k>=3`/mixed F=18 sectors, support-census completeness beyond cube-boundary fillings, all-order weighted seam multi-sheet tails, crossover behavior, and all actual 4D SU(2) Wilson targets remain open. No actual-Wilson claim is made here.

## 5. Reproduction

Pure Python 3 standard library (`fractions`, `itertools`, `multiprocessing`), deterministic. Main scripts: state-table evaluator and amplitude classifier (`cap_amplitude.py`), full one-doubled census with independent representative checks (`final_census.py`), geometry signatures and disconnected-base checks (`two_doubled_meta.py`, `disconnected66.py`), complete 540-pair exact evaluator (`two_doubled_full.py`), and arithmetic/state-table verifier (`checks.py`, 32 PASS / 0 FAIL). Surface traversal definition follows the standard v4 sheet-component construction and is reimplemented independently.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
