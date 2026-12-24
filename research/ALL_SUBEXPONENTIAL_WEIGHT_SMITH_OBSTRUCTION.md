# All-subexponential-weight obstruction to Smith's dilation-defect estimate and the sharp admissible-weight ceiling

## Integrator card

**Exact claims / labels.**

1. **Admissible-weight ceiling (`PROVED`, operator algebra).** On a dyadic ray `S_j=2^j S_0` with positive weight `w_j=16^j a_j` and `K(w)=sup_j (1/16)Σ_{m≥0}a_{j+m}/a_j`, finiteness `K(w)<∞` implies, for all `j,m≥0`,
   `a_{j+m}/a_j ≤ max(1,16K(w)-1)`,
   and hence `w(S)/S^4 ≤ max(1,16K(w)-1) w(S_0)/S_0^4` on the whole ray. The constant is sharp for every `K(w)∈[1/16,∞)`; in particular every admissible weight with `K(w)<∞` is at most quartic, and `w(S)/S^4→0` along the ray.
2. **Absolute-log weights (`PROVED`; recertifies the report weighted-ray distinction).** For every `b>0`, the absolute-log weight `w_abs^{(b)}(S)=S^4/[log_2(2S)]^b` satisfies `w_abs^{(b)}(S)≤S^4` for `S≥1`, yet `K(w_abs^{(b)})=∞` on every dyadic ray. For `b>1`, direct critical-box transfer still closes (critical increments are bounded by `C(4/(γ log_2 L))^b K^{-b}`, summable). Thus `K(w)<∞` is **not** the right admissibility class for an obstruction to Smith's estimate; the all-subexponential class is needed.
3. **All-subexponential-weight Smith obstruction (`PROVED` arithmetic applied to the quoted Smith Prop. 4.32 proof constants).** Smith's displayed bound has `C_B(S,h) ≥ C(A_0+2)(1+16S^4) e^{32E_* S^4}` with `C>0`, `A_0+2>0`, `E_*>0`. Let `w(S)>0` be any weight with `log w(S)=o(S^4)` as `S→∞` (this includes every power `S^q`, every absolute-log/curved-log weight, every bounded weight, and every weight with `K(w)<∞`), and let `x_K>0` be any budget with `log(1/x_K)=O(K)` (in particular every geometric `x_K=L^{-γK}`). Then along every growing-box sequence `S_K=L^{(s-1)K}`, `s>1`, and every fixed `d`,
   `C_B(S_K,h) e^{-dK} / (w(S_K) x_K) → ∞`.
   Consequently Smith Prop. 4.32(d) cannot imply any defect/residual bound uniform on growing boxes with such a weight, in particular neither the `(R_p)` branch (`p<4`) nor the log-defect `b>1` branch of `C15-L1`. At a fixed side `S`, Prop. 4.32(d) gives only a cutoff-Cauchy statement with side-dependent constant `C_B(S,h)`; it supplies no seed value and no all-side uniformity.
4. **Sharp boundary of the obstruction (`PROVED`).** To dominate `C_B(S,h)` for all `S`, a weight must grow at least like `S^4 e^{32E_* S^4}` (up to `C(A_0+2)`). Every such superexponential weight `w_c(S)=S^4 e^{cS^4}` (`c>0`) has `K(w_c)=∞` (its dyadic coefficients grow like `e^{c16^j S_0^4}`), and a bound in such a weight is coordinate-vacuous for canonical `o(S^4)` residuals. At `c=32E_*`, the proportion `C_B^{min}/w_c = C(A_0+2)(1+16S^4)` is polynomial, showing the subexponential/exponential-in-`S^4` cut is exact.
5. **Explicit positive canonical witness for the `b>1` branch (`PROVED` identity / `COUNTEREXAMPLE` abstract positive-partition class; specialization of the earlier report/336 construction).** On the ray `S_j=2^j`, putting `δ_j=S_j^4/(j+1)^2` (`b=2`) and `ρ_j=Σ_{m≥0}16^{-(m+1)}δ_{j+m}>0` gives a positive canonical pair with `Tρ=δ`, absolute-log defect bound of exponent `2` with constant `1`, residual saturating `ζ(2)/16` against absolute-log exponent `1` at `S=1`, and `ρ_j/S_j^p→∞` for every `p<4`. Thus the `b>1` branch is a genuine distinct branch and is not reduced to `K(w)<∞`.

**Scope.** Everything above is exact operator algebra on dyadic rays, exact arithmetic, or an estimate-level obstruction tied to the displayed constants of Smith Prop. 4.32. The lower bound is on the displayed proof constants `C_B`, not on the actual Wilson defect. Actual 4D SU(2) Wilson `(R_p)` (`p<4`), log-defect `b>1`, `(R_0)`, `(UPT)`, `(CB0)/(CB1)`, `(UCA)`, the fixed-box seed `E`, and the mass gap all remain **`OPEN`**; no Clay or top-tier/a breakthrough claim.

**Constants.** `16` (dilation factor `2^4`); sharp weight ceiling `max(1,16K(w)-1)` with `K(w)≥1/16`; `1/(16-2^p)` for `p=0,1,2,3` (`1/15,1/14,1/12,1/8`); Smith exponential `32E_*S^4` and prefactor `1+16S^4`; absolute-log critical exponent `b>1`; witness value `ζ(2)/16=π^2/96=0.102808…` (certified partial-sum bracket in checks).

**Files.** `REPORT.md`; `checks.py`; `checks.log` (pure Python 3 stdlib, deterministic, reads no files, **88 PASS / 0 FAIL**); `CLAIM.md`.

**One-line public summary.** The displayed Smith Prop. 4.32 constant grows exponentially in `S^4`, so it cannot yield either `(R_p)` (`p<4`) or the log-defect `b>1` finite-size bound on growing boxes under any subexponential weight (all powers, logs, and all admissible `K(w)<∞` weights); the obstruction is sharp at the exponential-in-`S^4` boundary.

**Opening exploited.** Smith Prop. 4.32 proof-constant lower bound `C_B(S,h)≥C(A_0+2)(1+16S^4)e^{32E_*S^4}` (P0_SMITH §2.1) combined with the report weighted-ray classification. Earlier corpus ruled out power weights `S^p` (`p<4`) only, leaving the `b>1` absolute-log branch, curved-log weights, and direct-transfer weights with `K(w)=∞` uncovered.

**Ledger item moved.** Campaign `C15-L1` (log-defect `b>1` branch and full weight class of the Smith obstruction; `p<4` branch extended from powers to all subexponential weights), with supporting sharp results for `C15-L3` (admissible-weight ceiling and `K(w)=∞` absolute-log distinction) and `C15-L8` (actual-Wilson estimate-level instantiating obstruction).

---

## 1. Setting and notation

Fix a dyadic ray `S_j=2^j S_0` (`j≥0`, `S_0>0`). A positive weight is written `w_j=16^j a_j` with `a_j>0`. The dilation-defect operator on sequences is
`(Tf)_j := 16 f_j - f_{j+1}`,
with right inverse `(T^{-1}g)_j = Σ_{m≥0}16^{-(m+1)}g_{j+m}`. Its exact weighted norm on `X_w={f: sup_j |f_j|/w_j<∞}` is
`K(w) := sup_{j≥0} (1/16) Σ_{m≥0} a_{j+m}/a_j`
(finite iff `T^{-1}:X_w→X_w` is bounded; earlier report Theorem 1 and earlier report Theorem 1). The canonical defect/residual targets are
- `(R_p)`: `|ρ_{N,K}(S)| ≤ C_p S^p x_K` with `x_K=L^{-(a-υ)K}` (`0≤p<4`);
- absolute-log defect `(L_b^D)`: `|D_N(S)-D_K(S)| ≤ C S^4/[log_2(2S)]^b x_K` (`b>0`);
- `D_N-D_K = Tρ_{N,K}` with `G_r=o(S^4)` canonical.

Smith's displayed Prop. 4.32(d) estimate is
`|D_N(h;S)-D_K(h;S)| ≤ C_B(S,h)e^{-dK}`,
with proof-constant lower bound (`P0_SMITH` eq. (2.3), quoted from the raw proof lines)
`C_B(S,h) ≥ C(A_0+2)(1+16S^4)e^{32E_*S^4}`. (`C>0`, `A_0+2>0`, `E_*>0`, `d>0` fixed.)

## 2. Theorem A - sharp admissible-weight ceiling (`PROVED`)

> **Theorem A.** Let `w_j=16^j a_j>0` on a dyadic ray and suppose `K(w)<∞`. Then:
> 1. `K(w)≥1/16`.
> 2. For every `j,m≥0`,
>    `a_{j+m}/a_j ≤ max(1,16K(w)-1)`.
> 3. Consequently `sup_{S on ray} w(S)/S^4 = (1/S_0^4) sup_j a_j ≤ max(1,16K(w)-1) (w(S_0)/S_0^4)`, and `w(S)/S^4→0` along the ray.
> 4. For every `r≥1` the two-point sequence `a_0=1, a_1=r, a_m=0 (m≥2)` has `K=(1+r)/16` and `sup_m a_m/a_0=max(1,r)=max(1,16K-1)`, so the ceiling constant is sharp.

**Proof.** Since the `m=0` term in the defining sum is `a_j/a_j=1`, `16K≥1`. Fix `j,m`. If `m=0`, the ratio is `1`. If `m≥1`, the sum at index `j` includes both `a_j` and `a_{j+m}`, so `(a_j+a_{j+m})/a_j ≤ Σ_{l≥0}a_{j+l}/a_j ≤16K`, i.e. `a_{j+m}/a_j ≤16K-1`. Combining with the `m=0` case gives (2). For (3), `w(S_j)/S_j^4 = 16^j a_j/(16^j S_0^4)=a_j/S_0^4`; apply (2) at `j=0`. Moreover `Σ_{m≥0}a_m≤16K a_0<∞`, so `a_m→0`, giving `w(S)/S^4→0`. The sharpness calculation: for `a=[1,r,0,…]`, the ratios `Σ_{l≥j}a_{j+l}/a_j` equal `1+r` at `j=0` and `1` at `j=1`, so `K=(1+r)/16` for `r≥0`; then `16K-1=r` and `sup_m a_m/a_0=max(1,r)`. ∎

**Remarks.** The familiar power weights `w=S^p` (`p<4`) have `a_j=2^{(p-4)j}`, `K=1/(16-2^p)`, `sup a_j/a_0=1` (attained at `j=0`). All admissible weights hence lie below the quartic scale `S^4`; no weight with `K(w)<∞` can grow faster than `C S^4`. This is the exact reason every admissible weight is subexponential in the sense of Theorem B below.

## 3. Absolute-log weights have `K(w)=∞` yet are genuine transfer weights (`PROVED`)

Let `w_abs^{(b)}(S)=S^4/[log_2(2S)]^b` (`S≥1`, `b>0`). On the ray `S_j=2^j S_0` with `S_0∈[1,2)` put `c=1+log_2 S_0≥1`. Then
`w_abs^{(b)}(S_j)=16^j S_0^4/(j+c)^b`, so `a_j=S_0^4/(j+c)^b`, and
`K_j(w_abs^{(b)}) = (1/16) Σ_{m≥0} ((j+c)/(j+c+m))^b`.
For every fixed `b>0`, retaining `m=0,…,j` and using `(j+c)/(j+c+m) ≥ (j+c)/(2j+c) ≥1/2` gives
`K_j ≥ (1/16)(j+1) 2^{-b} →∞`,
so `K(w_abs^{(b)})=∞` for every `b>0`. On the other hand `log_2(2S)≥1` for `S≥1`, so `w_abs^{(b)}(S)≤S^4` for every `b>0`.

For `b>1`, direct critical-box transfer nevertheless closes: at `S_K=L^{γK/4}` (`S_K^4 x_K=1`), an absolute-log defect bound gives critical increments `|D_{K+1}(S_K)-D_K(S_K)| ≤ C_D/[log_2(2S_K)]^b ≤ C_D(4/(γ log_2 L))^b K^{-b}`, whose sum over `K` converges iff `b>1` (earlier report Theorem 3). Hence `K(w)<∞` is sufficient but not necessary for a useful weight in transfer; an obstruction to Smith's estimate must cover the whole subexponential class, not only `K(w)<∞`. Theorem B does so.

## 4. Theorem B - all-subexponential Smith obstruction (`PROVED` arithmetic on the quoted Smith bound)

> **Theorem B.** Assume the displayed Smith Prop. 4.32 proof-constant lower bound `C_B(S,h) ≥ C(A_0+2)(1+16S^4)e^{32E_*S^4}` with `C>0`, `A_0+2>0`, `E_*>0`. Let `w:(0,∞)→(0,∞)` satisfy `log w(S)=o(S^4)` as `S→∞`. Let `S_K=L^{(s-1)K}` with `L≥2`, `s>1`, and let `x_K>0` satisfy `log(1/x_K)=O(K)`. Then for every fixed `d∈R`,
> `C_B(S_K,h) e^{-dK} / (w(S_K)x_K) → ∞` as `K→∞`.
> In particular, Smith Prop. 4.32(d) cannot yield a bound `|D_N-D_K|≤C w(S)x_K` holding for all `K,N≥K,S` on growing boxes, for any subexponential weight `w` (including `S^p` for all finite `p`, every absolute-log weight `b>0`, every curved-log weight, every bounded weight, and every `K(w)<∞` weight).

**Proof.** Take logarithms of the quotient. Using `C_B≥C(A_0+2)(1+16S^4)e^{32E_*S^4}`,
`log(C_B e^{-dK}/(w x_K)) ≥ const + log(1+16S_K^4) + 32E_*S_K^4 - log w(S_K) - dK + log(1/x_K)`.
Now `S_K=L^{(s-1)K}` satisfies `S_K^4=L^{4(s-1)K}`, exponential in `K`. Hence:
- `log(1+16S_K^4)=O(log S_K)=o(S_K^4)`;
- `log w(S_K)=o(S_K^4)` by hypothesis;
- `dK=O(K)=o(S_K^4)`;
- `log(1/x_K)=O(K)=o(S_K^4)`.
The unique leading term is `32E_*S_K^4→+∞`, so the logarithm tends to `+∞` and the quotient tends to `+∞`. ∎

**Consequences.**
1. For `w(S)=S^p` (`0≤p<4`) this recovers and strengthens the `p<4` obstruction; for `w=S^4/[log_2(2S)]^b` (`b>1` or any `b>0`) it proves the formerly uncovered **log-defect `b>1`** branch cannot follow from Prop. 4.32(d). For every `K(w)<∞`, Theorem A gives `w(S)≤C S^4`, so `log w=o(S^4)` automatically.
2. At a fixed side `S`, Prop. 4.32(d) does give `|D_N(S)-D_K(S)|≤C_B(S,h)e^{-dK}`. This is a genuine cutoff-Cauchy statement with a side-dependent constant; it gives neither uniform bounds in growing `S` nor the smallness of the fixed-box limit (the seed `E`). At fixed `S`, if one only wants a rate `e^{-dK}`, the constant `C_B(S,h)` may be divided by `w(S)` and is finite for that fixed `S`; the failure is exactly the growing-box uniformity quantified in Theorem B.
3. The statement is an obstruction to deriving `(R_p)`/log-defect `b>1` from the displayed Smith proof constants. It does not assert that the actual Wilson defect violates any such bound; actual Wilson remains `OPEN`.

## 5. Sharp boundary: superexponential weights (`PROVED`)

Theorem B's hypothesis `log w=o(S^4)` is sharp. If `w_c(S)=S^4 e^{cS^4}` with `c>0`, then on a dyadic ray `S_j=2^j S_0`:
`a_j = w_c(S_j)/16^j = S_0^4 e^{c16^j S_0^4}`,
so `a_{j+1}/a_j = exp(c(16^{j+1}-16^j)S_0^4)=exp(15c16^j S_0^4)→∞`; even the `m=1` term of the defining sum diverges, hence `K(w_c)=∞` for every `c>0`. Moreover at `c=32E_*`,
`C_B(S,h) ≥ C(A_0+2)(1+16S^4)e^{32E_*S^4} = C(A_0+2)(1+16S^4) w_{32E_*}(S)/S^4`, so `C_B/w_{32E_*}=C(A_0+2)(1+16S^4)` is only polynomial. Thus:
- every subexponential weight is beaten by `C_B` (Theorem B);
- the first weights that can dominate `C_B` are exponential in `S^4`, and every such weight has `K(w_c)=∞`;
- at such a weight a canonical residual bound `|ρ|≤C w(S)x_K` is vacuous relative to the defining canonical scale `ρ=o(S^4)`, since `w(S)/S^4=e^{cS^4}→∞`.

This sharpens the `K(w)<∞` / power-weight discussion to the exact boundary of the Smith argument.

## 6. Positive canonical witness for the `b>1` branch (specialization of earlier report/336)

Let `b=2`, `S_j=2^j` and `δ_j=S_j^4/(j+1)^2=16^j/(j+1)^2=w_abs^{(2)}(S_j)`. Define
`ρ_j := Σ_{m≥0} 16^{-(m+1)} δ_{j+m} = 16^{j-1} Σ_{n≥j+1} n^{-2} >0`.
Then:
- `(Tρ)_j=16ρ_j-ρ_{j+1}=δ_j` by telescoping, and `ρ_j>0`;
- `ρ_j/16^j = (1/16)Σ_{n≥j+1}n^{-2}→0`, so `ρ=o(S^4)` is canonical;
- setting `Z_1(S_j)=e^{ρ_j}` on the ray and `Z_1(S)=1` elsewhere, `Z_0≡1`, `F_0=F_1=0`, gives a positive canonical pair with `G_1-G_0=ρ` and defect `D_1-D_0=δ`;
- the absolute-log defect bound `|D_1-D_0|≤w_abs^{(2)}(S)` holds with constant `1` (exact on the ray, `0` elsewhere);
- against the absolute-log residual weight exponent `1`, `ρ_j/w_abs^{(1)}(S_j) = h(j+1)/16` with `h(n)=nΣ_{k≥n}k^{-2}` decreasing from `h(1)=ζ(2)` to `1`; the supremum is `ζ(2)/16=π^2/96=0.102808…`, attained at `j=0`;
- for every `p<4`, `ρ_j/S_j^p ≥ 2^{j(4-p)-4}/(j+1)^2 →∞`, so every `(R_p)` (`p<4`) fails, while `(R_4)` holds with constant `ζ(2)/16`.

Thus the `b>1` absolute-log branch can hold in a positive canonical model while all `p<4` power bounds fail, and its weight has `K=∞`. This is why the all-subexponential formulation of Theorem B (rather than an admissible-`K`-only statement) is the precise answer to `C15-L1`.

## 7. Ledger status and consumer consequences

| Ledger item | Claim moved | Status |
|---|---|---|
| `C15-L1` | Actual-Wilson `(R_p)` `p<4` or log-defect `b>1`: no displayed Smith/Bałaban input supplies either branch; the Smith `C_B` lower bound beats **every** subexponential weight, including all `b>1` log weights, all curved-log weights, all `K(w)<∞` weights, on growing boxes | `PROVED` estimate-level obstruction; actual Wilson **`OPEN`** |
| `C15-L3` | Sharp admissible-weight ceiling `max(1,16K-1)` on dyadic rays; absolute-log weights have `K=∞` despite `w≤S^4`; subexponential/exponential-in-`S^4` cut sharp | `PROVED` |
| `C15-L8` | Actual-Wilson instantiation via Smith Prop. 4.32(d) is obstructed uniformly in growing side, not only for powers `p<4`; fixed-side Cauchy remains only a side-dependent `REF`-type statement, no seed `E` | `PROVED` obstruction / actual Wilson **`OPEN`** |

**Consumer notes.** Any future Wilson proof of `(R_p)` (`p<4`) or absolute-log `b>1` must use an estimate strictly stronger than the displayed Smith Prop. 4.32 constants (e.g. a uniform polymer/KP response such as `(UPT)`, or an independent direct seed), and cannot obtain the bound by dividing `C_B(S,h)` by any polynomial, logarithmic, curved-log, or `K(w)<∞` weight on growing boxes. Fixed-box seed `E` remains an independent missing input; fixed-`S` Cauchy from Prop. 4.32(d) does not bound the limit value `D_∞(ℓ_0)`.

## 8. Certified checks and reproducibility

`python3 checks.py` (pure Python 3 stdlib: `fractions`, `math`; deterministic; reads no files) prints **SUMMARY: PASS=88 FAIL=0**; `checks.log` records the full output. Sections:
- `S1` (32 checks): exact `K` values and sharp ceiling for `p=0..3`, finite sequences attaining `max(1,16K-1)`, rational sequences, geometric closed forms.
- `S2` (12 checks): exact lower bounds `K_j(w_abs^{(b)})≥(j+1)2^{-b}/16` strictly growing to `>1` by `j=1000` for `b=1..4`; `w_abs^{(b)}/S^4≤1`.
- `S3` (21 checks): rational Taylor lower bounds for `exp(32S^4)` at growing boxes `S_K=3^K` and `L^{(s-1)K}`, proving the Smith quotient dominates polynomial/base factors and exponential-in-`K` budgets; pointwise `w_log≤S^4`.
- `S4` (9 checks): exact cancellation `C_B^{min}/w_{32E_*}=C(A_0+2)(1+16S^4)`; `K(w_c)=∞` via exact `exp` lower bounds; superexponential exponent growth.
- `S5` (14 checks): exact positive finite-horizon solution of `Tρ=δ` for `b=2` (`j=0..60`), positivity, `ζ(2)` partial-sum rational bracket `1.628<Σ_{n=1}^{61}n^{-2}<1.65`, monotone ratio, and exact lower-bound divergence for `p=0,1,2,3`.

All transcendental comparisons use exact rational Taylor lower bounds; no floating-point trust is used in any assertion. No external source was copied; the only quoted input is the internal audited extract of Smith Prop. 4.32 in `P0_SMITH` §2.1. All actual-Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
