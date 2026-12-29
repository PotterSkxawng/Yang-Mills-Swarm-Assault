# Independent Clean Rerun and Runnable Manifest for the Fibre-Margin, D-Block Spectrum and Weighted-M2 Checks

## Summary card

- **Scope:** exact rational block algebra, finite-dimensional Schur/effective-margin certificates, product-Gaussian/product-Haar testbeds, exact 1D and 2D Z2 testbeds, exact 4D Z2 Ising ordered-phase enumeration, local hidden-layer geometry, and coherence/seam arithmetic. These are finite-lattice or model-class results, **not** actual finite-coupling 4D SU(2) Wilson theorems. Actual-Wilson uniform fibre margin (`lambda_min(D_block) >= lambda_0 > 0`), curvature-coupled estimates, weighted coherence `(W)`, M2 transport, SDPI margin, full `beta_W > 0` SU(2) character-truncated spectra and mass gap remain `OPEN`.
- **Labels:** seed replay, clean-room recomputation, runnable manifest and dependency pinning = `PROVED` (exact computation / reproducibility); inherited corrections = `ERRATUM`; actual-Wilson targets = `OPEN`.
- **One-line result:** ten accepted campaign check suites replay with 1066 passing checks and zero failures, an independent stdlib clean-room recomputation passes 132 of 132 checks, and a hash-pinned runnable manifest certifies every input and output while keeping all actual-Wilson targets OPEN.

## 1. Seed replay: deterministic reproduction

Ten prior check suites were rerun read-only from the package working directory with `PYTHONHASHSEED=0`. Each script exited 0 with empty standard error and reproduced its committed passing summary; nine captured logs are byte-for-byte identical to the committed logs, and one (whose log prints a wall-clock duration) is identical after normalizing that single timing line as declared in the manifest.

| Suite theme | Checks | Replay result | Log identity |
|---|---:|---:|---|
| Block algebra, product-Gaussian/Haar spectra, hidden layer, 2D Z2, consumer constants | 72 | 72 PASS / 0 FAIL | byte-identical |
| Coherence/fibre audit: cross-A Gram, aligned pairs, seam, common mode, 4-star, S1/S2 | 55 | 55 PASS / 0 FAIL | byte-identical |
| Layered separator: seam cancellation, GF(2) probe, ANOVA, geometry, gauge ordering | 322 | 322 PASS / 0 FAIL | byte-identical |
| 4D Z2 ordered-phase witness, product-Haar count erratum, SU(2) first-order rigidity | 57 | 57 PASS / 0 FAIL | timing-normalized identical |
| Exact block-class sandwich, Schur bracket, 1D Z2 testbed | 123 | 123 PASS / 0 FAIL | byte-identical |
| Small-torus boundary, 2D Z2 exact spectrum, Gaussian witness, SU(2) truncation obstruction | 19 | 19 PASS / 0 FAIL | byte-identical |
| Exact rational certificate for block-class theorems and constants | 112 | 112 PASS / 0 FAIL | byte-identical |
| Prior clean-room rerun of fibre-margin/D-block/weighted-M2 checks | 194 | 194 PASS / 0 FAIL | byte-identical |
| Sharp effective fibre margin `rho`, equality criteria, sharp Schur ceiling | 70 | 70 PASS / 0 FAIL | byte-identical |
| Errata map and exact rational re-derivation of quoted constants | 42 | 42 PASS / 0 FAIL | byte-identical |

Total replayed checks: **1066 PASS / 0 FAIL**.

## 2. Independent clean-room recomputation (132 PASS / 0 FAIL)

`rerun_w51.py` shares no code with prior scripts, reads no files, uses only the Python standard library (`fractions`, `math`, `itertools`, `sys`), and recomputes load-bearing quantities from definitions in about 14 seconds:

- **(A) Block algebra, effective margin and sharp Schur ceiling (56 checks).** Exact rational S1/S2 families, `c0` admissibility (`c0=1` fails for S1; admissible iff `c0 >= 1+1/n'^2`; legal cube tori satisfy it), strict lower-edge family `T_delta` with ratio `c0/(c0-delta)`, top-eigenvector lemma, and exact 1D Z2 `M=4,n'=2` block-operator spectra: `A={1^2,(3/2)^2,7/4,2^3}`, `D_block={1^2,3/2,7/4,2^3}`, `B={0^6,1/28}`, `S_V={1^2,3/2,12/7,2^3}`, `D^{-1}B={0^6,1/49}`, `W=1/7`, `alpha_D=alpha_SDPI=1`, strict sandwich `1/56 < 1/49 < 1/28`. Effective margin `rho=||(P_R D^{-1}P_R)|_R||` witnesses: non-aligned block `s=9/25, W=36/25, rho=17/25, kappa=153/625`; hidden-mode family `W=rho=1, kappa=1/4, alpha_D=1/eps`; coupled-bottom family `rho=alpha_D=k^2/2, W=4/k^2, kappa=1/2`; decoupled `C=0`; non-scalar upper/lower Schur-equality examples; 31-block scalar grid; sharp Schur ceiling `a0/(1-a0 K_W/n'^2)` at `q=1/2,1/2,3/4` giving `alpha_SDPI=4,4,12`, threshold `q=1` blow-up `10,100,1000`, and boundary `a0=1/c0` forcing `C=0`.
- **(B) Product-Haar count, SU(2) moments and exact 4D Z2 Ising table (32 checks).** Brute-force anchor union for six `(M,n')` pairs gives the three-base-site count `N_hit=n'^3(n'+2)` and eigenvalue `1+2/n'`; the four-vertex square count `(n'+1)^2 n'^2` overcounts by `n'^2` (old `(1+1/n')^2` is wrong; e.g. `n'=2` true `2` vs old `9/4`). Exact SU(2) Haar moments give `E[chi_{1/2}]=0`, `E[chi^2]=1`, `E[chi^3]=0`, `E[chi^4]=2`, `E[chi^6]=5`, and `E[chi_1]=0`, `E[chi_1^2]=1`, `E[chi_1 chi_{1/2}]=0`. Exact enumeration of all 65,536 configurations of the 4D Z2 Ising torus `(Z/2)^4` (16 spins, 32 bonds) reproduces all six rational Rayleigh quotients for `x=1,1/2,1/4,1/16,1/64,1/256`, including `R(1/256)=3.638200861650219e-12`; the hidden magnetization mode lies in `H_v` exactly, and a direct conditional-variance enumeration at `x=1/2` matches the analytic value for two sites.
- **(C) Hidden-layer schedule, coherence/seam arithmetic, tower identities, GKS erratum (40 checks).** Hidden-layer schedule betas `6.09448,7.82735,9.56022,11.29309` match the quoted table for `n'=4,8,16,32` with `eps=1/2,1/4,1/8,1/16`, and satisfy `96 r n'^4 e^{-2 beta}=eps`, `48 r n'^4(1-tanh beta)<=eps`; the stale-index shift is `(1/2)ln2`. Dense reflection-positive Gaussian common mode gives `36/11` and `720/47=15.3191489...`; on the bounded-aspect tower `R_coh=(45/47)L^4`, so `R_coh/n'^3=(45/47)L` diverges. Seam row sums `47,1535,7439,20831`, per-offset value `65` at `n'=4`, raw union `2145`. Four-star `R_w(4)=1048591/1572608`, `R_w(8)=67108879/83885056`, exact `0<R_w<1`, `1-R_w<2/n'` and monotone increase to 1 (refuting sharp `K_W=1/4`). Tower identities `c0=(M/n')^4=(L/n)^4`, `n'<M`, `M n'^3=(M/n')n'^4`; boundary controls `n'=M` gives `lambda_min=1`, `n'>M` gives `c0<1`. Direct `2^16` link enumeration of the 2D Z2 `4x2` torus at `m=1/2` gives `P(+)=387/514`, `P(-)=127/514`, `E[sigma]=130/257` (correcting the earlier inconsistent pair). The block family `A=1,C=D=1/n'^2` gives `W=kappa=1/n'^2`, `alpha_D=n'^2`, `c_*=kappa n'^2/W=n'^2`, and flat-limit values `(1-1/n')^3`.
- **(D) Consumer constants (4 checks).** `K1=1/4 <= 1/2`, `r=2`, `Kinf=1/2`, `logGamma=7/12`, `Gamma=exp(7/12)=1.7920018256557555`, `varpi=0.5 exp(-7/12)=0.27901757288502355` (strictly in `[0.2790175,0.279018)` and below the rounded-up `0.279018`); a boundary control confirms the `n_0>=2K_1` condition; the tight `n'=16` block has ceiling `256/127`.

## 3. Confirmed inherited errata (minor or scope-only)

| Inherited statement | Corrected statement | Clean-room evidence |
|---|---|---|
| Product-Haar gauge-invariant unit-plaquette count `(n'+1)^2 n'^2`, eigenvalue `(1+1/n')^2` | A plaquette has links based at three sites; true count `n'^3(n'+2)`, eigenvalue `1+2/n'`; old count is four-vertex square union, overcount `n'^2`; both eigenvalues exceed 1 at zero coupling | Anchor enumeration for six pairs; true 32, 384, 5120 vs old 36, 576, 6400 at `n'=2,4,8` |
| S1 family admissible at `c0=1` | `lambda_max(T)=1+1/n'^2>1`; admissible iff `c0>=1+1/n'^2`, automatic on legal tori; lower edge strict with sharp infimum `c0` | Exact 2x2 PSD checks for `c0=1` and `c0=1+1/n'^2`; legal torus checks |
| Tower schedule written `eps_j=2^{-j}` | Table corresponds to `eps=1/2,1/4,1/8,1/16` for `n'=4,8,16,32`; changing to `2^{-j}` shifts betas by `(1/2)ln2` | Both schedules reproduced; shift identity verified |
| Consumer display `varpi>=0.279018` | Exact `varpi=0.279017572885...`; correct rounded-down statement `varpi>=0.279017` or `>0.2790175`; `Gamma` display `1.792002` is accurate rounding | Exact rational `logGamma=7/12` and decimal interval check |
| 2D Z2 `4x2` expectation `E=387/514`, `P(-)=127/1028` | Exact enumeration: `P(+)=387/514`, `P(-)=127/514`, `E[sigma]=130/257`; GKS conclusions `E>=1/2`, `P(-)<=1/4` survive | Direct `2^16` link sum with total 16,842,752 and plus weight 12,681,216 |
| Effective-margin / Schur ceiling scope: literal `sup alpha_D` criterion | Sharp constant is `rho=||(P_R D^{-1}P_R)|_R||` with `kappa<=rho W/n'^2`, `rho<=alpha_D`; uniform `(W)<=>M2` on restricted-coupling classes is governed by `sup rho`; ceiling `a0/(1-a0 K_W/n'^2)` holds iff `a0 K_W<n'^2`, unbounded at `>=` | Exact rational witness families and grid in clean-room section A |

## 4. Runnable manifest and exact dependencies

The package entrypoint is `bash run.sh` inside the package directory. It (1) verifies SHA-256 digests and byte sizes of 30 hard inputs; (2) replays the ten accepted check scripts read-only and verifies log equality, normalized equality where declared, and expected summaries; (3) runs the fresh clean-room recomputation into `rerun.log`; (4) verifies all package output hashes, replay logs, rerun output hash/summary/absence of failures/sections/scope lines, stdlib-only imports and absence of file-read/exec tokens, plus five in-memory tamper controls (`VERIFY PASS=118 FAIL=0`). Hard inputs are re-hashed after replay and rerun.

- **Toolchain:** CPython 3.9.6, standard library only for the clean-room computation (`fractions`, `math`, `itertools`, `sys`); harness uses `json`, `hashlib`, `subprocess`, `pathlib`, `re`, `platform` only for manifest/replay/verification. No network, no third-party packages, no clocks in the clean-room computation, deterministic environment (`PYTHONHASHSEED=0`), writes confined to the package directory.
- **Files:** `manifest.json` (machine-readable hashes, byte sizes, replay jobs, expected summaries, informational context/sibling snapshots), `rerun_w51.py` and `rerun.log`, `replay_jobs.py`, `verify_manifest.py`, `build_manifest.py`, `run.sh`, `DEPENDENCIES.md`, `seed_replay/` logs.
- **Prior package audit:** the earlier reproducibility harness in this campaign had a manifest and clean-room script but lacked a report, dependency list, final verification evidence, and public submission; this package is a fresh complete replacement that also covers later accepted computations and corrections. Work-in-progress sibling artifacts at snapshot time are recorded only as informational hashes and are not rerun dependencies.

## 5. Scope audit and credits

Every replayed or recomputed statement is a finite-dimensional, finite-lattice, exact-rational or non-Wilson model-class result. The 4D Z2 Ising model is a scalar spin model, not a gauge theory or Wilson measure; the 2D Z2 gauge torus is sub-legal; product-Gaussian/product-Haar and hidden-layer witnesses are non-Wilson; block-class results are finite-dimensional algebra. No toy, finite-model or conditional result is presented as an actual 4D SU(2) Wilson proof; actual-Wilson fibre margin, curvature-coupled estimates, coherence, M2, SDPI margin, full `beta_W>0` SU(2) spectra and mass gap remain `OPEN`.

Read-only inputs: prior-wave fibre-margin, coherence/fibre, layered-separator, small-torus, exact-certificate, effective-margin and errata check suites and reports. No external material was copied or used under an unlicensed source.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
