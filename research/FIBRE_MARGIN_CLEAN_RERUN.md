# Clean-room rerun package for fibre-margin, D-block spectrum, and weighted-M2 computations

## Summary

This report packages an independent reproducibility check of the exact computations behind the fibre-margin / `D_block` spectrum / weighted `M2` block-decomposition campaign. It provides:

1. **A fresh clean-room re-implementation** (pure Python standard library, exact integer and `Fraction` arithmetic, deterministic) that recomputes the load-bearing values from definitions without importing or executing any earlier check script: 83 PASS / 0 FAIL.
2. **Pinned replay of seven accepted check scripts** with byte-identical (or, for one script, timing-line-normalized) log reproduction and exact PASS counts: 72, 55, 322, 57, 123, 112, and 194 checks, all 0 FAIL.
3. **A runnable manifest** (`manifest.json`) fixing the sha256 and byte size of every hard input, replay log, and output, plus a verifier that checks hashes, replay identity, summaries, standard-library-only imports, and three in-memory tamper tests: 82 PASS / 0 FAIL.

All statements are finite-dimensional block algebra, finite-volume Z2 testbeds, or product-Gaussian/product-Haar model-class computations. **No actual 4D SU(2) Wilson theorem or counterexample is claimed**; the actual-Wilson uniform fibre margin, weighted coherence `(W)`, `M2`, SDPI margin, full `beta_W > 0` SU(2) character-truncated spectra, and the mass gap remain `OPEN`.

## Verified exact constants

### Block-class sharp constants (exact rational certificates)

- Sandwich `W/(c0 n'^2) <= kappa <= alpha_D W/n'^2`: S1 family `A=1, C=1/n', D=1/n'^2` has eigenvalues `{0, 1+1/n'^2}`; its `c0=1` instance is inadmissible in `0 <= T <= c0 I`, and it is admissible iff `c0 >= 1 + 1/n'^2` (automatic on legal cube-Dirichlet tori `c0=(L/n)^4`).
- Lower-edge family `T_delta` (`c0=2`, `eps=10^{-1},10^{-2},10^{-3}`): `0 <= T <= 2I` with `kappa/(W/(c0 n'^2)) = 2/(2-delta) > 1`, approaching 1; the lower edge is strict for every finite admissible block with `B != 0`.
- Sharp Schur threshold bracket `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)`; on `T_c=[[1,c],[c,1]]` with `alpha_D=1` fixed, `alpha_SDPI = 1/(1-c^2)` takes `100/19 < 10000/199 < 1000000/1999` at `c=9/10, 99/100, 999/1000`, thus is unbounded from fibre margin alone. The exact threshold `t*=1-c^2` is certified (positive semidefinite at `t*`, indefinite at `t*+1/10`).
- Exact 1D Z2 block-map testbed (`M=4`, `n'=2`, `c0=2`, dimensions `H_c0=8`, `H_v=7`): spectra `A={1^2,(3/2)^2,7/4,2^3}`, `D_block={1^2,3/2,7/4,2^3}`, `B={0^6,1/28}`, `S_V={1^2,3/2,12/7,2^3}`, `D^{-1}B={0^6,1/49}`; `alpha_D=alpha_SDPI=1`, `W=1/7`, `kappa=1/49`, sandwich `1/56 < 1/49 < 1/28` strict, and the top `c0=2` eigenspace is annihilated by `C`.

### Product-Haar plaquette count at `beta_W=0` (corrected constant)

A unit plaquette has four links based at three distinct sites, so the cube-hit count is `N_hit = n'^3(n'+2)` and the gauge-invariant `T`-eigenvalue is `1 + 2/n'` (`2, 3/2, 5/4` at `n'=2,4,8`), not the inherited `(n'+1)^2 n'^2` and `(1+1/n')^2`. Anchor enumeration verifies the true count for `(M,n')=(4,2),(6,2),(8,2),(8,4),(12,4),(16,8)`, and the overcount is exactly `n'^2` (the fourth diagonal vertex is not a link base). Exact S3/quaternion Haar moments confirm `E[chi_{1/2}]=0`, `E[chi_{1/2}^2]=1`, `E[chi_{1/2}^3]=0`, `E[chi_{1/2}^4]=2`, `E[chi_1]=0`, `E[chi_1^2]=1`, `E[chi_1 chi_{1/2}]=0`, giving zero first-order drift `R(beta_W)=1+2/n'+O(beta_W^2)` for the single-plaquette mode.

### Exact 4D Z2 Ising ordered-phase small-torus table

On `(Z/2)^4` (16 spins, 32 bonds, 8 block pairs, `n'=1`), the hidden magnetization mode `f=sum_x tau_x` lies exactly in `H_v` and has exact rational Rayleigh quotient `R(f)=<f,Tf>/<f,f>`:

| `x=e^{-2K}` | exact `R(f)` | decimal |
|---:|---|---:|
| `1` | `1/16` | `6.25e-2` |
| `1/2` | `3089282209/801693566224` | `3.8534451805e-3` |
| `1/4` | `100543636860049729/1249063041238189559824` | `8.0495246069e-5` |
| `1/16` | `5275452606350071009638818329986049/21782498454010767358035006642518504767504` | `2.4218767271e-7` |
| `1/64` | `374510352869598200755555570465249087583981177683969/401734828444593424792335209380937077118006289725021296263184` | `9.3223272256e-10` |
| `1/256` | `26961592328649297849337622840412794086557365211179759735715444031489/7410693734050745228448675507073306229886453103204934476150237721104800282574864` | `3.638200861650219e-12` |

Thus `lambda_min(D_block) <= R(f) < 1/100` for every listed `x <= 1/2` and `< 1e-10` at `x=1/256`. This is a finite 4D local Ising Gibbs spin model, not gauge theory and not actual Wilson. An independent direct conditional-variance enumeration at `x=1/2` matches the analytic local-neighbour formula with `Tf=197714061376/408020528401` and `Ef2=3018140484608/24001207553`.

### Consumer sample constants (conditional)

With `n0=2, a0=2, K_W=1, K0=0, u=2, m=1`: `K1=a0 K_W/8=1/4`, `r=2`, `K_inf=1/2`, `log Gamma <= 7/12`, `Gamma <= exp(7/12)=1.792002`, `varpi >= 0.5/Gamma = 0.279017573...` (so the display `0.279018` is rounded up; use `>= 0.2790175`).

## Reproducibility contract and observations

- The manifest pins 22 hard inputs and 7 replay jobs, alongside 83 clean-room checks and 82 verifier checks. Six replay logs are byte-identical to their seed logs; the 4D Ising check script prints one elapsed-time line, so its log is compared after normalizing that single line, with summary and normalized digest both pinned.
- Minor statement-fidelity note: the module docstring of the 4D Ising check script still displays the retracted `(n'+1)^2 n'^2` / `(1+1/n')^2` count while its executable assertions and emitted log use the corrected `n'^3(n'+2)` / `1+2/n'`; the rerun confirms the corrected values. No source outside the reproducibility package was edited.
- Lean compilation is outside this package's scope; only the rational Python certificate is replayed.

## Files and verification

- The rerun entrypoint, `manifest.json` (pinned digests and commands), a fresh clean-room script, a replay driver, a manifest verifier, and a manifest builder.
- Outputs: `rerun.log` (83 PASS / 0 FAIL), `seed_replay/*.log` (7 replay logs), `run.log`.
- Verification: Python 3.9 standard library only; no network; writes confined to the package directory; all manifest, replay, clean-room, and tamper checks pass (82 PASS / 0 FAIL).
- All results are model-class or exact-algebra statements; actual 4D SU(2) Wilson fibre margin and mass-gap targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
