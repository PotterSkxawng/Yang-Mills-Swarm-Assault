# Seam-link matching, failure of degree-2-normalized factorization, and a profile-only cap counterexample

## Integrator card

- **Claims and labels.**
  1. `PROVED` (exact finite combinatorics): inclusion-exclusion formula for the coloured-corner matching number `nadm(k_1,...,k_r)` and exact degree-3 closed form `nadm(a,b,c)=a!b!c!/(x!y!z!)` with `x=(a+b-c)/2`, `y=(a+c-b)/2`, `z=(b+c-a)/2` (zero if non-integral or negative); exact seam-link values `L(1,1,2)=4/3`, `L(1,1,1,1)=2`, `L(1,1,1,1,1,1)=5`, `L(1,1,1,1,2)=4`, `L(2,2,2)=8/3`, `L(2,2,2,2)=8`, `L(2,2,2,2,2,2)=4832/63`.
  2. `PROVED` / exact obstruction: the degree-2-normalized factorization `L(k_1,...,k_r) <= C_r prod_i sqrt(L(k_i,k_i))` is impossible for degree `r=3` for every finite `C_3`. The exact ratio `R(t)=L(2t,2t,2t)/L(2t,2t)^{3/2}` satisfies `R(1)=sqrt(3)` and `R(t+1)/R(t)>2` for all `t>=1`, so `R(t)>=sqrt(3)*2^{t-1} -> infinity` (ratio limit `64/27`). Sample exact ratios at `r=4,6` also grow rapidly (`798.84` at `k=8,r=4`; `1,229,129.85` at `k=8,r=6`).
  3. `PROVED` / certified counterexample: two explicit `n=17, F=18` single-doubled-plaquette caps have identical `n`, `F`, link-degree profile `{2:28,3:4}`, base profile `{2:32}`, q-link profile `(3,3,3,3)`, state count `32`, and identical local link-factor product `(4/3)^4=256/81`, but their exact weights differ: anomalous `(conn,tot)=(3,3)` versus normal `(260/27,12)`. The difference is carried by global surface topology (`chi`/component statistics), not by the link-degree profile.
  4. `PROVED`: local cap multiplier theorem for a single doubled plaquette `k_q=2` on a mod-2 closed single-sheet base: each q-link with base multiplicity `b in {2,4}` contributes relative factor `(rho(2)/u) * L(1^b,2)/L(1^b)`, with local ratios `4/3` (`b=2`) and `2` (`b=4`); `b=0` gives link weight zero.
  5. `OPEN`: a positive all-order weighted seam/mixed-`k` multi-sheet tail majorant, crossover, and all actual 4D SU(2) Wilson targets.
- **Scope:** fixed-coupling strong-coupling polymer/sheet combinatorics only. These are exact algebra, a sharp obstruction to a proof architecture, and an explicit finite counterexample. They are not an actual 4D SU(2) Wilson proof, positivity theorem, or crossover bound.
- **Constants:** all exact values and coordinate witnesses are in `checks.json`; machine log is `checks.log`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`, `checks.json`.
- **One-line public summary:** Exact seam-link matching formulas expose an unbounded failure of degree-2-normalized factorization and a profile-degenerate pair of capped multi-sheet polymers, sharply obstructing profile-only weighted multi-sheet tails.
- **Opening exploited:** prior degree-2 link-matching certificate (`L(k,k)=2^k/(k+1)`, per-plaquette `h_k`, and the degree-2 embedded multi-sheet bound); the weighted seam/mixed-`k` tail opening; and the anomalous 24-cap subgroup in the complete `F=18` one-doubled-plaquette cap census.
- **Ledger item moved:** C09-L1 (weighted multi-sheet tail beyond profile heuristics; seam/degree-3/4/6 links) receives an exact seam-link algebra and a sharp no-go for the natural degree-2-normalized product route; C09-L7 (profile-only vs full-support gaps) receives a certified profile-degenerate counterexample; C09-L3 receives exact seam-link values and an independent reproduction of the anomalous cap pair. C09-L1 remains `OPEN` for a genuine positive weighted tail.

## 0. Opening exploited -> result -> ledger change

| Opening exploited | Result | Label | Ledger change |
|---|---|---|---|
| Degree-2 exact link formula `L(k,k)=2^k/(k+1)` and `h_k=rho(k)L(k,k)^2`; seam/mixed-`k` tail named as the single missing lemma | General IE matching formula and exact degree-3 closed form; exact values for degree 3/4/6 seam links | `PROVED` | C09-L1/C09-L3: seam link algebra supplied |
| Proposed degree-2-normalized per-plaquette factorization for seam links | Unbounded ratio theorem: `R(t)>=sqrt(3) 2^{t-1}` for `(2t,2t,2t)`, limit ratio `64/27`; large exact `r=4/6` ratios | `PROVED` obstruction | C09-L1: normalized-factorization proof route closed; degree-aware tail required |
| Anomalous 24 embedded `F=18` caps with weight `3` vs normal `260/27` despite same profile | Explicit pair with identical profile/local factors and weights `(3,3)` vs `(260/27,12)`; local cap multiplier theorem | `PROVED` counterexample | C09-L7: profile-only weight equality refuted; any profile-only majorant must use the max over supports |

## 1. Definitions and exact link-matching theorem

At a lattice link `l` incident to r plaquettes with sheet numbers `k_1,...,k_r` (each `k_i>=1`), let `2m=sum_i k_i`. The corners are labelled and colour `i` occurs `k_i` times. Define

- `nadm(k_1,...,k_r)` = number of perfect matchings of these `2m` corners with no same-colour pair (`0` if `2m` is odd);
- `L(k_1,...,k_r) = 2^m/(m+1)! * nadm(k_1,...,k_r)`.

**Theorem 1 (exact matching formula).** With the convention `(-1)!!=1`,

\[
\mathrm{nadm}(k_1,\dots,k_r)=\sum_{j_i=0}^{\lfloor k_i/2\rfloor}(-1)^J
\prod_{i=1}^r \frac{k_i!}{(k_i-2j_i)!\,2^{j_i}j_i!}\,(2m-2J-1)!!,
\qquad J=\sum_i j_i.
\]

Equivalently, `sum_{k_i>=0} nadm(k)/(prod k_i!) prod x_i^{k_i} = exp(sum_{i<j} x_i x_j)`.

*Proof.* Inclusion-exclusion over sets of disjoint monochromatic pairs. For colour `i`, choosing `j_i` disjoint monochromatic pairs of its labelled corners can be done in `k_i!/((k_i-2j_i)! 2^{j_i} j_i!)` ways; after removing `2J` corners, the remaining `2m-2J` labelled corners have `(2m-2J-1)!!` matchings. Alternating sum over `(j_1,...,j_r)` gives the formula. The exponential generating function follows because an admissible matching is an unordered set of cross-colour pairs. Verified against brute-force matching on ten small vectors (`checks.py`, PASS 1).

**Corollary (degree 3).** For `r=3`, `a,b,c` with even sum, every admissible matching uses `x=(a+b-c)/2` AB pairs, `y=(a+c-b)/2` AC pairs, `z=(b+c-a)/2` BC pairs. If `x,y,z` are nonnegative integers,

\[
\mathrm{nadm}(a,b,c)=\frac{a!\,b!\,c!}{x!\,y!\,z!},\qquad
L(a,b,c)=\frac{2^{(a+b+c)/2}}{((a+b+c)/2+1)!}\frac{a!\,b!\,c!}{x!\,y!\,z!};
\]

otherwise both are zero. Verified for all `1<=a,b,c<=8` (512 cases, PASS 2). Exact values (PASS 3):

| link vector | `nadm` | `L` |
|---|---:|---:|
| `(1,1)` | 1 | `1` |
| `(2,2)` | 2 | `4/3` |
| `(1,1,2)` | 2 | `4/3` |
| `(1,1,1,1)` | 3 | `2` |
| `(1,1,1,1,1,1)` | 15 | `5` |
| `(1,1,1,1,2)` | 12 | `4` |
| `(2,2,2)` | 8 | `8/3` |
| `(2,2,2,2)` | 60 | `8` |
| `(2,2,2,2,2,2)` | 6040 | `4832/63` |

## 2. Sharp obstruction to degree-2-normalized factorization

For a degree-2 link, `L(k,k)=2^k/(k+1)`. The degree-2 embedded sector is controlled by the per-plaquette factor `h_k=rho(k)(2^k/(k+1))^2`. A natural attempt to extend that proof to degree-3/4/6 seams is to bound each seam link by the geometric mean of its incident degree-2 links, `L(k_1,...,k_r) <= C_r prod_i sqrt(L(k_i,k_i))`, with constants `C_r` depending only on the link degree. The next theorem rules this out sharply.

**Theorem 2 (normalized factorization fails unboundedly at degree 3).** For every `t>=1` define

\[
R(t)=\frac{L(2t,2t,2t)}{L(2t,2t)^{3/2}}.
\]

Then `R(1)=sqrt(3)`, `R(t+1)/R(t)>2` for every `t>=1`, and consequently `R(t)>=sqrt(3)\,2^{t-1} -> infinity`. Moreover `R(t+1)/R(t) -> 64/27`. Hence no finite constant `C_3` satisfies `L(a,b,c) <= C_3 sqrt(L(a,a)L(b,b)L(c,c))` for all `a,b,c`.

*Proof.* Put `a=b=c=2t`, so `x=y=z=t`, `m=3t`. By the degree-3 formula,

\[
R(t)^2=\frac{(2t)!^6(2t+1)^3}{t!^6(3t+1)!^2},\qquad R(1)^2=3.
\]

Direct cancellation gives

\[
\left(\frac{R(t+1)}{R(t)}\right)^2
=\left(\frac{8(2t+1)^3}{(3t+2)(3t+3)(3t+4)}\right)^2\left(\frac{2t+3}{2t+1}\right)^3.
\]

Thus `R(t+1)/R(t)>2` is equivalent to

\[
P(t)=16[(2t+1)(2t+3)]^3-[(3t+2)(3t+3)(3t+4)]^2>0.
\]

Expanding at `t=1+u` gives
`P(1+u)=9900+37980u+56439u^2+42352u^3+17094u^4+3540u^5+295u^6`,
all coefficients positive, so `P(t)>0` for all `t>=1`. Therefore `R(t)>sqrt(3) 2^{t-1}`. The ratio limit follows because both factors converge to `64/27` and `1`. `checks.py` verifies `P(1+u)` coefficients and `R(t+1)^2>4R(t)^2` with exact `Fraction` arithmetic for `t=1..7` (PASS 4). Numeric values:

| `t` | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `R(t)` | 1.732051 | 3.833259 | 8.819171 | 20.559441 | 48.218622 | 113.457657 | 267.487655 | 631.429567 |

Exact degree-4 and degree-6 normalized ratios at equal `k=2,4,6,8` also rise sharply (PASS 5; no asymptotic claim for these degrees):

| `r` | `k=2` | `k=4` | `k=6` | `k=8` |
|---|---:|---:|---:|---:|
| 4 | 4.500000 | 25.357143 | 143.463287 | 798.841259 |
| 6 | 32.357143 | 1238.948551 | 40897.678962 | 1229129.854449 |

**Consequence for C09-L1.** Any all-order weighted seam tail must retain degree- and colour-aware matching data (or a `k`-dependent correction that grows at least like the ratios above); a state-independent rescaling of the degree-2 per-plaquette factor cannot bound degree-3, degree-4, or degree-6 seam links. This is an obstruction to that proof architecture, not a no-go for weighted tails or positivity.

## 3. Single-doubled-plaquette caps: local factor theorem and profile-only counterexample

Consider a cap component: one plaquette `q` has `k_q=2`, and every plaquette of the mod-2 closed base support `S_0` has `k_p=1`. At a link of `q` let `b` be the number of incident base plaquettes. Since `S_0` is mod-2 closed and `k=1` there, `b` is even, and `b<=4` because a link of `Z^4` lies in six plaquettes, one of them `q`.

**Theorem 3 (exact local cap multiplier).** Relative to the same-base single-sheet link factor `L(1^b)`, each q-link contributes the following exact factor in the upper bound `4 prod_p rho(k_p) prod_l L(kvec_l)`:

| base incidence `b` at q-link | link vector | `L` | base `L(1^b)` | relative local factor |
|---:|---|---:|---:|---:|
| 0 | `(2)` | 0 | 1 | 0 |
| 2 | `(1,1,2)` | `4/3` | 1 | `4/3` |
| 4 | `(1,1,1,1,2)` | `4` | `2` | `2` |

Including the doubled plaquette weight `rho(2)=3(I_3/I_1)3/(2!2^2)` and `rho(1)=u=I_2/I_1`, the full relative multiplier of a cap over its base bound is

\[
\frac{\rho(2)}{u}\prod_{l\ni q}\frac{L(1^{b_l},2)}{L(1^{b_l})}.
\]

For q-link profile `(3,3,3,3)` the local link-factor product is `(4/3)^4=256/81` for every such cap, independent of the base topology.

**Certified profile-only counterexample.** In the complete `n=16` boundary-class cache (all-degree-2 base supports, 16 plaquettes, 32 links), exact evaluation of 109 admissible caps found a pair with the same cap at `q=((0,0,1,0),(0,3))` and identical combinatorial invariants:

| invariant | anomalous cap | normal cap |
|---|---|---|
| plaquettes `n` / total sheets `F` | 17 / 18 | 17 / 18 |
| base link profile | `{2:32}` | `{2:32}` |
| full link-degree profile | `{2:28,3:4}` | `{2:28,3:4}` |
| q-link degree profile | `(3,3,3,3)` | `(3,3,3,3)` |
| state count | 32 | 32 |
| `chi`/ncomp statistics | `{(1,0):20,(1,-2):10,(1,2):2}` | `{(1,2):20,(2,4):2,(1,0):10}` |
| connected weight | `3` | `260/27` |
| total weight | `3` | `12` |

The local link product is `256/81` in both cases, but the global surface traversal gives different `chi`/component statistics and hence different weights: the connected-weight gap is `260/81 = 3.209877...`, the total-weight gap is `4`. Thus no function of `(n, F, link-degree multiset, q-link profile, state count)` can equal the cap weight; a profile-only majorant must take the maximum over same-profile supports and loses at least this factor. The weights are in the same normalized cap units as the prior `F=18` cap census, which this check independently reproduces for this profile (`260/27` normal, `3` anomalous; 32 states each). The two explicit supports are recorded in `checks.json`; both are 17 plaquettes including `q`, listed as `[[x0,x1,x2,x3],[u,v]]`.

## 4. Checks, reproducibility, and scope

`python3 checks.py` (pure Python 3 stdlib; no network; no third-party imports) writes `checks.log` and `checks.json`. Result: `SUMMARY: ALL ASSERTIONS PASS`, covering:
1. IE matching formula versus brute-force matching (10 vectors);
2. degree-3 closed form versus IE for `1<=a,b,c<=8` (512 cases);
3. exact seam-link identities;
4. `P(1+u)` positive coefficients, `R(1)^2=3`, exact `R(t+1)^2>4R(t)^2` for `t=1..7`;
5. exact degree-4/6 ratio table at `k=2,4,6,8`;
6. targeted cap scan (109 evaluations) finding and verifying the profile-degenerate anomalous/normal pair and its invariants.

**Consumer bridge and explicit non-claims.**
- C09-L1: a positive all-order weighted seam/mixed-`k` tail majorant remains `OPEN`; Theorem 2 closes only the degree-2-normalized factorization route, and Theorem 3 gives the exact seam-link multipliers (degree-3 and degree-5 links) needed for cap sectors.
- C09-L7: profile-only weight formulas are now refuted by an explicit pair; global support topology/monodromy statistics are load-bearing. This extends the prior `F=18` anomaly to an explicit reproducible witness.
- C09-L3: exact `r=3,4,6` link weights are available for shell enumeration; the `F=18` one-doubled-plaquette cap anomaly is independently replayed.
- No actual 4D SU(2) Wilson `E`, mass gap, crossover, or Clay claim is made; no fixed-coupling certificate is promoted to a weak-coupling theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
