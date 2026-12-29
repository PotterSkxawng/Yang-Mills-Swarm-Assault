# Complete single-special-plaquette census and exact amplitude of the F=18 one-tripled-plaquette sector

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (elementary admissibility bound, all finite 4D lattices): every lattice link is contained in exactly six axis plaquettes. If one plaquette `q` has sheet multiplicity `k>=2` and all other plaquettes have multiplicity `1`, then at each of the four links of `q` every one of the `k` corners of `q` must pair with a corner of another plaquette (same-plaquette pairings are forbidden). Hence `k<=5` for odd `k` (`q` belongs to the closed support `T`; non-`q` corners `=deg_T(l)-1<=5`) and `k<=6` for even `k` (`q` outside `T`; non-`q` corners `=deg_T(l)<=6`). In particular `k>=7` is impossible without any support-census assumption.
  2. `PROVED` exact finite census (conditional on the inherited closed-support census from cube-boundary fillings, the `(FC<=16)` caveat): for single-special-plaquette sectors with `k>=3` at `F=12,14,16,18`, there are **zero** admissible configurations at `F=12,14,16`, and at `F=18` there are **exactly 24**, all one-tripled-plaquette caps (`k_q=3` on a closed support `T` of size `16`: 15 unit plaquettes plus `q`). All 24 have `T`-link-degree profile `((2,24),(4,4))`, `chi(T)=4`, `L=28` links, `q`-link degrees `(4,4,4,4)`, one `q` per support class, direction-0 link counts `k0 in {4,8}` with multiplicities `6` and `18` (`k0`-sum `168`), and they form **one** lattice-isometry orbit under signed axis permutations and translations. No admissible `k=4`, `k=5`, or `k=6` single-special-plaquette configuration exists at `F=18` (or below). Thus `F=18` is also the sharp first order at which a one-tripled-plaquette cap occurs.
  3. `PROVED` exact finite state table and amplitude: each of the 24 caps has exactly `7,776` surface states (`6` monodromies of `q` times `6^4=1,296` admissible link matchings) with the exact 15-row `(cyc(mu_q), ncomp, chi)` table below, connected weight **`conn_w=2170/81`** and total weight **`tot_w=32`**. A second orientation representative with `k0=4` independently reproduces the same exact table and constants.
  4. `PROVED` exact finite aggregate: per-support connected sum `24*(2170/81)=17360/27`, per-support total sum `24*32=768`; through-fixed-link coefficient `168*(2170/81)=121520/27`. In the inherited monomial convention (with `a_2 := I_4(beta)/I_1(beta)`, the `k=3` plaquette Bessel ratio parallel to `u=I_2/I_1` and `a_1=I_3/I_1`),
     \[
     R_{\mathrm{caps18}}^{(3)}=\frac{121520}{27}\,a_2\,u^{15}q_{\mathrm{eff}}^{16}\Psi^{28}.
     \]
     Its through-link coefficient is exactly `7595/718204 = 1.057499%` of the one-doubled `F=18` coefficient `11491264/27` and `7595/166857 = 4.551802%` of the two-doubled `F=18` coefficient `889904/9`. It is positive; no Bessel enclosure is claimed here (left to the consumer Bessel/certificate lanes).
  5. `PROVED` finite non-degeneracy: all 24 tripled caps have one isometry type and one geometric profile, so the new sector creates **no** same-profile weight split. The known 24 anomalous one-doubled `F=18` caps remain the unique same-profile weight split among single-special-plaquette sectors through `F=18`.
- **Scope:** fixed-coupling finite 4D SU(2) strong-coupling sheet/polymer combinatorics only. Everything above is exact finite enumeration and rational arithmetic conditional on the inherited closed-support census (cube-boundary fillings through size 16 plus 192 five-cube-completion classes; `(FC<=16)` >=6-cube completeness is NOT claimed). All-order weighted seam/mixed-`k` tails, crossover `beta~2.2`, and all actual 4D SU(2) Wilson targets (`E`, mass gap, continuum, Clay) remain `OPEN`. No actual-Wilson claim is made.
- **Key constants:** 24 one-tripled caps; `T` profile `((2,24),(4,4))`, `chi(T)=4`, `L=28`, `k0`-sum `168`; `7,776` states; `conn_w=2170/81`, `tot_w=32`; per-support sums `17360/27` and `768`; through-link coefficient `121520/27`; ratios `7595/718204` and `7595/166857`; zero `k=4,5,6` configurations.
- **Files:** `CLAIM.md`, `REPORT.md`, `verify.py`, `checks.log`, `tripled_results.json`, `explore_tripled.py`, `census_single_general.py`, `eval_single.py`, `orbits_tripled.py`, `inspect_single.py`, `explore.log`, `inspect.log`, `census_general.log`, `eval_k3.log`, `eval_k3_orientation2.log`, `verify_stdout.log`.
- **One-line public summary:** The first exact census and state-table amplitude of the `F=18` one-tripled-plaquette polymer sector: exactly 24 isometric caps, `7,776` states each, connected weight `2170/81`, adding a new exact positive shell term; all `F<=16` and higher single-plaquette `k>=4` sectors are empty.
- **Opening exploited:** prior-wave exact `F=14/16/18` one-doubled cap census and amplitude classification ("Topological amplitude classification of F=14/16/18 multi-sheet caps and the exact F=18 two-doubled sector") and the exhaustive `k_p in {1,2}` doubled-sector census ("Exact F=12/14/16/18 multi-sheet cap census, profile-gap counterexample, and finite testbeds"), together with the inherited deduplicated closed-support boundary-class cache (`n=10:36`, `n=12:160`, `n=14:468`, `n=16:3927` classes plus `192` five-cube-completion classes) and the exact sheet-weight/surface-traversal definitions. The first report explicitly left the one-tripled (`k_q=3`) and other `k>=3` sectors `OPEN`; the second covered only `k_p in {1,2}` configurations.
- **Ledger item moved:** **C09-L3** (exact multi-sheet entropy/amplitude enumeration and link-matching; `F=14/16/18` caps and anomalies): the open `F=18` one-tripled (`k_q=3`) and remaining single-special-plaquette `k>=3` sectors move from `OPEN` to `PROVED` exact finite census + exact state-table amplitude (conditional on the inherited closed-support census caveat), with the new exact term `R_caps18^(3)`. C09-L3 remains `OPEN` for mixed `k>=3` sectors (e.g. `k=3` plus doubled plaquettes, higher `|D|`), all-order weighted tails, and completeness beyond the inherited cache caveat.

## 1. Definitions and opening -> result -> ledger change

The inherited exact weight of a surface state `(pi,mu)` is

\[
w(\pi,\mu)=\prod_{p\in S}\frac{k_p+1}{k_p!\,2^{\mathrm{cyc}(\mu_p)}}\;\prod_{l\in L(S)}\frac{2^{m_l}}{(m_l+1)!}\;2^{\chi(\pi,\mu)},
\qquad m_l=\frac12\sum_{p\ni l}k_p,
\]

where `S` is the support with plaquette sheet numbers `k_p>=1`, the admissible link pairings `pi` are perfect matchings of the `2m_l` coloured corners at each link with no same-plaquette pair, `mu_p` is a monodromy permutation on the `k_p` sheets, and `chi=V-E+F` is the Euler characteristic of the resulting surface. `conn_w` keeps only states with `ncomp=1`; `tot_w` sums all states.

| Opening exploited | Result | Label | Ledger change |
|---|---|---|---|
| Prior-wave cap census left `F=18` one-tripled-plaquette (`k_q=3`) and all other single-plaquette `k>=3` sectors `OPEN`; only `k_p in {1,2}` sectors had been enumerated | Admissibility bound `k<=5/6`; exhaustive `F=12,14,16,18` single-special-plaquette census for `k=3..6`: zero below `F=18`, exactly 24 one-tripled caps at `F=18`, zero `k=4,5,6` | `PROVED` finite exact (inherited census caveat) | C09-L3: single-special-plaquette `k>=3` residual closed; `F=18` sharp first order for tripled caps |
| The 24 one-tripled caps were not evaluated | Exact 7,776-state table; `conn_w=2170/81`, `tot_w=32`; one isometry orbit; aggregate `17360/27` per-support and `121520/27` through-link; new term `R_caps18^(3)` | `PROVED` exact finite state algebra/rational arithmetic | C09-L3: new exact amplitude class and shell term; C09-L1 low-weight input receives the new exact coefficient (no Bessel bound claimed) |
| Same-profile anomaly uniqueness previously checked only for `k_p in {1,2}` | All 24 tripled caps share one profile and one isometry orbit; no new same-profile split | `PROVED` finite | C09-L7 secondary: profile-only weight formula still fails only at the known one-doubled anomalous pair through single-special-plaquette `F<=18` |

## 2. Admissibility bound for a single special plaquette

In the 4D hypercubic lattice, a fixed lattice link `(x,d)` lies in exactly six axis plaquettes: for each of the three directions `e != d`, the two plaquettes with that link and direction `e` at offsets `0` and `-e_e`. Therefore any plaquette support has link degree at most `6`.

Let `q` be the unique plaquette with multiplicity `k>=2`, all other support plaquettes having multiplicity `1`. Let `T` be the set of odd-multiplicity-support plaquettes: if `k` is odd then `q in T` and `T` is the mod-2 closed support of size `|T|=F-(k-1)`; if `k` is even then `q not in T` and `T` is the mod-2 closed base of size `|T|=F-k`. At each link `l` of `q`, the `k` corners of `q` must pair with distinct non-`q` corners, because same-plaquette pairs are forbidden. The number of non-`q` corners at `l` is `deg_T(l)-1` when `k` is odd (`q in T`) and `deg_T(l)` when `k` is even. Since `deg_T(l)<=6`, we obtain `k<=5` for odd `k` and `k<=6` for even `k`; `k>=7` is impossible on any finite 4D lattice. This reduces the single-special-plaquette census at `F<=18` to `k in {3,4,5,6}` and the closed-support sizes `n = F-(k-1)` (odd `k`) or `n=F-k` (even `k`).

## 3. Exhaustive census at F=12,14,16,18

`verify.py` reads the inherited closed-support cache read-only and enumerates every candidate `q` of multiplicity `k in {3,4,5,6}` on its required closed support size `T` (`q in T` and all four `T`-link degrees at least `k+1` for odd `k`; `q not in T`, all four `q`-links shared with `T` and of `T`-degree at least `k` for even `k`). The accepted cache sizes are `n=10:36`, `n=12:160`, `n=14:468`, `n=16:3927+192 k5-completion = 4119` classes. Closed supports of size `n=8` do not occur in the inherited census, and `n=6` (the unit-cube boundary) has all link degrees `2`, so the `n in {6,8}` cases `(F,k)=(12,4),(12,5),(12,6),(14,6)` are structurally zero.

| F | k | required n | admissible candidates | notes |
|---:|---:|---:|---:|---|
| 12 | 3 | 10 | 0 | |
| 12 | 4 | 8 | 0 | no closed support n=8 |
| 12 | 5 | 8 | 0 | no closed support n=8 |
| 12 | 6 | 6 | 0 | unit cube, all link degrees 2 |
| 14 | 3 | 12 | 0 | |
| 14 | 4 | 10 | 0 | |
| 14 | 5 | 10 | 0 | |
| 14 | 6 | 8 | 0 | no closed support n=8 |
| 16 | 3 | 14 | 0 | |
| 16 | 4 | 12 | 0 | |
| 16 | 5 | 12 | 0 | |
| 16 | 6 | 10 | 0 | |
| **18** | **3** | **16** | **24** | all one-tripled caps; `q in T`, `T` profile `((2,24),(4,4))`, `chi(T)=4`, `L=28`, `q`-link degrees `(4,4,4,4)` |
| 18 | 4 | 14 | 0 | |
| 18 | 5 | 14 | 0 | |
| 18 | 6 | 12 | 0 | |

**Theorem (sharp first one-tripled order; `PROVED` finite exact, conditional on the inherited closed-support census).** There are no admissible single-special-plaquette configurations with `k>=3` at `F=12,14,16`; at `F=18` there are exactly 24, all with `k_q=3` on closed supports of size 16, and none with `k in {4,5,6}`.

For the 24 `F=18, k=3` caps: each support class carries exactly one candidate `q`; all satisfy `chi(T)=4`, `L=28`, profile `((2,24),(4,4))`, and `q`-link degrees `(4,4,4,4)`. The direction-0 link count is `k0=8` on 18 caps and `k0=4` on 6 caps, so `sum k0 = 18*8+6*4=168`; the distribution is a re-orientation effect within one isometry orbit (`k0` is not an isometry invariant of a support, while the amplitude is). Canonicalizing all 24 supports under the 384 signed axis permutations plus translations produces exactly one isometry orbit of size 24.

**Controls.** (i) The same enumeration code reproduces the inherited one-doubled (`k=2`) census: base sizes `n=10,12,14,16` give `caps=(36,0,888,4056)` and `k0sum=(180,0,6216,31632)`. (ii) The independent evaluator reproduces the inherited normal one-doubled embedded cap table exactly: `conn=260/27`, `tot=12`, `32` states with `(cyc,ncomp,chi)` counts `{(2,1,0):2,(2,1,2):12,(2,2,4):2,(1,1,0):8,(1,1,2):8}`. (iii) Threshold sensitivity: counting `T`-plaquettes with minimum `T`-link degree `>=2` gives `65,904` candidates; requiring `>=5` gives zero. (iv) A second `k_q=3` orientation representative with `k0=4` gives the identical amplitude and state table as the `k0=8` representative.

## 4. Exact one-tripled state table and amplitude

For a one-tripled cap `T` with `k_q=3`, the other 15 plaquettes have `k=1`. There are four `q`-links, each incident with `q` (3 corners) and three unit plaquettes (3 corners): the admissible matchings pair the three `q`-sheets bijectively with the three other corners, giving `3! = 6` matchings per `q`-link. Every other link has `T`-degree 2 and one matching. Hence each monodromy `mu_q in S_3` has `6^4=1296` pairing states and the total is `6*1296=7776` states.

For a state with `c=cyc(mu_q)` cycles, the plaquette factor at `q` is `(3+1)/(3!*2^c)=4/(6*2^c)=2/(3*2^c)`; the 24 links not on `q` have `m=1` and factor `2^1/2!=1`; each of the four `q`-links has total `m=(3+3)/2=3` and factor `2^3/4!=1/3`. Thus the per-state unit is `U=2/(3*2^c)*(1/3)^4 = 2/(243*2^c)`, and each state carries `U*2^chi`.

| `cyc(mu_q)` | permutations | `ncomp` | `chi` | states |
|---:|---:|---:|---:|---:|
| 3 | 1 (identity) | 3 | 6 | 6 |
| 3 | 1 | 2 | 4 | 108 |
| 3 | 1 | 1 | 2 | 648 |
| 3 | 1 | 1 | 0 | 480 |
| 3 | 1 | 2 | 2 | 18 |
| 3 | 1 | 1 | -2 | 36 |
| 2 | 3 (transpositions) | 2 | 4 | 72 |
| 2 | 3 | 2 | 2 | 72 |
| 2 | 3 | 1 | 2 | 1008 |
| 2 | 3 | 1 | 0 | 2160 |
| 2 | 3 | 1 | -2 | 576 |
| 1 | 2 (3-cycles) | 1 | 2 | 264 |
| 1 | 2 | 1 | 0 | 1260 |
| 1 | 2 | 1 | -2 | 1008 |
| 1 | 2 | 1 | -4 | 60 |

The counts sum to `7,776` states. Weighted sums by cycle count `c` are:

| `c` | states | connected weight | total weight |
|---:|---:|---:|---:|
| 3 | 1296 | `1027/324` | `65/12` |
| 2 | 3888 | `352/27` | `16` |
| 1 | 2592 | `127/12` | `127/12` |
| **all** | **7776** | **`2170/81`** | **`32`** |

Exact check: `1027/324 + 352/27 + 127/12 = (1027 + 4224 + 3429)/324 = 8680/324 = 2170/81`, and `65/12 + 16 + 127/12 = (65+192+127)/12 = 32`. The all-24 orbit invariance gives the same `(conn_w,tot_w,states)=(2170/81,32,7776)` for every one-tripled cap.

## 5. Aggregate contribution and the new F=18 shell term

All 24 caps have `L=28` links and support size `16` (15 unit plaquettes plus one tripled plaquette), with `sum_S k0(S)=168`. Therefore:

- per-support connected sum: `24*(2170/81) = 52080/81 = 17360/27`;
- per-support total sum: `24*32 = 768`;
- through-fixed-direction-0-link coefficient: `168*(2170/81) = 364560/81 = 121520/27`.

In the inherited monomial convention (`a_1=I_3/I_1`, `u=I_2/I_1`, `q_eff=q_s/(1-F_s)^2`, `Psi=1/(1-2F_s/3)`), the new positive term is

\[
R_{\mathrm{caps18}}^{(3)}=\frac{121520}{27}\,a_2\,u^{15}q_{\mathrm{eff}}^{16}\Psi^{28},\qquad a_2:=\frac{I_4(\beta)}{I_1(\beta)}.
\]

Compared with the inherited one-doubled and two-doubled `F=18` through-link coefficients:

\[
\frac{121520/27}{11491264/27}=\frac{7595}{718204}=1.057499\ldots\%,\qquad
\frac{121520/27}{889904/9}=\frac{7595}{166857}=4.551802\ldots\%.
\]

No new same-profile weight split occurs: all 24 caps are one isometry orbit and share the single profile `((2,24),(4,4))`; the new profile does not coincide with any inherited `F<=18` single-special or `k in {1,2}` profile (`((2,24),(4,4))` has four degree-4 links and no degree-3 link, unlike the one-doubled embedded/seam and two-doubled profiles). Therefore the known 24 anomalous one-doubled caps (connected weight `3` versus normal `260/27`, ratio `260/81`, at identical link-degree profile) remain the unique same-profile weight split among single-special-plaquette sectors through `F=18`.

Because the term is positive, adding it can only decrease any fixed-coupling remainder margin; its exact combinatorial coefficient is certified here but no Bessel enclosure or margin re-decision is claimed in this report.

## 6. Scope, caveats, open items, and reproduction

- **Census caveat:** the enumeration is over the inherited deduplicated closed-support boundary-class cache from cube fillings through five cubes (`n=10:36`, `n=12:160`, `n=14:468`, `n=16:3927+192`). The `(FC<=16)` >=6-cube completeness caveat is inherited unchanged; no claim is made about uncached supports.
- **Open items:** mixed multi-sheet sectors with a tripled/doubled plaquette (e.g. one `k=3` plus one `k=2` at `F=18`), higher `|D|` sectors, all-order weighted seam/mixed-`k` tail majorants, Bessel enclosures of `R_caps18^(3)` and a consumer re-decision of the `0.55615` fixed-coupling witness, crossover `beta~2.2`, and all actual 4D SU(2) Wilson targets remain `OPEN`. No actual 4D SU(2) Wilson mass-gap, crossover, continuum, or Clay result is claimed.
- **Reproduction:** pure Python 3 standard library (`fractions`, `itertools`, `json`, `gzip`, `pickle`). `python3 verify.py` runs the full check suite (39 PASS / 0 FAIL; ~70-85 s under load; writes `checks.log` and `tripled_results.json`). Supporting exploratory commands: `census_single_general.py` (exhaustive census table), `eval_single.py k3` (exact evaluator), `eval_single.py control_k2` (one-doubled control), `orbits_tripled.py` (isometry orbit). All inputs are the inherited read-only closed-support cache; no seed code is imported by the final census/state-table evaluator.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
