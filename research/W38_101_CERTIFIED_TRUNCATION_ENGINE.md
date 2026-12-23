# report (C06 F2) - Certified adaptive truncation engine, independent replay, and a volume-uniform additive theorem for product multi-plaquette laws

**Slot:** report · **Campaign:** C06 (Certified adaptive truncation and tail-majorant engine) · **Role:** F2 Formalization/Reproducibility 2 · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `CERTIFIED`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Single-plaquette/product-model results below are not actual 4D SU(2) Wilson theorems.

---

## 0. Verdict at a glance

1. **Volume-uniform additive truncation theorem for product/independent-block multi-plaquette laws (`PROVED`, Theorem 1).** For any probability space with density \(q\ge q_{\min}>0\) (arbitrary positive single-plaquette law, Wilson **or non-Wilson**), any probability density \(q_N\) with \(\eta=\|q_N-q\|_{L^2}<\infty\), and any \(P\ge1\) product sites,
   \[
   D(q_N^{\otimes P}\|q^{\otimes P})=P\,D(q_N\|q)\le P\,\eta^2/q_{\min},
   \qquad
   \big|E_{q_N^{\otimes P}}F-E_{q^{\otimes P}}F\big|\le\sqrt{2P/q_{\min}}\;\eta\quad(\|F\|_\infty\le1).
   \]
   Local observables are **volume-uniform** (error \(\le\eta\|f\|_2\), independent of \(P\)); sums/averages are **additive in volume** (per-site error independent of \(P\)). Character polynomials of degree \(\le N\) are reproduced **exactly** (polynomial exactness). Exact constants \(1\) (relative entropy) and \(\sqrt{2}\) (Pinsker) with no unidentified \(O(1)\).
2. **Independent certified engine (`CERTIFIED`; pure Python 3 stdlib).** `engine.py` is a from-scratch 640-bit outward-rounded dyadic interval implementation: positive-series Bessel \(I_m\), backward continued-fraction ratios \(r_n=I_{n+1}/I_1\), independent positive-series quotient cross-check, \(\exp\), Chebyshev \(P_N\), power/Bernstein subdivision, exact rational \(\alpha_*\) bracket and Machin/atanh \(\pi,\log2\). `run_all.py` reruns the entire suite (6 scripts, 11.5 s, all PASS) and writes `outputs/manifest.json` with SHA256 hashes, Python 3.9.6, exact stdlib dependency list (no third-party requirements).
3. **Independent replay of report certificates: PASS=63, FAIL=0 (`CERTIFIED`).** Our independent engine verifies every stored report certificate: \(\alpha_*\) bracket, all 13 exact strict \(N_{\rm pos}(\beta)\) records (all witnesses \(M<N\) plus delta/Bernstein positivity), all 34 \(\beta_{\rm pos}(N)\) brackets, slope containment and all 14 tuning certificates. **No errata found.**
4. **Fresh regeneration (`CERTIFIED`).** `fresh_core.py` independently recomputes \(\alpha_*\in[2.2334230637464415951699481613006358899614,2.2334230637464415951699481613006358899616]\) (width \(2\times10^{-42}\)), fresh strict \(N_{\rm pos}(5,10,20)=(10,22,44)\) with witnesses found by our own rational search (not copied), all seven report tail-majorant certificates \(\delta_N^{(1)}<1\) at \((5,11),(10,22),(15,34),(20,45),(30,67),(50,113),(60,135)\), and 9 tuning certificates up to \(k=200\) (\(N=192\), \(\delta^{(1)}_{192}\approx4.27\times10^{-61}<2^{-200}\)).
5. **Lemma T arithmetic independently checked (`CERTIFIED`/`NUMERICAL`).** Our tight interval \(\eta_N\) brackets match all 9 printed report table values; Parseval \(\sum_{n\ge0}(n+1)^2r_n^2=\beta I_1(2\beta)/(4I_1(\beta)^2)\) holds by interval overlap at \(\beta=5,10\); report T0 ratios \(2r_1/\eta_0\) match \(0.882,0.668,0.459\) at \(\beta=2.2,5,10\).
6. **Certified non-Wilson counterexample (`COUNTEREXAMPLE`, certified).** The strictly positive non-Wilson class density \(q_{\rm mix}=\tfrac12(q_{10}+q_{20})\) satisfies:
   \[
   q^{\rm mix}_{22}(x^*)<0\ \text{ certified at }x^*=-\tfrac{2462962963}{2500000000}\quad(\text{upper bound }-6.649\times10^{-5}),
   \]
   while \(q^{\rm mix}_{44}\ge0\) certified (component \(\beta=10\) by \(\delta^{(1)}_{44}\approx4.62\times10^{-19}<1\), component \(\beta=20\) by Bernstein, 11 nodes). Hence \(22<N_{\rm pos}(q_{\rm mix})\le44\): a valid non-Wilson law at the same nominal single-plaquette scale violates the Wilson threshold \(N_{\rm pos}(10)=22\). Any universal adaptive schedule must be tail-law-dependent.
7. **Product toy check (`CERTIFIED`).** For the two-point density \(q_N=(\tfrac12+\tfrac1{10},\tfrac12-\tfrac1{10})\) and \(P=1,\dots,60\), exact rational total-variation values satisfy the Theorem 1 Pinsker bound \(TV^2\le 2P\eta^2/q_{\min}\) for every \(P\); one-site observable error is exactly volume-independent (`0.1 <= eta=0.1414`).
8. **Scope / open.** Theorem 1 covers product/independent-block laws, not the interacting 4D SU(2) Wilson measure; actual non-Wilson multi-plaquette/ULBL tail control and actual 4D \((H2)/(CB0)/(CB1)\) remain `OPEN`. No actual-Wilson claim is made.

---

## 1. Theorem 1 and proof

**Theorem 1 (product volume-uniform additive truncation; `PROVED`).** Let \((X,\mu)\) be a probability space, \(q\) a probability density w.r.t. \(\mu\) with \(q\ge q_{\min}>0\) a.e., and \(q_N\) another probability density with \(\eta:=\|q_N-q\|_{L^2(\mu)}<\infty\). For \(P\ge1\) let \(q^{(P)}=q^{\otimes P}\), \(q_N^{(P)}=q_N^{\otimes P}\).
(i) \(D(q_N\|q):=\int q_N\log(q_N/q)\,d\mu\le \eta^2/q_{\min}\), and \(D(q_N^{(P)}\|q^{(P)})=P D(q_N\|q)\).
(ii) For every measurable \(F:X^P\to[-1,1]\),
\[
\big|E_{q_N^{(P)}}F-E_{q^{(P)}}F\big|\le \sqrt{2P}\,D(q_N\|q)^{1/2}\le \sqrt{2P/q_{\min}}\;\eta.
\]
(iii) If \(F(x_1,\dots,x_P)=f(x_i)\) is one-site, error \(\le \|f\|_2\eta\), independent of \(P\). If \(F=P^{-1}\sum_{i=1}^P f_i(x_i)\), error \(\le\eta\max_i\|f_i\|_2\), independent of \(P\); for \(F=\sum_i f_i\), error \(\le\eta\sum_i\|f_i\|_2\), additive in \(P\).
(iv) (Exactness) If \(q-q_N\) is orthogonal to a finite-dimensional subspace \(\mathcal V\) (for SU(2) hard character truncation, \(\mathcal V=\mathrm{span}\{\chi_0,\dots,\chi_N\}\)), then \(E_{q_N}f=E_q f\) exactly for every \(f\in\mathcal V\). For general \(f=\sum_m\hat f_m\chi_m\),
\[
E_{q_N}f-E_qf=-\sum_{m>N}(m+1)r_m\hat f_m,\qquad |E_{q_N}f-E_qf|\le\eta\Big(\sum_{m>N}\hat f_m^2\Big)^{1/2}.
\]

*Proof.* Set \(\rho=q_N-q\) and \(u=\rho/q\ge-1\). Since \(\int\rho\,d\mu=0\),
\[
D(q_N\|q)=\int q\big[(1+u)\log(1+u)-u\big]\,d\mu.
\]
The function \(h(u)=(1+u)\log(1+u)-u\) on \([-1,\infty)\) satisfies \(h(u)\le u^2\): by \(\log(1+u)\le u\) and \(1+u\ge0\), \(h(u)\le(1+u)u-u=u^2\). Thus
\[
D(q_N\|q)\le\int q\,u^2\,d\mu=\int \rho^2/q\,d\mu\le q_{\min}^{-1}\|\rho\|_2^2=\eta^2/q_{\min}.
\]
Additivity of relative entropy for product measures gives \(D(q_N^{(P)}\|q^{(P)})=P D(q_N\|q)\). Pinsker's inequality gives \(TV(q_N^{(P)},q^{(P)})\le\sqrt{D/2}\), and \(|\int F\,d(q_N^{(P)}-q^{(P)})|\le 2\|F\|_\infty TV\le\sqrt{2D}\) for \(\|F\|_\infty\le1\); substitute the chi-square bound. Part (iii) is the one-site marginal identity plus triangle inequality; part (iv) is orthogonality and Parseval/Cauchy-Schwarz in the orthonormal character basis. ∎

**Single-plaquette constants.** For \(q_\beta(\theta)=e^{\beta\cos\theta}/c_0(\beta)\), \(q_{\min}=e^{-\beta}/c_0(\beta)>0\), hard truncation \(q_N=\sum_{n=0}^N(n+1)r_n\chi_n\) has \(\eta_N=(\sum_{n>N}(n+1)^2r_n^2)^{1/2}\) and \(q_N\ge0\) for \(N\ge N_{\rm pos}(\beta)\). Theorem 1 then applies to any positive single-plaquette candidate law, Wilson or non-Wilson, and to product/independent-block multi-plaquette systems uniformly in \(P\) in the sense of (ii)-(iii). It does **not** apply to interacting 4D Wilson multi-plaquette measures because their joint density is not a product; that remains the named `OPEN` ULBL/non-Wilson-tail target.

---

## 2. Certified engine and independent replay

**Implementations (pure stdlib):**
- `engine.py`: 640-bit scaled-integer outward intervals (`ic`, `imul`, `idiv_pos`, `isqrt_pos`), positive-series `bessel_I` with geometric tail, `exp_iv`, backward CF `cf_r_intervals`, independent positive-series quotient `series_r_intervals`, `delta_upper`, `delta` and `eta` majorants, `eval_P`, `power_coeffs`, `power_to_bernstein`, Bernstein subdivision, exact `alpha_star_bracket` (dyadic `g_bounds` using `isqrt` and atanh-series `ln_iv_gt1`), exact Machin \(\pi\) and atanh \(\ln2\) brackets.
- `audit_w37_067.py`: verifies read-only `the working archive{certificates,tuning_certs}.json` with **zero imports** from report code. Result **63 PASS / 0 FAIL** (`logs/audit_w37_067.log`, `outputs/audit_w37_067.json`): alpha bracket; 13 \(N_{\rm pos}\) (5,8,9,10,16,18,20,25,30,40,50,100,110 → 10,16,20,22,36,40,44,56,66,88,112,224,246) with all rational witnesses and delta/Bernstein positivity; 34 brackets \(N=1..24,28,32,40,48,56,64,80,96,112,128\); slope containment and 14 tuning certificates.
- `fresh_core.py`: fresh output (`outputs/fresh_core.json`, 2.8 s): alpha bracket width \(2\times10^{-42}\); fresh \(N_{\rm pos}(5,10,20)=(10,22,44)\) with witnesses found by our own rational dip search; all 7 tail-majorant certificates \(\delta_N^{(1)}(\beta)<1\) with values \(0.492486,0.851874,0.277247,0.412752,0.842135,0.136113,0.250766\); fresh tuning \(k=1,2,5,10,20,40,80,120,200\) all pass (`k=200,N=192`: \(\delta^{(1)}=4.269\times10^{-61}<2^{-200}\)).
- `lemma_t_checks.py`: 9/9 tight \(\eta_N\) intervals match report printed values; Parseval identity interval-overlaps at \(\beta=5,10\); T0 ratios match to 3 digits at \(\beta=2.2,5,10\).
- `nonwilson_challenge.py`, `volume_uniform.py`: outputs in `outputs/`.

**No non-stdlib requirements; no missing artifacts.** Tested with Python 3.9.6 on macOS. `python3 run_all.py` reruns all six steps and regenerates `outputs/manifest.json` (SHA256 of sources, outputs, read-only report inputs; 11.5 s total, `all_ok=True`).

---

## 3. Non-Wilson challenge input

Let \(q_{\rm mix}=\tfrac12(q_{10}+q_{20})\), a strictly positive probability density on SU(2) with character coefficients \(\tfrac12[(n+1)r_n(10)+(n+1)r_n(20)]\); it is non-Wilson (a positive mixture of two distinct exponential families with different tail decay). Our interval engine certifies:
- at \(N=22=N_{\rm pos}(10)\), \(P^{\rm mix}_{22}(x^*)<0\) with upper bound \(-6.649\times10^{-5}\) at rational \(x^*=-2462962963/2500000000\in[-1,1]\);
- at \(N=44\), \(q^{(10)}_{44}\ge0\) via \(\delta^{(1)}_{44}=4.62\times10^{-19}<1\) and \(q^{(20)}_{44}\ge0\) via Bernstein subdivision (11 nodes); hence \(q^{\rm mix}_{44}=\tfrac12(q^{(10)}_{44}+q^{(20)}_{44})\ge0\).
Thus \(22<N_{\rm pos}(q_{\rm mix})\le44\). This is a certified challenge input showing the Wilson schedule is not universal for non-Wilson single-plaquette laws, and supplies a concrete test case for the engine's polynomial-exactness/adaptive-schedule layer.

---

## 4. Red-team audit and consumer bridge

- **Audit of inherited work:** no errors in report's 63 certified items; no errors in report's seven tail certificates; independent constants/table values confirmed. One presentation note: report reports 460-bit checking; our independent implementation uses 640 bits and reproduces every sign/containment. No erratum is claimed.
- **Dependency/fragility audit:** all certificates are exact rational/dyadic decisions; the only floating-point uses are display formatting. The engine fails closed (assertions on positivity, tail ratio <1/8, denominator signs). Schedules require \(N\ge N_{\rm pos}(\beta)\) for positivity and, for additive control, \(\eta_N\) below the consumer tolerance; along the tuned tower \(\beta_k=s k\), \(N_k=O(k)=O(\log n_k)\).
- **Consumer bridge C02/C05/C09:** Theorem 1 gives an immediate additive error budget for product/independent-plaquette truncation: replace a single-plaquette tolerance \(\varepsilon\) by \(P\)-site relative entropy \(\le P\eta^2/q_{\min}\) or expectation error \(\le\sqrt{2P/q_{\min}}\eta\). For actual 4D interacting coarse laws the missing input is a volume-uniform non-Wilson multi-plaquette majorant (ULBL); the certified non-Wilson challenge shows that importing the Wilson \(N_{\rm pos}\) unchanged is invalid. The engine (`engine.py`, `run_all.py`) can be reused directly by C02/C05/C09 for interval-certified character-series checks.

---

## 5. Labels / status ledger

| Item | Label | Witness |
|---|---|---|
| Theorem 1 product volume-uniform additive truncation + polynomial exactness | `PROVED` | §1 |
| Independent report certificate replay (63 items) | `CERTIFIED` | `outputs/audit_w37_067.json`, `logs/audit_w37_067.log` |
| Fresh alpha bracket, \(N_{\rm pos}(5,10,20)\), 7 tail majorants, tuning subset | `CERTIFIED` | `outputs/fresh_core.json` |
| Tight \(\eta_N\) table, Parseval, T0 ratios | `CERTIFIED`/`NUMERICAL` | `outputs/lemma_t_checks.json` |
| Non-Wilson mixture: \(22<N_{\rm pos}\le44\) | `COUNTEREXAMPLE` (certified) | `outputs/nonwilson_challenge.json` |
| Product Pinsker toy P=1..60 | `CERTIFIED` | `outputs/volume_uniform_toy.json` |
| Actual 4D interacting SU(2) Wilson non-Wilson multi-plaquette / ULBL tail | `OPEN` | not addressed; no non-4D result promoted |
| Actual 4D \((H2)\), \((CB0)/(CB1)\), mass gap | `OPEN` | no claim |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
