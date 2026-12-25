# Repaired degree-2 multi-sheet tail and certified seam-link table

## Integrator card

- **Claims and labels.**
  1. `PROVED` (exact finite enumeration + exact closed-map count): the 6*5^{n-1} support-count gap is repaired for the closed all-degree-2 multi-sheet sector. Exact connected closed all-degree-2 support counts through a fixed lattice link are `c_6=12`, `c_8=0` by exhaustive gluing enumeration, and `c_10=180`, `c_12=240`, `c_14=3276` by exact replay of the boundary-class cache (SHA-256 `01c09cad3db2a01e...`). Every closed support has `c_n <= 3*5^{n-1}` (proved below); the bound is valid, non-circular, and independent of the refuted `6*5^{n-1}` exploration argument.
  2. `PROVED` (exact rational/Bessel certificate): the all-order degree-2 multi-sheet per-link activity at `beta=539/1000` satisfies `B_deg2 <= 8.677545384188e-9`, improving the inherited `1.538812106e-5` by a factor `1773.2` and the prior repaired constant `7.694060530708e-6` by a factor `886.66`. At `beta=55615/100000`, `B_deg2 <= 1.254996684537e-8`. All quantities are exact rationals with outward Bessel enclosures (`M=28`); exact numerator/denominator is in `checks.json`.
  3. `PROVED` (exact finite algebra/table): exhaustive exact seam/degree-3/4/6 link-matching table for all nondecreasing profiles with total sheets `<=12`: 29 profiles for `r=3` (16 nonzero), 32 for `r=4` (25 nonzero), 19 for `r=6` (18 nonzero); inclusion-exclusion, independent DP and brute force agree; all inherited special values are reproduced. Maximum squared normalized ratio `R^2=L(kvec)^2/prod_i L(k_i,k_i)` within the cutoff is `14.693878` at `(4,4,4)` (`r=3`), `112.966531` at `(3,3,3,3)` (`r=4`), `1046.984694` at `(2,2,2,2,2,2)` (`r=6`), confirming unbounded degree-2-normalized factorization failure already inside the certified range.
  4. `OPEN`: positive all-order weighted mixed-`k`/seam tail majorant, crossover, and every actual 4D SU(2) Wilson target.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics only. No actual 4D SU(2) Wilson weak-coupling, mass-gap, crossover, continuum, or Clay claim.
- **Constants:** `c_6=12`, `c_8=0`, `c_10=180`, `c_12=240`, `c_14=3276`; `sum_{k=2}^{24} h_k <= 0.0284622410123`; `5 sum h_k <= 0.142311205062`; `B_deg2(539/1000) <= 8.677545384188e-9`; `B_deg2(55615/100000) <= 1.254996684537e-8`; `3*5^{n-1}` bound slack at `n=6`: `12 <= 9375`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log`, `checks.json`, `seam_table.json`.
- **One-line public summary:** Exact enumeration repairs the degree-2 multi-sheet tail anchor and cuts its certified bound from `1.5e-5` to `8.7e-9`, while an exhaustive exact seam/degree-3/4/6 link table confirms the unbounded failure of degree-2-normalized seam factorization inside the certified range.
- **Opening exploited:** the exact support-count refutation of `6*5^{n-1}` left the degree-2 `B_deg2` derivation as a proof sketch with gaps; the closed-surface-map five-choice count supplies a valid repair once combined with exact closed-support counts and outward Bessel enclosures. Exact seam-link algebra was extended to a certified finite table and normalized-ratio audit.
- **Ledger item moved:** C09-L1 (weighted multi-sheet tail; seam/degree-3/4/6 links) receives a fully certified repair and sharpening of the degree-2 tail anchor and a certified seam-link table; the mixed-`k`/unbounded seam all-order tail remains `OPEN`; C09-L6 receives the sharpened majorant.

## 1. Opening exploited -> result -> ledger change

| Opening exploited | Result | Label | Ledger change |
|---|---|---|---|
| Refuted `6*5^{n-1}` support count (degree-2 `B_deg2` proof gap) | Exact closed-support counts `c_6=12, c_8=0, c_10=180, c_12=240, c_14=3276`; valid count `c_n <= 3*5^{n-1}` | `PROVED` | C09-L1/E4: degree-2 tail proof gap closed |
| Inherited `B_deg2 <= 1.538812106e-5`; prior repair `7.694060530708e-6` | Sharpened certified `B_deg2(539/1000) <= 8.677545384188e-9` (`886.66x` better); `B_deg2(55615/100000) <= 1.254996684537e-8` | `PROVED` exact rational/Bessel | C09-L1/L6: degree-2 tail constant replaced by certified sharp value |
| Seam-link matching formula and normalized-ratio obstruction | Exhaustive exact `r=3,4,6` table for total sheets `<=12`; three-way matching agreement; exact maximum ratios `14.693878`, `112.966531`, `1046.984694` | `PROVED` finite algebra | C09-L1: certified seam-link data and finite-range ratio audit |

## 2. Repair of the degree-2 support count

Let `S` be a finite connected set of axis-aligned lattice plaquettes in `Z^4` such that every lattice link is contained in exactly two plaquettes of `S` (the closed all-degree-2 support class). Let `L0` be a fixed lattice link, and let `c_n` be the number of such supports of size `n` containing `L0`.

**Lemma (closed-map count).** For every even `n>=1`, `c_n <= 3*5^{n-1}`.

*Proof.* Fix a plaquette `P0`. Construct a closed support containing `P0` by starting from `P0` and repeatedly taking the first boundary link in a fixed order (a link currently incident to exactly one chosen plaquette). In the final closed support that link is incident to exactly one further plaquette; add it. The final support determines this sequence uniquely. At each step the lattice link is already fixed; exactly six lattice plaquettes contain it, one is the already chosen plaquette, so there are at most five choices for the next plaquette. The support plaquettes are distinct, hence at most `5^{n-1}` closed supports of size `n` contain `P0`. Summing over the six plaquettes containing the fixed link `L0` gives at most `6*5^{n-1}` pairs `(S,P0)`. Every closed support containing `L0` has exactly two plaquettes containing `L0`, so each `S` is counted exactly twice: `c_n <= 3*5^{n-1}`. (Parity of `n` is the inherited closed-sheet parity lemma.) ∎

This avoids the refuted general connected-support count: only closed supports are being counted, so the "first boundary link" partner is unique and each added plaquette is distinct.

**Exact counts.** Exhaustive gluing enumeration of all closed all-degree-2 supports containing `L0` (canonical state deduplication, exact frozensets of plaquettes) gives `c_6=12` and no closed support of size `8` (`c_8=0`), exploring `472,546` partial supports. Replay of the independent boundary-class cache (hashing the `.json.gz`, constructing each support, keeping only classes where every link incidence equals `2`, and counting links along the fixed axis) reproduces `c_6=12`, `c_10=180`, `c_12=240`, `c_14=3276`, and the partial `k<=4` count `6648` at `n=16` (the final quoted `n=16` count including `k=5` is `8184`; it is not needed below because `n>=16` is covered by the tail lemma).

## 3. Sharpened certified degree-2 tail

For a closed all-degree-2 support of size `n` and common sheet number `k>=2`, the inherited exact link matching gives `L(k,k)=2^k/(k+1)`, per-plaquette `rho(k)`, and participation bound `4 h_k^n` with `h_k = rho(k)(2^k/(k+1))^2`. Hence, for every even cutoff `N`,

\[
B_{\mathrm{deg2}}(\beta)\le 4\sum_{n\in\{6,10,12,14\}} c_n \sum_{k=2}^{24} h_k^n
+\frac{12}{5}\sum_{k=2}^{24}\frac{(5h_k)^{16}}{1-(5h_k)^2}
+\frac{12}{5}\frac{(5h_{25}^{*})^6}{1-5h_{25}^{*}}\frac{1}{1-r^6},
\]

where `h_k` are certified rational upper bounds from exact outward Bessel enclosures (`M=28`), `h_{25}^{*}` is the factorial tail upper bound for `k>=25`, and `r<1/2` its certified geometric ratio. The `n>=16` tail uses `c_n<=3*5^{n-1}`; the last term covers `k>=25` and is below `3.6e-149` at both couplings.

Certified exact-rational values:

| `beta` | `sum_{k=2}^{24} h_k` upper | `5 sum h_k` upper | `B_deg2` upper | `n>=16` tail | `k>=25` tail |
|---|---:|---:|---:|---:|---:|
| `539/1000` | `0.0284622410123` | `0.142311205062` | `8.677545384188e-9` | `3.881182e-15` | `3.510e-149` |
| `55615/100000` | `0.030452554746` | `0.15226277373` | `1.254996684537e-8` | `1.040146e-14` | `3.799e-147` |

At `beta=539/1000` this is a factor `886.66` below the prior repaired constant `7.694060530708e-6` and a factor `1773.2` below the inherited `1.538812106e-5`; the `n=6` shell supplies the bulk (`4*12 sum h_k^6 = 8.677541503006e-9`).

## 4. Certified seam/degree-3/4/6 link table

For a link incident to `r` plaquettes with sheet numbers `k_1,...,k_r`, `2m=sum k_i` and
`L(k_1,...,k_r)=2^m/(m+1)! * nadm(k_1,...,k_r)`, where `nadm` counts perfect matchings of labelled corners with no same-colour pair. `checks.py` computes every nondecreasing profile with `r in {3,4,6}` and total sheets `<=12` (even sums only; odd sums have `L=0`), using exact inclusion-exclusion, an independent memoized DP, and explicit brute-force pairing enumeration for all profiles with total `<=8` (30 profiles). All three agree on all 80 table profiles, and the eight inherited special values are reproduced (`L(1,1,2)=4/3`, `L(1,1,1,1)=2`, `L(1,1,1,1,1,1)=5`, `L(1,1,1,1,2)=4`, `L(2,2,2)=8/3`, `L(2,2,2,2)=8`, `L(2,2,2,2,2,2)=4832/63`, `L(2,2)=4/3`).

Normalized factorization test `R^2 = L(kvec)^2 / prod_i L(k_i,k_i)` (degree-2 diagonal normalization):

| link degree `r` | profiles (total `<=12`) | nonzero | max `R^2` | maximizing profile |
|---:|---:|---:|---:|---|
| 3 | 29 | 16 | `14.693878` | `(4,4,4)` |
| 4 | 32 | 25 | `112.966531` | `(3,3,3,3)` |
| 6 | 19 | 18 | `1046.984694` | `(2,2,2,2,2,2)` |

The degree-3 ratio polynomial `P(1+u)=9900+37980u+56439u^2+42352u^3+17094u^4+3540u^5+295u^6` is rechecked exactly with all positive coefficients, and `P(t)>0` is verified for `t=1..29`. The table therefore certifies both the failing factorization architecture and exact seam-link inputs for future shell enumeration; it does not supply an all-order mixed-`k` seam majorant, which remains `OPEN`.

## 5. Checks and reproducibility

`python3 checks.py` (pure Python 3 stdlib; exact `int`/`Fraction`; deterministic and offline) runs in about `51 s`, prints `SUMMARY: ALL ASSERTIONS PASS` (40 checks), and writes `checks.log`, `checks.json`, `seam_table.json`. It asserts the exact special values, three-way matching agreement, seam-ratio polynomial, exact closed-support counts, cache replay, `3*5^{n-1}` inequalities, both sharpened `B_deg2` bounds and the improvement factor, and the scope register.

**Scope and non-claims.** All results are fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics and finite/rational algebra. The all-order weighted mixed-`k`/seam multi-sheet tail, crossover, actual 4D SU(2) Wilson `E`/mass gap, and any continuum/Clay statement remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
