# Complete corrected cost ≤ 18 Borel-Stokes jet, sign obstruction, and machine-checkable certificate

## Integrator card

- **Exact claims and labels:**
  1. `PROVED` (exact rational algebra; conditional only on the hash-pinned 23-row seed monomial ledger): the complete corrected connected-odd cost ≤ 18 Borel log jet at `t=2` through `u^18 log u` is the explicit rational vector `Q_0,...,Q_18` in Section 3. The published leading coefficients are `Q_0=-38,000,400`, `Q_1=-1,831,151,992`, `Q_2=-21,234,143,413` (`Q_N = pi A_N`, `B f(t)=sum_N A_N u^N log u + analytic`, `u=1-t/2`), with `G_0=1,124,746`, `G_1=-29,498,956`. All are strictly negative for `N=0,1,2`; in fact `Q_0,...,Q_14<0`.
  2. `COUNTEREXAMPLE` (exact rational, to any blanket claim that all jet coefficients through `N=18` stay negative): the first sign change is `Q_15 = 9,970,039,537,496,693,347,219 / 9,673,340,092,416,000 > 0` (about `+1,030,671.87158`); then `Q_16<0`, `Q_17>0`, `Q_18<0`. No-cancellation by sign is certified through `N=14`, not beyond.
  3. `PROVED-CONDITIONAL` (conditional on the accepted exact monomial enumeration ledger): the full corrected connected-odd `beta^18` coefficient is `-7,963,164,917 / 547,930,452,787,200`, reproducing the accepted completion; the old-support, missing-cost ≤ 16, and new cost-18 shifts are separately reconciled. The exact new cost-18 shift to `(Q_0,Q_1,Q_2)` is `(-3,860,480, -202,691,584, -2,556,370,816)`. The ledger-only `beta^20` coefficient is recorded as `PROVISIONAL` (`259,582,951,951 / 65,751,654,334,464,000`) and is not claimed as the full `beta^20` coefficient.
  4. `PROVED` (exact Stokes lateral jump coefficients and certified truncated dominance): with `s_N=(-1)^N N! Q_N/2^N`, `Delta G(beta)=2i e^{-2 beta} sum_{N=0}^{18} s_N beta^{-N}+O(beta^{-19})`. `s_0=-38,000,400`, `s_1=915,575,996`; `E_u/(2 C_log)=Q_1/(2Q_0)=228,893,999/9,500,100=24.09385153840486...`; leading magnitude `2 pi |C_log|=76,000,800`. The normalized Stokes coefficients alternate in sign through `N=14` and are all negative (resp. positive ratios) at `N=15,...,18`. The exact rational bound `sum_{N=1}^{18}|s_N/s_0|/50^N < 1` is certified (about `0.612100859`), so for `beta>=50` the leading Stokes term dominates all retained corrections within the truncated cost ≤ 18 jet.
  5. `PROVED` (exact descendants): composed coefficients for `log(1+G)`, `G/(1+G)`, and `2G/(1+G)^2` are exact rationals in Section 6; signs are `pi C_Phi <0,<0,>0` and `pi E_Phi >0,>0,<0`, preserving the variance-model sign pattern `pi C>0`, `pi E_u<0`.
  6. `PROVED` (machine-checkable certificate): 50-digit rational interval enclosures for `Q_N`, Stokes ratios, descendants and `beta^18`; certificate build `71 PASS / 0 FAIL`; independent verifier `VERIFY PASS`; corruption suite `29/29` rejected plus positive control.
- **Scope:** exact finite formal-Borel algebra for the connected-odd strong-coupling graph expansion of the one-step `b=2` coarse-plaquette activity `E_c1` on the `8^4` torus. The 23 monomial amplitudes are taken from accepted exact seed tables (hash-pinned in the certificate). This is not an actual 4D SU(2) Wilson theorem; actual-Wilson existence, `H2`, `O4c`, continuum, and mass-gap claims remain `OPEN`, as do all-area/all-spin Borel cancellation and legal-torus membership.
- **Key constants:** `Q_0=-38,000,400`; `Q_1=-1,831,151,992`; `Q_2=-21,234,143,413`; `G_0=1,124,746`; `G_1=-29,498,956`; `beta^18=-7,963,164,917/547,930,452,787,200`; `K=38,000,400`; `E_u/(2 C_log)=228,893,999/9,500,100`; `2 pi |C_log|=76,000,800`; `Q_15=+9,970,039,537,496,693,347,219/9,673,340,092,416,000`. Full `Q_3,...,Q_18` are listed in Section 3.
- **Files:** `CLAIM.md`, `jet_engine.py`, `build_certificate.py`, `certificate.json`, `verify_certificate.py`, `corruption_test.py`, `make_tables.py`, `logs/build_certificate.log`, `logs/verify_certificate.log`, `logs/corruption_test.log`, `logs/jet_table.txt`, `REPORT.md`.
- **One-line public summary:** The full corrected cost ≤ 18 Borel-Stokes jet and its exact Stokes lateral-jump coefficients are certified in exact rational arithmetic, with a machine-checkable certificate, 50-digit rational interval enclosures, and corruption tests; the leading three log coefficients are strictly negative, but the first sign change occurs at `Q_15>0`.
- **Opening exploited:** the previous exact-jet certificate stopped at the corrected-partial jet (old boundary-support plus the nine cost ≤ 16 missing even-spin monomials), leaving the five cost-18 missing-even-spin monomial sums unquantified beyond `Q_0` from the leading-log cumulative `K=38,000,400`; no exact `Q_1,Q_2` for the complete connected-odd cost ≤ 18 ledger, no higher `u^N log u` jet coefficients, no certified interval enclosures, and no machine-checkable certificate with corruption controls existed.
- **Ledger item moved:** `C17-L2` (cost ≤ 18 Borel-Stokes jet/log terms; exact cancellation or Stokes jump) moves from `OPEN` (corrected-partial, blocked on cost-18 missing-even-spin terms) to `PROVED-CONDITIONAL` for the complete exact rational jet `Q_0..Q_18`, the exact Stokes jump coefficients, and the exact no-cancellation/sign-obstruction statement, conditional on the hash-pinned 23-row seed monomial ledger; `C17-L6` certificate substrate advanced. The actual-Wilson consumer remains `OPEN`.

---

## 1. Conventions and exact product rule

Let `z=1/beta`, `u=1-t/2`, and for integer `nu>=1`:

```
S_nu(z) = sum_{k>=0} b_k^(nu) z^k,
b_k^(nu) = (nu+1/2)_k (1/2-nu)_k / (k! 2^k),
rho_{n/2}(z) = (n+1) S_{n+1}(z) / S_1(z).
```

The Borel transform near `t=2` is written

```
B f(t) = sum_{N>=0} A_N u^N log u + analytic,    Q_N := pi A_N in Q.
```

The all-order product rule is

```
Q_N^{fg} = (1/N!) sum_{n+m=N} (-1)^m 2^m n! [ Q_n^f a_m^g + Q_n^g a_m^f ],
a_m^f = [z^m] f.
```

Hypergeometric log coefficients are

```
Q_N(S_nu) = (-1)^(nu+1) (nu+1/2)_N (1/2-nu)_N / (N!)^2.
```

Solving `S_{n+1}=R_{n/2} S_1` recursively from the product rule gives `Q_N(R_{n/2})`, and `Q_N(rho_{n/2})=(n+1)Q_N(R_{n/2})`. Every calculation below is exact `Fraction` arithmetic; no floating-point input is used.

## 2. Complete connected-odd cost ≤ 18 monomial ledger

The complete ledger has 23 monomial classes, hash-pinned to accepted seed tables:

- **Old-support boundary terms (9):** all-half areas 4, 8, 10, 12, 14, 16, 18 with amplitudes `1/8, 1/8, 21/32, 77/512, 89/64, 15007/4096, 41081/16384`; mixed terms `rho_{1/2}^4 rho_1^6` with `10/81` and `rho_{1/2}^13 rho_{3/2}` with `3/256`.
- **Missing even-spin cost ≤ 16 terms (9):** `rho_{1/2}^8 rho_1: 1/8`; `rho_{1/2}^10 rho_1^2: 1/32`; `rho_{1/2}^12 rho_1: 9/32`; `rho_{1/2}^4 rho_1^5: 2/81`; `rho_{1/2}^10 rho_1^3: 1/144`; `rho_{1/2}^12 rho_1^2: 7/48`; `rho_{1/2}^14 rho_1: 349/256`; `rho_{1/2}^8 rho_1^4: 1/108`; `rho_{1/2}^3 rho_1^5 rho_{3/2}: 2/81`.
- **New cost-18 connected-odd terms (5):** `rho_{1/2}^8 rho_1^5: 10/243`; `rho_{1/2}^10 rho_1^4: 29/1296`; `rho_{1/2}^12 rho_1^3: 7/1152`; `rho_{1/2}^14 rho_1^2: 3/32`; `rho_{1/2}^16 rho_1: 275/512`.

Seed cross-checks (all exact): the 397-row cost-18 table aggregates to the five new sums, spans 20,672 supports with support counts `448, 240, 112, 2304, 17568`, and its disconnected cube-bubble sector contributes `1/216` to `(1,10),(2,4)` and `0` to `(1,16),(2,1)` (4 orbits, 144 supports). The area-16 orbit table has 433 rows and per-area all-half sums exactly matching the old-support rows; the area-18 table has 1764 rows with sum `41081/16384` and exactly 4 negative orbits / 128 supports at `-1/262144`.

### 2.1 Group shifts and reconciliation with accepted constants

| group | `Q_0` | `Q_1` | `Q_2` | `G_0` | `G_1` |
|---|---:|---:|---:|---:|---:|
| old-support cost ≤ 18 (9 rows) | -32,035,216 | -1,531,579,704 | -17,612,915,901 | 923,338 | -24,063,276 |
| missing even-spin cost ≤ 16 (9 rows) | -2,104,704 | -96,880,704 | -1,064,856,696 | 76,896 | -1,918,368 |
| corrected partial (old + missing) | -34,139,920 | -1,628,460,408 | -18,677,772,597 | 1,000,234 | -25,981,644 |
| new cost-18 (5 rows) | -3,860,480 | -202,691,584 | -2,556,370,816 | 124,512 | -3,517,312 |
| **full corrected cost ≤ 18** | **-38,000,400** | **-1,831,151,992** | **-21,234,143,413** | **1,124,746** | **-29,498,956** |

Independent leading-log identity: for every monomial, `Q_0 = -2 C prod_{n}(n+1)^{m_n} N_odd`, where `N_odd` is the number of odd-spin factors. This gives old-support `32,035,216`, missing `2,104,704`, new `3,860,480`, and full `38,000,400 = -Q_0`, matching the accepted cumulative leading-log numerator `K=38,000,400`.

Exact Stokes ratios `E_u/(2 C_log)=Q_1/(2 Q_0)`:
- old-support: `191,447,463 / 8,008,804`;
- corrected partial: `203,557,551 / 8,534,980`;
- full corrected: `228,893,999 / 9,500,100 = 24.09385153840486...`.

## 3. Full corrected cost ≤ 18 jet `Q_0..Q_18`

All 19 coefficients are exact rationals from the certificate:

| `N` | `Q_N` | sign |
|---:|---|---:|
| 0 | `-38000400` | - |
| 1 | `-1831151992` | - |
| 2 | `-21234143413` | - |
| 3 | `-629276828575/6` | - |
| 4 | `-53376077905147/192` | - |
| 5 | `-859725939503989/1920` | - |
| 6 | `-7265311502233307/15360` | - |
| 7 | `-74096436515608417/215040` | - |
| 8 | `-4930091147162842817/27525120` | - |
| 9 | `-534616340040364577/7864320` | - |
| 10 | `-42085279688048308001/2202009600` | - |
| 11 | `-64694212006000412193/16148070400` | - |
| 12 | `-138821594245476815977/221459251200` | - |
| 13 | `-8592251040353574946291/120916751155200` | - |
| 14 | `-9728985132483907655311/1354267612938240` | - |
| 15 | `+9970039537496693347219/9673340092416000` | + |
| 16 | `-7630429120673035470261253/4952750127316992000` | - |
| 17 | `+152587042073026033759988111/90673425407803392000` | + |
| 18 | `-3452878396747380191224148003/1886007248482310553600` | - |

Consequences:
1. The published leading jet `(Q_0,Q_1,Q_2)` is strictly negative; there is no finite-order cancellation through `N=2`.
2. Strict negativity extends through `N=14`.
3. The first sign change is exactly at `N=15`; `Q_15` is strictly positive, so any claim that all `Q_N` (`N<=18`) are negative is false. `Q_16,Q_17,Q_18` alternate signs again.
4. `G_0..G_4 = [1124746, -29498956, 373647766, -6073404795/2, 35499447977/2]`; these are the raw `z`-series coefficients from the same 23-row ledger.

## 4. `beta`-series cross-check

The same ledger's exact Bessel-ratio series reproduces all accepted coefficients:

```
beta^4  = 1/128
beta^6  = -1/768
beta^8  = 1/1536
beta^10 = 1153/2211840
beta^12 = -185797/849346560
beta^14 = 1692667/11890851840
beta^16 = 51396613/11415217766400
beta^18 = -7963164917/547930452787200
```

The `beta^18` decomposition is exact: old-support `-5,694,677,477 / 547,930,452,787,200`; missing cost ≤ 16 `-12,025,021 / 2,283,043,553,280`; new cost-18 `36,757 / 32,614,907,904`; sum `-7,963,164,917 / 547,930,452,787,200`. The ledger-only `beta^20` coefficient is `259,582,951,951 / 65,751,654,334,464,000`; it is `PROVISIONAL` because monomials of cost 20 are absent from the cost ≤ 18 ledger.

Stability checks: recomputing the full `Q_0..Q_18` and raw head with `(Nmax,M)=(18,18)`, `(18,30)`, and `(21,24)` gives identical hashes to the main `(18,24)` run.

## 5. Stokes lateral jump and certified truncated dominance

With `Delta G(beta)=2 pi i e^{-2 beta} C_log [1 - (E_u/(2 C_log)) beta^{-1} + ...]`, the exact coefficients of the lateral jump are

```
s_N = (-1)^N N! Q_N / 2^N,
Delta G(beta) = 2 i e^{-2 beta} sum_{N=0}^{18} s_N beta^{-N} + O(beta^{-19}).
```

Key exact values:

- `s_0 = -38,000,400`;
- `s_1 = 915,575,996`;
- `s_2 = -21,234,143,413 / 2`;
- `r_N := s_N/s_0`: `r_0=1`, `r_1=-228,893,999/9,500,100`, `r_2=21,234,143,413/76,000,800`;
- leading Stokes magnitude `2 pi |C_log| = 2|Q_0| = 76,000,800` (the factor `pi` cancels exactly);
- normalized ratio `E_u/(2 C_log) = 228,893,999/9,500,100 = 24.09385153840486...`.

Sign structure:
- `s_N` alternates in sign through `N=14` (`s_0<0, s_1>0, ... , s_14<0`);
- at `N=15` the alternating pattern breaks: `s_15,...,s_18` are all negative;
- equivalently `r_N=s_N/s_0` alternates through `N=14` and is positive for `N=15,...,18`.

Truncated dominance certificate: at `beta=50`

```
sum_{N=1}^{18} |r_N| / 50^N
 = 4995063606327934851841225507886097866585658747180827
   / 8160523761745920000000000000000000000000000000000000
 = 0.6121008592295619... < 1.
```

Because every `|r_N|/beta^N <= |r_N|/50^N` for `beta>=50`, the leading `N=0` term strictly dominates the sum of all retained `N=1..18` corrections for `beta>=50` within the truncated cost ≤ 18 jet. This is a statement about the truncated jet, not a proof of the full all-orders asymptotics.

## 6. Descendants and high-precision intervals

Exact composed coefficients `(pi C_Phi, pi E_Phi)` for `Phi(G)` with `G_0=1,124,746`, `G_1=-29,498,956`:

| `Phi(G)` | `pi C_Phi` | `pi E_Phi` |
|---|---:|---:|
| `log(1+G)` | `-38000400/1124747` | `182361545618776/1265055814009` |
| `G/(1+G)` | `-38000400/1265055814009` | `2424305800783576/1422867731639180723` |
| `2G/(1+G)^2` | `85481519796000/1422867731639180723` | `-5453442688027625717040/1600366212557973600652081` |

Signs: `pi C_Phi` is `-,-,+`; `pi E_Phi` is `+,+,-`, so the variance model sign pattern `pi C>0`, `pi E_u<0` is preserved after the full cost ≤ 18 correction.

High-precision certification: for each listed rational `q`, the certificate stores integers `(lo,hi)` with exact identity `lo <= q*10^50 <= hi` and `hi-lo <= 1`; the verifier checks these inequalities by integer multiplication, not floating point. Example: `Q_3=-629276828575/6` is enclosed by `[-104879471429.1666...67, -104879471429.1666...66]` at 50 decimal digits. The same treatment covers all `Q_0..Q_18`, all Stokes ratios, `E_u/(2 C_log)`, the leading magnitude, `beta^18`, and all descendant pairs.

## 7. Machine-checkability and corruption tests

- `build_certificate.py` -> `logs/build_certificate.log`: `71 PASS / 0 FAIL`. It hashes 8 seed inputs, re-parses seed tables and checks the 23-row ledger, recomputes all algebra, writes `certificate.json` with a canonical SHA-256 digest, and reloads it.
- `verify_certificate.py` -> `logs/verify_certificate.log`: `VERIFY PASS`. The verifier is self-contained (imports no engine code), re-derives every rational from the definitions with an independent implementation (including formal reciprocal series and sequential power products), re-parses and hashes all seed inputs, recomputes all aggregates, intervals, signs, Stokes coefficients and descendants, and compares them field by field to the certificate. It also checks exact hard identities (`Q_0=-38,000,400`, `Q_1=-1,831,151,992`, `Q_2=-21,234,143,413`, `beta^18`, `Q_15>0`, the Stokes ratio and the `<1` tail bound).
- `corruption_test.py` -> `logs/corruption_test.log`: `29/29` corrupted certificates rejected while the positive control verifies. Tests include: digest-only mutations (no rehash), and semantic mutations with the SHA-256 recomputed (so only mathematical checks can catch them): `Q_0,Q_1,Q_2,Q_15` sign/value, row amplitude/Q/beta-head, rehashed ledger amplitude/drop/spec, rho factor, seed hash, seed cross-check count, `beta^18`, `G_1`, `s_1`, normalized Stokes ratio, `E_u/(2 C_log)`, dominance flag, 50-digit interval bound, sign summary, descendant, stability digest, parameters, schema, and group identity.

Reproduction (pure Python 3 stdlib, from the artifact directory):

```
python3 build_certificate.py
python3 verify_certificate.py
python3 corruption_test.py
python3 make_tables.py
```

## 8. Scope guard and final labels

- **`PROVED`:** exact rational algebra and all certificate identities, conditional on the hash-pinned 23-row seed monomial ledger; exact Stokes coefficients and sign pattern; exact rational dominance bound for the truncated jet at `beta>=50`; certificate verification and corruption rejection.
- **`PROVED-CONDITIONAL`:** numerical values of the full corrected cost ≤ 18 jet `Q_0..Q_18`, `G_0,G_1`, descendant fractions, and full `beta^18`, conditional on the accepted seed enumeration amplitudes (SHA-256-pinned and cross-checked here).
- **`COUNTEREXAMPLE`:** `Q_15>0` refutes any blanket statement that all cost ≤ 18 jet coefficients through `N=18` remain negative; no-cancellation by sign is certified only through `N=14` (including the published `Q_0,Q_1,Q_2`).
- **`PROVISIONAL`:** ledger-only `beta^20` coefficient, since cost-20 monomials are not in the cost ≤ 18 ledger.
- **`OPEN`:** actual 4D SU(2) Wilson existence, `H2`, `O4c`, continuum, mass-gap consequences, legal-torus membership, full all-order/all-spin Borel cancellation, and any statement about higher-order jet coefficients `Q_N` for `N>18`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
