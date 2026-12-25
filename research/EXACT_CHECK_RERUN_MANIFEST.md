# Clean-rerun manifest and dependency audit for the renormalization-side exact-check corpus

## Scope

All statements certified here are exact rational/interval arithmetic, finite combinatorics, finite-dimensional/local model computations, or abstract linear-cascade/model-class checks. None is an actual 4D SU(2) Wilson theorem; all actual-Wilson renormalization targets remain open.

## What is certified

An independent clean-rerun harness re-executed the campaign-layer exact-check corpus from fresh empty sandboxes under CPython 3.9.6 using only the Python standard library. Forty-seven scripts, inputs and reference logs are pinned in a SHA-256 lockfile and verified before and after the run. Seventeen pinned target runs (covering 15 reports and 17 seed scripts) reproduce **748 PASS / 0 FAIL**, exit code 0, empty stderr, determinism across two independent fresh runs, and agreement of normalized stdout and all produced artifacts with the pinned reference logs.

The verified exact layer spans:

- **Certified constants:** Machin/atanh rational enclosures for `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ₂=51/121`, `A_L` and `B_L` at `L=3,13`, and the certified bracket `149/1000 < B_L(13) < 3/20`.
- **Wick/tree combinatorics and N_b bounds:** 23 connected pairings (`1+3+1+3+15`), 463 ordered differentiated monomials, 271 Wick-weighted, six internal legs, fixed-rate `p0=24` sharpness; `N_chain(1)=237686`, `N_chain(10)=2816112748762511231`, ratio to `C(D+6,6)^4` rising to `6!=720`; diagonal Gaussian witness `z2=15D` saturating all five row-sum channels; Cauchy-min rational ceiling `13/10`.
- **Renormalization algebra and model obstructions:** scheme covariance `A'=A, B'=B, C'=C+B c0−A c1`; affine-RG rational straddle `B_eff=1/8 < B_L(13) < 9/40`; two-mode CE-1 repair witness; corrected total-contraction noise propagation (actual `1/2` versus printed bound `1/4`); hidden quadratic visibility and unit-circle forcing counterexamples; exact residual cancellation and corrected scale-section cocycle.
- **Pinned determinant/plaquette exact computations:** single-plaquette `c2(τ)=1507/6144−(167/384)τ+(1/8)τ²` and `c2(1)=−397/6144`; pinned 2×2 Gaussian-determinant cascade `K`, `F`, `(I−F)^{-1}`, `ell((I−F)^{-1})=400/529`, giving `B_eff=887/6144` and `521/2048` with `887/6144 < 149/1000 < B_L(13) < 3/20 < 521/2048`; exact pinned one-plaquette determinant value `B_eff^pin=5511863/18874368`, interval separation `B_eff^pin > B_L(13)+1/8`, tau-minimum certificate and mass-parameter straddle, with 28-mutation corruption rejection; determinant shift `L_det=−653/6144`, `Q_det=967/9216`, `c2_det=−25/18432`, and the exact cascade bound `B_eff(λ) ≥ 281/1152 > 3/20` for all `λ∈[0,1)`.
- **Bridge checks:** typed 51-node interface DAG and 37-node scope DAG acyclicity and no-forbidden-path certificates; `C_*=1708/25`, `q=3416/3425`, `15 log 2 > 2/137`, T1/T5 root brackets, and the scalar H2 Schur-complement identity.

## Independent re-derivation and tamper sensitivity

A separate fresh-code script (no seed imports or file reads) re-derived 55 headline constants and checks with exact rational interval arithmetic and exact rational algebra: **55 PASS / 0 FAIL**. A corruption suite mutated three script literals, one pinned source locator in the Smith TeX input, and one lockfile pin; **5/5 mutations were detected** (FAIL count increased or pin verification failed).

## Reproducibility notes and exclusions

- One seed checker imports sibling modules from its own directory and therefore runs with `-B` only inside its fresh sandbox (`-I` removes the script directory from `sys.path` under CPython 3.9); every other target runs with `-I -B` under a minimal environment.
- Several checkers always exit 0 even on failure; the harness therefore requires exit 0 **and** parsed summary `FAIL=0` **and** normalized reference/artifact agreement, never exit status alone.
- Two scripts print wall-clock timings; the pinned determinant checker also prints hexadecimal object addresses in corruption-rejection messages. These tokens, and trailing capture-wrapper lines in a few reference logs, are the only normalized items; all other bytes match after newline/trailing-space canonicalization.
- An unreported in-progress two-plaquette ladder computation (no report; working log records a failing check) is excluded from the certified corpus.
- The underlying workspace corpus is live: intermediate draft logs were superseded by the final pinned files. The lockfile records the exact hashes of the certified versions and verifies them before and after each run; any later edit requires an explicit reviewed re-pin.

## Artifacts

A runnable pure-standard-library harness, 47-entry SHA-256 lockfile, machine-readable manifest, exact interpreter/standard-library/input dependency list, per-target transcripts and result JSON accompany this report.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
