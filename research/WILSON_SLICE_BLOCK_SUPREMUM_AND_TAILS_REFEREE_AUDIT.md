# Independent Replication and Referee Audit: Wilson-Slice Block-Class Supremum, Sector Trace Tails, and Fixed-Slice Two-Sided Ceiling

## Integrator card

- **Exact claims / labels.**
  1. **CONFIRMED (`PROVED`, corrected compressed form).** The audited block-class supremum theorem is correct when the transfer operator is the actual cutoff/compressed operator: on the character-cutoff space `H_N` (`d = dim H_N`), for every `beta > 0`, integer `N >= 1`, integer `T >= 1`, and every retained-block operator `K` with `0 <= K <= M I_P` (`M = e^{3 beta}`), equivalently for `X_T(P D^{1/2} K D^{1/2} P)` with a full-space `0 <= K <= M I`, one has `sup X_T = log d`, attained by `K* = M D_min D_P^{-1}` on `ran P` (and `0` on `ran Q`). All dimension counts, centre sectors, and ceilings for `N=1..12` are independently reproduced.
  2. **REFUTED AS LITERALLY STATED (`COUNTEREXAMPLE` / erratum).** The displayed theorem `sup_{0<=K<=M I} X_T(D^{1/2} K D^{1/2}) = log dim H_N` with `K` allowed a nonzero omitted-block (`Q`) component on the untruncated Hilbert space is false; in fact the supremum is `+infinity` for every `beta>0`, `N>=1`, `T>=1`. Explicit witness: the cubic- and centre-symmetric admissible `K = M P_{(n,n,n)}` supported on the gauge-invariant link-label block `(n,n,n)` with `n>N` gives `X_T = log d(n,n,n)`, where `d(n,n,n) >= (floor(n/2)+1)^3 -> infinity`. The proof sentence "any nonzero eigenvalue of `R=D^{1/2}KD^{1/2}` is an eigenvalue of the compression `P R P`" is also false for such `K`. Corrected statement: compress `K` to `P K P` (or evaluate `X_T` on `P D^{1/2} K D^{1/2} P`). The sharp-ceiling and multiplicity obstructions survive under the corrected compressed statement.
  3. **CONFIRMED.** The extremal compressed operator `T* = M D_min P` has `d` equal nonzero eigenvalues; hence `q_T=0`, `M_eff=d-1`, and `q_T - log M_eff = -log(d-1) < a_*` for every `N=1..12`. The block/PSD-class multiplicity obstruction is valid.
  4. **CONFIRMED (`PROVED / CERTIFIED`, minor erratum).** All 48 displayed centre-sector trace tails `tau_e(N)=e^3 Tr(Q_e D)` at `beta=1`, `N=1..12`, and all 12 total trace tails are reproduced by clean-room exact rational enclosures with an independent tail majorant. The strict improvement over the earlier factorization upper bound on all 12 displayed `N=4,8,12` rows is confirmed (ratios `6.9,6.0,5.6,4.0` at `N=4`; `10.9,9.9,9.3,6.6` at `N=8`; `14.8,13.8,13.0,9.2` at `N=12`), and the total tails are strictly decreasing in `N=1..12`. Minor erratum: agreement with the earlier printed trace-floor values at `N=1..4` holds to 10 significant digits, not all 11 displayed digits (1-ulp difference on 10/16 rows; e.g. exact `tau_1(000)=3.89448567377018`, printed `3.8944856738` vs `3.8944856737`).
  5. **CONFIRMED (`PROVED`, actual 4D SU(2) Wilson fixed slice `beta=1, T=1`).** Independent proof check of the two-sided-class ceiling for the actual Wilson multiplier `K = omega([U,V]) omega([V,W]) omega([W,U])`: from `e^{-3 beta} <= omega <= e^{3 beta}` and min-max monotonicity, `X_1 = log(1 + sum_{i>=1} lambda_i(T)/lambda_0(T)) >= log(1 + e^{-6 beta}(Tr D/d_0 - 1))`. At `beta=1, T=1`, `r=c_1/c_0 in [0.2401937238699, 0.2401937238699]`, `Q=Tr D_{<=1}/c_0^3=1+3r+6r^2+5r^3 in [2.13602683409404,2.13602683409404]`, `x=e^{-6}(Q-1)=0.002815928987762...`, so `X_1 >= log(1+x) >= 0.002811971686974... > c=1/8192` (the elementary bound `x-x^2/2=0.002811964259730...` gives `23.035611c`; the logarithmic bound gives `23.035672c`). This is a valid unavoidable ceiling for the actual Wilson operator on the fixed `(1,1,1)` spatial slice at `beta=1, T=1`, for every cutoff and for the full trace-class operator. It does not reach the moving principal tuned box `T_N=Ns`, `beta_N -> infinity`.
  6. **ERRATUM (minor, constants direction).** The audited report's `a_star_lo = -log(delta.lo).hi` is the *upper* endpoint `a_hi` of the rigorous interval for `a_*=-log(delta)`, not a lower bound; the correct lower endpoint is `-log(delta.hi).lo`. The error is of order the interval width (`~8e-72`), so all displayed 9-digit threshold values are unaffected.
- **Scope:** The supremum theorem's corrected form is exact finite-dimensional linear algebra for the one-sided block/PSD class on the character-cutoff space; its extremizer is diagonal in the electric basis, is zero on the omitted block, violates the two-sided lower bound `K >= e^{-3 beta} I`, and is not the actual Wilson multiplier. The fixed-slice two-sided ceiling is actual 4D SU(2) Wilson only on the fixed spatial `(1,1,1)` slice at `beta=1, T=1`; the moving principal/post-asymptotic-freedom tuned box, `(B_tun)`, `(B°)`, continuum lifting, Smith `E`, and the mass gap remain **OPEN**. The sector trace tails are exact finite-slice `beta=1` bounds. No toy-to-Wilson or block-class-to-actual-Wilson upgrade is made.
- **Constants:** `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.220777633837710762776e-4...`; `a_* in [9.01085231150215726, 9.01085231150215726]` (rigorous interval, width `<1e-70`); `c_0(1)=2I_1(1)=1.13031820798497...`; `c_1(1)=2I_2(1)=0.271495339534...`; `r=c_1/c_0=0.240193723870...`; `Q=2.13602683409404...`; `e^3 c_0^3=29.0058513176...`; `log 15=2.708050201102...`; `log 1359=7.214504414151...`; `log 280735=12.545166442856...`; `x=0.002815928987762...`; `X_1 >= 0.002811971686974... = 23.035672 c`; tail majorant per direction `6.0469e-30`.
- **Files:** `REPORT.md` (this report), `CLAIM.md` (claim record), `checks.py` (pure Python 3 standard library, deterministic, no seed imports, no file reads; independent `Fraction` series and integer-scaled outward-rounded intervals at scale `10^60`), `checks.log` (`39 PASS / 0 FAIL`, `ALL CHECKS PASS`, exit 0).
- **One-line public summary:** Independent clean-room replication confirms the compressed block-class sharp ceiling, all sector trace tails, and the actual-Wilson `beta=1` fixed-slice ceiling, while refuting the literal untruncated supremum formula (whose full-space value is infinite) and recording three minor errata.
- **Opening exploited:** the campaign's leading completed block-class supremum / sector-tail report and the companion campaign-level synthesis introducing the two-sided actual-Wilson fixed-slice ceiling; seeds are the exact `beta=1` Wilson-slice Bessel tables, dimension/sector enumeration, sharp two-block compression, and two-sided Wilson multiplier bound.
- **Ledger item(s) moved:** primary tuned-box exact-ceiling item (compressed block-class supremum confirmed; literal full-space formulation refuted by an explicit symmetry-respecting counterexample with unbounded `X_T`; actual-Wilson fixed `beta=1, T=1` slice ceiling independently confirmed), secondary multiplicity item (extremal obstruction confirmed), secondary finite-box truncation item (all sector trace tails and improvement factors replicated, printed-agreement claim narrowed to 10 significant digits).

---

## 1. Opening exploited -> result -> ledger status change

The campaign's leading computation claims three things on the 4D SU(2) Wilson spatial `(1,1,1)` slice: (i) an exact sharp supremum `sup_K X_T(D^{1/2} K D^{1/2}) = log dim H_N` over the one-sided block/PSD class `0 <= K <= M I` (`M=e^{3 beta}`), with diagonal extremizer `K*=M D_min D_P^{-1}`; (ii) the corresponding multiplicity obstruction `q_T=0, M_eff=dim H_N-1`; and (iii) exact centre-sector trace tails `tau_e(N)=e^3 Tr(Q_e D)` at `beta=1` for `N=1..12`, improving an earlier factorization majorant. The companion campaign synthesis additionally states an actual-Wilson fixed-slice two-sided ceiling at `beta=1, T=1`.

This audit rebuilt every load-bearing computation from scratch (`checks.py`, 39 checks, all PASS) and audited the operator domains and quantifiers line by line. Results:

- **The compressed theorem survives.** On the character-cutoff space `H_N` (equivalently for `P D^{1/2} K D^{1/2} P` with `0<=K<=M I` on the full space, or `K` supported on `ran P`), `X_T <= log d` holds by the rank bound, and `K*` attains equality. All `d`, centre sectors, `log d`, thresholds, and multiplicity values are reproduced exactly.
- **The literal full-space formula fails.** If `K` is allowed a nonzero `Q`-block in `X_T(D^{1/2} K D^{1/2})`, then `sup_K X_T = +infinity`, not `log dim H_N`; explicit cubic/centre-symmetric witnesses exist. The proof sentence identifying nonzero eigenvalues of `R` with those of `P R P` is false. This is a statement/domain erratum, not a failure of the truncated-box obstruction.
- **The sector-tail table is fully reproduced.** All 48 sector values and 12 totals match to every displayed digit; improvement ratios and strict monotonicity are certified. Only the claim of agreement with the earlier printed trace-floor values at `N=1..4` needs narrowing from 11 to 10 significant digits.
- **The actual-Wilson fixed-slice ceiling is valid and stronger than the block-class obstruction in scope.** Its proof is a short min-max argument using the genuine two-sided Wilson bound `e^{-3 beta} <= K <= e^{3 beta}`; the constants reproduce and the logarithmic bound improves the displayed elementary bound slightly.
- **Minor constant-direction erratum.** The audited lower-bound label for `a_*` uses an upper endpoint; displayed numerics are unchanged.

**Ledger status change:** the compressed block-class sharp-ceiling and multiplicity results are confirmed; the literal untruncated supremum statement is refuted and must be replaced by its compressed form; the sector trace-tail table is confirmed with a 1-ulp printed-agreement correction; and the actual-Wilson fixed-slice `beta=1, T=1` ceiling is independently confirmed. Actual moving tuned-box targets remain **OPEN**.

---

## 2. Audit 1: Theorem 1 domain gap and exact counterexample

### 2.1 Corrected theorem (confirmed)

Let `D = diag(prod_{i=1}^3 c_{n_i}(beta))` on the gauge-invariant electric basis, `P=P_N` the cutoff onto `n_i<=N`, `d=rank P=dim H_N`, `D_P=PDP`, `D_min=min spec(D_P)=c_N(beta)^3`, `M=e^{3 beta}`, and `T>=1`. For an operator `K` with `0<=K<=M I`:

- **Compressed version:** for `K_P=P K P` and `R_P = D_P^{1/2} K_P D_P^{1/2}` (equivalently `P D^{1/2} K D^{1/2} P`), `R_P` has rank at most `d`, so listing its positive eigenvalues decreasingly gives `Tr(R_P^T) <= d lambda_max(R_P)^T` and `X_T(R_P) <= log d`. The choice `K*=M D_min D_P^{-1}` on `ran P` satisfies `0<=K*<=M I_P` and gives `D_P^{1/2}K*D_P^{1/2}=M D_min P`, all `d` retained eigenvalues equal, so `X_T = log d`. Hence `sup_{0<=K_P<=M I_P} X_T(R_P)=log d`.
- **Checking `N=1..12`:** exact enumeration reproduces `d = 15, 99, 421, 1359, 3633, 8470, 17802, 34497, 62623, 107745, 177255, 280735` with all centre-sector vectors and cubic symmetries. `log d > c` for every `N=1..12`, and the exact threshold `a_*+log(d-1)` matches the displayed table values.

### 2.2 Literal full-space statement refuted

Suppose `K` may act on the untruncated gauge-invariant Hilbert space, with `0<=K<=M I`, and `X_T` is evaluated on `R=D^{1/2}K D^{1/2}` without compression. Fix any `beta>0`, cutoff `N>=1`, and `T>=1`. Choose an integer `n>N`, and let `P_{(n,n,n)}` be the orthogonal projection onto the gauge-invariant subspace of states with all three link labels equal to `n`; its dimension is `d(n,n,n)`. Let

```
K_n = M P_{(n,n,n)}.
```

Then `0 <= K_n <= M I`, `K_n` is diagonal in the electric basis (hence commutes with centre sign flips and cubic symmetry), and `D` acts as the scalar `c_n(beta)^3` on `ran P_{(n,n,n)}`. Therefore

```
R_n = D^{1/2} K_n D^{1/2} = M c_n(beta)^3 P_{(n,n,n)}
```

has exactly `d(n,n,n)` equal nonzero eigenvalues `M c_n(beta)^3`, so

```
X_T(R_n) = log( (d(n,n,n)) (M c_n^3)^T / (M c_n^3)^T ) = log d(n,n,n).
```

For all indices `j_1,j_2,j_3` in `[ceil(n/2), n]` the triangle inequalities hold, so `d(n,n,n) >= (floor(n/2)+1)^3 -> infinity`. Thus `X_T(R_n)` is unbounded above, and `sup_{0<=K<=M I} X_T(D^{1/2}KD^{1/2}) = +infinity` for every `beta, N, T`. In particular, at `N=1` already `n=3` gives `d(3,3,3)=34 > 15=dim H_1`; the script also checks explicit `n>N` witnesses for every `N=1..12` up to `n=82, m=285935 > 280735`.

The invalid step in the audited proof is the sentence "any nonzero eigenvalue of `R=D^{1/2}KD^{1/2}` is an eigenvalue of `P R P`": for `K=K_n` supported on `Q`, `P R P=0` while `R` has `d(n,n,n)` nonzero eigenvalues. The corrected proof uses `P R P` as the operator of interest (or replaces `K` by `P K P`); the rank-bound argument is then valid. The ledger conclusions that (a) there exists an admissible block-class `K` with `X_T>c` for every `beta,N,T`, and (b) block/PSD data cannot certify the multiplicity criterion, remain valid in the compressed setting.

---

## 3. Audit 2: multiplicity obstruction and dimensions

Exact enumeration of `d(n_1,n_2,n_3) = #{(j_1,j_2,j_3): 0<=j_i<=n_i, |j_1-j_2|<=j_3<=j_1+j_2}` was reimplemented directly and reproduces every dimension and sector vector in the earlier table through `N=12`:

| `N` | `dim H_N` | `log(dim H_N)` | `log(dim)/c` | `a_*+log(dim-1)` |
|---:|---:|---:|---:|---:|
| 1 | 15 | 2.708050201102 | 22184.347 | 11.649909641 |
| 2 | 99 | 4.595119850135 | 37643.222 | 13.595819790 |
| 3 | 421 | 6.042632833682 | 49501.248 | 15.051107023 |
| 4 | 1359 | 7.214504414151 | 59101.220 | 16.224620620 |
| 5 | 3633 | 8.197814032221 | 67156.493 | 17.208391051 |
| 6 | 8470 | 9.044285787646 | 74090.789 | 18.055020028 |
| 7 | 17802 | 9.787066089519 | 80175.645 | 18.797862226 |
| 8 | 34497 | 10.448627642717 | 85595.158 | 19.459450966 |
| 9 | 62623 | 11.044887901749 | 90479.722 | 20.055724245 |
| 10 | 107745 | 11.587522603177 | 94924.985 | 20.598365633 |
| 11 | 177255 | 12.085344652741 | 99003.143 | 21.096191323 |
| 12 | 280735 | 12.545166442856 | 102770.003 | 21.556015192 |

For the compressed extremal operator `T*=M D_min P`, the normalized excited spectrum has `d-1` entries equal to `1`, so `q_T=0`, `M_eff=d-1>=14`, and `q_T-log M_eff=-log(d-1)<a_*`; since also `log d>c`, both sides of the exact criterion `X_T<=c <=> q_T-log M_eff >= a_*` fail together, as required. **Verdict: CONFIRMED.**

---

## 4. Audit 3: sector trace tails at `beta=1`

Clean-room computation used independent positive-series Bessel intervals `I_n(1)` with geometric tail bounds, independent `exp`/`log` series, a `10^60` integer-scaled outward-rounded interval representation, direct triple summation through `n_i=22`, and the rigorous tail bound

```
(n+1) c_n(1) = 2(n+1) I_{n+1}(1) <= 2 (1/2)^{n+1}/n! * e^{1/4},   n >= 23,
```

summed geometrically with ratio `1/48`. The resulting per-direction majorant is `6.0469e-30`, and the omitted sector contribution is bounded by `e^3` times the product-difference increment.

- **All 48 sector rows reproduced.** Every one of the 48 `tau_e(N)` values (`N=1..12`, sectors `000,100,110,111`) in the audited report lies inside the clean-room intervals expanded by half a unit in its last printed digit. Selected exact intervals agree to full shown precision (e.g. `N=4,000: 3.1399984365e-4`; `N=8,000: 2.4478275161e-9`; `N=12,000: 4.6426238772e-15`).
- **All 12 total tails reproduced and strictly decreasing:** totals `9.9002472, 1.3087122, 1.2965191e-1, ..., 9.0954032e-12, 3.2365891e-13` for `N=1..12`; exact intervals satisfy `total_hi(N+1) < total_lo(N)` for every `N=1..11`.
- **Improvement over the earlier factorization majorant certified.** Using the independently tabulated prior upper endpoints (not the audited script's hard-coded strings), exact comparison gives strict inequalities on all 12 rows at `N=4,8,12`:

| `N` | `000` ratio | `100` ratio | `110` ratio | `111` ratio |
|---:|---:|---:|---:|---:|
| 4 | 6.9175 | 5.9696 | 5.5717 | 3.9537 |
| 8 | 10.8626 | 9.8909 | 9.2797 | 6.5777 |
| 12 | 14.8102 | 13.8274 | 12.9967 | 9.2067 |

These reproduce the displayed `6.9,6.0,5.6,4.0`, `10.9,9.9,9.3,6.6`, `14.8,13.8,13.0,9.2` factors.

- **Minor erratum on the earlier printed trace-floor comparison.** The independent earlier table prints values derived from `e^3 Tr(D_Q)` to 11 significant digits. Ten of the 16 rows at `N=1..4` differ from the exact clean-room midpoint by one unit in that 11th digit (maximum relative difference `6.13e-11`, e.g. exact `tau_1(000)=3.89448567377018`, printed `3.8944856738` in the audited report vs `3.8944856737` in the earlier table). Agreement holds at 10 significant digits; the claim should be narrowed accordingly. **Verdict: CONFIRMED with this minor erratum.**

---

## 5. Audit 4: actual-Wilson fixed-slice two-sided ceiling (`beta=1, T=1`)

### 5.1 Proof audit

On the spatial `(1,1,1)` slice, the actual Wilson transfer operator is `T = D^{1/2} K D^{1/2}`, where `D` has positive eigenvalues `d_0 >= d_1 >= ...` with `d_0=c_0(beta)^3`, and `K` is multiplication by `W = omega([U,V]) omega([V,W]) omega([W,U])` with `omega(g)=exp(beta cos theta_g)`. Since `e^{-beta} <= omega <= e^{beta}`, one has `m I <= K <= M I` with `m=e^{-3 beta}`, `M=e^{3 beta}`. By min-max monotonicity, `m d_i <= lambda_i(T) <= M d_i` for all `i`, so

```
X_1(T) = log(Tr T / lambda_0(T)) = log(1 + sum_{i>=1} lambda_i(T)/lambda_0(T))
      >= log(1 + (m/M) sum_{i>=1} d_i/d_0)
      = log(1 + e^{-6 beta}(Tr D/d_0 - 1)).
```

All inequalities are valid for positive trace-class `D`; no block-class relaxation, quadrature, or diagonalization enters. On the `15`-state subspace with `n_i<=1`, the exact multiplicities `1,3,6,5` give

```
Tr D_{<=1}/d_0 = 1 + 3r + 6r^2 + 5r^3 =: Q,   r = c_1(beta)/c_0(beta),
```

and since all terms are positive `Tr D/d_0 - 1 >= Q - 1` for every cutoff and for the full trace-class operator.

### 5.2 Independent constants at `beta=1`

Exact clean-room intervals give

- `c_0(1)=2I_1(1)=1.13031820798497...`, `c_1(1)=2I_2(1)=0.271495339534...`;
- `r=c_1/c_0=0.240193723870...` (in `(0.24019,0.24020)`);
- `Q=1+3r+6r^2+5r^3=2.13602683409404...` (inside `(2.13602683409403,2.13602683409405)`);
- `x=e^{-6}(Q-1)=0.002815928987762... > 0.00281592898776`;
- elementary bound `x-x^2/2=0.002811964259730...` (matches the displayed `0.00281196425972...`, `23.035611c`);
- true logarithmic bound `log(1+x) >= 0.002811971686974... = 23.035672c > 23c > c=1/8192`.

The arithmetic-sanity check of the min-max step also passes on an exact rational four-state diagonal model. **Verdict: CONFIRMED**, as actual 4D SU(2) Wilson on the fixed spatial `(1,1,1)` slice at `beta=1, T=1`, every cutoff, and the full trace-class operator. Because `e^{-6 beta}->0` as `beta->infinity`, this fixed-slice mechanism does not decide the moving principal tuned box.

---

## 6. Audit 5: constant-direction erratum

For `delta in [delta_lo, delta_hi]` containing the true `e^c-1`, the true `a_* = -log(delta)` lies in `[-log(delta_hi), -log(delta_lo)]`. The audited code sets `a_star_lo = -log_iv(delta.lo).hi`, which is the upper endpoint `a_hi` (rigorously `>= a_*`), not a lower bound. The correct rigorous lower endpoint is `-log(delta.hi).lo`. The interval width here is below `1e-70`, so the displayed `a_*+log(dim-1)` table values and all inequality certificates are unaffected; the label/direction should be corrected in any future reuse. **Verdict: minor erratum CONFIRMED.**

---

## 7. Scope verdicts and remaining open items

- **Confirmed and accepted:** compressed block-class supremum `sup X_T = log dim H_N` with diagonal extremizer; exact `N=1..12` dimension/sector/log/threshold table; block-class multiplicity obstruction `q_T=0, M_eff=d-1`; exact sector trace tails at `beta=1, N=1..12`, strict improvement ratios, and strict monotonicity; actual-Wilson fixed-slice `beta=1, T=1` ceiling `X_1 > 23c`.
- **Refuted / corrected:** the literal untruncated supremum formula and its eigenvalue-support proof sentence. Replace `sup_{0<=K<=MI} X_T(D^{1/2}KD^{1/2})` by `sup_{0<=K<=MI} X_T(P D^{1/2} K D^{1/2} P)` (or restrict `K=P K P`); under that correction the theorem and its consequences hold.
- **Minor corrections:** printed trace-floor agreement at `N=1..4` holds to 10 significant digits, not 11; `a_*` lower-bound direction as in Section 6.
- **Still OPEN:** moving principal/post-asymptotic-freedom tuned box `X_N(s)<=1/8192`, `(B_tun)/(B°)`, `(P)`, continuum lifting, Smith `E`, mass gap, and outward-rounded interval certification of truncated finite-box matrix blocks beyond the diagonal/tail data audited here. No toy, block-class, fixed-slice, or finite-dimensional result is upgraded to those targets.

---

## 8. Reproduction and credits

`python3 checks.py > checks.log` (Python 3 standard library only; deterministic; no file reads or seed imports) exits `0` with `SUMMARY: 39 PASS / 0 FAIL` and `ALL CHECKS PASS`. The script independently reproduces every dimension, log, threshold, sector tail, total tail, ratio, and two-sided actual-Wilson constant, and encodes the counterexample and errata as explicit checks.

All code, interval enclosures, proof audits, and verifications in this report are original for this work. Inputs are internal published reports only, read for comparison; no external files, third-party packages, network, or borrowed code were used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
