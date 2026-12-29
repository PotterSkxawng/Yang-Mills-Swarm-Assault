# earlier report Cavalry Constructive Chain - closing the F=18 four-doubled polymer shell and the v5 fixed-coupling witness bound

## Integrator card

- **Exact claims / labels.**
  1. **`PROVED` (finite exact combinatorics; independent replay).** The `n=10`, `|D|=4` four-doubled `F=18` sector consists of exactly `96` configurations forming one marked isometry orbit, all with support size `14`, link profile `((2,19),(3,6))`, `L=25`, `k0` distribution `{6:72, 7:24}` (`k0`-sum `600`), exact representative `(conn,tot,states)=(26116/2187, 12, 32768)` with state counts `16,1056,7920,14784,7920,1056,16` and matching counts `[(1,14),(2,11)]`. Through-link aggregate `k0*conn = 600*(26116/2187) = 5223200/729`, `k0*tot = 7200`; it is the exact increment `1197989696/2187 - 1182320096/2187 = 5223200/729` over the earlier report `F=18` `k in {1,2}` total. Replayed independently from the inherited `n=10` closed-support cache: `audit_w51171.log` `PASS=10 FAIL=0`.
  2. **`PROVED` (outward-rational arithmetic).** Under the inherited earlier report/earlier report through-link convention (`|D|` doubled plaquettes, support size `n`, `L` links -> `a1^|D| u^(n-|D|) q_eff^n Psi^L`), the new shell term is
     `R_F18^(4) = (5223200/729) a1^4 u^10 q_eff^14 Psi^25`.
     At `beta=55615/100000`, `F_s=3/200`, `q_s=1001/1000` (exact rational Bessel enclosures `u=I2/I1 <= 0.137279577500801176`, `a1=I3/I1 <= 0.012643513434856229`, `q_eff=40040/38809`, `Psi=100/99`):
     `R_F18^(4) <= 8.66407752361e-13` (all other known terms unchanged).
  3. **`PROVED` / `PROVED-CONDITIONAL` fixed-coupling witness update v4 -> v5.** Reproducing earlier report v3 and earlier report v4 exactly (`v3 total = 0.014998992371723001`, `v3 margin = 1.007628276998e-6`; `R_F18^(3) = 9.974050728e-13`, `v4 margin = 1.007627279593e-6`), the new positive shell gives
     `v5 total = 0.014998992373587 < F_s = 3/200 = 0.015`,
     `v5 margin = 1.007626413185e-6 > 0`.
     The new shell consumes `8.598494e-7` of the v4 margin (`v4 margin / R_F18^(4) = 1,162,994.3`), so the fixed-coupling witness **survives** all known `F<=18` shells including the four-doubled sector; `v5` is the updated conditional constant. Corruption controls: inflating `R_F18^(4)` by `1e6` leaves a positive margin (`1.412195e-7`), by `2e6` kills it (`-7.251882e-7`); dropping the shell recovers v4 exactly.
  4. **`PROVED` secondary-row update.** At `beta=0.556`, `F_s=2/125`: `v5 margin = 4.571291089496268e-5 > 0` (`R_F18^(4)=9.022488e-13`). At `beta=0.539`, `F_s=61/4000`: `v5 margin = 6.865398712101257e-3 > 0` (`R_F18^(4)=5.047686e-13`).
  5. **Audit dispositions (`ERRATUM`/status notes, no claim killed).** (i) earlier report's sole `FAIL` (`k>=5` link-degree check) prints `maxdeg=4`; since a single `k>=5` plaquette would require a base link degree `>=6`, the FAIL is a check-construction artefact and the emptiness conclusion stands. (ii) earlier report's `E8` FAIL is not a witness failure: exact arithmetic gives `v4 margin = 1.007627279593e-6 > 0`, matching the printed `1.007627280e-6` to `4.07e-16 < 1e-15`. (iii) The earlier report four-doubled term was absent from both earlier report `profile()` (no `a1^4` term) and the earlier report one-tripled addendum (adds only `a2 u^15`).
- **Scope:** finite fixed-coupling polymer/sheet combinatorics and exact rational Bessel enclosures at `beta=0.55615`, `0.556`, `0.539` only. No actual 4D SU(2) Wilson theorem, crossover, mass gap, continuum, or Clay claim is made; the witness remains conditional on the inherited shell census/tail caveats and all actual-Wilson targets remain `OPEN`.
- **Constants:** four-doubled aggregate `5223200/729`, `k0=600`, `conn=26116/2187`, `tot=12`, `states=32768`, `L=25`, profile `((2,19),(3,6))`; `u_hi=0.137279577500801176`, `a1_hi=0.012643513434856229`, `a2_hi=0.000875584676675707`, `q_eff=40040/38809`, `Psi=100/99`, `x=0.144509753818635`; `R_F18^(3)=9.974050728e-13`, `R_F18^(4)=8.66407752361e-13`; `v3 total=0.014998992371723001`, `v4 total=0.014998992372720406`, `v5 total=0.014998992373586814`; `v3 margin=1.007628276998e-6`, `v4 margin=1.007627279593e-6`, `v5 margin=1.007626413185e-6`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py` -> `checks.log` (`SUMMARY PASS=38 FAIL=0 TOTAL=38`, pure Python 3 stdlib, deterministic, no network), `audit_w51171.py` -> `audit_w51171.log` (`SUMMARY PASS=10 FAIL=0 TOTAL=10`, read-only replay importing earlier report modules, writes only in this slot).
- **One-line public summary:** The newly identified four-doubled `F=18` polymer shell is replayed exactly (`96` configurations, aggregate `5223200/729`), bounded by `R_F18^(4) <= 8.664077524e-13`, and reduces the fixed-coupling witness margin from v4 `1.0076272796e-6` to v5 `1.0076264132e-6 > 0`, so the conditional witness survives every known `F<=18` shell.
- **Opening exploited:** the unfiled earlier report (C09 E3) discovery of an `n=10`, `|D|=4` four-doubled `F=18` sector that was absent from the accepted earlier report v3 + earlier report v4 witness formulas, combined with the narrow `1.0076e-6` v4 margin; a positive shell of this class had to be bounded before the witness could be called complete through `F<=18`.
- **Ledger item moved:** **C21-L6** (attack constructive RG/O4c/L10/UV-OS/OPE/defect lemmas at every printed gap) -> the C09 fixed-coupling constructive-chain witness is attacked with the newly discovered positive shell and **retained** with certified bound; primary move **C09-L3** (exact four-doubled `F=18` sector closed: `96` configs, one orbit, exact weight and aggregate) and **C09-L5/C09-L6** (conditional witness constant advanced v4 -> v5: `total=0.014998992373587`, `margin=1.007626413185e-6>0`), with direct input to **C09-L1** low-shell census and **C21-L3** constant audit. Actual-Wilson C09/C21 targets remain `OPEN`.

---

## 1. Opening -> result -> ledger change

The accepted C09 strong-coupling witness at `beta_W=55615/100000`, `F_s=3/200`, `q_s=1001/1000` has a very narrow remainder:

| stage | added shell(s) | total | margin `F_s - total` |
|---|---|---|---|
| v3 (earlier report) | `R_n11`, one-/two-/three-doubled `F<=18` | `0.014998992371723001` | `1.007628277e-6` |
| v4 (earlier report addendum) | `R_F18^(3)` one-tripled `a2 u^15 q_eff^16 Psi^28` (`<=9.974050728e-13`) | `0.014998992372720406` | `1.007627280e-6` |
| **v5 (this report)** | **`R_F18^(4)` four-doubled `a1^4 u^10 q_eff^14 Psi^25` (`<=8.664077524e-13`)** | **`0.014998992373586814`** | **`1.007626413e-6`** |

The earlier report E3 enumeration (`the working archive/earlier report/checks.py` §S3, `four_doubled.py`, `checks.log` lines 18-24) found an `n=10`, `|D|=4` four-doubled `F=18` sector missed by both the earlier report `F=18` `k in {1,2}` census and the earlier report one-tripled addendum. Its through-link aggregate connected coefficient is `5223200/729 = (600)(26116/2187)`, adding `5223200/729` to the old `F=18` `k in {1,2}` aggregate `1182320096/2187` to give `1197989696/2187`. Under the inherited shell convention this is a positive term. Because the v4 margin is only `1.0e-6`, a shell of size `~1e-12` is harmless but a shell larger than `~1.0e-6` would kill the witness; the size must be computed, not assumed.

**Decision:** `R_F18^(4) <= 8.66407752361e-13`, i.e. `8.598494e-7` of the v4 margin. The witness survives (`v5 margin = 1.007626413185e-6 > 0`) by a factor `1,162,994` over the new shell. The exact ledger changes are: C09-L3 four-doubled sector is closed (96 configs, one marked orbit, profile `((2,19),(3,6))`, size 14, `L=25`, `k0` sum 600, exact representative weight); C09-L5/C09-L6 witness constant moves from v4 `1.007627280e-6` to v5 `1.007626413185e-6`; C21-L6 attack on the constructive-chain fixed-coupling witness is answered by a retain-with-certified-bound verdict; actual-Wilson conclusions are unchanged (`OPEN`).

## 2. Exact four-doubled sector and convention

A `k_p in {1,2}` configuration has odd support `S0={p:k_p=1}` a mod-2 cycle and doubled set `D={p:k_p=2}` disjoint from `S0`. The `n=10` cache has `36` closed-support classes. Enumerating all admissible four-plaquette caps `D` (`|D|=4`, `enum_caps_collect`) gives exactly `96` configurations, one marked isometry orbit, all with:
```
support size |S0 U D| = 14,  link count L = 25,  profile = ((2,19),(3,6)),
k0 distribution = {6:72, 7:24},  k0 sum = 600,
representative (conn,tot,states) = (26116/2187, 12, 32768),
matching counts [(1,14),(2,11)],
state table ((1,-8):16, (1,-6):1056, (1,-4):7920, (1,-2):14784,
             (1,0):7920, (1,2):1056, (2,4):16).
```
Through-link aggregate connected coefficient `k0*conn = 600*(26116/2187) = 5223200/729`; `k0*tot = 7200`.

**Shell convention (line-locked earlier report §3 and earlier report):** for `|D|` doubled plaquettes, support size `n`, and `L` links, each doubled plaquette contributes `a1=I3/I1`, each single plaquette contributes `u=I2/I1`, each support plaquette contributes `q_eff`, and each link contributes `Psi`. Thus the already accepted `R_caps16^(2)` (`96` pairs, `n=14`, `L=25`) is `(557600/81) a1^2 u^12 q_eff^14 Psi^25`, and the four-doubled sector with `|D|=4`, `n=14`, `L=25` is
```
R_F18^(4) = (5223200/729) a1^4 u^10 q_eff^14 Psi^25 .
```
The earlier report one-tripled sector is different: a single `k=3` plaquette has coefficient `a2=I4/I1`, support size 16, `u^15`, `q_eff^16`, `L=28`, giving `R_F18^(3)=(121520/27) a2 u^15 q_eff^16 Psi^28`. The two shells are independent positive terms, both present in v5.

## 3. Exact Bessel enclosures and v3/v4/v5 arithmetic

All bounds are outward rational `Fraction` enclosures using the positive series `I_n(x)=sum_m (x/2)^(n+2m)/(m!(m+n)!)` with a geometric remainder (60 terms), identical in spirit to the independent earlier report Chief engine and reimplemented here from the definitions:

```
beta = 55615/100000
u = I2/I1 <= 0.137279577500801176
a1 = I3/I1 <= 0.012643513434856229
a2 = I4/I1 <= 0.000875584676675707
q_eff = (1001/1000)/(1-3/200)^2 = 40040/38809
Psi = 1/(1-(2/3)(3/200)) = 100/99
x = u*q_eff*Psi^2 <= 0.144509753818635
```

The script reproduces every earlier report v3 component (`R_n11=7.281583584e-6`, `new_sum=1.303401e-10`, `total=0.014998992371723001`, `margin=1.007628276998e-6`) and the earlier report v4 term (`R_F18^(3)=9.974050728e-13`, `margin=1.007627279593e-6`), then computes:
```
R_F18^(4) = (5223200/729) * a1_hi^4 * u_hi^10 * q_eff^14 * Psi^25
          = 8.66407752361e-13   (outward upper bound)
v5 total  = 0.014998992373586814 < 3/200 = 0.015
v5 margin = 1.007626413185358e-6 > 0
R_F18^(4) / v4 margin = 8.598494e-7 ;  v4 margin / R_F18^(4) = 1,162,994.3
```
Secondary fixed-coupling rows: `beta=0.556`, `F_s=2/125` -> `v5 margin=4.571291089496268e-5` (`R_F18^(4)=9.022488e-13`); `beta=0.539`, `F_s=61/4000` -> `v5 margin=6.865398712101257e-3` (`R_F18^(4)=5.047686e-13`).

Sensitivity and corruption controls (all exact):
- dropping `R_F18^(4)` recovers v4 margin exactly; dropping `R_F18^(3)` recovers v3 exactly;
- multiplying `R_F18^(4)` by `1e6` leaves a positive margin `1.412195e-7`; by `2e6` makes it negative `-7.251882e-7`;
- because the bound exceeds the true-sized term by no assumption other than outward Bessel rounding, any combinatorial convention factor up to `~1.16e6` still cannot flip the v5 sign.

## 4. Replay of the four-doubled enumeration and sibling audit notes

`audit_w51171.py` imports the earlier report read-only modules (`search_caps`, `multisheet.eval_config`, `orbits.canon_marked`, `four_doubled.enum_caps_collect`) and re-enumerates the `n=10` cache (`36` supports), obtaining `96` configurations, profile `((2,19),(3,6))`, one orbit `[96]`, representative `(26116/2187, 12, 32768)`, matching counts `[(1,14),(2,11)]`, exact state table, `k0` sum `600` with distribution `{6:72,7:24}`, aggregate `5223200/729` / `7200`, and `1197989696/2187`; log `PASS=10 FAIL=0`.

**earlier report sole FAIL (audit note, not a defect in the sector).** `the working archive/earlier report/checks.log` line 28 records `FAIL all support link degrees in n<=16 cache+k5 are in {2,4}; none >=6 (hence no single k>=5 or k>=6) | 4`. The printed detail `4` is `maxdeg`; with maximal support link degree `4`, no base link has degree `>=6`, so no single `k>=5` or `k>=6` cap can be hosted (such a cap requires base link degree `>= k+1 >= 6`). The FAIL is a check-condition construction artefact (the auxiliary profile-set test), not a counterexample to emptiness. The S3 four-doubled block is entirely `PASS` (`checks.log` lines 18-24).

**earlier report E8 FAIL (audit note, not a witness failure).** `the working archive/earlier report/redteam.log` line 75 records `FAIL` for E8 while printing `v4margin=1.007627279595e-06`; line 75's displayed value is positive. Exact recomputation gives v4 margin `1.007627279593e-6 > 0`, differing from the printed decimal `1.007627280e-6` by `4.069e-16 < 1.5e-15`; the E8 decimal comparison passes in exact arithmetic. The v4 witness is not killed; the red-team FAIL is a check/rounding artefact. Our v5 result supersedes v4 by the four-doubled shell.

## 5. What changed / what did not

| item | before | after (this report) | label |
|---|---|---|---|
| `F=18` `|D|=4` four-doubled sector | outside accepted witness formulas | exact 96 configs, one orbit, aggregate `5223200/729`, term `R_F18^(4)` | `PROVED` finite exact + replay |
| fixed-coupling witness at `beta=0.55615` | v4 margin `1.007627280e-6` | v5 total `0.014998992373587`, margin `1.007626413185e-6 > 0` | `PROVED` arithmetic / `PROVED-CONDITIONAL` on inherited census+tail |
| secondary rows `beta=0.556`, `0.539` | v4 positive | v5 margins `4.571291089e-5`, `6.865398712e-3` | `PROVED` arithmetic |
| actual 4D SU(2) Wilson, crossover, mass gap, continuum | `OPEN` | unchanged `OPEN` | - |

**Limits.** This is fixed-coupling finite polymer/sheet arithmetic and Bessel enclosure at three named couplings, conditional on the inherited closed-support census/tail caveats. It makes no actual 4D SU(2) Wilson, crossover, mass-gap, continuum, or Clay claim. The residual `k>=3`/mixed multi-sheet sectors beyond the inherited `F<=18` cache, all-order weighted tails, and non-`F<=18` shells remain open as recorded in C09-L1/L3/L6.

**Reproduce.** In `the working archive/earlier report/`: `python3 checks.py` -> `checks.log` (`SUMMARY PASS=38 FAIL=0 TOTAL=38`); `python3 audit_w51171.py` -> `audit_w51171.log` (`SUMMARY PASS=10 FAIL=0 TOTAL=10`). Both read-only outside this slot; no network.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
