# Exact seam link-matching table (degree 3/4/6) and the new F=16/18 double-doubled seam shells

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (finite exact arithmetic):** general link-matching weight `L(k_1,...,k_r)=2^m/(m+1)! · nadm(kvec)` with inclusion-exclusion formula for `nadm` and a closed degree-3 form; certified exact table for **101** degree-2/3/4/6 profiles through total sheets `2m<=12`, with independent DP and explicit-pairing cross-checks (`PROVED`).
  2. **`PROVED` finite enumeration:** the complete two-doubled (`k_p=2` on two plaquettes, `k=1` elsewhere) seam-shell census through `F<=18`: **96** configurations at `F=16` (all nonzero, 512 states each) and **540** configurations at `F=18` (444 cap-pair + 96 half-pair; all nonzero; states 512×96, 1024×108, 2560×336). These are outside the one-doubled cap census of earlier report and carry degree-3/4 links with exact link-sheet profiles tabulated below.
  3. **`COUNTEREXAMPLE` / erratum (certified bound):** the quoted heuristic `n=11,F=12 seam family <= 3.1e-8` (earlier report attack 1) is false: with exact rational Bessel enclosures, the aggregate coefficient `(5200/3) a1 u^10` alone is `>= 3.6089922e-8` at `beta=0.539` even at `q_eff=Psi=1`; including `q_eff^11 Psi^20 > 1` it is larger. Correct certified upper bound at `beta=0.539`: `>=3.6090e-8` (factor `>=1.164` over the quoted value).
  4. **`OPEN`:** exact rational weights of the 636 new configurations, the single-tripled (`k_q=3`) excess-2 sector at `F=18`, the all-order weighted seam/mixed-k tail majorant, and all actual 4D SU(2) Wilson / crossover / Clay claims.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics and exact finite arithmetic only. No actual-Wilson mass-gap, continuum, or crossover theorem is claimed.
- **Constants:** link table maxima (exact Fractions):
  - degree 3: `(1,1,2)->4/3`, `(2,2,2)->8/3`, `(2,3,3)->24/5`, `(3,3,4)->48/5`, `(4,4,4)->768/35`;
  - degree 4: `(1,1,1,1)->2`, `(1,1,2,2)->10/3`, `(2,2,2,2)->8`, `(2,2,3,3)->248/15`, `(3,3,3,3)->1488/35`;
  - degree 6: `(1^6)->5`, `(1^4,2^2)->52/5`, `(1^2,2^4)->1208/45`, `(2^6)->4832/63`.
  - double-doubled census: 96 configs / `F=16` / supports `n=14` / links `25` (`(2:19),(3:6)`) / link-sheet profile `(2:18),(4:7)` / 512 states; 540 configs / `F=18` / `n=16` / 444 cap-pair + 96 half-pair / link profiles `(2:20,3:8)`, `(2:23,3:6)`, `(2:21,3:6,4:1)` / sheet profiles `(2:20,4:8)`, `(2:22,4:7)`, `(2:21,4:6,6:1)`.
  - Bessel bound at `beta=539/1000`: `u_hi=0.13314790084876435`, `a1_hi=0.011889418562045541`, `(5200/3)a1_hi u_hi^10 = 3.60899221074563e-8 > 3.1e-8`.
- **Files:** `src/exact_lib.py` (exact link matching, surface traversal, Bessel enclosures), `final_checks.py` -> `final_checks.log`, `tables/final_checks.json`, `count_states.py`, `check_k3.py`. Pure Python 3 stdlib; no third-party packages, network, or shared-file writes.
- **One-line public summary:** Certified exact degree-3/4/6 seam link-matching weights and a complete double-doubled seam-shell census at F=16/18 that exposes 636 missing positive configurations and refutes a quoted seam-family bound.
- **Opening exploited:** earlier report Theorem 2 exact degree-2 link matching and its explicitly open seam/degree-3/4/6 blocker; earlier report one-doubled cap census; earlier report attack-1 weighted seam estimate.
- **Ledger item moved:** C09-L1 - supplies the certified degree-3/4/6 link-weight table and a new exact finite seam/multi-sheet shell census (`F=16,18`), shifts the missing tail obligation to include 636 new positive two-doubled seam configurations, and records a certified erratum to the quoted seam-family bound. C09-L1 all-order tail remains `OPEN`.

## 1. Exact link-matching theorem and certified table (`PROVED`)

At a link incident to plaquettes with sheet numbers `k_1,...,k_r` (total `2m=sum k_i`), `nadm(kvec)` counts perfect matchings of the `2m` coloured corners with no same-colour pair, and `L(kvec)=2^m/(m+1)! nadm(kvec)` (earlier report convention). `nadm` is computed exactly by inclusion-exclusion over monochromatic pairs:
`nadm(kvec)=sum_{j_i=0..floor(k_i/2)} (-1)^J prod_i [k_i!/( (k_i-2j_i)! 2^{j_i} j_i!)] (2m-2J-1)!!`.
For degree 3, `nadm(a,b,c)=a!b!c!/(x!y!z!)` with `x=(a+b-c)/2`, `y=(a+c-b)/2`, `z=(b+c-a)/2` when these are nonnegative integers, else `0` (pair counts: `a=x+y`, `b=x+z`, `c=y+z`).

Independent checks in `final_checks.py`: inclusion-exclusion equals a memoised colour-pairing DP on all 101 sorted profiles of degrees 2,3,4,6 with even total `<=12`; explicit corner-pairing enumeration equals both on all profiles with total `<=8`. Exact maxima per degree/total sheet count are listed in the integrator card and `tables/final_checks.json`. In particular `L(2,2,2)=8/3 > (L(2,2))^{3/2}=1.5396`, showing linking-degree normalization is not a product of degree-2 factors.

## 2. Complete double-doubled seam-shell census (`PROVED` finite enumeration)

For multiplicities `k_p in {1,2}` let `D={p:k_p=2}`, `|D|=2`, and `S0=S\\D`. At every link, `sum_p k_p = deg_{S0}(l)+2 deg_D(l)` must be even, so `S0` is mod-2 closed and is one of the complete boundary support classes in the earlier report census (`by_n`, `n0=12:160` classes, `n0=14:468` classes). Since no admissible matching exists at a link of `S` incident to a single plaquette, every link of `q1,q2` must lie in `S0` or be shared by `q1,q2`; two distinct plaquettes in `Z^4` share at most one link. Hence every configuration is exactly one of:
- **cap-pair:** both `q1,q2` have all four links in `L(S0)`;
- **half-pair:** `q1,q2` share one link outside `L(S0)` and each has its other three links in `L(S0)`.

Enumerating all such plaquettes and pairs over all base classes gives the exact census (all candidates have nonzero admissible matchings; no configuration is discarded):
- `n0=12` (`S` size 14, `F=sum k=12+2·2=16`): **96** configurations, all half-pair; 12 hyperoctahedral symmetry orbits; 512 states each; link degree profile `(2:19,3:6)`; link sheet-sum profile `(2:18,4:7)`.
- `n0=14` (`S` size 16, `F=18`): **540** configurations = 444 cap-pair + 96 half-pair; 75 symmetry orbits; link profiles `(2:20,3:8)` (108), `(2:23,3:6)` (96), `(2:21,3:6,4:1)` (336); sheet-sum profiles `(2:20,4:8)` (108), `(2:22,4:7)` (96), `(2:21,4:6,6:1)` (336); state distribution 1024×108, 512×96, 2560×336.

`n0=10` and `n0=6` bases carry no two-doubled configurations, so this is the complete two-doubled sector for `F<=18` given the earlier report support census. The single-tripled (`k_q=3`) excess-2 configurations require a plaquette whose four links all have degree `>=4` in a mod-2 closed `n=16` support; that check is not certified here and remains `OPEN` (no such plaquette exists in `n<=14`, where link degrees are 2 or at most one 4).

**Why this moves C09-L1.** earlier report enumerated exactly the one-doubled cap sectors (`F=12,16,18` with `n=11,15,17`). The 636 configurations above are two-doubled multi-sheet configurations with `F=16` (`n=14`) and `F=18` (`n=16`) and genuine degree-3/4 seam links; they are disjoint from the cap sectors and all have positive rational total weight at every `beta>0` (positive link matchings and monodromy weights). Any all-order weighted seam/multi-sheet majorant, and any `F<=18` shell table, must include them; a cap-sector-only bound does not cover them.

## 3. Erratum to the quoted `n=11,F=12` seam-family bound (`COUNTEREXAMPLE`/certified arithmetic)

earlier report attack 1 quoted the `n=11,F=12` seam family as `<=3.1e-8`. Exact `Fraction` Bessel enclosures (`bessel_enclosure`, 28-term positive series with geometric tail) give at `beta=539/1000`: `u_hi=0.13314790084876435`, `a1_hi=0.011889418562045541`, and `(5200/3) a1_hi u_hi^10 = 3.60899221074563e-8`. Since `q_eff=q_s(1-F_s)^{-2}>1` and `Psi=(1-2F_s/3)^{-1}>1`, the profile term `(5200/3)a1 u^10 q_eff^11 Psi^20` is strictly larger than `3.6089922e-8`; the quoted `3.1e-8` is therefore false by a factor at least `1.164`. Certified values at other couplings: `3.6883e-8` (0.54), `4.5734e-8` (0.55), `4.9786e-8` (0.554), `5.1932e-8` (0.556), all at `q_eff=Psi=1`.

## 4. Reproduction and files

All files are under this slot directory; run from there:
```
python3 final_checks.py   # link table + double-doubled census + Bessel bounds; writes tables/final_checks.json
python3 count_states.py   # independent state-count/state-distribution check of the double-doubled census
```
`final_checks.log`: `link profiles checked: 101`; `SUMMARY: ALL ASSERTIONS PASS`; output values as tabulated above. `src/exact_lib.py` contains exact IE/DP/brute-force matching routines, reduced sheet-component surface traversal summed over matchings and monodromies, and outward Bessel enclosures. No inherited constant required correction beyond the quoted `3.1e-8` erratum; seed constants `L(k,k)=2^k/(k+1)`, cap weight `260/27` and cap aggregate `5200/3` reproduce exactly (`test_eval.py` / `final_checks.py`).

**Final labels:** degree-3/4/6 link-matching formula/table and double-doubled `F=16,18` census `PROVED` finite exact arithmetic/enumeration; `3.1e-8` seam quote `COUNTEREXAMPLE` (certified arithmetic); exact weights of the 636 configurations, single-tripled `F=18` sector, full weighted seam/mixed-k all-order tail, crossover and actual 4D SU(2) Wilson mass gap/Clay `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
