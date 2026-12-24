# Sharpened finite-torus (H1) corridor, exact finite-volume ceiling, and the A′/consumer Smith-rate threshold

## Integrator card

- **Claims / labels:** (i) exact sharpened column-sum threshold `L^4 <= (1-h)/(12 K_b^2) + 1/4` for the Cor. 165/166 route - `PROVED` elementary algebra from quoted bounds; (ii) clean rational corollary (`h <= 7/45`, `L^4 <= 1/4 + 19/(270 K_b^2)`) under `eta <= 1/4`, `40 B_W^2 eta <= 1` - `PROVED`; (iii) certified exact integer tables `k=12..16`, `beta_W=k+2` and `beta_W=0` - `PROVED` (exact `Fraction`/integer certificates, 66 PASS / 0 FAIL); (iv) exact finite-volume ceiling `c > 1/3` above `L_max` and largest integer `beta_W` at `L=8` - `PROVED` algebra + certified; (v) exact threshold `K_1^crit in (0.236654505273, 0.236654505320)` for the repaired consumer to beat the Smith rate - `PROVED` by exact rational product/tail certificates; (vi) all-tori `(H1)`, `(H2)_diag`, existence/nontriviality/regularity of a diagonal limit, actual Wilson `(M1)-(M4)`, mass gap - remain `OPEN`.
- **Scope:** SU(2) straight-path block-variable law bounds consumed by the finite-torus column-sum route; exact conditional consumer arithmetic. No actual 4D SU(2) Wilson theorem, no continuum mass gap, no Clay claim. Finite-dimensional/β=0 remarks are explicit scope checks, not Wilson proofs.
- **Constants:** `b=2^k`, `B_W=6 beta_W`, `q=4 beta_W/(4 beta_W+1)`, `eta=48(1+B_W)^2 q^{b-4}`, `K_b=B_W eta/(1-eta)`, `h=B_W(B_W+1)eta/(1-eta)+K_b^2`; exact ceiling `L^4_max=(1-h)/(12K_b^2)+1/4`; Smith rate `g=ln(3425/3416)`, repaired target `varpi_req=16 e^2 g`; literal Cor. 102 ceiling `8/(625e^2) < g`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (66 PASS / 0 FAIL; pure Python 3 stdlib, deterministic; `explore.py`/`explore.log` exploratory only, no certified claim uses them).
- **One-line public summary:** Exact rational optimization sharpens the finite-torus `(H1)` SU(2) range by an order of magnitude, certifies where the entrywise proof stops, and brackets the exact rate threshold where the repaired consumer overtakes the Smith direct-chain rate.
- **Opening exploited:** the finite-torus `(H1)` range and `96 L^4 B_W^2 eta^2 <= 1` simplification recorded in the `(H1)` survey (`research/H1_PROBE.md` §3.1) from quoted Cor. 165/166 and Prop. 168, plus the sharp exact dyadic product optimizer of the wave-38 SDPI Gram reports.
- **Ledger item moved:** Coarse `(H1)` all tori and `A′` diagonal limit, regularity, and nontriviality (with related `(M1)-(M4)` scope). The finite-torus corridor and ceiling are now exact and certified; all-tori `(H1)` and the `A′` side inputs are still `OPEN`, with a certified consumer budget threshold added.

---

## 1. Exact sharpened finite-torus `(H1)` corridor

Work in the setting of the quoted Cor. 165/166 (SU(2) Wilson measure on `Lambda_{bL}`, straight-path map to block variables on `Lambda_L`, `b=2^k`). With `B_W=6 beta_W`, `q=4 beta_W/(4 beta_W+1)=2B_W/(2B_W+3)`, and `m=b-4`:

\[
\eta=48(1+B_W)^2 q^{b-4},\qquad K_b=\frac{B_W\eta}{1-\eta},\qquad
h=\frac{B_W(B_W+1)\eta}{1-\eta}+K_b^2 .
\]

Theorem 164 / the proof of Theorem 161 give `|d^2H^c| <= h` and off-diagonal coefficients `J_{ej} <= K_b^2`; Lemma 126 gives `C_{ej} <= K_b^2/(1-h)` for `e != j`. Summing over the `4L^4-1` coarse links `e != j` yields

\[
c_{\mu^c}\le \frac{(4L^4-1)K_b^2}{1-h}.
\]

Corollary 165 requires `c_{\mu^c} <= 1/3`. **Exact threshold (`PROVED`):** for `h<1`,

\[
\frac{(4L^4-1)K_b^2}{1-h}\le \frac13
\quad\Longleftrightarrow\quad
\boxed{\ L^4\le \frac{1-h}{12K_b^2}+\frac14\ } .
\tag{1}
\]

No inequality other than exact cross-multiplication is used. The earlier `96 L^4 B_W^2 eta^2 <= 1` bound is valid but discards the factors `(1-eta)^{-2}`, `1/(1-h)`, and the exact `4L^4-1` count.

**Clean rational corollary (`PROVED`).** If `0<eta<=1/4` and `B_W^2 eta<=1/40` (i.e. `40 B_W^2 eta<=1`), then
`(eta B_W^2)/(1-eta) <= (4/3)/40 = 1/30`, `K_b^2 = (eta)(B_W^2 eta)/(1-eta)^2 <= (1/4)(1/40)(16/9) = 1/90`, and `B_W eta/(1-eta) <= 1/9` (since `(1/9)^2 >= 1/90`), hence

\[
h\le \frac1{30}+\frac19+\frac1{90}=\frac7{45}<\frac12,\qquad 1-h\ge\frac{38}{45},
\]
and therefore `BP(n,1/2)` holds for every `n>=2` and even `L>=2n+4` with

\[
L^4\le \frac14+\frac{19}{270K_b^2}.
\tag{2}
\]

At `eta=1/4` this improves the constant of the earlier `96`-bound by the factor `0.07037/0.01042 ≈ 6.75` in `L^4` (about `1.61` in `L`), before using the exact `(1-h)/(12K_b^2)` form.

### 1.1 Certified table at the quoted tuning `beta_W=k+2` (`k=12..16`)

Each row is certified in `checks.py` (`S1`): exact `a^4 Q <= P < (a+1)^4 Q` for `L^4_max=P/Q`, `c(L_max_even) <= 1/3`, `c(L_max_even+2) > 1/3`, and `L_max_even^(17k) > 3^(2^k)` (since `e<3`, this certifies `L_max_even > e^{2^k/(17k)}`). Logs are `NUMERICAL` for readability only.

| `k` | `beta_W=k+2` | `log10 eta` | `log10 K_b` | `log10 h` | `log10 L^4_max` | `L_max_even` | `ln L_max` | `2^k/(17k)` |
|---:|---:|---:|---:|---:|---:|---|---:|---:|
| 12 | 14 | -25.914 | -23.99 | -22.061 | 46.90 | `531223100504` | 27.00 | 20.08 |
| 13 | 15 | -53.179 | -51.22 | -49.266 | 101.37 | `22006292755870196081688568` | 58.35 | 37.07 |
| 14 | 16 | -104.638 | -102.66 | -100.669 | 204.23 | `1143090711974450854246599320345320365382900340099630` | 117.57 | 68.84 |
| 15 | 17 | -202.023 | -200.01 | -198.001 | 398.95 | `5460636445863110547571008388516561346075819165156616021140144063493639862240367779046838926461109004` | 229.65 | 128.50 |
| 16 | 18 | -386.804 | -384.77 | -382.734 | 768.46 | `1305275943743480330493142990280151207062346685367074934973995868455184788098914984287892188220991318879643112052189886083530226840257707930131538306951823085646166092333768938936498596069579436` | 442.36 | 240.94 |

At `k=12` the certified even side `L_max_even` is `5.312e11` versus `e^{4096/204}=5.25e8` (about `1012x` larger); at `k=16` it is `10^192.1` versus `e^240.94=10^104.6`. Asymptotically, `eta^{-1/2} ≍ exp((b-4)/(8 beta_W))`, so at `beta_W=k+2` the log-range coefficient is `1/8` instead of `1/17` (factor `2.125` in exponent), and the exact finite-`k` certificates confirm this beyond the leading term.

### 1.2 Exact finite-volume ceiling and the `beta_W=0` row

For fixed `k, beta_W`, (1) fails strictly above `L^4_max`: `S1` certifies `c(L_max_even+2)>1/3` exactly. Thus the entrywise column-sum proof cannot establish `BP(n,1/2)` on any even `L` above `L_max_even`; this is a finite-volume ceiling for the proof route, not a proof that `BP` itself fails. `L_max` is finite at each fixed `k` and grows faster than every power of `2^k`.

At `beta_W=0`, `q=0`, so `eta=K_b=h=0` and `c=0` for every `L` (`S2`, exact). Hence the same column-sum bound gives `BP(n,1/2)` on **all tori** at zero coupling. This is consistent with product Haar, and it isolates a scope point for the diagonal-limit side: the zero-coupling diagonal sequence satisfies `BP(n_0,1/2)` on every torus but its bounded-observable continuum limit is trivial (bounded gauge-invariant smeared fields have variance `O(a_k^4) -> 0`). Therefore `(H1)`/BP does not imply Def.-44 nontriviality; the latter remains a separate hypothesis (`OPEN` for tuned Wilson).

### 1.3 Exact integer `beta_W` ceiling at the minimal torus `L=8` (`n=2`)

`eta` is strictly increasing in `beta_W>=0` (both `48(1+6beta_W)^2` and `q` increase), hence `K_b`, `h`, and `c(8)` increase while `h<1`; the feasible set is downward closed. `checks.py` (`S3`) finds the boundary by a float scan and certifies the last feasible and first infeasible integer exactly.

| `k` | exact `beta_max(L=8)` | clean-lemma `beta_max` | quoted `beta_W<=k+2` |
|---:|---:|---:|---:|
| 12 | 38 | 35 | 14 |
| 13 | 72 | 65 | 15 |
| 14 | 133 | 120 | 16 |
| 15 | 247 | 224 | 17 |
| 16 | 460 | 421 | 18 |

Thus the exact column-sum route allows a much larger coupling than `k+2` at `L=8`; for `L` near `L_max` the admissible coupling is correspondingly smaller, and the quoted `k+2` tuning is safely interior (`h` exponentially tiny).

---

## 2. Diagonal corridor and the `A′` side inputs

- **Diagonal choice (`PROVED-CONDITIONAL` on quoted Cor. 165/166):** choosing one even `L_{0,k}` per `k` with `8 <= L_{0,k} <= L_max_even(k,k+2)` (e.g. `L_{0,k}` = the certified `L_max_even` above) gives `BP(n_0,1/2)` on the coarsest block law of the single coarse torus `Lambda_{L_{0,k}}`, with `L_{0,k}->infinity`. This avoids the all-`L` `(H1)` quantifier at the price of `(H2)_diag` on the same diagonal tori and a finite-torus transfer-gap lemma; both remain `OPEN`.
- **All tori remains `OPEN`:** the exact ceiling of §1.2 shows that the entrywise covariance bound of Prop. 168 cannot be summed uniformly in `L` at fixed `k`; a collective decay/summability input is still missing.
- **Existence / nontriviality / regularity of the Def.-44 diagonal limit:** not implied by `(H1)` or by diagonal `BP`. The `beta_W=0` row is an exact example with BP on all tori and a trivial bounded-field limit; the finite-dimensional growing-space slow-mode witness (recorded in the campaign survey `M3_PROBE` §4.1) shows decay of a fixed observable family does not give an operator-level transfer gap, so Theorem A′'s bounded-`Z_k` or B2's AC hypothesis cannot be dropped. These remain `OPEN` for actual tuned Wilson.

---

## 3. Exact `A′` consumer budget: where the repaired constant overtakes the Smith rate

Under the repaired Theorem A′/B2 consumer, `m_*^{imp}=varpi/(16e^2 ell)`. At `n_0=2, ell=2, K_0=0, a=0` and `K_1` in the boundary branch (`m=1, u=2`, optimal for `0<K_1<K_1^{*,ex}=0.59417...`), the exact optimized rate is

\[
\Phi_b(K_1)=\frac{1}{2}\prod_{l\ge0}\frac{2^{l+1}-K_1}{2^{l+1}+K_1}
=\frac{1}{2\Gamma_b(K_1)},
\]

strictly decreasing in `K_1`. The Smith direct-chain reference rate per `ell` is `g=ln(3425/3416)=0.002631195788...`; matching it under the repaired constant requires

\[
\varpi \ge \varpi_{\rm req}:=16e^2 g \in [0.311072852538,\ 0.311072852541]
\]

(exact `Fraction` bracket from `e` partial sums and the alternating series for `ln(1+9/3416)`). Exact finite-product plus geometric-tail brackets for `Phi_b` (`S4`) give:

\[
\boxed{\ K_1^{crit}\in\left(\frac{5082116803}{21474836480},\ \frac{1270529201}{5368709120}\right)
=(0.236654505273,\ 0.236654505320)\ }
\]

with width `4.66e-11`, and certified endpoint strict inequalities `Phi_b(lo) > varpi_req_hi`, `Phi_b(hi) < varpi_req_lo`; the boundary-branch criterion `sum_l K_1^{crit}/(2^{l+1}+K_1^{crit}) < 1/2` is checked exactly at `hi`. Hence under the repaired consumer, optimized exact-product rates beat the Smith reference rate iff `K_1 < K_1^{crit} ≈ 0.2366545053` (within the boundary regime). The literal Cor. 102 constant remains capped by `8/(625e^2) < g` (exact certificate), so it cannot reach the Smith rate for any `Gamma>=1`.

This quantifies what the `(M1)-(M4)`/`(H2)_diag` inputs would need to deliver on the consumer side; it does not prove any Wilson estimate.

---

## 4. Ledger status change and scope

- **Moved:** Coarse `(H1)` finite-torus corridor: exact sharpened bound (1), clean corollary (2), certified `k=12..16` tables at `beta_W=k+2` and `beta_W=0`, exact integer `beta_W` ceilings at `L=8`, exact finite-volume ceiling `c(L_max+2)>1/3`; `A′` consumer exact threshold `K_1^{crit} in (0.236654505273, 0.236654505320)` vs the Smith rate.
- **Unchanged `OPEN`:** all-tori `(H1)`; `(H2)_diag`; Def.-44 diagonal limit existence, nontriviality, and bounded-`Z`/AC regularity; actual 4D SU(2) Wilson `(M1)-(M4)`; mass gap and Clay.
- **Labels:** (1),(2), exact algebra and all `Fraction`/integer certificates are `PROVED`; use of quoted Cor. 165/166 and the diagonal-limit/consumer chain is `PROVED-CONDITIONAL` on the named quoted theorems and open inputs; displayed decimal logs and constants are `NUMERICAL` readings of certified integer/rational brackets; no `COUNTEREXAMPLE` to an actual-Wilson claim is asserted (the `beta_W=0` trivial-limit observation and finite-dimensional slow-mode witness are scope obstructions to dropping side hypotheses).

## 5. Reproduction and credit

- `python3 checks.py` -> `checks.log`: **TOTAL PASS=66 FAIL=0**, pure Python 3 stdlib (`fractions`, `math`), deterministic, no file reads/network; `explore.py`/`explore.log` are development traces only.
- Internal mathematical inputs (read-only, credited): the `(H1)` survey `research/H1_PROBE.md` (quoted Cor. 165/166, Prop. 168, §3.1 re-optimization); `research/THEOREM_A_TO_SMITH.md` (repaired Theorem A′/B2 and Smith reference rate); wave-38 sharp SDPI Gram exact-product optimizer reports; `research/M3_PROBE.md` §4.1 finite-dimensional slow-mode witness. No external files or unlicensed material copied; no network used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
