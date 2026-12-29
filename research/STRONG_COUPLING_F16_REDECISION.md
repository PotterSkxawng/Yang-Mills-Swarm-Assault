# Exact F=16 Five-Doubled-Plaquette Shell and Certified Re-Decision of the Strong-Coupling Certificate

## Integrator card

- **Exact claims / labels:**
  1. **New exact finite enumeration - `PROVED` (exact finite combinatorics + exact `Fraction` weights).** The `F<=16` multi-sheet census in the `k_p in {1,2}` sector was incomplete: the `n0=6` unit-cube base supports admit **72 new five-doubled-plaquette configurations** (`n0=6`, `|D|=5`, support size 11, `F=sum k_p=6+5*2=16`). They split into **2 lattice-isometry orbits** (sizes 24 and 48, `k0`-sums 120 and 240). Both orbits have the identical exact weight `conn_w=26180/2187`, `tot_w=12`, `states=131072` (131,040 connected states), and link-degree profile `((2,16),(3,4))`. Their through-link aggregate connected coefficient is **`1047200/243`**, giving the new low-weight shell term
     `R_caps16^(5) = (1047200/243) a1^5 u^6 q_eff^11 Psi^20`.
     Consequently the `F=16` total in the `k_p in {1,2}` sector increases from `984` to **`1056` configurations** and its aggregate connected coefficient from `5406080/81` to **`17265440/243`**. The `F=12` (`36`) and `F=14` (`0`) counts are unchanged.
  2. **`F<=16` completeness for `k_p in {1,2}` including the `n0=6` cube base - `PROVED` (exact enumeration + local deficit bound).** Exhaustive enumeration over the boundary-deduplicated base-support cache `n0 in {6,10,12,14}` gives: `n0=6`: 0 configs for `|D|=1..4`, 72 for `|D|=5`; `n0=10`: 36 for `|D|=1`, 0 for `|D|=2,3`; `n0=12`: 0 for `|D|=1`, 96 for `|D|=2`; `n0=14`: 888 for `|D|=1`. No `k_p>=4` cap can occur at `F<=16` by the gap/deficit inequality (every admissible even-k exterior cap has at least three zero-degree base links and would require `>=3k>=12` additional sheet budget, exceeding the total available budget `16-n0<=10`). Hence all `F<=16` `k_p in {1,2}` multi-sheet sectors are enumerated. Labels: exact finite result conditional on the inherited deduplicated base-support cache; **not** an actual 4D SU(2) Wilson theorem.
  3. **Exact certified re-decision of the corrected fixed-coupling certificate - `PROVED-CONDITIONAL` (exact rational Bessel enclosures).** At `beta_W=55615/100000=11123/20000`, `F_s=3/200`, `q_s=1001/1000`, with corrected `N_p(12,16)=(80,2728)`, the omitted `R_n11`, all three one-doubled cap shells (`R_caps12,R_caps16,R_caps18`), all new two-/three-doubled shells (`R_caps16^(2),R_caps18^(2a,2b),R_caps18^(3a,3b)`), and the new five-cap shell `R_caps16^(5)`, outward rational Bessel enclosures give `total=0.014998992387788` (precisely computed in `certify_w51.json`), exact rational margin **`1.0076122123e-6 > 0`** (`margin > 0` decided exactly in `Fraction`, not floating point). Regression reproduces the prior corrected row `total=0.014991710658`, `margin=8.289342e-6`. The witness survives every known `F<=18` shell; the sharp kill threshold is any omitted shell above `~1.0076e-6`. Conditional on the named tree/finite-support/tail hypotheses; `T_0=11608` and lattice gap `>=5.8356204651e-5` are unchanged from the wrapping calculation.
  4. **Audit of the closed all-degree-2 support-bound repair - `PROVED` finite combinatorics; `PROVED` arithmetic.** The canonical boundary-link completion argument is valid for connected closed all-degree-2 supports and yields `N_n <= 6*5^(n-1)` (stronger than the separately claimed ternary-tree `6*(27/4)^(n-1)` bound); exact enumeration gives counts `{n=1..6: 0,0,0,0,0,12}` and `n=7` also satisfies the bound (extended exact check). The `B_deg2` upper bound `<=1.538812106141575e-5` at `beta=539/1000` is restored in the embedded all-degree-2 sector. The literal unrestricted-support bound `6*5^(n-1)` remains refuted (`n=2: 105>30`). The source claim's ternary-tree formula was not used by the delivered checker; the canonical `5`-choice argument is the stronger valid proof.
- **Scope:** Fixed-coupling finite-support 4D SU(2) strong-coupling polymer/sheet combinatorics at `beta_W<=0.55615`. No actual 4D SU(2) Wilson weak-coupling/existence/mass-gap/crossover/Clay theorem is claimed. `F=18 k_p>=3`/mixed sectors, `k_p>=3` odd sectors, `(FC<=16)` completeness beyond the cached cube-fillings, and the weighted multi-sheet tail majorant remain open; the certificate is conditional on the inherited hypotheses `(H_tree)`, `(H_fin)`, `(H_tail)`.
- **Constants:** new shell count `72 = 24+48`; orbits `conn_w=26180/2187`, `tot_w=12`, `states=131072`; aggregate through-link `1047200/243`; `F=16` count `1056`, aggregate `17265440/243`; new term `(1047200/243) a1^5 u^6 q_eff^11 Psi^20` (`<=1.6065e-11` at the witness); full-certificate `total=0.014998992387788`, margin `1.0076122123e-6`; `R_n11=7.2815835843e-6`; `R_caps16=1.3524158037e-9`; `R_caps18=1.9897984264e-10`; `R_caps16^(2)=9.8135754894e-11`; `R_caps18^(2d)=2.9165795164e-11`; `R_caps18^(3a)=1.1001129474e-12`; `R_caps18^(3b)=1.9383937597e-12`; `B_deg2<=1.538812106141575e-5` at `0.539`; closed all-degree-2 counts `N_6=12`, `N_7` bound certified.
- **Files:** `REPORT.md`, `CLAIM.md`, `certify_w51.py`, `certify_w51.log`, `certify_w51.json`, `enum_k2_caps.py`, `k2_caps_n6.json`, `k2_caps_n10.json`, `k2_caps_n12.json`, `orbits_new_f16.py`, `new_f16_orbits.json`, `inspect_new_f16.py`, `eval_new_f16.py`, `eval_new_f16_reps.py`, `new_f16_reps.json`, `audit_w40_163.py`, `audit_w40_163.json`, `probe_f16.py`. Pure Python 3 standard library, exact `int`/`Fraction`; logs reproducible.
- **One-line public summary:** Exact enumeration finds a previously missed 72-configuration `F=16` five-doubled-plaquette shell (two isometry orbits, exact weights) and certifies that the corrected strong-coupling certificate at `beta_W=0.55615` survives every known `F<=18` shell with exact margin `1.0076e-6>0`.
- **Opening exploited:** corrected fixed-coupling row near the `~1e-6` tight margin, the explicit open `F<=16` multi-cap / `k>=3` completeness question, the new `F=16/18` shells lacking certified Bessel bounds, and the independent audit of the closed degree-2 support-bound repair.
- **Ledger item(s) moved:** **C09-L6** (certified tail majorant / exact rational re-decision with all known shells and sharpened margin/headroom), **C09-L3** (exact multi-sheet enumeration: new `F=16` five-cap shell, revised `1056` count/aggregate, `F<=16` completeness), low-weight input to **C09-L1**.

---

## 1. Opening and exact problem

The corrected strong-coupling conditional certificate at `beta_W=55615/100000` has a tight margin `~1.00931e-6` once the non-mod-2 `n=11` term `R_n11` is included, and prior work explicitly flagged that any omitted `F=18` multi-sheet shell above `~1.0e-6` would kill the witness. Two precise computational gaps remained:

1. The `k_p in {1,2}` doubled-plaquette census over base supports of size `n0` covered `n0=10,12,14,16` but omitted the `n0=6` cube-base classes; and the new terms produced by the `F=16/18` two-/three-doubled sectors (`R_caps16^(2)`, `R_caps18^(2a,2b)`, `R_caps18^(3a,3b)`) had never received certified Bessel bounds or been inserted into the corrected certificate.
2. The claimed closed all-degree-2 support-growth repair lacked an independent report and its claim text (a ternary-tree `27/4` bound) differed from its delivered checker (`5`-choice canonical boundary completion).

This note closes the first gap by exact enumeration and exact rational certification, and audits the second.

## 2. Exact `F<=16` multi-sheet cap completeness and the new `n0=6` shell

### 2.1 Structural reduction

Let `S0` be a base closed support with all `k_p=1` (a mod-2 cycle through the fixed link) and let `D` be the set of additional plaquettes with even `k_p>=2` (odd extra `k_p` cannot attach to an even base cycle while keeping every link degree even). At a link `l` of `S0` with incident base count `d0(l)` and caps of sheet weights `k_q`, link matching exists iff the multiset of corners admits a perfect matching with no equal-plaquette pair, equivalently `max k <= (d0(l)+sum_{q at l} k_q)/2`.

For `F<=16` the sheet budget is `sum_{q in D} k_q <= 16-n0`. Near-plaquette profiles over the base cache show:
- `n0=6`: every admissible exterior plaquette has base-degree profile `(0,0,0,2)` or `(0,0,0,0)` (at least three zero links).
- `n0=10`: profiles are `(0,0,0,0)`, `(0,0,0,2)`, `(0,0,2,2)`, `(2,2,2,2)`.
- `n0=12`: profiles include `(0,0,0,0)`, `(0,0,0,2)`, `(0,0,2,2)`, `(0,2,2,2)`, `(0,0,0,4)`; none has all four entries `>=4`.

If a cap had `k_q>=4`, each zero-link of `q` requires other caps of total sheet weight `>=k_q` on that link; distinct links of `q` are covered by disjoint sets of other plaquettes (two plaquettes share at most one edge), so the remaining budget must be at least `(#zero links)*k_q >= 3k_q`. For `n0=6`, `16-6-k_q <= 10-4=6 < 12`; for `n0=10`, even the all-`2` profile `(2,2,2,2)` requires `>=2` extra on each of four links (`>=8>6-4=2`), and smaller profiles require more; for `n0=12` the budget after `k_q>=4` is `0`, impossible. Hence **no cap with `k_q>=4` occurs at `F<=16`**; only `k_p=2` caps (`|D|` caps, `F=n0+2|D|`) need enumeration.

### 2.2 Exact enumeration algorithm and results

The enumerator (`enum_k2_caps.py`) works on each base support `S0` in the boundary-deduplicated cache `by_n` (`n0 in {6,10,12}`) with depth limit `maxD=(16-n0)//2`. It grows a connected cap set `D` either (i) through the lexicographically first deficit link `l*` (a zero-base link covered by exactly one cap), branching over all plaquettes through `l*`, or (ii) from a currently valid `D`, by adding any cap adjacent to `S0 union D`. States are memoized by `frozenset(D)`, and every final `D` is checked link-by-link.

Results (reproducing previously known `n0=10,12` counts exactly and finding the new `n0=6` shell):

| base `n0` | `|D|=1` | `|D|=2` | `|D|=3` | `|D|=4` | `|D|=5` | `F` of found shells |
|---:|---:|---:|---:|---:|---:|---:|
| 6 | 0 | 0 | 0 | 0 | **72** | `F=16` |
| 10 | 36 | 0 | 0 | - | - | `F=12` (36) |
| 12 | 0 | 96 | - | - | - | `F=16` (96) |
| 14 | 888 | - | - | - | - | `F=16` (888) |

The 72 new configurations all have support size 11, `F=16`, link-degree profile `((2,16),(3,4))`, and link sheet-type counts `(2,2):8`, `(1,1,2):4`, `(1,1):8` (1,048,576 link-pairing combinations × `2^5=32` monodromies = 131,072 states per configuration).

### 2.3 Isometry orbits and exact weight evaluation

Canonicalization under the full 4D hyperoctahedral lattice group (384 signed coordinate permutations plus translation; `orbits_new_f16.py`) collapses the 72 configurations to **2 orbits**:

| orbit | size | `k0`-sum | `k0` distribution | `conn_w` | `tot_w` | states | joint `(ncomp,chi)` counts |
|---:|---:|---:|---|---:|---:|---:|---|
| 0 | 24 | 120 | `{8:6, 6:12, 0:6}` | `26180/2187` | `12` | 131072 | `(1,-2):54912, (1,-4):41184, (1,-6):9152, (1,-8):416, (1,0):22880, (1,2):2496, (2,4):32` |
| 1 | 48 | 240 | `{6:24, 4:24}` | `26180/2187` | `12` | 131072 | same |

Exact evaluation (`eval_new_f16_reps.py`, using the inherited exact sheet-surface evaluator for `k_p in {1,2}`) was run on one representative of each orbit (items 0 and 3; 290 s each, exact `Fraction`). Both orbits agree exactly. Through-link aggregate:
`120*(26180/2187) + 240*(26180/2187) = 360*26180/2187 = 1047200/243`.
With `a1=I3/I1`, `u=I2/I1`, the shell term in the certificate convention is
`R_caps16^(5) = (1047200/243) a1^5 u^6 q_eff^11 Psi^20`.
At the witness this term is `1.6064666887e-11`, about 62,700 times smaller than the final margin.

**Revised exact census:** `F=16 k_p in {1,2}` has `888 + 96 + 72 = 1056` configurations with aggregate connected coefficient `538720/9 + 557600/81 + 1047200/243 = 17265440/243`; `F=12` remains `36`, `F=14` remains `0`.

## 3. Certified re-decision of the corrected certificate

### 3.1 Terms included

Using exact rational Bessel enclosures `I_n(beta) in [S, S + next/(1-r)]` (`M=40`) at `beta=11123/20000`, `F_s=3/200`, `q_s=1001/1000`:
`u_hi=0.137279577500801`, `a1_hi=0.012643513434856`, `q_eff=1.031719446520137`, `Psi=1.010101010101010`, `x_hi=0.144509753818636` (`5x<1`, `mu*x<1`).

The certified upper-bound decomposition (`certify_w51.py`):

| term | exact formula (evaluated at outward `u_hi,a1_hi`) | certified upper float |
|---|---|---:|
| `S_emb` | `12 sum_{n=6,10,12,14,16,18,20,22} N_p(n) x^n + 12 kappa (mu x)^24/(1-(mu x)^2)`, `N_p=(4,60,80,1092,2728,23508,80480,551408)` | `5.215277130235572e-04` |
| `R_base` | `108 a1^6 q^6 Psi^12 + 3680 u^12 q^12 Psi^23 + u^16 q^16(119040 Psi^31+17920 Psi^30+62720/9 Psi^28)` | `3.079087373385732e-07` |
| `R_caps12` | `(5200/3) a1 u^10 q^11 Psi^20` | `8.980139675076345e-08` |
| `R_caps16` | `(538720/9) a1 u^14 q^15 Psi^28` | `1.352415803669934e-09` |
| `R_caps18` | `a1 u^16 q^17[(670784/9)Psi^32+(8467712/27)Psi^31+(1011200/27)Psi^30]` | `1.989798426440463e-10` |
| `R_n11` | `4 x^12*4800 + 4 x^16*39321600` | `7.281583584292996e-06` |
| `R_caps16^(2)` | `(557600/81) a1^2 u^12 q^14 Psi^25` | `9.813575489415552e-11` |
| `R_caps18^(2d)` | `a1^2 u^14 q^16[(7362320/81)Psi^28+(646816/81)Psi^29]` | `2.916579516385903e-11` |
| `R_caps18^(3a)` | `(12938000/2187) a1^3 u^12 q^15 Psi^25` | `1.100112947359194e-12` |
| `R_caps18^(3b)` | `(275840/27) a1^3 u^12 q^15 Psi^27` | `1.938393759682607e-12` |
| `R_caps16^(5)` **(new)** | `(1047200/243) a1^5 u^6 q^11 Psi^20` | `1.606466688683290e-11` |
| `R_tail` | `(12/5)(5x)^18/(1-25x^2)` | `1.446978368324536e-02` |

### 3.2 Exact decision and controls

- Total certified upper bound: `0.014998992387788` (`< 0.015`).
- Exact rational margin: `F_s - total = 1.0076122123e-6 > 0` (`Fraction` sign decided; full exact rational in `certify_w51.json`).
- Regression: omitting `R_n11` and the new multi-doubled shells reproduces the corrected consumer row `total=0.014991710657799`, `margin=8.289342201e-6`.
- Decomposition of margin reduction from the corrected cap-row: `R_n11` costs `7.281583584e-6`; all additional multi-doubled/five-cap shells cost `1.464047237e-10` (of which new `F=16` five-cap is `1.6065e-11`, multi-doubled shells `1.303400568e-10`).
- Corruption controls: adding an artificial `+2e-6` term flips the margin to `-9.92e-7 < 0`; multiplying the new shell coefficient by `10^6` flips the margin to `-1.6e-5 < 0`; removing `R_n11` enlarges the margin to `~8.289e-6` (control).
- Kill threshold: any future omitted positive shell larger than `~1.0076e-6` flips the witness. Known shells are `~10^4-10^5` times below this threshold.

## 4. Audit of the closed all-degree-2 support growth and `B_deg2`

Running the inherited checker read-only (`audit_w40_163.py`):
- Canonical boundary-link completion over the six root plaquettes reproduces exact counts `N_1..N_6 = 0,0,0,0,0,12` (12 unit-cube boundaries, all structurally verified closed all-degree-2). Extending the same exact enumeration to `n=7` gives `N_7=0` (104,258 search states, all structurally verified; also satisfying `<=6*5^6`). The bound `N_n <= 6*5^(n-1)` follows from the canonical boundary-link branching argument: every connected closed all-degree-2 support through the fixed link contains a root plaquette and, at each step, the lexicographically first boundary edge has at most 5 choices for the second incident face.
- `B_deg2` exact Fraction certificate at `beta=539/1000`: upper bound `<=1.538812106141575e-5` (`<1.54e-5`), matching the inherited constant. The `k=2` term accounts for `1.538781190864e-5`; the `k>=3` contributions sum to `3.0915e-10`; the `k>24` Taylor tail is `~1.4e-148`.
- **Claim/code discrepancy noted:** the filed claim described a ternary-tree bound `6*(27/4)^(n-1)`; the delivered checker instead uses the stronger `6*5^(n-1)` canonical-boundary proof and the original `(24/5)sum(5h)^6/(1-5h)` bound. The delivered code is valid and stronger; the claim text is stale. The literal unrestricted-support bound remains false (`n=2: 105>30`); only the closed all-degree-2 embedded sector is restored.

## 5. Reproduction and scope

Pure Python 3 stdlib; run in this directory:
`python3 enum_k2_caps.py 6`, `python3 enum_k2_caps.py 10`, `python3 enum_k2_caps.py 12`; `python3 orbits_new_f16.py`; `python3 eval_new_f16_reps.py`; `python3 certify_w51.py`; `python3 audit_w40_163.py`.
Outputs: `k2_caps_n{6,10,12}.json`, `new_f16_orbits.json`, `new_f16_reps.json`, `certify_w51.{log,json}`, `audit_w40_163.json`.

**Scope wall:** finite-support fixed-coupling strong-coupling polymer/sheet combinatorics and exact rational bounds at `beta_W=0.55615`; the certificate remains conditional on `(H_tree)`, `(H_fin)`, `(H_tail)`. `F=18` sectors with `k_p>=3` or mixed odd/even sheet numbers, `k_p>=3` odd sectors, cube-fillings beyond the cached census, the weighted multi-sheet tail majorant, crossover `2.2`, and any actual 4D SU(2) Wilson weak-coupling/existence/mass-gap/Clay claim remain **open**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
