# Independent Clean Rerun and Runnable Manifest for the Fibre-Margin, D-Block Spectrum and Weighted-M2 Checks

## Summary card

- **Scope:** exact rational block algebra, product-Gaussian and product-Haar testbeds, exact 2D Z2 `4x2` enumeration, local product `SU(2) x Z2` hidden-layer geometry, constrained pure-link layered separator, and finite combinatorial checks. These are finite-lattice or model-class results, **not** actual finite-coupling 4D SU(2) Wilson theorems. Actual-Wilson uniform fibre margin (`lambda_min(D_block) >= lambda_0 > 0`), weighted coherence `(W)`, M2 transport, SDPI margin and mass gap remain `OPEN`.
- **Labels:** seed replay, clean-room recomputation, runnable manifest and dependency pinning = `PROVED` (exact computation / reproducibility); four inherited seed statements = `ERRATUM` (minor or scope-only); actual-Wilson targets = `OPEN`.
- **One-line result:** all three seed check suites replay byte for byte (72, 55 and 322 passes, zero failures), an independent stdlib clean-room recomputation passes 194 of 194 checks, a runnable manifest pins every input hash, and four minor inherited errata are confirmed without changing any actual-Wilson status.

## 1. Seed replay: byte-identical reproduction

Three prior-wave check suites were rerun from a clean working directory with the seed scripts treated read-only. Each script exited 0 with empty standard error, and each captured output was byte-for-byte identical (same SHA-256) to the committed seed log.

| Seed suite | Script SHA-256 (16 hex) | Log SHA-256 (16 hex) | Result | Byte-identical |
|---|---|---|---|---|
| Block algebra, product-Gaussian/Haar spectra, hidden layer, 2D Z2, consumer constants | `1ba0f7034a3801e2` | `d5eb599de944f349` | 72 PASS / 0 FAIL | yes |
| Coherence/fibre audit: cross-A Gram, aligned pairs, seam, common mode, 4-star, S1/S2 | `6a31fc57c4d5a5ea` | `0d0b7cde42f29e18` | 55 PASS / 0 FAIL | yes |
| Layered separator: seam cancellation, GF(2) probe, ANOVA, geometry, gauge ordering | `559a6f34bec282af` | `2eb38eee002a121a` | 322 PASS / 0 FAIL | yes |

## 2. Independent clean-room recomputation (194 PASS / 0 FAIL)

`rerun_c06.py` shares no code with the seed scripts, reads no files, uses only the Python standard library, and recomputes the load-bearing quantities from definitions:

- **(A) Block algebra and `(W) <-> M2` sandwich.** Exact rational S1 (`W=1`, `kappa=1`, `alpha_D=n'^2`), exponential and S2 families, two-channel strict intermediate sandwich, `c0=(M/n')^4=(L/n)^4` tower identities and `n'<M` legality, plus explicit PSD check of S1 admissibility (`c0=1` fails; `c0>=1+1/n'^2` passes; legal cube tori satisfy it).
- **(B) Product-Gaussian and product-Haar spectra.** Exact rational compressed block spectra for chaos `m=1..4` and `n'=2,4,8`: nullities equal candidate multiplicities, trace identity holds, and the vertical mode `He_m(phi0)-He_m(phi1)` has Rayleigh quotient 1; spectrum is `{1}`, `{1,1+1/(2n')}`, or `{1,1+2^{1-m}/n',1+1/n' (m-2 times)}`. Brute-force cube-anchor union over the three link-base sites of a plaquette gives true hit count `n'^3(n'+2)` (32, 135, 384 for `n'=2,3,4`), giving eigenvalue `1+2/n'` (see erratum E1).
- **(C) Hidden Z2-layer geometry.** Cube-hit count `M n'^3 = r n'^4`, bound coefficient `4 n'^{-4} (r n'^4)(24 n'^4)=96 r n'^4`, brute-force touching-plaquette count below `24 n'^4` on a legal torus, stable `1-tanh(beta)<=2 exp(-2 beta)`, beta table (`beta=8 -> 0.0110627`, `beta=10 -> 0.00020262`), and tower schedule (`beta=6.0945, 7.8274, 9.5602, 11.2931` for `n'=4,8,16,32` with `eps=1/2,1/4,1/8,1/16`).
- **(D) Exact 2D Z2 `4x2` enumeration.** Full `2^16` link sum at `m=1/2`: `E[sigma_p]=387/514`, `P(sigma_p=-1)=127/1028`, both Griffiths/GKS inequalities verified.
- **(E) Consumer sample constants.** `K1=1/4 <= K1*=1/2`, `u=2`, `r=2`, `Kinf=1/2`, `logGamma=7/12`, `Gamma<=1.792002`, and exact lower bound `varpi >= 0.279017572885...` (see erratum E4).
- **(F) Coherence/fibre audit values.** Cross-A Gram `+1/8` and `-1/8`, norms `1/4` and `3/16`; all 12 corrected aligned-pair values for `(m1,m2)` in `{(1,1),(2,2),(1,2),(3,3)}` and `n'=4,6,8`; closed `(1,1)` law; limits `(N-2)/(N-1)`; per-`F` ratio `768 > 512` with exact joint value `9/34`; seam row sums `47, 1535, 7439, 20831`; dense common-mode ratios `720/47` and `36/11`; 4-star `R_w(4)=1048591/1572608`; S1/S2 block checks.
- **(G) Layered-separator checks.** Zero non-path cycle residuals for all listed boxes and shifts; GF(2) parity in the plaquette-path row span with ranks 40 and 320; exact ANOVA inequality for all 256 functions in `d=1` (minimum ratio 1, six equalities) and ratios `1, 7/4, 3/2, 9/4` in `d=2`; six legal geometry rows; repaired nonabelian gauge conjugation passes 200 trials while the literal right-multiplication fails `117/200` (Q8) and `146/200` (S3); character sums; sigma-free single-plaquette holonomy distribution.

## 3. Confirmed inherited errata (minor or scope-only)

| ID | Inherited statement | Corrected statement | Clean-room evidence |
|---|---|---|---|
| E1 | Product-Haar gauge-invariant unit-plaquette hit count `(n'+1)^2 n'^2`, giving eigenvalue `(1+1/n')^2` | This is the four-vertex-union count that includes the diagonal endpoint; a plaquette has links based at three vertices, so the true count is `n'^3(n'+2)`, an overcount of `n'^2`. The true eigenvalue is `1+2/n'`, smaller by `1/n'^2`; both exceed 1 at zero coupling. | Brute-force anchor union for `n'=2,3,4`: true 32, 135, 384 vs inherited 36, 144, 400; exact difference `1/n'^2` for `n'=2,4,8,16`. |
| E2 | S1 scalar family evaluated with `c0=1` as admissible | `T=[[1,1/n'],[1/n',1/n'^2]]` has trace `1+1/n'^2` and determinant 0, so `lambda_max(T)=1+1/n'^2 > 1`: `c0=1` violates `0 <= T <= c0 I`. S1 is admissible iff `c0 >= 1+1/n'^2`, automatic on legal cube-Dirichlet tori `c0=(L/n)^4` with `L>n`. Scalar sandwich identities remain exact. | Explicit 2x2 PSD test for `c0=1` (fails) and `c0=1+1/n'^2` (passes) for `n'=2,4,8,16`; legal-torus checks for five `(L,n)` pairs. |
| E3 | Tower schedule written `eps_j=2^{-j}` at betas `6.09, 7.83, 9.56, 11.29` for `n'=4,8,16,32` | Values are correct for `eps=1/2,1/4,1/8,1/16` (seed script index `j=1..4`). If the tower index starts at `j=0` with `n'_0=4`, the table corresponds to `eps_j=2^{-(j+1)}`, not `2^{-j}`; `eps=2^{-j0}` gives `5.7479, 7.4808, 9.2136, 10.9465` (shift `0.5 log 2`). Index convention should be stated explicitly. | Both schedules reproduced exactly; shift identity verified to better than `1e-9`. |
| E4 | Consumer bound `varpi >= 0.279018` | Exact lower bound from `logGamma <= 7/12` is `varpi >= 0.279017572885...`, which rounds to `0.279018` at six decimals but is strictly less than `0.279018`. Correct rounded-down statement: `varpi >= 0.279017` (or `> 0.2790175`). The seed check only asserted `varpi > 0.27`, so its pass is unaffected. | Exact rational Taylor bound gives `0.2790175728 < 0.279018`. |

**Scope clarification (not a failed check):** "equality at every step" in the inherited S1/S2 discussion conflates two chains. With `tau=lambda_max(D)`, `W/tau <= n'^2 kappa <= alpha_D W` has equality for S1 at `tau=1/n'^2`; with `c0`, the lower edge `W/(c0 n'^2) <= kappa` is strict for every finite nonzero admissible block and has sharp infimum `c0`.

## 4. Runnable manifest and exact dependencies

The package entrypoint is `bash run.sh` inside the package directory. It (1) checks SHA-256 digests of 11 hard inputs (three seed scripts, three seed logs, three seed reports, prior-wave dossier, clean-room script); (2) replays the three seed scripts read-only and verifies byte-equality with seed logs; (3) runs the clean-room recomputation into `rerun.log`; (4) verifies replay logs, rerun output hash, expected summaries, absence of failure lines, stdlib-only imports, and an in-memory tamper test (39 verification checks, 0 failures).

- Toolchain: CPython 3.9.6, standard library only (`fractions`, `math`, `itertools`, `random`, `sys`, `collections`, plus `json`, `hashlib`, `subprocess`, `pathlib`, `re`, `platform` in the harness). No network, no third-party packages, no clocks, deterministic seed 12345 for the only PRNG, writes confined to the package directory.
- Files: `manifest.json` (machine-readable hashes, byte sizes, replay jobs, expected summaries, informational context snapshot), `rerun_c06.py` and `rerun.log`, `replay_seeds.py`, `verify_manifest.py`, `build_manifest.py`, `run.sh`, `DEPENDENCIES.md`, `seed_replay/` logs.
- Sibling-wave audits independently observed the product-Haar overcount, S1 admissibility slip, schedule index shift and `varpi` rounding; they are cited only as corroboration and are not dependencies of the rerun.

## 5. Scope audit and credits

Every replayed or recomputed statement is a finite-dimensional, finite-lattice, exact-rational or non-Wilson model-class result. The local product `SU(2) x Z2` hidden-layer model is not actual SU(2) Wilson; the dense reflection-positive Gaussian is nonlocal; the layered pure-link separator has a singular spatial law and no temporal plaquettes. No toy, finite-model or conditional result is presented as an actual 4D SU(2) Wilson proof; actual-Wilson fibre margin, coherence, M2, SDPI margin and mass gap remain `OPEN`.

Read-only inputs: the three prior-wave seed reports and check suites (fibre-margin block algebra and spectra; coherence/fibre audit; layered-separator audit) and their campaign dossier. No external material was copied or used under an unlicensed source.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
