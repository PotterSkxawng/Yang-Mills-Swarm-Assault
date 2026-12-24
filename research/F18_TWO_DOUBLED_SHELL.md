# Integrator card: exact F=18 two-doubled-plaquette multi-sheet shell

- **Claims and labels:**
  - **PROVED (exact finite enumeration and arithmetic):** Complete F=18 two-doubled-plaquette shell over all 468 size-14 mod-2 closed base translation classes: 540 admissible cap pairs = 444 A-A (two base-admissible caps) + 96 B-B (forced shared zero-base link). Exactly three exact weight classes; through-link aggregate connected coefficient `889904/9 = 98878.222...`, split by support link count as `C28 = 7362320/81`, `C29 = 646816/81`.
  - **PROVED (exact rational arithmetic):** The shell term is `R_caps18_2d = a1^2 u^14 q_eff^16 [(7362320/81) Psi^28 + (646816/81) Psi^29]`. Certified upper bounds: `<= 1.7031e-11` (beta 0.539), `<= 2.9142e-11` (0.55), `<= 2.6815e-11` (0.554), `<= 3.0560e-11` (0.556), and `<= 9.1653e-11` at the endpoint (beta = 600203/1000000, Fs = 1157/100000, qs = 1000001/1000000). Adding this shell and the one-doubled F=18 term to the exact endpoint margin leaves `3.2445979879e-6 > 0`; no profile feasibility or ceiling changes.
  - **PROVED (finite structural classification):** The two-doubled shell is weight-homogeneous on its three (q-link incidence profile, support link-degree profile, shared-link) classes, with no same-profile/different-weight anomaly of the one-doubled F=18 kind. The B-B class exposes a support link of plaquette-incidence degree 2 carrying sheet multiplicity 4, so plaquette-incidence profiles do not determine sheet multiplicity.
- **Scope:** Fixed-coupling strong-coupling polymer/sheet combinatorics only, conditional on the seed size-14 boundary-class census (468 classes). No actual 4D SU(2) Wilson mass-gap, crossover, continuum, or Clay claim. Full F=18 census (k=4 one-plaquette caps, three-or-more caps, other extra-sheet partitions) and the all-order weighted multi-sheet tail remain OPEN.
- **Files:** `eval_shell.py`, `shell.py`, `probe.py`, `certify.py`, `checks.py`, `shell_results.json`, `shell_raw.json`, `certify_results.json`, `cache14.json`, `eval_shell.log`, `certify.log`, `checks.log`.
- **One-line public summary:** Exact census and certified negligible bounds for the complete F=18 two-doubled-plaquette multi-sheet shell, with three exact weight classes, one new sheet-multiplicity profile effect, and no change to strong-coupling profile feasibility margins.
- **Opening exploited:** The open F=18 two-doubled-plaquette sector left explicitly open by the seed one-doubled cap census (4,056 caps; 24 anomalous embedded caps), using the seed boundary-class cache, parity lemma, link-weight convention, and exact Bessel enclosures.
- **Ledger item moved:** C09-L3 (exact multi-sheet entropy/amplitude enumeration and link-matching; F=14/16/18 caps and anomalies), with secondary input to C09-L1 and C09-L7.

## Result -> ledger status change

Opening: the seed F=18 cap census enumerated only one doubled plaquette on size-16 base supports (support size 17). The next F=18 shell, two doubled plaquettes (k=2 on q1 and q2, k=1 elsewhere) on size-14 base supports (support size 16), was unenumerated. Result: it is now completely enumerated over all 468 size-14 mod-2 closed classes and certified exact. Ledger change for C09-L3: the F=18 two-doubled-plaquette shell moves from OPEN to PROVED finite exact enumeration with exact aggregate `889904/9`, exact term `R_caps18_2d`, and certified bounds; all F=18 exact profiles must now include this term. The profile endpoint margin remains positive at `3.2445979879e-6` (ratio one-doubled F=18 bound to two-doubled bound is `6.7147`), so no feasibility verdict changes. The one-doubled anomaly is not repeated here, while the B-B class gives a new profile-vs-sheet-multiplicity counterexample.

## 1. Setting and exact weight convention

A base class `S0` is a size-14 mod-2 closed support (all link incidence degrees even, all degree 2 in the seed cache) with all sheet numbers `k_p = 1`. A cap is a plaquette `q` outside `S0` assigned `k_q = 2`. For two distinct caps `q1, q2`, support `S = S0 union {q1, q2}` has 16 plaquettes and `F = sum_p k_p = 14 + 2 + 2 = 18`.

For each state (two monodromies on each doubled plaquette, so 4 combinations; every admissible link matching with no same-plaquette pair), the exact weight is

`w = prod_p (k_p + 1) / (k_p! 2^{cyc(mu_p)}) * prod_l 2^{m_l} / (m_l + 1)! * 2^{chi}`,

where `m_l = (1/2) sum_{p incident to l} k_p`. `conn_w` keeps only states with one connected sheet component (`ncomp = 1`); `tot_w` sums all states. In activity variables, each `k=2` plaquette contributes `a1`, each `k=1` plaquette contributes `u`, the support contributes `q_eff^16`, and each distinct support link contributes `Psi`, matching the seed cap convention (`R_caps18 = a1 u^16 q_eff^17 sum_L C_L Psi^L`). Through a fixed lattice link the aggregate uses `k0(S)` = number of axis-0 links of `S`, so `C_L = sum_{pairs with |L|=L} k0(S) conn_w(S)`.

## 2. Exhaustion lemma for two k=2 caps

Let `d0(l)` be the base plaquette-incidence degree at link `l`; every `d0(l)` is even. At a link of cap `q`, the total sheet multiplicity must admit a perfect matching with no same-plaquette pair, so no color may exceed half the total. A single cap contributes 2 corners at each of its 4 links. If `l` is not shared by `q1` and `q2`, the total is `d0(l) + 2` and the cap color has count 2, forcing `d0(l) >= 2`. If `l` is shared, the total is `d0(l) + 4`, which is always matchable (and `d0(l) = 0` is allowed).

Two distinct plaquettes share at most one link. Hence a cap with a link of `d0 = 0` must share that link with the other cap, and neither cap can have two zero-base links. Therefore all admissible pairs are exactly one of:

- **A-A:** both caps have `d0 >= 2` at all four links (they may be disjoint or share one link);
- **B-B:** both caps have exactly one `d0 = 0` link, and they share that same link.

Exhaustive counts over the 468 size-14 classes: 888 A caps, 288 B caps, 444 A-A pairs, 96 B-B pairs, total 540 pairs. Independent recomputation in `checks.py` reproduces these counts and confirms every base class has all link degrees even.

## 3. Exact shell census

Each row is one exact subgroup (all 540 pairs fall into exactly three weight classes):

| type | q-link incidence profile | support link-degree profile | shared links | pairs | k0sum | L | conn_w | tot_w | states | k0sum * conn_w |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| A-A disjoint | (3,3,3,3) | (2^20, 3^8) | 0 | 108 | 756 | 28 | 16900/729 | 36 | 1024 | 473200/27 |
| A-A shared | (3,3,3,4) | (2^21, 3^6, 4^1) | 1 | 336 | 2352 | 28 | 7580/243 | 124/3 | 2560 | 5942720/81 |
| B-B shared zero link | (2,3,3,3) | (2^23, 3^6) | 1 | 96 | 696 | 29 | 2788/243 | 12 | 512 | 646816/81 |

Totals: pairs 108 + 336 + 96 = 540; `k0sum` 756 + 2352 + 696 = 3804; aggregate connected coefficient `473200/27 + 5942720/81 + 646816/81 = 889904/9`; by link count `C28 = 7362320/81`, `C29 = 646816/81`.

Connected Euler statistics (`ncomp`, `chi`) counted over all states:
- A-A disjoint (1024 states): `(1,-2):100, (1,0):400, (1,2):400, (2,2):40, (2,4):80, (3,6):4`.
- A-A shared (2560 states): `(1,-1):208, (1,-2):416, (1,-3):56, (1,-4):12, (1,0):1020, (1,1):120, (1,2):596, (2,2):40, (2,4):88, (3,6):4`.
- B-B (512 states): `(1,-2):112, (1,-4):4, (1,0):280, (1,2):112, (2,4):4`.

Exact shell term:

`R_caps18_2d = a1^2 u^14 q_eff^16 [ (7362320/81) Psi^28 + (646816/81) Psi^29 ]`.

## 4. Certified Bessel upper bounds and endpoint margin

Using exact rational Bessel enclosures `I_n(beta)` (partial sum lower bound plus geometric tail, series ratio `< 1/2`), and upper bounds `u <= u_hi`, `a1 <= a1_hi`, with `q_eff = qs/(1-Fs)^2` and `Psi = 1/(1 - 2 Fs/3)`:

| beta | Fs | qs | `R_caps18_2d` upper bound |
|---:|---:|---:|---:|
| 0.539 | 61/4000 | 1001/1000 | 1.7030915363e-11 |
| 0.55 | 2/125 | 101/100 | 2.9141878680e-11 |
| 0.554 | 3/200 | 1000001/1000000 | 2.6814682633e-11 |
| 0.556 | 2/125 | 1001/1000 | 3.0559534734e-11 |
| 0.600203 endpoint | 1157/100000 | 1000001/1000000 | 9.1652713289e-11 |

At the endpoint `beta = 600203/1000000`:
- old exact margin from the seed endpoint certificate: `3.2453050596e-6`;
- one-doubled F=18 upper bound `R_caps18 <= 6.1541898652e-10`;
- two-doubled F=18 upper bound `R_caps18_2d <= 9.1652713289e-11` (`14.89%` of `R_caps18`; ratio `6.7147`);
- margin after both: `3.2445979879e-6 > 0`.

The shell is thus certified negligible (more than 3.5e4 times below the remaining endpoint margin) and changes no feasible certificate or profile ceiling. Corruption control: adding `1e18` to the `L=0` coefficient turns the residual negative.

## 5. Independent checks

`checks.py` (23 PASS, 0 FAIL):
- independent dynamic-programming perfect-matching count on color multisets matches direct admissible-matching enumeration on ten profiles, including `(1,1,2)`, `(2,2,2)`, `(2,2,1,1)`, `(2,2,1,1,1,1)`, `(2,2,2,2)`, `(1,1,2,2)`;
- independent cap classification reproduces 888 A, 288 B, 444 A-A, 96 B-B, 540 total, and all base link degrees even;
- state counts for sampled A-A and B-B pairs equal `4 * prod_l match_count(l)` (1024 and 512), and weights are positive;
- subgroup aggregates sum to `889904/9` and group counts sum to 540.

`certify.py` (9 PASS, 0 FAIL): exact rational arithmetic, endpoint positivity, `R_caps18_2d < R_caps18`, and the corruption control. `eval_shell.py` logs the full 540-pair evaluation; `shell_raw.json` stores all raw pair results.

## 6. What is new and what remains open

New: the complete exact F=18 two-doubled-plaquette shell; three exact weight classes with both cubic-lattice degree-3 seam links and shared-link degree-4 links; exact aggregate `889904/9`; certified `R_caps18_2d` bounds; the observation that the one-doubled anomaly does not recur in this shell, while B-B shows a plaquette-incidence degree-2 link with sheet multiplicity 4. The seed one-doubled F=18 terms, corrected size-14 class count 468, parity lemma, and exact Bessel enclosure engine are used as quoted/read-only inputs.

Open: the rest of F=18 (one k=4 cap on size-14 base, three-or-more k=2 caps on size-12 or smaller base, mixed k=3/k=5 partitions, and arbitrary multi-sheet supports), completeness beyond the seed support census, the all-order weighted seam/mixed-k tail, crossover, and all actual 4D SU(2) Wilson targets. This shell result is fixed-coupling polymer combinatorics only and must not be cited as a Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
