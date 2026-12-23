# report - C02 Scout/Literature: Fixed-box transfer spectrum and trace at crossover

**Slot:** report (C02 S1 scout) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (plus `AUDIT`/`ERRATUM` flags). Nothing here proves or disproves actual 4D SU(2) Wilson `X_N(s)<=1/8192` at the principal crossover.

## 0. Verdict

1. **Actual 4D SU(2) Wilson fixed-box/crossover trace `X_N(s) <= c:=1/8192` remains `OPEN`** at the report launch snapshot; no actual-Wilson counterexample exists either. The only new exact/algebraic facts are finite-slice (`1^3`, `nmax<=4`) and finite 4D Z2/2+1D testbed facts, not a Wilson theorem.
2. **New `AUDIT` + independent `NUMERICAL` reconciliation of the report quadrature-grid caveat.** The 10 matched `nmax=4` rows of report (brackets from report preferred grids: `N6` at beta=0.1,0.3,0.5, `N5` elsewhere) vs report production (`q5=(5,5,10,5)` except `q6=(6,6,12,6)` at beta=1.5,2.0) contain report `theta1` at 5/10 rows. Four of the five exclusions are exactly the grid-mismatch rows (`beta=0.1,0.3,0.5,1.5`); the fifth (`beta=0.2`) is a same-nominal-grid residual of `+1.76e-5` relative (`theta1` 0.188449743 vs bracket `[0.188446350,0.188446430]`). The beta=0.05 `dflux` "exclusion" is only 6.6e-13 relative (CSV print rounding).
3. **Fresh independent `q6` run** (`su2_transfer_n4 1x1x1 4 6 6 12 6 0.5`; `fullspec` Householder/QL, independent of report's cyclic Jacobi) gives `Delta_flux = 1.877433274738649`, matching report `N6` `1.877433274738653` to `4.0e-15` and lying in the report bracket `[1.867826232830, 1.877433589220]`. report `N5` gives `1.877620153` (`1.87e-4` above `N6`); report `q5` gives `1.877617744` (`1.85e-4` above `N6`). Thus the earlier working reports mismatch is **grid choice**, not an arithmetic error in either bracket; the true open issue is still interval/quadrature certification, not contradictory constants.
4. **Truncation-ceiling numbers re-certified (inherited, `PROVED-CONDITIONAL` on stored double entries).** The report all-`T` corollary `theta_T <= r_1^{T-k} theta_k`, `theta_T <= theta_k^{T/k}` is rechecked on 2000 random spectra (max excess `1.1e-14`). Using report brackets, the certified minimal time at `nmax=4` is `T_cert=20` at beta=1.5 (numerical `T_min=16`) and `T_cert=78` at beta=2 (numerical `26`); at beta=2 the certified upper bound at `T=26` is `X_26^up=0.1188 >> c=1.2207e-4`. Bottleneck: `Delta_flux^lo=0.134315` vs numerical `0.394814`, from the raw `e^{3 beta}` operator-norm tail bound on `lambda_0`, not the trace-tail width.
5. **Exact constants checked:** `c=1/8192=1.220703125e-4`, `delta=e^c-1=1.2207776338376878e-4`, `log(1/delta)=9.010852311502839`, `log(3/delta)=10.109464600170949`.

## 1. State map (internal + external)

| Item | Status | Source / locator | Use in C02 |
|---|---|---|---|
| Finite-`N` trace dictionary `X_T=log Tr R^T`, `X_T<=c <=> theta_T<=delta`, monotone `theta_T` | `PROVED` algebra | report; report; report | exact criterion |
| All-`T` trace corollary `theta_T<=r_1^{T-k}theta_k`, `theta_T<=theta_k^{T/k}` | `PROVED` (rechecked here) | report + this slot | converts `theta_1,2,4` and `Delta_min^lo` to all-`T` brackets |
| Fixed-box no-go: all fixed lattice boxes fail `E`/`(B°)`; `X>=log(1+(1-delta)^T)` under `16T^4 eps(beta/2)<=3/32` | `PROVED` | report (FIXEDBOX_ASYMPTOTICS); v4 Prop.108/Thm10; report §5 | structural obstruction to fixed-box witness |
| 4D `1^3` SU(2) slice `nmax=1..4` (dims 15,99,421,1359): `nmax=4` spectra through beta=2, `T_min=3..26`, exact triplet law `T_min=ceil(log(3/delta)/Delta_flux)`, rank-3 threshold | `NUMERICAL`/`TOY` (finite-matrix identities exact) | report; report; report; report | benchmark data; quadrature not interval-certified |
| Truncation-tail theorem on `1^3`: `eta_N=sqrt(c_{N+1}c_0^2)`, `delta_N=e^{3beta}(2c_0^{1/2}eta_N+eta_N^2)`; exact rational Bessel enclosures; combined `X_1,X_2,X_4,Delta_0` at beta<=0.5,N<=4 | `PROVED` algebra; `EXACT` tail; conditional on quadrature entries | report; report | tail half proved, entry half open |
| Trace-tail lemma `0<=Tr T-Tr T_P<=kappa tau`, `Tr T^2` bound, sector-wise twists, `lambda_0^F<=lambda_0^P+kappa tau_0`; 14 threshold crossings; factor-7 erratum and flux repulsion `delta_2=beta/12+O(beta^2)` | `PROVED` algebra; conditional values | report | gives brackets and ceiling bottleneck |
| Truncation-ceiling identity `rho_N=2 sqrt(r_N)+r_N`, table through beta=2, fixed-`N` non-uniformity as beta->infinity | `PROVED`/`EXACT` | report | finite-box ceiling |
| Exact sharp purity/gap `1-Q<=eps => sE_1>=G(eps)=log(1/t_eps)`, `G(1/450)=2log(15+4sqrt14)=6.8001688`; sharp rank-`R` purity maxima under `X<=c`, `M_inf=1-e^{-2c}=0.0002441108<1/4096`, `M_1>1/4097`; `X<=c` gives `sE_1>=9.0108523` | `PROVED` | report | purity criteria add no stronger input than one-box trace |
| Exact 4D Z2 `2x2x2` fixed-box crossing `X(1)=c` at `beta_* in [0.0031893287034,0.0031893307034]`; exact 2+1D Z2 `2x4/3x3/4x4` brackets | `EXACT/CERTIFIED` `TOY` | report; report | abelian testbeds only |
| Actual 4D SU(2) Wilson `X_N(s)<=c` at principal crossover; interval-certified 4D truncated entries; uniform tail at beta=1-2 | `OPEN` | report; report; report | target remains open |
| External: Grover `arXiv:2611.07400` (D=4 purity criterion `1-Q<=1/450`); rStation #2/#4/#10/#11 (AI-generated, cite-only); Francescato Hexagon `2612.00919v3`/`2612.03348v2` (3D SU(2), CC-BY-4.0); Misumi `2612.00849`; Shen `2611.39042`; Piazza-Shen `2610.35286`; Nissim `2510.22788`; Smith Zenodo 24094979; da Silva Jr Zenodo 25508176; an external public claim/Alpoge/Shoal status | no 4D weak-coupling trace input | report survey; external_research/HANDOFF.md (snapshot 04:05Z) | comparators and credits only |

## 2. Re-derived check details

The exact finite-`N` criterion uses `delta=e^c-1` (not `c`); all external purity thresholds are calibrated comparators only (different observable). `theta_T <= theta_k^{T/k}` is norm monotonicity for nonnegative sequences; `theta_T <= r_1^{T-k}theta_k` is termwise domination. Both are equality-sharp at rank-one spectra. Combined with a sector gap bound `Delta_min^lo`, the certified all-`T` bracket is
`log(1+e^{-T Delta_min^hi}) <= X_T <= log(1+min_{k<=T}(theta_k^hi e^{-(T-k)Delta_min^lo}, (theta_k^hi)^{T/k}))`.
At `nmax=4, beta=2`, `theta_1^hi=8.78492418912`, `theta_2^hi=2.32583771946`, `theta_4^hi=0.150460718842`, `Delta_flux^lo=0.134315193849`, giving `T_cert=78` and `X_26^up=0.1188` (report table reproduced). The `q5/q6/q8` ladder at beta=1 (`X_1=1.13405, 1.13659, 1.13708`; `T_min=10` unchanged) shows low-lying gaps stable to `<0.7%`, high-rank eigenvalues quadrature-sensitive up to `~8%`; do not certify pointwise rank>=5 values at q5.

## 3. Top three concrete attacks

- **A (exploit, highest payoff): certify `nmax=4/5/6` at beta=1.5-2 with interval quadrature, and tighten `lambda_0^hi`.** The bottleneck is not trace-tail width but the raw `mu_0=mu_tail(beta,nmax,0)` / `kappa tau_0` bound on the vacuum top eigenvalue. Compute `nmax=5` (or certified `nmax=4` eigenvector/Perron-Collatz upper bound) with outward-rounded rational Bessel `c_n(beta)` plus interval-character recoupling, and replace the operator-norm tail by a sector-localized or Perron-Frobenius bound. Falsifiable milestone: raise `Delta_flux^lo(2)` from `0.1343` to >=`0.35` so `T_cert(2)<=30` and certify `X_26^up<=c` (or prove the raw-norm scheme cannot).
- **B (ceiling/no-go theorem): quantify `beta_cert(nmax)` for raw-norm trace-tail certificates.** Prove the explicit threshold at which `theta_1^hi(beta) e^{-(T-1)Delta_flux^lo(beta)}>delta` for all admissible `T`, specialize to `1^3, nmax=4`, and compare with polymer/character-tail and exact-recoupling alternatives. This turns the beta=1.5-2 failure into a reusable no-go for the raw-`||K||<=e^{3beta}` method and tells C06 exactly what tail input is needed.
- **C (finite-certification / bridge): close the 4D `1^3` entry gap by exact spin-network recoupling and port the exact 2+1D/4D Z2 seeds.** Replace floating product quadrature by finite character/CG recoupling (`w_beta=sum c_k(beta)chi_k`, Bessel `c_k` via exact rational intervals) or outward-rounded interval quadrature; then report's tail theorem gives unconditional `1^3` brackets. In parallel, adapt the exact rational Z2 and 3D SU(2) Francescato seed-purity architecture as a comparator (not 4D Wilson input).

## 4. Files and reproducibility

- `src/checks.py` (pure Python 3 stdlib, deterministic, reads only named read-only sibling tables), `logs/checks.log` (ALL CHECKS PASS).
- `data/raw_q66126_b05.txt`, `data/spec_q66126_b05.csv`: fresh independent `q6=(6,6,12,6)` transfer-matrix generation at beta=0.5 (1359 states; deterministic quadrature + Householder/QL eigensolver).
- Read-only sources: earlier working reports, report, report, report, report, report, report, report..030, report, report, report, report, `external_research/HANDOFF.md`.
- Credits/licences: internal campaign reports as above; external comparators Grover arXiv:2611.07400; rStation papers (AI-generated, cite-only); Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); Misumi 2612.00849; Shen 2611.39042; Piazza-Shen 2610.35286; Nissim 2510.22788; Smith Zenodo 24094979; da Silva Jr Zenodo 25508176 (MIT); an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpoge-Sussman (cite-only, no licence); Shoal issues #8/#11. No external files copied.

**Bottom line:** actual 4D SU(2) Wilson crossover trace remains `OPEN`; this slot's concrete advance is the independent `q6` verification (`|fresh - N6|=4e-15`), exact resolution of the earlier working reports grid-reconciliation audit (5/10 containment explained by grid choice plus 1.8e-5 beta=0.2 same-grid residual), and the precise gap-bracket/truncation-ceiling target table for report C02.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
