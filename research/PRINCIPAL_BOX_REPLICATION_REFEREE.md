# Independent replication and referee report: principal-box limit campaign core results

## Integrator card

- **Exact claims / labels.**
  1. **Route algebra and coarse operator (`PROVED` abstract/fibre-OS; `COUNTEREXAMPLE` naive spatial-link operator; actual Wilson `OPEN`).** Clean-room replication confirms the exact block-trace/Schatten identity `||R_{K,e}||_p^p = delta_{e,0} + L_{e,N_K}^{(s)}(p/N_0)` and its equivalence `(SCH_p) <=> (U)_ray` for a coarse operator that genuinely carries the pushed-forward spectrum (fibre/OS transfer operator or twisted torus partition functions), plus Lemma S, its sharp positive-matrix family `p*=3/2`, and non-injectivity of strictly positive kernels. The literal coarse spatial-link operator is independently refuted in `d>=2` by GF(2) dimension counts (4D Z2 `L=2,S=1`: `131072` vs `8`; 2+1D: `32` vs `4`); aligned-plane twist intertwining is verified exhaustively/sampled for all `L>=2`.
  2. **2D UV-tail obstruction (`COUNTEREXAMPLE` in 2D gauge; thresholds `PROVED`; actual Wilson `OPEN`).** U(1) threshold `t_U=1/4` and SU(2) threshold `t_U=1/10` survive independent exact-inequality and numerical checks. **New erratum E-033-1:** the SU(2) lower bound `D_K(1/20) >= (1/15)(1-K/D_K)2^{K/20}` has a factor-2 multiplicity error in its proof (each spin occurs with multiplicity one). The multiplicity-one proof gives `(1/30)`; the printed `1/15` inequality is nevertheless numerically true for `K=80..200` (at `K=200` actual `D_K≈1023.8` versus printed lower bound `68.25`), so the exact threshold and divergence conclusion are unaffected. The printed SU(2) upper bounds `2` and `2*2^{-K/10}` are true but loose by the same factor 2.
  3. **2D benchmarks (`PROVED` reduced models; actual Wilson `OPEN`).** Independent 80-digit checks reproduce the 2D U(1) theta threshold `3.11512431406233450027527...`, 2D SU(2) threshold `2.12259895080548688321759...`, Z2 threshold `2.1225989154221008065...`, certified gap `3.53833860767e-8`, `X_SU2(1)=0.131211355967372`, all `Z_q` closed-form/asymptotic coefficients and the `N=128` max-error table, U(1) and SU(2) subleading asymptotics, and the atom-counting/tightness functions.
  4. **Floor arithmetic and scale-equicontinuity jump (`PROVED` exact arithmetic/abstract; actual Wilson `OPEN`).** Single-step, variable-block, all-K ray, `L`-smooth eventual exactness, cumulative defect `D_K=floor(L^K theta)`, the `L=6,s=1/2,N_0=1` witness, the `alpha=sqrt(2)-1` even/odd jump (`e^{-t}` vs `e^{-2t}`), rational window exits and equicontinuity failure all replicate from scratch.
  5. **Atom dichotomy / 2D no-partial-escape (`PROVED` abstract/2D gauge; actual Wilson `OPEN`).** Finite-time non-identifiability (`L_A(1)=L_B(1)=1/2`, `L_A(2)=1/4 != 1/12`), tensor-product finite-atom witness, and the SU(2)/U(1) character-domination inequalities replicate. Editorial note: an intermediate display in the 2D SU(2) proof writes `∫χ_j dP_N=q_j^{(N)}`; for SU(2) it is `d_j q_j` (the following display and all conclusions use the correct identity).
  6. **Consumer constants and in-wave bridge results (`PROVED`/`PROVED-CONDITIONAL`; actual Wilson inputs `OPEN`).** `c`, `delta`, `a*`, `log(3/delta)`, pinning margins `p8`, `p15`, `2/137`, `C*D*=3416/3425`, `log(3425/3416)`, `Phi_*(c)`, `Phi_*(p8)`, rates `6.261158339362721` and `7.396678162178028`, `x_*`, `delta_10^max`, `R_*`, the new margin-rate table `R(c/2),R(c/4),R(c/8),R(c/16),R(p15)`, gap-floor constants `A(x)`, sensitivity bounds, `Phi_MAC(c)`, `x_crit`, and variable-block eventual exactness all reproduce. **Minor erratum E-033-2:** the route report's selected number for the `K=64` U(1) bound `D_K(1/2) <= 2*2^{-K/4}` is `2^{-15}=3.0517578125e-5`, not `3.125e-5`; its checks log table already rounds correctly, and no inequality or conclusion changes.
  7. **Actual 4D SU(2) Wilson status: `OPEN` unchanged.** No replicated item proves or refutes actual-Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap, or Clay. All closed statements are exact algebra, abstract positive-spectrum theorems, 2D/reduced-model tests, finite-group geometry, or conditional consumer bridges.
- **Scope:** clean-room referee replication of exact arithmetic, finite-dimensional algebra, 2D reduced models, and abstract spectral/transfer statements; no actual 4D SU(2) Wilson theorem is claimed.
- **Constants (independently recomputed):** `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.220777633837710765e-4`; `a*=log(1/delta)=9.010852311502157306091...`; `log(3/delta)=10.1094646001702669974`; `log2/c=5678.2617031`; `p8=(32/63)^8/64=6.923017938764e-5<c`; `p15=(32/63)^(15/2)/64=9.713835453504e-5<c`; `2/137=0.0145985401459854`; `C*D*=3416/3425`; `log(3425/3416)=0.00263119578786518`; `Phi_*(c)=2.7942523523224948e-5`; `C*Phi_*(c)=0.00190903320710673`; `rate_c=6.261158339362721`; `Phi_*(p8)=8.976677691371395e-6`; `rate_p8=7.396678162178028`; `x_*=0.0027115718183142349`; `delta_10^max=9.892662648326594e-4`; `R_*=5.17079056271608`; `Phi_MAC(c)=2.301490971685e-4`; `x_crit=9.544279026589e-4=7.81867c`; 2D thresholds `s*_U1=3.11512431406233450027527...`, `s*_Z2=2.1225989154221008065...`, `s*_SU2=2.12259895080548688321759...`, gap `3.538338607670058893e-8`.
- **Files:** `REPORT.md` (this note), `replicate.py`, `replicate.log` (pure Python 3 stdlib, deterministic, no file reads; **74 PASS / 0 FAIL**).
- **One-line public summary:** Independent clean-room replication confirms the principal-box campaign's strongest abstract, 2D-benchmark, floor and consumer results while recording two minor errata and keeping all actual 4D SU(2) Wilson targets OPEN.
- **Opening exploited:** previous-wave route report (exact Schatten identity, analytic-tube bound, 2D `t_U=c` obstruction), X1 audit repairs, floor-compatibility/scale-equicontinuity theorem and jump counterexample, 2D `Z_q`/U(1)/SU(2) benchmark asymptotics and thresholds, atom-dichotomy/2D no-partial-escape report, finite-group coarse-operator counterexample, and new in-wave bridge constants and variable-block floor theorem.
- **Ledger item moved:** independent replication/referee verdicts on the principal-box leading route, 2D benchmarks, floor sequences, atom/no-escape alternatives, all-`L` equivariance geometry and consumer bridge; new errata E-033-1/E-033-2 recorded; actual-Wilson items remain `OPEN`.

---

## 1. Method and independence

This report is a clean-room replication and referee exercise: every check in `replicate.py` was written from the stated definitions, without importing or copying any seed `checks.py`. The script uses only Python 3 standard library (`fractions`, `decimal`, `math`, `cmath`, `itertools`), is deterministic, reads no files, and prints one `PASS`/`FAIL` line per claim. Independent methods include:

- 80-digit `Decimal` exponentials/logarithms/bisections for constants and thresholds (not seed float tables);
- exact `Fraction` polynomial series for `Z_q` expansions, Bessel log-series coefficients and `S=`-sum identities, plus exact `Fraction`/integer arithmetic for floor, defect, Q8, GF(2), and sharp-matrix checks;
- scaled Bessel series `e^{-x}I_nu(x)=sum_j (x/2)^{2j+nu}/(j!(j+nu)!)` at 80 digits for 2D U(1) and SU(2) finite-`N` energies and tuning;
- explicit Q8 quaternion multiplication and orthogonality; explicit GF(2) boundary matrices and exhaustive Z2 aligned-plane twist enumeration.

Replication log sections: A constants/consumer (19 checks); B floor/defect/equicontinuity (11); C 2D benchmarks (14); D route/Schatten/2D UV-tail (16); E in-wave bridge constants and variable-block eventual exactness (5); F finite-group dimensions and aligned-plane twist (3). Total **74 PASS / 0 FAIL**.

---

## 2. Replication highlights (opening -> result)

### 2.1 Route and Schatten structure (abstract/fibre-OS scope)

- Q8 character table built from explicit quaternion multiplication; orthogonality and `sum d^2=8` hold; the regular-representation block identity `sum d^2(r^L)^p=sum d^2 r^{Lp}` and the coarse/fine exponent identity hold exactly.
- Lemma S counterexample `r_{K,j}=1/K` (`j<=K`) has total `1` and tail `(K-2)/K -> 1`; the repaired Lemma S bound holds on geometric spectra.
- Sharp family `R_K=P_n+K^{-2}(I-P_n)`, `n=K^3+1`, has `Tr_exc R_K=K`, `Tr_exc R_K^{3/2}=1`, `Tr_exc R_K^2=1/K`, `||R_K-P_n||_HS^2=1/K`; distance to a fixed positive rank-one `P` vanishes as `9/n`.
- Strictly positive `J_n/n` and `1+(1/2)cos(x-y)` are non-injective; analytic Taylor remainder tail `<= C(m+1)^{2D-1}2^{-m}` verified exactly for `D=1..5, m=0..10`; Poisson-circle `p=1/4` Schatten sum equals `3`.
- U(1) UV-tail family: positivity and `C^2` bound `2a_K M_K^3=2*2^{-K/4}` hold; numerical `D_K` values confirm `D_K(1/8)>=lb` (growing; `K=64` actual `511.4` vs lower `42.6`), `(1/3)(1-K/M_K)<=D_K(1/4)<=2` (`K=64`: `1.9979`), and `D_K(1/2)<=2*2^{-K/4}`.
- SU(2) UV-tail family: positivity `f_K>=1/3-(3/4)a_K sum d^2>1/4` holds for `K=10..100`; actual `D_K(1/20)` grows like `2^{K/20}` (`K=200`: `1023.8`). See E-033-1 for the lower-bound proof constant.

### 2.2 2D benchmarks and thresholds

- 2D U(1) theta sum threshold at `gamma=1`: bisection on `log theta_3(0,e^{-s^2})=c` gives `s*=3.11512431406233450027527...` inside the certified interval.
- 2D Z2: `s*_Z2=sqrt(a*/2)=2.1225989154221008065...`.
- 2D SU(2): `log sum_{m>=0} e^{-(2/3)s^2 m(m+2)}=c` bisection gives `s*_SU2=2.12259895080548688321759...`; gap `3.538338607670058893e-8>0`; `X_SU2(1)=0.131211355967372206`.
- `Z_q` exact series: `q=2` coefficients `4σs, 0, (4/3)σ^3s, 0, (4/5)σ^5s`; `q=3`: `6σs, -3σ^2s, 6σ^3s, -(15/2)σ^4s`; `q=6,m=3`: `8σs, 0, (32/3)σ^3s, -12σ^4s`; general `q>=5` limits `N^2(E-E_inf)->-4(1-c_m^2)` and exceptional `N^4(E-8)->32/3` confirmed; `N=128` max-error table reproduced (`4.97e-9,1.83e-4,9.93e-9,2.20e-4,1.83e-4,2.32e-4,2.44e-4`).
- U(1) Bessel test: `N^2(E_k-k^2)->k^2/2` (e.g. `N=16,k=1: 0.501800`) and `N^4(...)->k^2(13-2k^2)/24` (`N=16,k=1: 0.460793`) toward `11/24`.
- SU(2) tuning: `E_{1/2}=2σs` to bisection precision; `w_N=1/beta_N` matches `2/3 s0-2/9 s0^2+1/9 s0^3`; `N^4(E_d-E_inf)` approaches `-80/81, -40/9, -1008/81` for `d=3,4,5` at `N=32` (`-0.988619, -4.448781, -12.456573`), with `N^2(E-E_inf)->0`.
- Counting functions and limits `2/sqrt(sγ)`, `sqrt(3/(2σs))`, `h_+=0` confirmed.

### 2.3 Floor, defect, jump counterexample

- Single-step criterion verified on 11,500 exact rational instances; variable-block criterion on 17,280; rational all-K ray iff `q|N0` on 1,920; `sqrt(2)` shortest exact-window bases `[1,3,5,17,29,29,99,169,577,985,985,3363]`.
- Cumulative defect identity and bounds verified for rationals and exact `isqrt` `sqrt(2)` cases; `L`-smooth eventual exactness verified on 1,260 cases; `L=6,s=1/2,N0=1` witness fails only at `k=0` and is exact for all `k>=1`.
- `alpha=sqrt(2)-1`: `T_N=isqrt(2N^2)-N`, `|s_N-alpha|<1/N` for all `N<=1500`; rational window last indices `[1,12,1,5,70,1]`; even/odd gaps `0.17227,0.23865,0.23254,0.11702,0.00669`; equicontinuity failure at `N=100,1000,10000` with jump `->e^{-1}`.

### 2.4 Finite-group geometry

- GF(2) boundary ranks computed explicitly: 4D fine `(links=24, rank=7, dim=17)`, coarse `(3,0,3)`; 2+1D fine `(8,3,5)`, coarse `(2,0,2)`; hence gauge-invariant dimensions `131072 vs 8` and `32 vs 4`, refuting a naive spatial-link transfer identity in `d>=2`.
- Aligned-plane twist `Q_b(C_fine(Lc)U)=C_coarse(c)Q_b(U)` verified exhaustively in 1D for `L=2..5`, `S=1..3` (115,100 cases), exhaustively in 2D for `L=2,S=1` (both directions), and on deterministic samples for `L=2,S=2` and `L=3,4,S=1` (1,056 cases).

### 2.5 Atom/no-escape and consumer constants

- Finite-time non-identifiability, tensor-product witness and character domination Lemmas A/B/C check numerically on dense grids (SU(2) Lemma A max ratio ~0.166, Lemma B ~0.0416, U(1) ratio 1.000000).
- All consumer constants reproduce to the quoted digits: `delta`, `a*`, `log(3/delta)`, pinning margins, `C*D*`, `log(3425/3416)`, `Phi_*(c)`, `x_*`, `delta_10^max`, `R_*`, `C*Phi_*(c)`, rates, `1-e^{-2c}<1/4096`; the equality family signs `theta_N^+<delta<theta_N^-` hold; prime all-ray realization `E_{N,1}=2-1_prime` has every ray limit `2` and subsequential limits `1` (prime) vs `2` (composite).

### 2.6 In-wave bridge and variable-block results

- Margin-rate constants `R(c/2)=7.64883796`, `R(c/4)=9.03582554`, `R(c/8)=10.4224666`, `R(c/16)=11.8089344`, `R(p15)=6.71864583`; gap-floor constants `A(p8)=9.5780390568`, `A(c/2)=9.7040300101`, `A(c/4)=10.3971924496`, `A(c)=a*`; sensitivity lower bounds `0.7427, 0.6718, 0.9284` reproduce and are dominated by actual gains.
- `Phi_MAC(c)=2.301490971685e-4`, root `x_crit=9.544279026589e-4=7.81867c`, `x_*=22.213c`; variable-block eventual exactness iff reduced denominator divides some partial product `P_K` confirmed on 5,520 cases.

---

## 3. Referee findings and errata

| ID | Source claim | Finding | Impact / repair |
|---|---|---|---|
| E-033-1 | SU(2) UV-tail lower bound `D_K(1/20) >= (1/15)(1-K/D_K)2^{K/20}` and `D_K(1/10)<=2`, `D_K(1/5)<=2*2^{-K/10}` (route report; repeated in X1 floor-factor note) | Each SU(2) spin occurs with multiplicity one in the one-link class-function transfer spectrum, so `D_K(t)=sum_{d=2}^{D_K}[(q^{d-1}/d+a_K)^t-(q^{d-1}/d)^t]` has no factor 2. Counting `d>=K` yields `(1/30)(1-K/D_K)2^{K/20}`, not `1/15`. | `ERRATUM` to proof constant: use `1/30`; the printed `1/15` inequality is nevertheless numerically true for `K=80..200` (actual values exceed it by a growing factor, `K=200`: 1023.8 vs 68.25), and thresholds `t_U=1/10` survive unchanged. Upper bounds `2, 2*2^{-K/10}` are true but loose by factor 2 (tight multiplicity-one bounds `1, 2^{-K/10}`). |
| E-033-2 | Route report selected number `K=64: D_K(1/2)` upper bound `3.125e-5` | Exact value `2*2^{-64/4}=2^{-15}=3.0517578125e-5`; the report's own checks-log table correctly prints `0.000031`. | Cosmetic `ERRATUM`; no inequality or conclusion changes. |
| Editorial | 2D SU(2) no-partial-escape proof intermediate display `∫χ_j dP_N=q_j^{(N)}` | For normalized `dP_N=w dg/c_0` and `q_j=c_j/(d_j c_0)`, one has `∫χ_j dP_N=d_j q_j`. The next display `d(1-q_j)=∫(d-χ_j)dP` and all conclusions use the correct identity. | Editorial notation correction only; theorem survives. |

Independent confirmation of earlier X1 findings: naive spatial-link operator refuted (`131072` vs `8`, `32` vs `4`); the exact Schatten identity survives only for the fibre/OS operator or partition-function coarse traces; the SU(2)/U(1) floor factors must be restricted to `10|K` / `4|K` when written without `phi_10(K)`/`phi_4(K)`; the shifted-action normalization repairs are valid. No other error was found in the replicated claims.

---

## 4. Scope verdicts by ledger target

| Target | Referee verdict | Label | Actual 4D SU(2) Wilson |
|---|---|---|---|
| Leading route `(ALIM-mod-C)+(SCH_p)` | Exact identity/equivalence, Lemma S, analytic-tube bound (Markov kernel/fibre operator) and 2D `t_U=c` obstruction replicate; naive coarse spatial-link reading refuted | `PROVED` abstract/fibre-OS; `COUNTEREXAMPLE` naive operator; `COUNTEREXAMPLE` 2D gauge | `OPEN` (all route hypotheses open) |
| `(CTL)_s` full sequence | No replicated or new actual-Wilson proof; ray results insufficient; floor jump abstract only | `OPEN` | `OPEN` |
| `(P)_s` / no-escape | Atom dichotomy, finite-time non-identifiability, tensor witness, 2D no-partial-escape (continuous groups) replicate | `PROVED` abstract / `PROVED` 2D gauge | `OPEN` |
| `(FV-LIM)/(RG-LIM)` and all-`L` block-spin | Partition-function/twisted identity and aligned-plane twist survive; naive spatial-link identity refuted; 2D `(RG-LIM)` exact classification unaffected | `PROVED` geometry; `COUNTEREXAMPLE` naive operator | `OPEN` |
| Floor-compatible sequences | Complete exact-arithmetic classification, defect, jump and conull-irrational abstract counterexample survive | `PROVED` floor arithmetic; `COUNTEREXAMPLE` abstract | floor smoothing `OPEN` |
| 2D U(1)/SU(2)/`Z_q` limits and UV exponents | Limits, thresholds, subleading coefficients, counting exponents and `t_U` separators replicate with errata E-033-1/E-033-2 | `PROVED` reduced models | 4D separator `OPEN` |
| Single-time `X_cont(s)<=c` | Boundary trichotomy and equality family signs replicate; no actual-Wilson evaluation | `OPEN` (boundary classified) | `OPEN` |
| Consumer bridge `(B_tun)`/Smith `E`/mass gap | Constants, margin-rate inversion, sensitivity bounds, `Phi_MAC`/`x_crit`, floor rules replicate; all consumer implications remain conditional on named open/input leaves | `PROVED` algebra; `PROVED-CONDITIONAL` bridge | `OPEN` |

---

## 5. Remaining OPEN items and next decisive tests

1. **Actual-Wilson `(CTL)_s`:** needs full-sequence uniform tightness `(U)` plus discrete-time/rational convergence, or a genuine Wilson uniform floor-smoothing/equicontinuity estimate; the abstract floor jump shows none of rational convergence, tightness, or floor-locality alone suffices.
2. **Actual-Wilson `(P)_s`:** needs a 4D density-of-states lower bound `lim_{M->infty} liminf_N n_{e,N}(M)=infty` in every centre sector, or exclusion of finite-`k`/total escape; 2D convolution proofs do not transfer.
3. **Actual-Wilson route `(ALIM-mod-C)+(SCH_p)`:** requires `(ALIM-mod-C)` and `(SCH_p)/(U)_ray` (or a fixed-tube analytic bound) for the true fibre/OS coarse operator, plus cross-ray/floor control; all are open. The present referee results do not narrow these beyond the algebraic reformulations already recorded.
4. **Actual-Wilson `(B_tun)`/Smith `E`/mass gap:** remain open; no 2D, finite-group, abstract or conditional constant in this report is an actual-Wilson estimate.

---

## 6. Reproducibility

Run `python3 replicate.py > replicate.log` from the report directory. The script is pure Python 3 standard library, deterministic, reads no files, and ends with `REPLICATION SUMMARY PASS=74 FAIL=0` (exit code 0). Files: `REPORT.md`, `replicate.py`, `replicate.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
