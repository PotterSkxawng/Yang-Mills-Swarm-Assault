# report - Campaign C06 X1 Red-Team: certified adaptive truncation, exact multi-plaquette obstruction, and repaired positivity certificates

**Slot:** report (Campaign C06, X1 adversarial/red-team 1) · **Wave:** report
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; every result below is single-plaquette, product-model, finite-algebra, or interval-certificate scope, not an actual 4D SU(2) Wilson proof (that remains `OPEN`).

---

## 0. Verdict

1. **`PROVED` - exact tensor-product truncation norm and a volume-nonuniformity counterexample.** For `P` independent SU(2) Wilson plaquettes, product density `Q=q^{⊗P}`, per-plaquette truncation `Q_N=q_N^{⊗P}`, the exact dual norm of `E_Q−E_{Q_N}` on class functions `L²` is
   \[
   \eta_{N,P}(\beta)^2=A(\beta)^P-(A(\beta)-\eta_N(\beta)^2)^P,\qquad
   A(\beta)=\|q_\beta\|_2^2=\frac{\beta I_1(2\beta)}{4I_1(\beta)^2}>1 .
   \]
   Hence for fixed `N`, `η_{N,P} ~ sqrt(P) A^{(P-1)/2} η_N` grows exponentially in `P` (not volume-uniform): at `β=10,N=22`, `η_22=2.35e−9` but `η_{22,16}=5.852649` (`>1`) and `η_{22,24}=3.512e5`; the first `P` with `η_{22,P}>1` is `P=15`. No single-plaquette additive Lemma T tensorizes to a fixed-`N` volume-uniform bound; worst-case `N` must grow at least linearly in `P` (`N` increment `~(P log A)/(2 asinh α_*)`).
2. **`PROVED-CONDITIONAL` (on report uniform Debye Lemma 1) - tuned two-loop tower additive schedule.** Along `β_s=4+4A_loop s+o(1)`, `n_s=2^{s+1}`, `A_loop=11 log2/(12π²)`, target `η_N≤c/n_s^p` needs `N_s/s→4A_loop α_p`, where `φ(α_p)=p·3π²/11`, `φ(α)=1+α asinh α−√(1+α²)`: `α_1=2.658820613962…`, `α_2=4.060739002763…`, slopes `0.684677700347` (`p=1`) and `1.045688237679` (`p=2`). `N_pos` (slope `0.575132808568`) gives only `η~n_s^{−0.743022}` and fails both targets; multiplicative `δ_N` slopes from report are `0.959566608290` / `1.278664885250`, so the additive bound saves `~0.24-0.28` slope but is **not** uniform at `N_pos`.
3. **`PROVED` via exact-rational Bernstein subdivision - closures of report OPEN positivity items.** `q_10(5)>0` and `q_44(20)>0` globally on `[−1,1]` (certified with 4 and 6 subintervals, exact `Fraction` coefficient bounds, min Bernstein lower bounds `4.48e−4` and `2.68e−16`), together with certified negative dyadic witnesses for every `m<N_pos`: therefore **`N_pos(5)=10` and `N_pos(20)=44` are `PROVED`**. Also independently re-certified `N_pos(10)=22` (`δ_22(10)<0.84038053<1`, 21/21 negative witnesses).
4. **`COUNTEREXAMPLE` / errata to report.** (a) The intermediate upper bound `λ_N≤(1+ε/β0)λ+ε/β0` in report §3.5 is **false**: `b=1,b_N=9/10,a=1,a_N=11/10,β0=λ=1` gives `λ_N=11/9=1.2222>6/5`. The final bound `|λ_N−λ|≤(λ+1)ε/(β0−ε)` is valid and sharp (equality in this example). (b) report's `run_certify.py` is not fully outward-rounded: line 244 `Decimal(1)-qbound.lo` and line 253 `eb.hi*cN1.hi*geom.hi` execute in the default 28-digit `ROUND_HALF_EVEN` context. The margins (`~0.16-0.46`) make the registered thresholds survive; our independent outward-rounded engine reproduces them.
5. **Engine delivered:** pure-stdlib `engine.py` (directed-rounding Decimal interval arithmetic, positive-series Bessel enclosures with geometric tail, `η_N`/`δ_N` majorants, exact-`Fraction` Bernstein subdivision, fixed-point sign evaluation), `certify_pos.py`, `redteam_numbers.py`, `audit_claims.py`, and logs.

---

## 1. Exact multi-plaquette theorem and proof

Let `q(θ)=e^{βcosθ}/c_0=Σ_{n≥0}(n+1)r_nχ_n`, `r_n=I_{n+1}/I_1`, `∫χ_mχ_n dg=δ_mn`. For `P≥1`, `Q=⊗_{i=1}^P q`, `Q_N=⊗ q_N`.

**Theorem 1 (`PROVED`).** On the `P`-fold class-function `L²` space,
`E_Q[f]=Σ_{n∈N_0^P} (∏(n_i+1)r_{n_i}) f_n`, `E_{Q_N}[f]=Σ_{max n_i≤N}(∏(n_i+1)r_{n_i})f_n`, so
\[
\|E_Q-E_{Q_N}\|_{(L^2)^*}^2
=\sum_{n:\,\max n_i>N}\prod_{i=1}^P (n_i+1)^2r_{n_i}^2
=\Bigl(\sum_{n\ge0}(n+1)^2r_n^2\Bigr)^P-\Bigl(\sum_{n=0}^N(n+1)^2r_n^2\Bigr)^P
=A(\beta)^P-(A(\beta)-\eta_N^2)^P.
\]
*Proof:* orthonormal tensor-product characters; the dual norm of a diagonal functional with coefficients `c_n` on an orthonormal basis is `(Σ|c_n|²)^{1/2}`, attained by the normalized tail vector. `A=Σ_{n≥0}(n+1)²r_n²=∫q²dg`. Using `∫e^{2βcosθ}dg=I_1(2β)/β` and `c_0=2I_1(β)/β` gives `A=βI_1(2β)/(4I_1(β)²)`. `A>1` strictly because `q` is nonconstant and `∫q=1` (Cauchy-Schwarz). ∎

**Polynomial exactness:** `E_{Q_N}[χ_{n_1}⊗…⊗χ_{n_P}]=∏(n_i+1)r_{n_i}` exactly whenever `max n_i≤N`, and `0` otherwise; in particular all character moments (all class polynomials) of per-plaquette degree `≤N` are exact under `Q_N`, independent of positivity. **Consequence (`COUNTEREXAMPLE`):** fixed-`N` volume-uniform additive control fails already for the independent-plaquette model. Exact numbers (`redteam_numbers.log`): `β=10: A=14.877316734850` (matches direct character sum n≤80); `η_22=2.35157e−9` gives `η_{22,P}=2.35e−9, 1.28e−8, 2.70e−7, 8.45e−5, 2.29e−2, 5.85, 3.51e5` at `P=1,2,4,8,12,16,24`. `β=20: A=40.7989183454`; `β=50: A=158.4578882475`.

---

## 2. Tuned two-loop tower theorem

Let `φ(α)=1+α asinh α−√(1+α²)`, strictly increasing with `φ(0)=0`, `φ(α_*)=2` (`α_*=2.233423063746…`). From report Lemma 1 (uniform Debye), on any compact `α∈[α_-,α_+]`, `r_{N+1}=e^{β(g(α)−1)}(1+α²)^{−1/4}(1+O(β^{−1}))`, `g=1−φ`; the geometric majorant and first term give `β r_{N+1} ≲ η_N ≲ β r_{N+1}` up to `β`-powers (`log η_N=−βφ(α)+O(log β)`).

**Theorem 2 (`PROVED-CONDITIONAL` on report Lemma 1).** Along `β_s=4+4A_loop s+o(1)`, `n_s=2^{s+1}`, the minimal `N` with `η_N(β_s)≤c n_s^{−p}` (`p>0`, fixed `c>0`) satisfies `N_s/s→4A_loop α_p`, where `α_p` is the unique root of `φ(α_p)=p·3π²/11`. In particular for `p=1`: `α_1=2.658820613962…`, slope `0.684677700347`; for `p=2`: `α_2=4.060739002763…`, slope `1.045688237679`. At `N=N_pos(β_s)` one has `α→α_*=2.2334…`, `log η_{N_pos}~−2β_s`, so `η_{N_pos}~n_s^{−8A_loop/log2}=n_s^{−0.743022}`, which fails `O(1/n_s)` and `o(1/n_s)`. Constant target `η_N≤x_*` is still dominated by positivity `N_pos` (`η_{N_pos}` is exponentially small) - the report fixed-`β` statement survives only there. *Proof:* substitute `β_s` and `N≈αβ_s` into `log η_N≈−β_sφ(α)+O(log β_s)`; threshold equality gives `4A_loop φ(α)=p log2`, i.e. `φ(α)=p log2/(4A_loop)=p·3π²/11`. ∎

---

## 3. Certified strict thresholds (`PROVED`)

`certify_pos.py` uses `engine.py`: Bessel `I_n(β)` intervals from the positive power series with positive geometric tail (directed Decimal rounding, 140 digits), `r_n=I_{n+1}/I_1`, exact `Fraction` intervals, and exact rational degree-`N` Bernstein coefficients on adaptive half-splits of `[−1,1]`. A polynomial whose degree-`N` Bernstein coefficients are all positive is positive on the interval; the coefficients are linear in the `r_n`, so outward `Fraction` bounds decide signs rigorously. Negative witnesses use outward integer fixed-point evaluation at dyadic `x=X/2^{420}`.

| `β` | `N_pos` | positivity certificate | `δ_N` upper | negative witnesses |
|---:|---:|---|---:|---|
| 5 | 10 | `q_10>0`, Bernstein 4 leaves, min lower `4.48e−4` | `2.2566>1` (not used) | 9/9 certified |
| 10 | 22 | `q_22>0`, Bernstein 4 leaves, min `4.23e−8` | `0.84038053<1` | 21/21 certified |
| 20 | 44 | `q_44>0`, Bernstein 6 leaves, min `2.68e−16` | `1.9375>1` (not used) | 43/43 certified |

This closes report §4's explicit OPEN items (`q_10(5)>0`, `q_44(20)>0`) and upgrades `N_pos(5)=10`, `N_pos(20)=44` to `PROVED`; `δ_44(20)≤1.937504` and `δ_10(5)≤2.256587` are rigorous. `cert_5_10.log`, `cert_10_22.log`, `cert_20_44.log` contain leaf intervals and tightest witnesses (e.g. `q_42(−0.994783057851)≤−2.14e−15`, `q_43(−1)≤−2.26e−15`).

---

## 4. Red-team audit of report / inherited claims

1. **Lemma T intermediate inequality (`COUNTEREXAMPLE`).** report §3.5 claims `λ_N≤(1+ε/β0)λ+ε/β0`; proof actually gives `λ+(λ+1)ε/(β0−ε)`. One-dimensional witness `β0=λ=1, ε=1/10, a=1,b=1,a_N=11/10,b_N=9/10`: `λ_N=11/9=1.2222…>6/5`. The lower bound `(λ−ε/β0)/(1+ε/β0)` and final `|λ_N−λ|≤(λ+1)ε/(β0−ε)` remain valid; the latter is attained with equality. Repair the displayed intermediate inequality.
2. **Rounding defect (`ERRATUM`).** In `the working archive`, line 244 `Decimal(1) - qbound.lo` and line 253 `eb.hi * cN1.hi * geom.hi` use the default Decimal context (28 digits, `ROUND_HALF_EVEN`), not outward rounding; line 253 also multiplies without directed rounding. Our `audit_claims.py` shows the raw product has 28 digits vs 77 at working precision. Because `delta` margins are `≥0.16` these defects do not change the three registered thresholds; repaired independent enclosures are above (`0.84038053` at β=10; also `δ_22<0.840381` and `δ_112,δ_224` margins `0.357,0.456`).
3. **`η_N` vs `δ_N` comparison clarified.** At `N_pos`, `δ_N~O(1)` while `η_N²~e^{−4β}`; the ratio `δ_N/η_N²` is genuinely exponential (`1.48e17` at β=10,N=22), not a dimensional artifact. But fixed-`β` "resolves every `n≤4096`" does not imply tuned-tower resolution (Theorem 2): at `N_pos` along the two-loop tower `η~n^{−0.743}`.
4. **Inherited valid claims confirmed:** Lemma A exact `L²` dual norm `η_N`; geometric majorants for `η_N` and `δ_N` (`engine.py` gives `η_22(10)≤2.36003e−9`, `δ_22(10)≤0.84038053`); `N_pos(10)=22`, `(50)=112`, `(100)=224` quoted as report interval-certified with the caveat above; character orthonormality verified exactly for `U_mU_n` (`m,n≤3`); `A` identity verified against direct character sum.

---

## 5. Consumer bridge (C02/C05/C09) and scope

- **C02/C09:** use `engine.py` `certificate_bernstein_positive` + `qN_sign_fixed` for certified truncation positivity; use Theorem 1 to quantify multi-plaquette tensorization error before applying single-plaquette Lemma T; use corrected `|λ_N−λ|` constant.
- **C05:** tuned-box transfer ratios inherit the single-plaquette tail `η_N` only conditionally; along the tuned tower use slopes `0.6846777` (`O(1/n)` target) and `1.0456882` (`o(1/n)`), not `N_pos` alone; fixed-`β` `N_pos` is valid only for constant targets.
- **Open:** actual 4D SU(2) Wilson volume-uniform additive truncation lemma for coupled/non-Wilson intermediate laws; `B°`/tuned-box; exact `N_pos(β)` Debye error proof; global positivity certificates for remaining `N_pos` values not covered here collide with open Debye/positivity work.

## 6. Files / reproduction

`engine.py` (`python3 engine.py`), `redteam_numbers.py` → `redteam_numbers.log`, `certify_pos.py` → `cert_5_10.log`, `cert_10_22.log`, `cert_20_44.log`, `audit_claims.py` → `audit_claims.log`. All pure Python 3 stdlib, deterministic, no shared-file/the public repository edits. Inherited credits: report (Debye Lemma 1, `N_pos` asymptotics), report (additive Lemma A/B, thresholds, schedules), report (Bessel CF majorant/errata), report/044/045 (`N_pos` table), `research/CHAR_RG_PROOF.md`.

**Final labels:** Theorem 1 and polynomial exactness: `PROVED`; volume non-uniformity example: `COUNTEREXAMPLE`; Theorem 2: `PROVED-CONDITIONAL` on uniform Debye Lemma 1; certificates `N_pos(5)=10`, `N_pos(10)=22`, `N_pos(20)=44`: `PROVED`; report intermediate-inequality counterexample: `COUNTEREXAMPLE`; rounding defect: `ERRATUM` (threshold conclusions survive); actual 4D SU(2) Wilson volume-uniform additive truncation/tuned-box/mass gap: `OPEN`. Published candidate submitted via `the release process/submit_public.py --wave report --slot report`; integrator owns review/commit.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
