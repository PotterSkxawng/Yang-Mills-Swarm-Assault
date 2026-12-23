# report - Certified adaptive truncation and tail-majorant engine (C06, F1 formalization/reproducibility)

**Slot:** report · **Campaign C06** · **Role F1** · **Snapshot:** 2026-12-23
**Scope:** single-plaquette SU(2) Wilson character series; exact dyadic interval engine; finite rational core; product-law extension; **no actual 4D SU(2) Wilson gap/(H2)/(ULBL)/trace theorem is claimed**. Labels: `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

## 0. Verdict at a glance

1. **Exact dyadic interval engine + two-checker certificate package (`PROVED` finite certificates).** Pure-stdlib directed-rounding dyadic integer intervals (`di.py`, `bessel_iv.py`) enclose `r_n=I_{n+1}/I_1`, `q_N`, `eta_N`, `delta_N` with no floating-point sign decisions. `certify_npos.py` emits `certificates_npos.json`; an independent Decimal-directed-rounding + standalone integer-Bernstein checker `verify_cert.py` passes **14/14** certificates and rejects **3/3** corruption tests (`verify_cert.log`).
2. **Strict thresholds upgraded to exact rational certificates.** We certify all strict values
   `N_pos(3,5,8,10,15,20,25,30,40,50,60,75,80,100) = (4,10,16,22,32,44,56,66,88,112,134,168,178,224)`.
   New relative to report: **`N_pos(5)=10`, `N_pos(15)=32`, `N_pos(20)=44`, `N_pos(30)=66`, `N_pos(40)=88`, `N_pos(60)=134`, `N_pos(75)=168`, `N_pos(80)=178`** are now certified (most by direct Bernstein positivity where `delta_N>1`); report's open items `q_10(5)>0`, `q_44(20)>0` are closed. report values `N_pos(10,20,50,100)=(22,44,112,224)` and `N_pos(30,60,80,75)` are confirmed. **Note:** `N_pos(15)=32` (strict positivity) is distinct from the tail degree `N_tail(15)=34`; do not conflate.
3. **Certified adaptive schedules (`PROVED` finite inequalities).** At `beta=10,20,50,100` and targets `tau=3/(16n^2)`, the additive cutoff is already `N_add=N_pos` for every tested `n=2,8,32,128,4096`; multiplicative `delta_N<=tau` requires extra modes (`N_mult-N_pos = 2..12`), extending report's table to `n=4096` with certified minima. E.g. at `beta=10`: `N_add=22` for all `n<=4096`, while `N_mult=24,26,28,29,33`; at `beta=100`: `N_add=224`, `N_mult=226,228,230,231,236`.
4. **Additive Lemma T - abstract measure-theoretic theorem (`PROVED`), plus product-law volume theorem (`PROVED`) and actual-Wilson obstruction (`OPEN`).** For any central probability law `mu` on SU(2) with `L^2` Haar density `q_mu=sum d_n rho_n chi_n`, the truncated functional `mu_N` obeys
   `|E_mu[f]-E_{mu_N}[f]| <= eta_N(mu)||f||_2`, `eta_N(mu)=(sum_{n>N}(n+1)^2 rho_n^2)^{1/2}`, with exact operator norm and exact moments below `N` (no positivity of `mu_N` needed). For a `d`-fold product law `mu^{⊗d}`, the exact global additive constant is `eta_N^{(d)}=sqrt(S^d-(S-eta_N^2)^d)`, `S=||q_mu||_2^2`; for observables supported on `k` factors it is `sqrt(S^k-(S-eta_N^2)^k)`, independent of the total volume `d` (**volume-uniform local truncation**). Conversely for global observables the constant grows with `d`; at `beta=10,N=22` we certify `eta_22^{(1)}=2.35e-9`, `eta_22^{(2)}=1.28e-8`, `eta_22^{(4)}=2.70e-7`, `eta_22^{(8)}=8.45e-5`, `eta_22^{(16)}=5.85`, `eta_22^{(32)}=1.99e10` - a certified counterexample to any fixed-`N` volume-uniform additive theorem for global observables (`COUNTEREXAMPLE`, product model).
5. **Actual 4D Wilson status:** the local volume-uniform theorem holds conditionally on a uniform conditional-tail hypothesis `(CT_N)`: `sup_{boundary} eta_N(mu(.|boundary)) <= eta_N`; this hypothesis (equivalently a usable ULBL/non-Wilson uniform tail bound) is **not proved for 4D Wilson** and remains **`OPEN`**. No toy/product/conditional statement is presented as an actual 4D Wilson theorem.
6. **Lean formalization (`PROVED` kernel-checked finite algebra).** `TruncationCore.lean` (self-contained `import Init`, no Mathlib, no `sorry`, no `axiom`, no `native_decide`) machine-checks the rational Lagrange/Cauchy-Schwarz additive tail bound, attainment/exactness of the additive constant, the finite geometric-series identity/majorant step, and (in `AxiomAudit.lean`) depends only on `[propext, Classical.choice, Quot.sound]` (`lean_compile.log`, `axiom_audit.log`).

## 1. Exact engine and certificate design

**Dyadic intervals.** `di.py` stores `[lo/2^B, hi/2^B]` with integer endpoints; every `+,-,*,/` rounds outward (`//` floor, `-(-x//S)` ceiling). `bessel_iv.py` encloses:
- `I_1(beta)` by its positive power series with an explicit positive geometric tail;
- `e^beta` by its positive Taylor series with geometric tail;
- ratios `t_n=I_{n+1}/I_n` by backward recurrence `t_{n-1}=1/(2n/beta+t_n)` starting from the rigorous bracket `0 <= t_M <= beta/(2(M+1))`, with `M=N+180`, then `r_n=prod_{j<=n}t_j`;
- `q_N(x)=sum_{n<=N}(n+1)r_n U_n(x)` in the power basis, or evaluated by interval Clenshaw at rational witnesses.

**Certificates (`certificates_npos.json`).** Each entry stores exact dyadic `r_n` bounds, all negative rational witnesses `x_m` for `1<=m<N` (`x=-1` for odd `m`, `x=-cos(3pi/(2(m+2)))` for even `m`), and positivity at `N` by one of:
- `delta`: geometric tail majorant `delta_N <= e^beta c_0 r_{N+1} GF(N,beta) < 1` (`GF` exact rational geometric sum);
- `bernstein`: exact dyadic interval Bernstein coefficients of `q_N` on a finite partition of `[-1,1]`, all strictly positive on every leaf (`positivity.py`, root conversion + exact de Casteljau subdivision).
All 14 entries certify `q_m<0` at a rational witness for every `m<N` and `q_N>0` globally on `[-1,1]`, hence `N_pos(beta)=N`.

**Independent checker (`verify_cert.py`).** Uses a different arithmetic backend: Decimal with explicit `ROUND_FLOOR/ROUND_CEILING` at 260 digits for independent Bessel ratios/exp/I1, exact `fractions.Fraction` comparisons to confirm the certificate's dyadic `r_n` enclosures contain the independent enclosures, standalone integer Bernstein transforms on stored leaves, and exact rational Clenshaw for witnesses. Log (`verify_cert.log`): **14 PASS / 0 FAIL**, corruptions (`witness->0`, `shrink r_N upper`, `break leaf`) all rejected.

| beta | N_pos | method | bits | leaves / maxdepth | delta_upper bound | label |
|---:|---:|---|---:|---|---:|---|
| 3 | 4 | Bernstein | 268 | 4 / 3 | - | `PROVED` |
| 5 | 10 | Bernstein | 276 | 4 / 3 | - | `PROVED` |
| 8 | 16 | Bernstein | 288 | 6 / 5 | - | `PROVED` |
| 10 | 22 | delta | 296 | - | 0.840381 | `PROVED` |
| 15 | 32 | Bernstein | 316 | 7 / 6 | - | `PROVED` |
| 20 | 44 | Bernstein | 336 | 6 / 5 | - | `PROVED` |
| 25 | 56 | delta | 356 | - | 0.592388 | `PROVED` |
| 30 | 66 | Bernstein | 376 | 7 / 6 | - | `PROVED` |
| 40 | 88 | Bernstein | 416 | 12 / 11 | - | `PROVED` |
| 50 | 112 | delta | 456 | - | 0.642891 | `PROVED` |
| 60 | 134 | Bernstein | 496 | 7 / 6 | - | `PROVED` |
| 75 | 168 | delta | 556 | - | 0.608508 | `PROVED` |
| 80 | 178 | Bernstein | 576 | 9 / 8 | - | `PROVED` |
| 100 | 224 | delta | 656 | - | 0.544019 | `PROVED` |

Exact tail values (`tail_summary.log`, `PROVED` intervals): `delta_22(10) in [0.820571905101,0.820571905470]`, `delta_44(20) in [1.900683734,1.900683742]`, `delta_66(30) in [3.86240984,3.86240988]`, `delta_88(40) in [7.4259778,7.4259780]`, `delta_134(60) in [1.1624142,1.1624143]`, `delta_178(80) in [3.7616866,3.7616868]`; and `eta_22(10) in [2.351569823215e-9,2.351569823217e-9]`, `eta_44(20)≈1.61638e-17`, `eta_112(50)≈7.44218e-44`, `eta_224(100)<=5.06e-82` (certified upper; fixed-point lower saturates at 0).

## 2. Additive Lemma T and volume-uniform product theorem

**Theorem 1 (sharp additive truncation for any central law; `PROVED`).** Let `mu` be a Borel probability measure on SU(2) invariant under conjugation, with Haar density `q_mu=sum_{n>=0}(n+1) rho_n chi_n in L^2(SU(2),dg)` and `rho_n=E_mu[chi_n]`. Define `mu_N` by the finite expansion `q_{mu,N}=sum_{n=0}^N(n+1)rho_n chi_n` (not necessarily positive). Then for every class function `f=sum f_n chi_n in L^2`,
`E_mu[f]-E_{mu_N}[f]=sum_{n>N}(n+1)rho_n f_n`, hence
`|E_mu[f]-E_{mu_N}[f]| <= eta_N(mu)||f||_2`, `eta_N(mu)=(sum_{n>N}(n+1)^2 rho_n^2)^{1/2}`.
Moreover `eta_N(mu)` is the exact operator norm on the class-function Hilbert space (attained in the limit by `f∝sum_{n>N}(n+1)rho_n chi_n`), and `E_{mu_N}[chi_k]=E_mu[chi_k]` exactly for all `k<=N`. Proof: orthonormality of characters and Cauchy-Schwarz; sharpness by the normalized tail vector. No positivity of `q_{mu,N}` and no Wilson form of `mu` is used.

**Theorem 2 (product law; `PROVED`).** Let `mu=nu^{⊗d}` on SU(2)^d with single-factor central density `q_nu` and `S=||q_nu||_2^2=sum_{n>=0}(n+1)^2rho_n^2`. On `L^2(SU(2)^d)` (Peter-Weyl/Fourier; class functions suffice), truncating each factor at degree `N` gives operator-norm error
`eta_N^{(d)} = (S^d-(S-eta_N(nu)^2)^d)^{1/2} = (sum_{nonempty tail subsets} ...)^{1/2}`.
Equivalently `eta_N^{(d)} <= sqrt(d S^{d-1}) eta_N(nu)`, sharp as `eta->0`. For an observable depending on only `k` factors, the error is `eta_N^{(k)}`, **independent of the total volume `d`** (integrate out the remaining `d-k` factors). Exact sharpness holds by choosing `f` proportional to the density-difference vector.

**Corollary 2a (certified failure of fixed-`N` volume-uniformity for global observables; `COUNTEREXAMPLE`, product model).** At `beta=10,N=22`, `eta=2.35157e-9`, `S=14.877316734850`; certified `eta_22^{(d)}` equals `1.2827e-8 (d=2)`, `2.6988e-7 (d=4)`, `8.4477e-5 (d=8)`, `5.85265 (d=16)`, `1.98639e10 (d=32)` (`tail_summary.log`). Thus no additive bound with constants uniform in volume can hold at fixed degree for global observables on product laws, while local-support observables remain volume-uniform.

**Theorem 3 (conditional/local volume-uniform truncation; `PROVED-CONDITIONAL`, hypothesis explicit).** Let `mu` be a gauge-invariant law on a finite lattice of arbitrary volume. Suppose `(CT_N)`: uniformly over all boundary/link configurations, the conditional single-plaquette class density has tail norm `<=eta_N` (equivalently the conditional truncated functional has operator-norm error `<=eta_N` on `L^2`). Then replacing the conditional expectation of any local class observable `f` supported on one plaquette by its degree-`N` character truncation changes `E_mu[f]` by at most `eta_N ||f||_2`, uniformly in the lattice volume. For a `k`-plaquette connected region, the bound is `eta_N^{(k)}` from Theorem 2 (or `<=sqrt(k) ...` under a uniform local tail bound). **Scope:** `(CT_N)` and the corresponding uniform Large-Cube Block-Law tail `(ULBL)` are `OPEN` for actual 4D SU(2) Wilson and intermediate non-Wilson laws; the product-model theorem does not imply them.

## 3. Adaptive schedule certification

`tail_engine.py` computes certified dyadic enclosures of `eta_N` and `delta_N` using partial sums plus exact geometric remainder (`r_{n+1+j}<=r_{n+1}q^j`), then finds the first `N>=N_pos` whose upper endpoint is `<=tau`. Output `schedule_cert.json` / `schedule_cert.log` (`PROVED` finite inequalities):

| beta | N_pos | N_add(n=2,8,32,128,4096) | N_mult(n=2,8,32,128,4096) |
|---:|---:|---|---|
| 10 | 22 | 22,22,22,22,22 | 24,26,28,29,33 |
| 20 | 44 | 44,44,44,44,44 | 47,49,50,52,56 |
| 50 | 112 | 112,112,112,112,112 | 114,116,118,119,124 |
| 100 | 224 | 224,224,224,224,224 | 226,228,230,231,236 |

Here `tau=3/(16n^2)`. Values for `n<=128` reproduce report's table independently; `n=4096` is new. At `beta=10`, `eta_22<=2.36e-9<=3/(16*4096^2)=1.13e-8`, while `delta_22≈0.8206` certifies nothing; the additive tail removes the `O(1/n)` obstruction at the positivity-minimal degree.

## 4. Lean core and statement fidelity

`TruncationCore.lean` compiles with Lean core 4.37.0-rc2 (`lean_compile.log`, exit 0). It proves in namespace `YM.W38E100`:
- `additive_tail_bound : (dot c f)^2 <= nrm c * nrm f` for equal-length rational lists (Lagrange increment + `crossSq_nonneg`);
- `cauchy_schwarz_attained` / `additive_tail_constant_exact`: equality at `f=c`, i.e. exactness/sharpness of the additive constant;
- `geom_identity` and `geom_majorant_step : (1-q)*geom q n <= 1` for `0<=q`, the finite rational core of geometric tail majorants.
`AxiomAudit.lean` `#print axioms` for all five exported theorems reports only `[propext, Classical.choice, Quot.sound]`; source has `0` `sorry`, `0` custom `axiom`, `0` `native_decide`. Statement fidelity: the Lean statements are finite rational algebra only; they do not quantify over SU(2), measures, or 4D Wilson.

## 5. Red-team audit and inherited-constant checks

- **report open items:** `q_10(5)>0` and `q_44(20)>0` were explicitly left `OPEN` pending direct positivity; both are now certified (`certificates_npos.json`, Bernstein leaves, independent checker PASS). `N_pos(20)=44` (report had exact bracket `{44,45}`) is now exact; `N_pos(5)=10` exact.
- **report strict/tail distinction:** `N_tail(15)=34` is not `N_pos(15)`; direct certification gives `N_pos(15)=32` (`q_31<0` at `x=-1`, `q_32>0` Bernstein). Reports must keep `N_tail` vs `N_pos` labels separate (already flagged in report synthesis).
- **Reproduced constants:** `delta_22(10)<=0.840381`, `delta_112(50)<=0.642891`, `delta_224(100)<=0.544019` match report's certified geometric bounds; exact report/S table values `delta_{N_pos}(5,10,20,30,50,100)≈2.172,0.821,1.901,3.862,0.633,0.536` reproduce within interval precision; `eta_22(10)≈2.35157e-9` reproduces report; `N_add/N_mult` table entries for `n<=128` reproduce report; `beta=80` strict value `178` reproduces report.
- **No stale/erroneous claim used:** the wrong 2D SU(2) torus normalisation, `C=2` coherence headline, and stale `N_pos(50)=110` are not used; only corrected report values are carried.
- **Scope audit:** all engine/certificates are single-plaquette finite computations; the product/conditional theorem explicitly separates product-model volume dependence from actual 4D Wilson (which remains `OPEN`). No Clay/top-tier claim is made.

## 6. Reproducibility

All files are in the report artifact directory; pure Python 3 stdlib plus Lean core 4.37.0-rc2. Commands:
- `python3 certify_npos.py certificates_npos.json` (~20 s; emits `certify_npos.log`),
- `python3 verify_cert.py certificates_npos.json` (~18 s; emits `verify_cert.log`, exits 0 on 14 PASS / 3 corruption rejection),
- `python3 tail_engine.py schedule` (~12 s; emits `schedule_cert.json`, `schedule_cert.log`),
- `python3 tail_engine.py 10 22` and `tail_summary.log` generation (~1 s),
- `lean -o TruncationCore.olean TruncationCore.lean`, then `LEAN_PATH=. lean AxiomAudit.lean` (`axiom_audit.log`).
Files: `di.py`, `bessel_iv.py`, `poly_iv.py`, `positivity.py`, `certify_npos.py`, `verify_cert.py`, `tail_engine.py`, `TruncationCore.lean`, `AxiomAudit.lean`, `certificates_npos.json`, `verify_cert.log`, `certify_npos.log`, `schedule_cert.json`, `schedule_cert.log`, `tail_summary.log`, `lean_compile.log`, `axiom_audit.log`.

## 7. Consumer bridges

- **C02 (fixed-box trace/spectrum):** `eta_N` supplies a rigorous additive error bar for truncated class-function trial matrices/expectations; certified `N_pos` and `N_add=N_pos` schedules let C02 truncate at positivity-minimal degree for `O(1/n^2)` targets at tested `beta`, with the explicit warning that the 4D volume-global trace needs `(CT_N)`/conditional-tail control, not product constants; `delta_N` multiplicative certificates are too coarse near threshold.
- **C05 (tuned-box characteristic/effective multiplicity):** the engine computes exact `delta_N`, `eta_N`, and adaptive `N(beta,tau)` for any single-plaquette input; use `eta_N` (not `delta_N`) for additive fits of `C_B-1=O(1/n)` or margins; actual tuned-box coarse laws still require `(CT_N)`.
- **C09 (exact series/Borel):** the dyadic Bessel/character interval routines and independent checker provide certified sanity bounds and safe truncation ceilings for low-order character/Bessel computations; they do not replace the exact series pipelines.

## 8. Open blockers / what would close actual Wilson

1. Prove `(CT_N)` or the uniform Large-Cube Block-Law tail bound for actual 4D SU(2) Wilson (and intermediate non-Wilson laws) along the dyadic/principal tower; all product-model theorems stop at the single-plaquette/product boundary.
2. Uniform error-controlled Debye proof of the two-term/parity `N_pos` asymptotics (earlier working reports `PROOF SKETCH WITH GAPS`; our finite certificates do not make it asymptotic).
3. For `eta_N` at very large `beta,N` the fixed-point lower endpoint saturates at 0 when `r_n^2<2^{-B}`; use larger `B` (or relative floating exponent) if matching report's `3.3e-87` pointwise lower value is required. This affects no certified upper bound or schedule decision (`eta_224(100)<=5.06e-82` suffices for all targets `>=1e-8`).
4. Extend direct certificates to any additional `(beta,N)` requested by C02/C05; runtime per entry is `<=5 s` at `beta<=80` in this engine.

## 9. Credits

Internal baseline (read-only): report/072/073/074/067-075 opening-8 lineage, report errata ledger, report external survey. External workflow model: Yi Yu, *Certified bounds on the plaquette of 4D SU(3) lattice Yang-Mills at beta=6*, Zenodo 25530047 (no licence listed, cite only; no code/data copied). External context only: an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), rStation preprints (unrefereed, cite only). No external input closes any 4D Wilson target.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
