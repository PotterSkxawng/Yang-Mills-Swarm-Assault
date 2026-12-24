# Clean-room manifest rerun of tuned-box Wilson constants and truncation checks

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (clean-room certified rerun): an independent, manifest-driven, pure-stdlib harness reruns 12 load-bearing computations (129 subchecks) from the tuned-box/truncation seed reports with **12/12 checks PASS, 129/129 subchecks PASS, 0 errata**. All 12 read-only seed artifacts match their pinned SHA-256 hashes.
  2. `PROVED` (certified constants): `c=1/8192`, `delta=e^c-1=1.220777633837710763e-4`, `a_*=log(1/delta)=9.010852311502157…`, `log(3/delta)=10.109464600170266…`, multiplicity thresholds `a_*+log M` (`M=2,3,4,7,8,16,64`), consumer functions `Phi(c)=2.301490971685e-4<2/137` and `Phi_*(c)=2.7942523523e-5<2/137`, with certified brackets `Phi(x_crit)=2/137` at `x_crit≈9.544279e-4` and `Phi_*(x_crit*)=2/137` at `x_crit*≈2.7115718e-3`.
  3. `PROVED` (finite algebra / rational inequalities): fixed-box `q_T<=2/31/(1-2/93)=186/2821=6/91=0.065934…`, `X>=log(60/31)=0.660357…>c`; consumer floor `64*32^19*137^2<4*63^19` and `8*32^10*137<2*63^10`, giving `D<0.009145012<2/137` at `R=20`; `R_min=18.6190913…`; `X(T_1)` bound `1.786135e-5`; sharp two-block extremizer polynomial identity (`lambda=100/27`, `rho=5/6` sample); entropy identity `q_T-log M_eff=-log S`; equal-gap boundary `X=c` at `a_*+log(d-1)`; trace-power ratio `999.5006662`; adaptive thresholds `eps_max`.
  4. `PROVED-CONDITIONAL` (tail algebra certified; conditional on exact truncated finite-slice entries): `(1,1,1)` beta=2,N=4 `rho_sharp=0.01611426686`, `delta_sharp=26.16318212`, `delta_prev/delta_sharp=4-r_N=3.9989940046`; N=5 `rho_sharp=0.005977442987`; 1% cutoff `N_min` improves from the previous-tail bound 6 to sharp 5; sector `(1,0,0)` beta=2,nmax=4 `delta_e^sharp=17.363974`.
  5. `PROVED` (reduced-model/testbed brackets): 2D SU(2) root `x_B=9.010852611921…`, shift `x_B-a_*=3.00419e-7`, `M_eff=1.0000003004`, `X(a_*)-c=3.667e-11>0`; rotor `x_*∈[10.109545976,10.109545979]`, `M_eff∈[3.0002441374,3.0002441464]`, `beta_eff∈[0.02472910262,0.02472910263]`, `g^2∈[161.75273562,161.75273566]`; sector-convex certificate reverses the uniform split bound (`9.45954e-4` fail vs `4.83174e-5` pass, gain `19.58x`); single-plaquette `q_1(pi)<0`, `q_2 min=0.1312102288>0`, `q_3(pi)<0`, `delta_4=0.52216034<1` at beta=2, `eta_22(10)=2.3515698232e-9`, `eta_25<target<eta_24`, and the earlier wrong-norm formula ratio `4.903`.
  6. `NUMERICAL` (comparator arithmetic): 4D free massive scalar thresholds `mu1=12.23745310`, `mu3=13.46669611`, `M_eff=25.19387192`, `86.12879579`; product-Hellinger `beta=2,N=2,P=96`: `0.31893<=TV<=0.73222` with exponential divergence in volume.
  7. `OPEN`: actual 4D SU(2) Wilson `X_N(s)<=1/8192` at one pinned tuned box, `(B_tun)`, `(B°)`, `(P)`, Smith `E`, and the mass gap. This rerun adds no actual-Wilson theorem or counterexample.
- **Scope.** Exact rational/interval arithmetic, finite-dimensional block algebra, lower-dimensional/reduced-model and single-plaquette comparators. Everything conditional on finite-slice truncated entries is marked `PROVED-CONDITIONAL`; free-field and Hellinger numbers are `NUMERICAL` inputs to proved inequalities. No toy-to-Wilson upgrade.
- **Constants.** `c=1/8192`; `delta=1.220777633837710763e-4`; `a_*=9.010852311502157…`; `log(3/delta)=10.109464600170266…`; `Phi(c)=2.301490971685e-4`; `Phi_*(c)=2.7942523523e-5`; `2/137=0.01459854…`; `q_T<=186/2821`; `X>=log(60/31)=0.66035736`; `R_min=18.6190913`; `rho_sharp(2,4)=0.01611426686`; `delta_sharp(2,4)=26.16318212`; `delta_e^sharp=17.363974`; `x_B=9.010852611921…`; `x_B-a_*=3.00419e-7`; rotor `x_*=10.1095459776…`; `eta_22(10)=2.3515698232e-9`.
- **Files.** `REPORT.md` (this report); `manifest.json` (dependency list, 12 seed SHA-256 pins, expectations, tolerances); `verify_all.py` (12 checks, 129 subchecks, tamper mode); `cleanroom_math.py` (independent directed-interval arithmetic and Bessel series); `run.sh` (entrypoint); `README.md`; `run_record.json` (hashes, Python/platform, timings, per-subcheck results, exit code); `logs/clean_rerun.log`; `logs/tamper_test.log`.
- **One-line public summary.** An independent manifest-pinned, pure-stdlib clean-room rerun reproduces 12 groups of tuned-box constants, sharp compression/tail ceilings, 2D SU(2)/rotor/truncation checks (129/129 subchecks PASS) with a 12/12 corruption-detection test and exact dependency record.
- **Opening exploited -> result -> ledger status change.** Seed computations from the sharp two-block compression theorem, tuned-box multiplicity/2D SU(2) calibration, rotor/sector-convex certificate, and single-plaquette `eta_N`/Hellinger analyses -> independent clean-room rerun package with hash-pinned inputs, 12/12 PASS, tamper 12/12 detected, 0 discrepancies -> campaign items C01-L4 (character/truncation constants) and C01-L5 (norm-only sharp tail) gain a reproducible, manifest-driven, isolated-mode evidence artifact; constants feeding C01-L2/L3/L8 are re-certified; actual 4D SU(2) Wilson items remain `OPEN`.

---

## 1. Package, manifest, and exact dependency list

The rerun package is fully self-contained and deterministic. It does **not** import or execute any seed script; seed artifacts are read only to verify SHA-256 provenance pins.

Entrypoints:

```sh
./run.sh              # seed hashes + 12 checks + tamper test
./run.sh --quick      # seed hashes + 12 checks
python3 -I verify_all.py
python3 -I verify_all.py --tamper all
```

`-I` (isolated mode) removes user site-packages and environment variables from the import path. Exact dependency list:

- Python >= 3.9 (verified on CPython 3.9.6, macOS arm64).
- Standard library only: `argparse`, `decimal`, `fractions`, `hashlib`, `json`, `math`, `os`, `platform`, `sys`, `time`.
- Local files: `verify_all.py`, `cleanroom_math.py`, `manifest.json`.
- No third-party packages, no network, no subprocesses, no Lean.
- Provenance: `manifest.json` pins 12 read-only seed files (6 reports, 2 logs, 1 table, 2 campaign dossiers plus one seed check script) by SHA-256; `run_record.json` records manifest/harness/math-library hashes and Python/platform metadata.

`run_record.json` from the final run records `seed_hash_status=PASS`, `summary={checks:12, pass:12, fail:0}`, `exit_code=0`.

## 2. Result matrix (M01-M12)

| ID | Computation rerun | Ledger | Label | Key independent output |
|---|---|---|---|---|
| M01 | Constants, multiplicity thresholds, consumer map | C01-L2, L8 | PROVED certified | `delta=1.220777633837710763e-4`, `a_*=9.010852311502157`, `Phi(c)=2.301490971685e-4`, `Phi_*(c)=2.7942523523e-5`, both `<2/137`; `x_crit`/`x_crit*` brackets verified |
| M02 | Fixed-box `16T^4 eps<=3/32` arithmetic + consumer floor | C01-L3, L8 | PROVED | `q_T<=6/91=0.06593407`, `X>=log(60/31)=0.66035736`; `64*32^19*137^2<4*63^19`, `R_min=18.61909135`, `D_R20=0.009145012` |
| M03 | Sharp two-block compression norm and extremizer | C01-L5, L4 | PROVED algebra + scan | Exact polynomial identity for `lambda=M a^2 b/(2a-b)`; sample `lambda=100/27`, `rho=5/6`; 1500 feasible contractions 0 violations; grid attainment `maxdev=1.1e-16` |
| M04 | Sharp `(1,1,1)` tail and identity `delta_prev/delta_sharp=4-r_N` | C01-L5, L4 | PROVED-CONDITIONAL | beta=2,N=4: `r=1.005995402946e-3`, `rho_sharp=0.01611426686`, `delta_sharp=26.16318212`, ratio `3.9989940046`; `N_min` 5 vs previous 6 |
| M05 | Sector `(1,0,0)` sharp tail beta=2,nmax=4 | C01-L5, L4 | PROVED-CONDITIONAL | `b2/a2=c5/c1`; `delta_e^sharp=17.363974` |
| M06 | Tuned-box entropy identity, boundary, counterexamples, `eps_max` | C01-L2, L5 | PROVED / COUNTEREXAMPLE | Exact `r1^M Meff=S`; `X=c` at `a_*+log(d-1)` for d=2,3,8,64; `X(d=3,q=a_*+0.3)=1.808585e-4>c`; tensor `2.221235e-4>c`; trace ratio `999.5006662`; all six `eps_max` values |
| M07 | 2D SU(2) heat-kernel calibration | C01-L2, L7 | PROVED comparator | `x_B=9.010852611921`, shift `3.00419e-7`, `M_eff=1.000000300419`, `X(a_*)-c=3.667002e-11>0` |
| M08 | 4D free massive scalar thresholds | C01-L7 | NUMERICAL comparator | `mu1=12.2374530987`, `mu3=13.4666961129`, `M_eff=25.19387192` and `86.12879579`, shift equals `log M_eff` |
| M09 | Rotor threshold, `M_eff`, `beta_eff`, `g^2`, shells | C01-L7, L4 | PROVED reduced model | Certified signs at `xlo`/`xhi`; `x_* in [10.109545976,10.109545979]`; `M_eff in [3.0002441374,3.0002441464]`; `g^2 in [161.75273562,161.75273566]`; `g1=3,g2=6`; `k=1` tail `8.13719e-5` |
| M10 | Sector convex `A*` vs uniform split certificate | C01-L4, L6 | PROVED + NUMERICAL demo | Uniform `9.45954299e-4>delta`, convex `4.83174364e-5<delta`, gain `19.58x`; 50 feasible extremal-lemma samples pass |
| M11 | Single-plaquette `eta_N`, positivity, earlier-norm erratum | C01-L4, L5 | PROVED certified | beta=2: `q1(pi)=-0.73251<0`, `q2_min=0.1312102288>0`, `q3(pi)=-0.039075<0`, `delta4=0.52216034<1`; `eta_22(10)=2.3515698232e-9`; `eta_25<target<eta_24`; wrong-norm ratio `4.903` |
| M12 | Product-Hellinger volume-uniformity arithmetic | C01-L5 | PROVED inequality + NUMERICAL input | `H^2=3.99294e-3`, `P=96`: `0.31893<=TV<=0.73222`; lower bound `>0.999999` at `P=10^5` |

## 3. Method notes (clean-room, no seed imports)

- **Interval arithmetic.** `cleanroom_math.py` implements closed `Decimal` intervals with directed rounding (`ROUND_FLOOR`/`ROUND_CEILING`, 72-digit precision): multiplication/division/integer powers/square roots, `exp(x)` (positive Taylor + geometric tail), `exp(-x)` (range reduction + interval squaring), `ln` (range reduction + `2 atanh` series with rigorous remainder, `ln 2` series), `pi` (Machin), and SU(2) Bessel `I_n(beta)` (positive power series with geometric tail). Certified sign decisions are made from interval endpoints only; floats are used solely for reporting or deliberately `NUMERICAL` comparators (M08, M12 input).
- **Constants (M01).** `delta` is obtained from `exp(c)-1`; `a_*` from `ln(1/delta)`. The consumer function `Phi(x)=2 sum_{i=0}^3 2^{3-i} log(1+(e^{2^{3+i}x}-1)^2)` and its `Phi_*` variant (`2^{3+i}` replaced by `3^i`) are enclosed directly; both are proved below `2/137` at `x=c`, and the exact rational target `2/137` is bracketed by sign-verified `Phi` evaluations around `x_crit` and `x_crit*`.
- **Sharp compression theorem (M03).** For a general block `D=diag(a^2,b^2)`, `P=diag(1,0)`, `K=[[1-rho,q],[q,rho]]` with `rho=a/(2a-b)` and `q^2=rho(1-rho)`, the harness verifies in exact `Fraction` algebra that `trace K=1`, `det K=0`, `0<rho<1`, and that `lambda=M a^2 b/(2a-b)` satisfies the residual characteristic equation `lambda^2 - M b^2 rho lambda - M^2 a^2 b^2 q^2=0`. A deterministic 1500-sample scan of feasible 2x2 contractions (`0<=K<=I`, `D=diag(1,r)`) finds zero violations of `||T-B||<=b/(2-b)` and reaches `0.9729` of the bound; the explicit extremizer attains the bound to `1.1e-16` over an eight-point `r` grid.
- **Sharp `(1,1,1)` tail (M04) and sector tail (M05).** At beta=2, `c_n=2 I_{n+1}(2)/2=I_{n+1}(2)`, `r_N=c_{N+1}/c_0`; outward `sqrt` and division give `rho_sharp=sqrt(r)/(2-sqrt(r))`, `delta_sharp=e^{3 beta} c0^3 rho_sharp`, `delta_prev=e^{3 beta} c0^3(2 sqrt(r)+r)`. Intervals reproduce the sharp-tail reference table to its printed precision and certify the identity `delta_prev/delta_sharp=4-r_N` (`3.9989940046` at N=4, `3.9998587741` at N=5). At 1% relative target, `rho_sharp(2,4)>1e-2>rho_sharp(2,5)` (sharp `N_min=5`) while `rho_prev(2,5)>1e-2>rho_prev(2,6)` (previous-tail `N_min=6`). Sector `(1,0,0)` at beta=2,nmax=4 uses `a^2=c_1 c_0^2`, `b^2=c_5 c_0^2`, `s=sqrt(b^2/a^2)`, yielding `delta_e^sharp=17.363974` (consistent with the printed `17.36`).
- **Tuned-box algebra (M06).** Exact `Fraction` check of `r_1^M sum_j (r_j/r_1)^M = sum_j r_j^M` for a five-level rational spectrum at `M=17` (numeric difference `4.4e-16`). Equal-gap rank-`d` boundary: at `q=a_*+log(d-1)`, `X=log(1+(d-1)e^{-q})=log(1+delta)=c` to `8.3e-17` for `d=2,3,8,64`. Counterexamples: `d=3,q=a_*+0.3` gives `1.808585e-4>c`; a 3-fold tensor power at `a_*+0.5` gives `2.221235e-4>c`; adaptive truncation thresholds `eps_max(M,Delta)=e^c(1-e^{-Delta})/M` match the reference table for `M=10^3,10^6,10^9` and `Delta=10^-4,10^-5`.
- **2D SU(2) calibration (M07).** Decimal bisection locates `x_B` for `Z(x)=sum_{m>=0} e^{-x m(m+2)/3}=e^c`; a rational grid bracket is then verified with outward intervals: `Z(L)>e^c_hi` and `Z(H)<e^c_lo`, giving `x_B=9.010852611921…` (width ~`3e-12`). The shift `x_B-a_*` agrees with `log M_eff`, `M_eff=delta e^{x_B}=1.000000300419`, and at `x=a_*` the interval `Z(a_*)` still exceeds `e^c`, with `X(a_*)-c=3.667002e-11>0`.
- **4D free scalar comparator (M08).** Independent enumeration of momentum triples `(a,b,c)∈[0,18]^3` with multiplicities and reciprocal-temperature sum `K=8`; bisection solves `X_species(mu)=c` for species 1 and 3, reproducing `mu1,mu3` and the exact exponential multiplicity penalty `M_eff=delta e^{mu}`.
- **Rotor (M09).** `theta_3(x)=1+2 sum_{n>=1}e^{-x n^2}` is enclosed with exact tail bounds (`N=4`); `theta_exc=(theta_3^3-1)/2` is evaluated on a rational grid bracket, and exact interval signs `theta_exc(xlo)>delta_hi`, `theta_exc(xhi)<delta_lo` prove `x_* in [10.109545976,10.109545979]`. Derived intervals match the certified `M_eff`, `ln M_eff`, `beta_eff=1/(4x_*)`, `g^2=16x_*`, `x_*-(a_*+ln3)=8.1377e-5`, and shell degeneracies `g1=3,g2=6,g3=4,g4=3,g12=4`; the `k=2` shell ratio and `k=1` truncation relative error are `8.1372e-5`.
- **Convex sector certificate (M10).** With identical demo data (`Phi_tot=0.019`, `d_min=6`), the uniform split bound is `9.45954299e-4>delta`, while the sector convex bound `sum_e A*(Phi_e,u_e,k_e)` is `4.83174364e-5<delta` (gain `19.58x`), reversing fail to pass. The extremal formula `A*(Theta,u,k)=M u^k+r^k` (`M=floor(Theta/u)`, `r=Theta-Mu`) is spot-checked against 50 feasible vectors.
- **Single-plaquette tails (M11).** At beta=2, interval Bessel ratios give `q_1(pi)=-0.73251<0`, global quadratic minimum `q_2=0.1312102288>0`, `q_3(pi)=-0.039075<0`, and `delta_4=0.52216034<1`, certifying non-monotone positivity (`N=2` positive, `N=3` negative, `N=4` positive). The exact `L^2` tail `eta_N=(sum_{n>N}(n+1)^2 r_n^2)^{1/2}` at beta=10 gives `eta_22=2.3515698232e-9`, strictly decreasing through `eta_25=1.69448393e-11`; with target `ln(1+2e-6)/24576=8.13801270e-11`, `eta_25<target<eta_24`. The earlier wrong-norm formula omitting the `(n+1)^2` weight gives `4.796121e-10`, a factor `4.903` below the true tail.
- **Hellinger arithmetic (M12).** Using the reported `H^2=1-B=3.99294e-3` at beta=2,N=2, the proved sandwich `1-B^P<=TV<=sqrt(1-B^{2P})` gives `0.31893<=TV<=0.73222` at `P=96`; at `P=10^5` the lower bound exceeds `0.999999`.

## 4. Corruption / non-vacuity test

`python3 -I verify_all.py --tamper all` multiplies every numeric expectation in `manifest.json` by `1.01` and requires **every** check to fail. Result (`logs/tamper_test.log`): all 12 checks M01-M12 detected tampering (`TAMPER_TEST_PASS`), with multiple failing subchecks per check. This rules out vacuous tolerances and confirms that each check's comparisons are live against the manifest expectations.

## 5. Scope, ledger status, and errata

- **Ledger items changed:** C01-L4 and C01-L5 computational evidence is now a manifest-pinned, isolated-mode, hash-verified reproducible package (12/12 checks, 129/129 subchecks, corruption test 12/12). Constants used by C01-L2, C01-L3, and C01-L8 are independently re-certified.
- **Actual 4D SU(2) Wilson:** `X_N(s)<=1/8192` at one pinned tuned box, `(B_tun)`, `(B°)`, `(P)`, Smith `E`, and the mass gap remain **OPEN**. The harness verifies finite algebra, certified interval constants, and reduced-model/single-plaquette comparators only; `(1,1,1)` tail brackets remain conditional on exact truncated entries; scalar/Hellinger inputs are labeled `NUMERICAL`.
- **Errata:** none found. Every reproduced constant agrees with the seed reports within the declared tolerances; the only historical discrepancy re-checked is the earlier wrong `eta_N` norm, independently confirmed too small by the factor `4.903`.
- **Distinctness:** this package is a manifest/hash/dependency reproducibility artifact with an isolated-mode runner, run record, and corruption test; it does not issue referee verdicts or claim new proof/counterexample results beyond the seed statements.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
