# Exact F=18 residual multi-sheet sectors: tripled and four-doubled amplitudes, cube-base emptiness

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact finite enumeration and `Fraction` arithmetic): the F=18 single-tripled-plaquette sector (`k_q=3`, all other `k_p=1`) over the mod-2 closed connected support census has exactly **24** configurations, one marked lattice-isometry orbit, all on n=16 supports of link-degree profile `((2,24),(4,4))` (28 links). Each has exact `(conn_w, tot_w, states) = (2170/81, 32, 7776)` with state table `(ncomp,chi): n = (1,-4):60, (1,-2):1620, (1,0):3900, (1,2):1920, (2,2):90, (2,4):180, (3,6):6`. Sum of direction-0 links over the orbit is `168`, giving through-link aggregate connected coefficient **`121520/27`** (total-weight aggregate `5376`).
  2. `PROVED` (exact finite enumeration and `Fraction` arithmetic): the F=18 four-doubled-plaquette sector on an n=10 base (`k_q=2` on four caps, all other `k_p=1`) has exactly **96** configurations, one marked isometry orbit, all with support size 14, 25 links and link-degree profile `((2,19),(3,6))`. Each has exact `(conn_w, tot_w, states) = (26116/2187, 12, 32768)` with state table `(ncomp,chi): n = (1,-8):16, (1,-6):1056, (1,-4):7920, (1,-2):14784, (1,0):7920, (1,2):1056, (2,4):16`. Direction-0-link sum is `600` (`6` on 72 configs, `7` on 24), giving through-link aggregate connected coefficient **`5223200/729`** (total-weight aggregate `7200`). This updates the F=18 `k in {1,2}` total aggregate from `1182320096/2187` to **`1197989696/2187`** and its configuration count from `4756` to **`4852`**.
  3. `PROVED` (exact finite emptiness): cube-base (n=6) caps at `|D|=4,5,6` are **empty** (4 cube supports, 48 near candidates each, zero valid subsets); single `k=4` caps are empty on all n<=14 bases (no candidate plaquette has all four base links of degree at least 4); single `k>=5` and even `k>=6` are impossible because every base link degree in the n<=16 census is 2 or 4; mixed tripled+doubled configurations are impossible for every base n>=10 at F<=18 by the degree/budget inequality; cube-base mixed configurations built from near caps are also absent because the zero-link coverage condition on doubled caps is independent of tripled faces and the cube-cap search is empty.
  4. `OPEN` / scope boundaries: completeness of the mod-2 boundary-class census itself beyond cube fillings of at most five cubes (`(FC<=16)` caveat); non-near/second-shell cube clusters and the pure degree-2 cube family (all six faces equal `k`; `k=2` at F=12, `k=3` at F=18) are not re-enumerated here (the F=18 cube family is handled by the existing degree-2 cube entropy/weight bounds); all-order weighted seam/mixed-sheet tails; crossover; and every actual 4D SU(2) Wilson target.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling sheet/polymer combinatorics and exact finite-support rational amplitudes only. **No actual 4D SU(2) Wilson mass-gap, positivity, crossover, continuum, or Clay claim is made.**
- **Key constants:** tripled `conn=2170/81`, `tot=32`, `states=7776`, `k0` sum `168`, aggregate `121520/27`, `tot` agg `5376`; four-doubled `conn=26116/2187`, `tot=12`, `states=32768`, `k0` sum `600`, aggregate `5223200/729`, `tot` agg `7200`; new F=18 `k in {1,2}` aggregate `1197989696/2187`; combined F=18 cap/mixed aggregate (`k<=3`) `1207832816/2187`.
- **Formal shell terms:** `R_trip18 = (121520/27) a_2 u^15 q_eff^16 Psi^28` and `R_four18 = (5223200/729) a_1^4 u^10 q_eff^14 Psi^25`, where `u` is the k=1 plaquette factor, `a_1` the k=2 factor and `a_2` denotes the k=3 plaquette factor (in the Bessel normalization `u=I_2/I_1`, `a_1=I_3/I_1`, `a_2=I_4/I_1`; no numerical Bessel bound for `a_2` is asserted here).
- **Files:** `CLAIM.md`, `REPORT.md`, `multisheet.py` (clean-room exact evaluator supporting arbitrary `k_p` and full `S_k` monodromy sums), `search_caps.py` (correct near-base candidate geometry and cap enumeration), `orbits.py` (signed coordinate-permutation isometry canonicalization), `four_doubled.py`, `checks.py`, `checks.log`, `explore.py`, `explore.log`, `search_caps.log`, `four_doubled.log`, `cube_struct.py`.
- **One-line public summary:** Exact enumeration and rational amplitudes of the missing F=18 tripled and four-doubled multi-sheet cap sectors, with cube-base and single-sheet-number `k>=4` emptiness proofs; finite strong-coupling combinatorics only.
- **Opening exploited:** prior-wave deduplicated mod-2 boundary-class census (n=6,10,12,14,16 plus 192 k5 n=16 classes), exact one-doubled F<=18 cap census, topological amplitude classification and F=18 two-doubled sector, and the one-/two-/three-doubled enumeration that explicitly left `k>=3`, mixed and `n=10 |D|=4` / cube-base `|D|>=4` sectors open.
- **Ledger item moved:** **C09-L3** (exact multi-sheet entropy/amplitude enumeration and link-matching; F=14/16/18 caps and anomalies) by closing the single-tripled F=18 sector and the n=10 four-doubled F=18 sector and proving the remaining cube-base and single-`k>=4` emptiness; secondary **C09-L7** (profile-only vs full-support caution) and **C09-L1/C09-L6** (new exact low-weight shell coefficients for Bessel consumers).

---

## 1. Definitions, weight, and admissibility criterion

A plaquette is `((x0,x1,x2,x3),(u,v))` with `u<v`; `p_links` returns its four lattice links. A configuration assigns integer sheet numbers `k_p>=1` to every plaquette of a support `S`. At a link l with incident sheet numbers `k_1,...,k_r` and total `2m=sum k_i`, the admissible link pairings are perfect matchings of the `2m` coloured corners with no pair from the same plaquette.

**Lemma 1 (link admissibility criterion; `PROVED`).** An admissible matching exists at a link iff `sum k_i` is even and `max_i k_i <= (sum k_i)/2`.

*Proof.* Necessity is immediate: the largest colour has `k_max` corners that must pair with corners of other colours, of which there are `2m-k_max`. Sufficiency is the standard greedy/Hall condition for perfect matching in a complete multipartite graph: pair a corner of a currently largest colour with a corner of a different longest colour; the condition `max <= half total` is preserved at every step. ∎

For a pairing `pi` and monodromy tuple `mu` (a permutation of the `k_p` sheets at each plaquette), the exact weight is

\[
w(\pi,\mu)=\prod_{p\in S}\frac{k_p+1}{k_p!\,2^{\mathrm{cyc}(\mu_p)}}\;
\prod_{l\in L(S)}\frac{2^{m_l}}{(m_l+1)!}\;2^{\chi(\pi,\mu)},
\]

where `chi=V-E+F` is the Euler characteristic of the unfolded surface `Sigma(pi,mu)` and `ncomp` its number of connected components (standard surface-traversal convention). The connected weight keeps `ncomp=1`; the total weight sums all states. `multisheet.py` is an independent pure-stdlib implementation of this sum for arbitrary `k_p`, enumerating all `S_k` monodromies; as regression it reproduces the known one-doubled cap weight `(260/27, 12, 32 states)` on an n=10 base.

A general configuration decomposes into an odd-multiplicity support `O={p: k_p odd}` (a mod-2 cycle: all link degrees in `O` are even), odd multiplicities `k_p=1+2t_p` on `p in O`, and even plaquettes `D` with `k_q=2s_q`, `s_q>=1`. Its total sheet weight is

\[
F=\sum_p k_p=|O|+2E,\qquad E=\sum_{p\in O}t_p+\sum_{q\in D}s_q .
\]

At F<=18 only `|O| in {6,10,12,14,16}` and `E <= (18-|O|)/2` occur.

## 2. Single-tripled F=18 sector (`PROVED` exact finite)

Take `k_q=3` on one plaquette `q in O`, all other `p in O` with `k_p=1`, and `D=empty`. At each of the four links of `q`, Lemma 1 requires `3 <= (3 + (d_O(l)-1))/2`, where `d_O(l)` is the `O`-link degree (even), i.e. **`d_O(l) >= 4` at all four links of `q`**.

Enumerating all cache supports n=6,10,12,14,16 and the 192 k5 n=16 completion classes gives:

| base n | supports with a tripled candidate | candidates |
|---:|---:|---:|
| 6, 10, 12, 14 | 0 | 0 |
| 16 (cache) | 24 | 24 |
| 16 (k5) | 0 (all links degree 2) | 0 |

All 24 candidates lie on the 24 n=16 cache supports of profile `((2,24),(4,4))`, one candidate plaquette per support; its four links are exactly the four degree-4 links. Under signed coordinate permutations and translations, the 24 marked pairs `(S0,q)` form **one** isometry orbit of size 24 (`orbits.py`), so every configuration has identical exact amplitude and state table.

Exact evaluation of a representative (`multisheet.py`, 4 special links with `m=3`, 6 matchings each, `6^4=1296` pairings, `6` monodromies of `S_3`, `7776` states):

- `conn_w = 2170/81`, `tot_w = 32`, `nstates = 7776`;
- `(ncomp,chi)` state table: `(1,-4):60`, `(1,-2):1620`, `(1,0):3900`, `(1,2):1920`, `(2,2):90`, `(2,4):180`, `(3,6):6` (7500 connected states, 276 disconnected states);
- monodromy breakdown: 3-cycles (`cyc=1`, two permutations) 2592 states all connected; transpositions (`cyc=2`, three permutations) 3744 connected states and 144 disconnected states; identity (`cyc=3`) 1164 connected states and 132 disconnected states;
- support links `L=28` for every member; direction-0-link count `k0=8` on 18 members and `k0=4` on 6 members, so `sum k0 = 168`.

Through-link aggregate: `sum k0(S)*conn_w(S) = 168 * 2170/81 = 121520/27`; total-weight aggregate `168*32 = 5376`. With 15 k=1 plaquettes and one k=3 plaquette on a 16-plaquette support of 28 links,

\[
R_{\mathrm{trip18}} = \frac{121520}{27}\, a_2\, u^{15}\, q_{\mathrm{eff}}^{16}\, \Psi^{28}.
\]

## 3. Four-doubled F=18 sector on an n=10 base (`PROVED` exact finite)

Let `|O|=10` (one of the 36 cached n=10 classes, all profile `((2,20))`), and let `D` consist of four doubled plaquettes (`s_q=1`, `k_q=2`). Then `F=10+2*4=18`. For each candidate cap `q` outside `O`, its covered links (base degree 2) need no support; each of its zero base links must meet at least one other `D` plaquette (by Lemma 1: at a zero link with `mu` doubled plaquettes the condition `2 <= 2*mu/2 = mu` requires `mu >= 2`).

All candidate plaquettes sharing at least one link with the base are generated; a constraint search over subsets of size 4 satisfying the zero-link coverage condition yields exactly **96** configurations on 24 of the 36 n=10 supports. All 96 have support size 14, 25 links and profile `((2,19),(3,6))`; all 96 marked configurations form **one** isometry orbit of size 96. Exact evaluation of a representative (11 links with 2 matchings, 14 with 1; `2^11=2048` pairings, `2^4=16` monodromies, `32768` states):

- `conn_w = 26116/2187`, `tot_w = 12`, `nstates = 32768`;
- `(ncomp,chi)` state table: `(1,-8):16`, `(1,-6):1056`, `(1,-4):7920`, `(1,-2):14784`, `(1,0):7920`, `(1,2):1056`, `(2,4):16` (32752 connected states, 16 disconnected states);
- direction-0-link count `k0=6` on 72 members and `k0=7` on 24 members, so `sum k0 = 600`.

Through-link aggregate: `600 * 26116/2187 = 5223200/729`; total-weight aggregate `600*12 = 7200`. With 10 k=1 plaquettes and four k=2 plaquettes on a 14-plaquette support of 25 links,

\[
R_{\mathrm{four18}} = \frac{5223200}{729}\, a_1^4\, u^{10}\, q_{\mathrm{eff}}^{14}\, \Psi^{25}.
\]

This sector was explicitly listed as not covered in the prior F<=18 census (`n=10 |D|=4`). Adding it to the inherited F=18 `k in {1,2}` aggregate `1182320096/2187` gives

\[
1182320096/2187 + 5223200/729 = 1197989696/2187,
\]

and the corresponding F=18 `k in {1,2}` configuration count becomes `4756+96=4852`.

## 4. Emptiness of the remaining F<=18 sectors (`PROVED` finite)

1. **Cube-base caps `|D|=4,5,6` are empty.** For each of the four n=6 cube supports (all links degree 2), every near candidate cap has exactly three zero base links; there are 48 near candidates per support and exactly 48 near candidates per support (`192` candidate incidences across the 4 supports, all with 3 zero links). A valid doubled set must cover every zero link by at least two caps, and every cap has three zero links each needing a partner, so `|D|>=4`. Exhaustive subset search for `|D|=4,5,6` (the only sizes possible with `E<=6` and `s=1`) finds **zero** valid subsets. Any cap with `s_q>=2` requires on each of its three zero links another cap of total `s >= s_q`, which is strictly harder and exceeds the budget `E<=6` with at most six plaquettes; non-near caps either cannot close (a cluster with no base link needs at least a closed six-face cube, i.e. the separate pure degree-2 cube family) or form disconnected support (connected weight zero). Hence the cube-base `|D|>=4` caveat is closed as empty.
2. **Single `k=4` caps are empty.** An even cap `q not in O` with `k_q=4` requires `4 <= d_O(l)` at each of its four links (Lemma 1 with `D={q}`). Every base support of size n<=14 (the only sizes with `|O|+4<=18`) has at most one degree-4 link (`n=6,10,14`: all degrees 2; `n=12`: one degree-4 link on 120 classes and none on 40 classes), so no cap has all four base links of degree >=4. Exhaustive candidate check over n=6,10,12,14 returns 0.
3. **Single `k>=5` or even `k>=6` are impossible.** Every support link degree in the n<=16 cache plus the 192 k5 classes lies in `{2,4}` (verified exhaustively: only values 2 and 4 occur). For an odd `k=1+2t` on `q in O`, Lemma 1 at a link of `q` requires `k <= d_O(l)-1 <= 3`; for an even `k=2s` cap `q not in O`, it requires `k <= d_O(l) <= 4`. Hence no single defect with `k>=5` exists at any F.
4. **Mixed tripled + doubled sectors are absent for every base n>=10.** For a tripled `q in O` plus doubled plaquettes `D`, Lemma 1 at a link l of `q` gives `3 <= (d_O(l)+2 + 2 S_D(l))/2`, i.e. `d_O(l)+2 S_D(l) >= 4`, where `S_D(l)` is the sum of `s` over doubled plaquettes on l. Links with `d_O(l)=2` therefore need `S_D(l)>=1`, i.e. a distinct doubled plaquette on each such link (two distinct plaquettes share at most one link). Let `r_q` be the number of links of `q` with `d_O(l)=2`. The doubled budget is at most `E-1 <= (18-n)/2 - 1`. For n=10 (`E-1=3`) every `q` has `r_q=4`; for n=12 (`E-1=2`) every `q` has `r_q>=3` because each support has at most one degree-4 link; for n=14 (`E-1=1`) `r_q=4`; for n=16 (`E-1=0`) only the 24 already-enumerated `r_q=0` pure tripled configurations survive. The same budget/degree count rules out two tripled faces or `k=4`-mixed sectors at n>=10. For the cube base n=6, the zero-link coverage condition on `D` is independent of the tripled face pattern `t_p`; the caps-only cube search above already shows no valid `D` with `4 <= |D| <= 6` and `s=1`, and `s>=2` only tightens the inequality, so no cube-base mixed configuration exists within the near-cap class.

**Complete F<=18 cap/mixed census over the displayed support census (`PROVED` finite):**

| F | sector | configs | aggregate through-link `conn` |
|---:|---|---:|---:|
| 12 | one-doubled | 36 | `5200/3` (inherited, re-checked n=10 regression) |
| 14 | all cap/tripled/mixed | 0 | 0 |
| 16 | one-doubled + two-doubled | `888+96=984` | `538720/9 + 557600/81 = 5406080/81` (inherited) |
| 18 | one-doubled | 4056 | `11491264/27` (inherited) |
| 18 | two-doubled | 540 | `7362320/81 + 646816/81 = 889904/9` (inherited) |
| 18 | three-doubled | 160 | `12938000/2187 + 275840/27` (inherited) |
| 18 | **four-doubled (new)** | **96** | **`5223200/729`** |
| 18 | **single-tripled (new)** | **24** | **`121520/27`** |

Thus the F=18 `k in {1,2}` cap total is `4852` configurations with aggregate `1197989696/2187`; adjoining the 24 single-tripled configurations gives `4876` F=18 cap/mixed configurations and combined aggregate `1197989696/2187 + 121520/27 = 1207832816/2187`. The pure degree-2 cube family (all six faces equal `k`, `F=6k`: `k=2` at F=12 and `k=3` at F=18) is a separate family already covered by the degree-2 cube entropy/weight bounds and is not part of the cap count above.

## 5. Anomalies, errata, and scope flags

- **No new same-profile weight split.** Each new sector is a single marked isometry orbit, so its exact weight is uniform. The known 24 anomalous embedded F=18 one-doubled caps remain the unique same-(F, link-degree profile) split through F=18.
- **Cross-F profile coincidence.** The new four-doubled supports and the inherited F=16 n=12 two-doubled 96-configuration family share support size 14, 25 links and link-degree profile `((2,19),(3,6))`, yet differ in sheet distribution and amplitude (`conn=26116/2187, tot=12, states=32768` versus `conn=2788/243, tot=12, states=512`; ratio `6529/6273`). This is a further exact warning that support link-degree data alone cannot determine the sheet amplitude: the sheet vector is required.
- **Census updates.** Add `(5223200/729) a_1^4 u^10 q_eff^14 Psi^25` and `(121520/27) a_2 u^15 q_eff^16 Psi^28` to the F=18 exact shell list; replace the F=18 `k in {1,2}` aggregate by `1197989696/2187` and count by `4852`. The F=14 emptiness statement survives (the new cube-base and four-doubled checks give zero at F=14 and 96 only at F=18).
- **Toy-to-Wilson overclaim register.** All counts and weights are fixed-coupling finite-support 4D SU(2) polymer/sheet combinatorics conditional on the imported mod-2 boundary-class support census (`(FC<=16)` completeness beyond five-cube fillings remains OPEN). They do not bound the all-order weighted seam/mixed-sheet tail, do not prove polymer positivity at any `beta_W`, do not touch crossover `beta~2.2`, and are not an actual 4D SU(2) Wilson mass-gap, continuum, or Clay statement. No numerical Bessel enclosure is claimed for `a_2`; consumers must supply their own certified enclosure before using the new terms in a beta-dependent bound.

## 6. Reproduction

All scripts are pure Python 3 standard library with exact integers/`Fraction`; `checks.py` reads only the pinned census cache and k5 completion file and writes `checks.log`. Run from this directory:

```
python3 checks.py
```

The suite checks cache counts, the k5 completion, the one-doubled regression, exact enumeration and orbit uniqueness of the 24 tripled configurations, exact evaluation and state table of the tripled representative, exact enumeration/orbit/evaluation/state table of the 96 four-doubled configurations, the new F=18 `k in {1,2}` aggregate, cube-base `|D|=4,5,6` emptiness, single `k=4`/`k>=5` emptiness, degree-set verification, and mixed-sector budget exclusion. Final log: **29 PASS / 0 FAIL** (see `checks.log`; runtime about 140 s).

**Final labels:** `PROVED` for the exact finite counts, orbit uniqueness, exact rational amplitudes/state tables, and emptiness results; `COUNTEREXAMPLE`/warning for profile-only weight inference (cross-F coincidence); `OPEN` for the `(FC<=16)` support census beyond five-cube fillings, second-shell cube clusters, pure cube-family re-evaluation, all-order weighted multi-sheet tails, positivity, crossover, and every actual 4D SU(2) Wilson target.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
