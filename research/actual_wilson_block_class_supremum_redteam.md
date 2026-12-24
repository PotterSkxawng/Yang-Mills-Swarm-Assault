# Red-team audit: exact block-class supremum refuted, supported-class repair, and finite-slice certificate checks

## Integrator card

- **Exact claims / labels.**
  1. **COUNTEREXAMPLE / ERRATUM (stated full-class supremum false).** The integrated claim `sup_{0 <= K <= e^{3 beta} I} X_T(D^{1/2} K D^{1/2}) = log dim H_N` is false for the stated block/PSD class `0 <= K <= e^{3 beta} I` on the full gauge-invariant space. The exact supremum over that class is `+infinity` for every `beta > 0`, cutoff `N >= 1`, and `T >= 1`. At `beta = 1`, `N = 1`, `T = 1`, `K = e^3 P_{(4,4,4)}` is admissible and gives `X_1 = log d(4,4,4) = log 65 > log 15 = log dim H_1`. At `N = 4`, `K = e^3 P_{(20,20,20)}` gives `log 4641 > log 1359 = log dim H_4`. Since `d(m,m,m) = (m+1)(m^2+2m+2)/2 -> infinity`, no finite ceiling exists on the stated class.
  2. **PROVED (repaired supported-class theorem).** With the missing support hypothesis `K = P K P` (equivalently `K Q = 0`, `K` vanishes on the omitted block), `rank(D^{1/2} K D^{1/2}) <= dim H_N`, so `X_T <= log dim H_N` for every `T >= 1`; equality is attained by `K* = e^{3 beta} D_min D_P^{-1}` on `ran P` and `0` on `ran Q`. The proof's sentence "any nonzero eigenvalue of `R` is an eigenvalue of `P R P`" is false without this hypothesis; a `3x3` witness is given.
  3. **PROVED confirmations.** The sharp two-block compression theorem and its rank-one extremizer are correct; the `beta=1` sector trace tails `tau_e(N)` reproduce independently to `~1e-11` relative at `N=1,4`; the symmetry-block parameter count `21,842` vs `924,120` (`42.31x`) and neutral-block tail sums are consistent; the `beta=1` `q8` truncation certificate `T_cert(1)=10` reproduces (`theta_9^up=1.863281e-4 > delta > 6.350934e-5 = theta_10^up`, margin `47.98%`); the actual-Wilson two-sided bound at `beta=1`, `(1,1,1)`, `T=1` is valid: `X_1 >= 0.002811964... = 23.0356c > c`; and the rescaling constants `u^8/64 = 6.923018e-5`, `u^{15/2}/64 = 9.713835e-5 < c < u^7/64 = 1.362969e-4` are confirmed.
  4. **ERRATA (scope/labels/constants).** (a) The PSD-index certificate log prints `(largest failing T < T_cert: 1)` at both couplings; the log rows themselves show `T=15` fails at `beta=3/2` and `T=26` fails at `beta=2`, so the footer should read `15` and `26`; thresholds `16` and `27` are unaffected. (b) `T_cert(2)=27` has only a `3.7%` gap to `delta` and flips under a uniform `+0.1374%` relative perturbation of retained eigenvalues; the `+/-1e-10` padding covers diagonalizer rounding only, not quadrature error. Those eigenvalues are not validated enclosures of the exact operator, so `T_cert(2)=27` must be cited as `PROVED-CONDITIONAL` on stored `q6` floats / numerical, not as a certified interval bound; exact interval quadrature remains `OPEN`. (c) An earlier working claim cites the superseded `T_cert(2)=30`, `T_cert(1.5)=17`; current live values are `27`, `16` (plus `T_cert(1)=10`). (d) The `beta=1` block-class witness inequality `X_1 >= log(Tr D_{<=1}/c_0^3)` is an existence/supremum statement, not a lower bound for every admissible `K` (`K = epsilon P_0` gives `X_T = 0 <= c`); and the equality `X_1 = log(Tr D_P / lambda_max D_P)` holds for `K = e^3 P_N`, while full-space `K = e^3 I` gives `X_1 = log(Tr D / c_0^3) >=` that value.
- **Scope:** finite spatial `(1,1,1)` 4D SU(2) Wilson slice at `beta=1, 3/2, 2` and finite-dimensional block/PSD algebra. The moving principal/post-asymptotic-freedom tuned box `X_N(s) <= 1/8192`, `(B_tun)` and the unscaled weak-coupling failing lemma remain **OPEN**; the fixed `beta=1`, `T=1` actual-Wilson ceiling does not refute `(B_tun)`.
- **Constants:** `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.220777633837710763e-4`; `a_* = 9.010852311502157264...`; `c_0(1)=2I_1(1)=1.130318207984970...`; `c_1(1)=0.271495339534077...`; `Tr D_{<=1}=3.084671173947229...`; `Q=2.136026834094040...`; `log 15=2.708050201102...`; `log 1359=7.214504414151...`; `log 280735=12.545166442856...`; `d(4,4,4)=65`; `d(20,20,20)=4641`; `q_{16}=6.9230179388e-5`; `q_{15}=9.7138354535e-5`; `e^{-6}=0.002478752...`; `x=e^{-6}(Q-1)=0.002815928988`; `x-x^2/2=0.002811964260=23.0356c`.
- **Artifacts:** `REPORT.md`, `checks.py` (pure standard-library Python, deterministic), `checks.log` (`49 PASS / 0 FAIL`, exit 0).
- **One-line public summary:** The proposed exact finite block-class supremum over all contractions is false (the true supremum is infinite); the finite value `log dim H_N` is exact only after adding the omitted support hypothesis, and the beta~1 finite-slice tail and truncation certificates are independently confirmed with explicit scope and precision errata.
- **Opening exploited:** the exact `beta=1` sector table and block-class witness; the sharp two-block compression theorem; the sectorwise PSD-index certificate; the claimed exact block-class supremum; the actual-Wilson two-sided multiplier bound at `beta=1`; and the stored `q8` `beta=1` truncation spectrum.
- **Ledger item moved:** C01-L1 block-class exact ceiling: the stated full-class supremum theorem is **REFUTED / ERRATUM** and replaced by the proved supported-class theorem plus the `+infinity` full-class value; C01-L2 block-class multiplicity obstruction remains valid as a witness (`q_T=0`, `M_eff=dim H_N-1`) but is no longer extremal; C01-L4 gains independent confirmation of the `beta=1` sector tails and `T_cert(1)=10`, and errata on the PSD-index log footer and float-fragility of `T_cert(2)=27`. Actual-Wilson moving-box target stays **OPEN**.

## 1. Opening exploited -> result -> ledger status change

The live campaign recorded as **PROVED / EXACT** the identity

`sup_{0 <= K <= e^{3 beta} I} X_T(D^{1/2} K D^{1/2}) = log dim H_N`, `X_T(R) = log(Tr R^T / lambda_max(R)^T)`,

attained by `K* = e^{3 beta} D_min D_P^{-1}` on the retained block `P = P_N` and `0` on `Q = 1 - P`. This was used to claim the exact unavoidable block-class ceiling `log dim H_N` at every `beta > 0`, cutoff `N >= 1`, and `T >= 1`, and a matching multiplicity obstruction.

That statement is false as written for the class `0 <= K <= e^{3 beta} I`, because the class does not require `K` to vanish on the omitted block. The admissible choice supported on a single high electric label outside the cutoff already beats `log dim H_N`, and letting the label grow makes `X_T` unbounded. The correct theorem has two regimes:

- **Full stated class** `0 <= K <= e^{3 beta} I`: `sup_K X_T = +infinity` for every fixed `beta > 0`, `N >= 1`, `T >= 1` (Section 2).
- **Supported subclass** `0 <= K <= e^{3 beta} I`, `K = P K P`: `sup_K X_T = log dim H_N`, attained by the same `K*` (Section 3).

**Ledger status change.** The exact block-class supremum claim moves from **PROVED** to **COUNTEREXAMPLE / ERRATUM** on the full stated class, and to **PROVED** in the repaired supported-class form. The obstruction to block/PSD-only proof architecture is strengthened, not weakened: there is no finite ceiling over the full class, so no block/PSD-only argument can bound `X_T`. The multiplicity obstruction stays valid as an explicit witness. The actual-Wilson moving principal box and `(B_tun)` remain **OPEN**. On C01-L4, the `beta=1` tails and `T_cert(1)=10` survive independent replication; `T_cert(2)=27` is confirmed only as a stored-float conditional statement and flagged as quadrature-fragile.

## 2. Counterexample to the stated full-class supremum

### 2.1 Electric-label subspaces

Let `H = oplus_{n in Z_{>=0}^3} H_n`, where `H_n` is the gauge-invariant multiplicity space of dimension

`d(n_1,n_2,n_3) = #{(j_1,j_2,j_3): 0 <= j_i <= n_i, |j_1-j_2| <= j_3 <= j_1+j_2}`.

On `H_n`, the diagonal weight is scalar: `D|_{H_n} = D_n I_{H_n}` with `D_n = prod_{i=1}^3 c_{n_i}(beta) > 0`, `c_n(beta)=2 I_{n+1}(beta)/beta`. For `n=(m,m,m)`, write `D_{(m,m,m)} = c_m(beta)^3`. Let `P_{(m,m,m)}` be the orthogonal projection onto `H_{(m,m,m)}`. It is a finite-rank projection of rank `d(m,m,m)`, and `P_{(m,m,m)} <= I`.

### 2.2 Admissible witness exceeding `log dim H_N`

Fix `N >= 1`, any `beta > 0`, any integer `T >= 1`, and choose any `m > N` with `d(m,m,m) > dim H_N`. Define

`K := e^{3 beta} P_{(m,m,m)}`.

Then `0 <= K <= e^{3 beta} I` because `P_{(m,m,m)}` is an orthogonal projection. Hence `K` belongs to the stated block/PSD class `0 <= K <= e^{3 beta} I` (indeed it is block-diagonal with respect to `P_N oplus Q_N`, being zero on `P_N` and nonzero only on the omitted block). Its transfer operator is

`R := D^{1/2} K D^{1/2} = e^{3 beta} c_m(beta)^3 P_{(m,m,m)}`,

which has exactly `d(m,m,m)` equal nonzero eigenvalues `e^{3 beta} c_m(beta)^3` and zero on the orthogonal complement. Therefore, for every `T >= 1`,

`Tr R^T = d(m,m,m) (e^{3 beta} c_m(beta)^3)^T`, `lambda_max(R) = e^{3 beta} c_m(beta)^3`,

and hence

`X_T(R) = log d(m,m,m)`.

This is independent of `beta` and `T`. Since `K` is in the stated class, `sup_{0 <= K <= e^{3 beta} I} X_T >= log d(m,m,m)`.

### 2.3 Exact enumeration and explicit values

For a cube label `(m,m,m)`, the triples `(j_1,j_2,j_3) in {0,...,m}^3` violating the triangle inequality have a unique strictly largest coordinate. For `j_3 = k in {1,...,m}`, the pairs `(j_1,j_2) in {0,...,m}^2` with `j_1 + j_2 < k` are unrestricted by the upper bound `m` (since `k <= m`), and count `k(k+1)/2`. Thus the number of violating triples is

`3 * sum_{k=1}^m k(k+1)/2 = m(m+1)(m+2)/2`,

and

`d(m,m,m) = (m+1)^3 - m(m+1)(m+2)/2 = (m+1)(m^2+2m+2)/2`.

Exact instances (`checks.py` enumerates the defining triangle count directly and checks the closed form):

- `m=2`: `d(2,2,2)=15 = dim H_1` (the equality point at `N=1`);
- `m=4`: `d(4,4,4)=65`;
- `m=20`: `d(20,20,20)=4641`;
- `m=82`: `d(82,82,82)=285935 > 280735 = dim H_12`.

Consequently:

- At `N=1`, `beta=1`, `T=1`: `K = e^3 P_{(4,4,4)}` gives `X_1 = log 65 = 4.174387... > 2.708050... = log 15 = log dim H_1`, a gap of `log(65/15) = 1.466337...`.
- At `N=4`, `beta=1`, `T=1`: `K = e^3 P_{(20,20,20)}` gives `X_1 = log 4641 = 8.442686... > 7.214504... = log 1359 = log dim H_4`, a gap of `log(4641/1359) = 1.228181...`.
- Since `d(m,m,m) ~ m^3/2 -> infinity`, for every fixed `N`, `beta`, `T` the supremum over the stated class is `+infinity`. No finite "exact ceiling" exists there; `log dim H_N` is not an upper bound.

### 2.4 The proof flaw

The proof of the stated theorem says: "Any nonzero eigenvalue of `R` is an eigenvalue of the compression `P R P`, so `R` has at most `d = rank P` nonzero eigenvalues." This is false in general when `K` has a nonzero `Q`-block. Minimal finite-dimensional witness: `P = diag(1,0,0)`, `D = I_3`, `K = diag(0,1,1)`. Then `0 <= K <= I`, `R = K`, `P R P = 0` has rank `0 = dim ran P`, yet `R` has two nonzero eigenvalues and `X_1(R) = log 2 > log 1 = 0`. The correct statement is the reversed spectral fact: nonzero eigenvalues of `P R P` are eigenvalues of `R` (interlacing for positive operators), not conversely.

## 3. Repaired theorem (supported class)

**Theorem (supported block-class supremum, PROVED).** Fix `beta > 0`, `N >= 1`, `T >= 1`. Let `P = P_N` be the character-cutoff projection and require `K` to be supported on the retained block: `0 <= K <= M I` with `M = e^{3 beta}` and `K = P K P` (equivalently `K Q = 0`, `Q = 1-P`). Then

`sup_K X_T(D^{1/2} K D^{1/2}) = log dim H_N`.

**Proof.** With `K = P K P`, `R = D^{1/2} P K P D^{1/2} = (P D^{1/2})^* K (P D^{1/2})`. Since `rank(P D^{1/2}) <= rank P = d := dim H_N`, `R` has at most `d` nonzero eigenvalues. Listing them decreasingly with zeros padded, `Tr R^T = sum_j lambda_j(R)^T <= d lambda_max(R)^T`, so `X_T(R) <= log d` for every integer `T >= 1`.

For attainment, `D_P = P D P` is positive definite on finite-dimensional `ran P` with `D_min = min spec(D_P) = c_N(beta)^3` (attained at label `(N,N,N)` since `c_n` is strictly decreasing). Put `K* = M D_min D_P^{-1}` on `ran P` and `0` on `ran Q`. Then `K*` is self-adjoint, `0 <= K* <= M I` because `D_min / D_a <= 1` on `ran P`, and `D^{1/2} K* D^{1/2} = M D_min P`. This has all `d` retained eigenvalues equal to `M D_min`, so `Tr (R*)^T / lambda_max(R*)^T = d` and `X_T(R*) = log d`. ∎

**Consequences.** (i) The finite table `log dim H_N = log 15, log 99, ..., log 280735` (`2.708050...` to `12.545166...`) is the exact supremum over the supported class, not over the full stated class. (ii) Over the full stated class the correct exact value is `+infinity`; the multiplicity obstruction remains a valid existential witness via `K*` (`q_T = 0`, `M_eff = dim H_N - 1`, `q_T - log M_eff = -log(dim H_N - 1) < a_*`), and can be made arbitrarily worse using `K = e^{3 beta} P_{(m,m,m)}` with `M_eff = d(m,m,m)-1`. (iii) No finite block/PSD-only ceiling can bound the actual transfer trace; Wilson-specific structure of `K = omega([U,V])omega([V,W])omega([W,U])` is still mandatory, and the actual-Wilson target stays **OPEN**.

## 4. Independent confirmations (no erratum)

1. **Sharp two-block compression theorem.** The reduction to the self-adjoint quadratic form, the bound `|c'|^2 <= d(1-d)`, the substitution `eta = zeta sqrt(d)`, the AM-GM step `(1-zeta^2)(1-d) <= (1-eta)^2`, and the quadratic maximum at `eta = a/(2a-b)` are correct. The rank-one rational witness `a=4, b=3, M=1, D=diag(16,9), K=(1/5)[[1,2],[2,4]]` gives exact residual top eigenvalue `48/5 = M a^2 b/(2a-b)`. The identities `delta_N^sharp = e^{3 beta} c_0^3 sqrt(r_N)/(2-sqrt(r_N))`, `r_N=I_{N+2}/I_1`, and `delta_N^{report}/delta_N^sharp = 4-r_N` are confirmed.
2. **`beta=1` exact constants.** Positive-series Bessel/exp evaluation (70-digit Decimal) gives `c_0=1.130318207984970`, `c_1=0.271495339534077`, `Tr D_{<=1}=3.084671173947229`, `Tr D_{<=1}/c_0^3 = 2.136026834094040`, `c=1.220703125e-4`, `delta=1.220777633837710763e-4`, `a_*=9.010852311502157264`; all match the reported intervals.
3. **Sector trace tails.** Independent enumeration of `d(n)` and summation over `n_i<=22` with `e^3` gives, at `beta=1`:
   - `N=1`: `tau_000=3.894485673770` (reported `3.8944856738`), `tau_100=1.385330147885`, `tau_110=0.565360473083`, `tau_111=0.153689664263`, total `9.9002472`;
   - `N=4`: `tau_000=3.139998436494e-4` (reported `3.1399984365e-4`), `tau_100=1.572353425088e-3`, `tau_110=1.426337739766e-3`, `tau_111=1.321461615669e-3`, total `1.0631535e-2`.
   Relative errors are at most `2.4e-11`.
4. **Symmetry-block bookkeeping.** With multiplicity-space blocks of sizes `64,37,92,100,92,76,58,21,15,30`, the symmetric parameter count is `sum s(s+1)/2 = 21,842` versus full `1359*1360/2 = 924,120` (`42.309x`). The neutral-block `delta_hi` entries `9.370482e-5 + 1.096179e-5 + 2.093332e-4 = 3.139998e-4` agree with the neutral sector delta.
5. **`beta=1` truncation certificate.** On the stored `q8` raw spectrum, independent Decimal recomputation of the PSD-index bound gives `theta_9^up = 1.863281e-4 > delta` and `theta_10^up = 6.350934e-5 < delta` (`47.98%` margin), confirming `T_cert(1)=10=T_min(1)`. On the stored `q6` spectra it gives `theta_15^up=1.9629484746e-4`, `theta_16^up=1.0326517175e-4` (`T_cert(3/2)=16`) and `theta_26^up=1.7140946734e-4`, `theta_27^up=1.1771642753e-4` (`T_cert(2)=27`), matching all printed digits.
6. **Actual-Wilson `beta=1` ceiling.** The Loewner argument `mD <= D^{1/2}KD^{1/2} <= MD` with `m=e^{-3}`, `M=e^3` is valid because the Wilson multiplier `W=omega([U,V])omega([V,W])omega([W,U])` satisfies `e^{-3} <= W <= e^3` pointwise at `beta=1`; the eigenvalue sandwich and sum over `i>=1` prove `X_T >= log(1+(m/M)^T sum_{i>=1}(d_i/d_0)^T)` and equality at `K*=mI+(M-m)P_0`. Numerically `Q=2.136026834094040`, `x=e^{-6}(Q-1)=0.002815928988`, `x-x^2/2=0.002811964260=23.0356c > c`. **Quantifier/scope:** this is an actual-Wilson lower bound only at fixed spatial `(1,1,1)`, `beta=1`, `T=1`, every cutoff and the full trace-class space; it is not the weak-coupling moving box `T_N=Ns`, `beta_N -> infinity`, and does not refute `(B_tun)`.
7. **Rescaling constants.** `q_{16}=u^8/64=6.9230179388e-5`, `q_{15}=u^{15/2}/64=9.7138354535e-5 < c=1.220703125e-4 < u^7/64=1.3629691567e-4`; `floor(16x) >= 16 floor x` for integer `16`, so factor 16 gives exponent `>=8` while factor 15 fails it at `x=1`; factor 17 gives `>=17/2`. The fixed-`L0` strict margin can be inflated by enlarging the rescaling factor, so it carries no unscaled quantitative obstruction.
8. **`O(864)`.** Literal `864` remains absent from the six seed reports spot-checked.

## 5. Errata list

- **E1 (major, C01-L1/L2).** Refutation of the stated full-class supremum in Section 2; replace by the supported-class theorem of Section 3 and the exact full-class value `+infinity`. The sentence "any nonzero eigenvalue of `R` is an eigenvalue of `P R P`" must be deleted/replaced by the rank argument under `K = P K P`.
- **E2 (C01-L4 log/footer).** The PSD-index certificate log prints `(largest failing T < T_cert: 1)` for both `beta=3/2` and `beta=2`; its own rows show largest failing `T=15` and `T=26`. Thresholds `16` and `27` are correct; only the footer is wrong.
- **E3 (C01-L4 precision/label).** `T_cert(2)=27` has `delta/theta_27^up=1.03705` (`3.7%` margin); uniform scaling of retained eigenvalues by `1+0.001374` (`+0.1374%`) flips `T=27` to failing. The stored `q5 -> q6` change in `theta_27^up` is `~7.3%` (`1.09690e-4 -> 1.17716e-4`). The `+/-1e-10` relative padding is not an enclosure of the quadrature error. Cite `T_cert(2)=27` only as conditional on stored floats, never as a certified enclosure of the exact operator; exact interval quadrature remains `OPEN`.
- **E4 (bibliographic).** A worker claim still quotes `T_cert(2)=30`, `T_cert(1.5)=17`; these are superseded by `27`, `16` (and `T_cert(1)=10`). The live campaign ledger is already updated.
- **E5 (wording).** `beta=1` block-class witness `X_1 >= log(Tr D_{<=1}/c_0^3) > c` is an existence/supremum statement, not a lower bound for every `K` in `0<=K<=e^3 I` (`K=epsilon P_0` gives `X_T=0`). The equality `X_1=log(Tr D_P/lambda_max D_P)` is for `K=e^3 P_N`; full-space `K=e^3 I` gives `log(Tr D/c_0^3) >=` that value.

## 6. Reproduction and closing status

Run `python3 -I checks.py` (Python 3 standard library only; deterministic). It checks, in exact integer/rational arithmetic and 70-digit Decimal brackets: the dimension table `N=1..12`, the closed form and values `d(4,4,4)=65`, `d(20,20,20)=4641`, the full-class counterexamples and the `3x3` proof-flaw witness, the repaired supported-class rank argument, the `beta=1` constants and `Tr D_{<=1}`, the sector tail samples, the `q6` `T_cert` endpoints and the `0.1374%` perturbation threshold, the `q8` `beta=1` `T_cert(1)=10` certificate, the two log-footer discrepancies, the `beta=1` actual-Wilson two-sided constants, the rescaling constants, symmetry parameter counts, and stale-claim flags. Output: `SUMMARY: 49 PASS / 0 FAIL`, `ALL CHECKS PASS`, saved to `checks.log`.

**Final scope.** A finite-dimensional theorem over the full stated block/PSD class is refuted (`sup=+infinity`), and its supported-class repair is proved (`sup=log dim H_N`). Finite-slice `beta~1` tails, symmetry bookkeeping, and the conditional `T_cert` certificates are confirmed within the precision/conditionality limits stated above. Actual 4D SU(2) Wilson `X_N(s)<=1/8192` on the moving tuned box, `(B_tun)`, `(B°)`, `(P)`, Smith `E`, and the mass gap remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
