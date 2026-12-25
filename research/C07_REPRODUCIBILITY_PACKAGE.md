# Campaign C07 clean reproducibility package and independent rerun

## Integrator card

| Field | Content |
|---|---|
| **Exact claims / labels** | **`PROVED` (independent clean-room exact rational certificates):** 126/126 checks pass with `fractions.Fraction` arithmetic and explicit rational tail bounds, in a pure-stdlib script with no sibling-code imports and no file reads during checking: scalar block extremizer and counterexamples; infinite `p=1`/`p=2` thresholds `K_1^{*,ex,(1)} in (0.59417,0.59418)`, `K_1^{**,(2)} in (2.08344886,2.08344887)`, ratio in `(3.506,3.507)`, `n_0^2` scaling; finite-horizon tables `K_1^{(k,2)}` `k=1..10` and `K_1^{(k,1)}` `k=1..8` with exact `k=1,2` closed forms; benchmark `Phi_1=3/10`, `Phi_2=9/34`, `K_1=1/16` calibrations `Phi_1=63/130`, `255/514`; arbitrary-`varpi0` saturation `varpi0_* in (0.41665562094,0.41665562095)`, `h=1` exact law `R_1(beta)=beta(1-beta)/(2-beta)` and universal `3-2sqrt2`, `h=2` cubic root bracket; Cor. 102 gap constants `1.0956e-4 < m_*^{Cor102} < 1.0957e-4`, `2.6748e-4 < m_*^{imp} < 2.6749e-4`, ratio `625/256`, ceiling `8/(625e^2) < 61407/23338112 < log(3425/3416)`; fixed-margin obstructions; corrected 19-node acyclic non-circular Cor. 102 DAG with open-leaf antichain and spurious-edge witness. **`COUNTEREXAMPLE` (confirmed):** at `K_1=11/5,k=2,p=2`, finite optimizer is boundary `m=1` (`q_2(1)=2684/2821<1`, `Phi_2(1)=621/5642`) while the infinite optimizer is interior (`q_inf(1)>1`, `q_inf(1.033)>1`, `q_inf(1.034)<1`) and `Phi_2(129/125)<Phi_2(1)` with loss `>1.15e-4`. **`ERRATUM` correction (`COUNTEREXAMPLE` to one earlier erratum branch):** the infinite-horizon printed upper bound `varpi0_*<0.4166556209` is genuinely truncated (`varpi0_*=0.416655620947...`), but the claimed `h=2` "true value" `0.486726955912...` is not the root: it equals `1/(1+1.05454)=50000/102727`, where `q_2(1.05454)>1`. The true `h=2` root gives `varpi0_*=0.486725374447...`, which lies inside the printed bracket `(0.4867245868,0.4867269559)`; the `h=2` half of the decimal-enclosure erratum is withdrawn. **`OPEN`:** actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, and `A'` diagonal-limit/regularity/nontriviality remain open; no Wilson or continuum claim. |
| **Scope** | Exact scalar-invariant Hilbert-block algebra, exact scalar-frontier product optimization, certified rational brackets, and conditional Cor. 102 DAG structure only. No actual 4D SU(2) Wilson estimate, mass-gap theorem, or continuum existence claim; no toy/finite model result is promoted to Wilson. |
| **Constants** | `Phi_max` (universal rate) in `(0.06324573184,0.06324573190)` with clean-room bracket `(0.06324573187179,0.06324573187184)` (decimal display `NUMERICAL`); `K_1^{(k,2)}` at `n_0=2,k=1..10`: `4`, `(2.362669,2.362670)`, `(2.146730,2.146731)`, `(2.098908,2.098909)`, `(2.087291,2.087292)`, `(2.084408,2.084409)`, `(2.083688,2.083689)`, `(2.083508,2.083509)`, `(2.083463,2.083464)`, `(2.083452,2.083453)`; `K_1^{(k,1)}` at `n_0=2,k=1..8`: `2`, `(0.91485,0.91486)`, `(0.72032,0.72033)`, `(0.65118,0.65119)`, `(0.62136,0.62137)`, `(0.60746,0.60747)`, `(0.60074,0.60075)`, `(0.59744,0.59745)`; `h=1` `varpi0_*=2-sqrt2 in (0.585786437,0.585786438)`; `h=2` true `varpi0_* in (0.48672537340451,0.48672537577353)`; `m_*^{Cor102}(ell=2)` in `(1.0956e-4,1.0957e-4)`; `m_*^{imp}(ell=2)` in `(2.6748e-4,2.6749e-4)`. |
| **Files** | Package: `REPORT.md` (this report), `manifest.json` (machine-readable expectations + exact pinned dependency list), `dependencies.json`, `clean_rerun.py` (independent checker), `run_manifest.py` (runnable manifest driver), `rerun.log`, `rerun_results.json`, `summary.json`. Public copies: `C07_REPRO_RERUN.py`, `C07_REPRO_MANIFEST.json`, `C07_REPRO_DEPENDENCIES.json`, `C07_REPRO_RERUN.log`. |
| **One-line public summary** | An independent pure-stdlib clean-room rerun reproduces 126/126 exact campaign checks with 0 failures, 19/19 pinned dependency hashes, byte-identical determinism, and a rejected corruption control, while correcting one branch of a decimal-enclosure erratum. |
| **Opening exploited** | The campaign's load-bearing numbers were spread across separate owner-authored check scripts and mutable logs, with no single clean-room rerunnable manifest, pinned dependency snapshot, determinism check, and corruption control. A sibling replication log was temporarily stale during the work window and was later refreshed and verified fresh; this confirmed the need for a pinned self-contained package. |
| **Result / ledger item moved** | Cross-cut governance/replication/formalization: the reproducibility package is complete (`PROVED` exact certificate package: 126 PASS / 0 FAIL, 19/19 pins, deterministic, corruption control rejected) and the erratum register is sharpened/corrected on the `h=2` branch (no load-bearing inequality changes; `varpi0_*<1/2` survives under both printed and repaired brackets). No load-bearing mathematical status changed; actual Wilson remains `OPEN`. |

---

## 1. What was rerun

The independent checker re-derives every quantity from the stated definitions. It imports no sibling module, reads no file while checking, and uses exact `Fraction` arithmetic. Infinite series/products use explicit rational tail bounds (`p=1`: `K/(n_0 2^L)`; `p=2`: `K/(3 n_0^2 4^{L-1})`; product tails via `exp(S) <= 1+S+S^2` for `0<=S<=1` or factorial-series rational bounds).

| Suite | Checks | Content |
|---|---:|---|
| R1 | 6 | Scalar block extremizer `(S,alpha,beta0,kappa,beta,delta^2)=(81/1000,1,11/10,1/10,11/9,11/90)`, identities, `C_B*(10)=77/60`, Loewner determinant signs, 4x4 Schur counterexample `beta=2<8/3`, non-scalar Gram gap `6/245`. |
| R2 | 14 | Infinite `p=1`/`p=2` thresholds, refined `K_1**`, ratio, `n_0^2` scaling, `m_root`, `varpi0_*`, `Phi_max` bracket, boundary-branch rates at `beta=1/4,2/5`, infinite-half erratum check. |
| R3 | 28 | Finite-horizon thresholds `p=2` `k=1..10` and `p=1` `k=1..8`, exact closed forms (`sqrt73`, `sqrt33`), monotonicity, separation `K_1^{(k,2)}>K_1^{(k,1)}`, benchmark `K_1=1` boundary. |
| R4 | 19 | Benchmark finite-horizon `p=2` boundary test `q_k(1)<1` for `k=1..10`, exact `Phi_1=3/10`, `Phi_2=9/34`, monotone `Phi_k`, infinite product brackets, `K_1=1/16` calibrations `63/130`, `255/514`, infinite `0.4795..0.4797` and `0.4948..0.4949`. |
| R5 | 9 | Finite-vs-infinite counterexample at `K_1=11/5,k=2`: exact `q_2(1)=2684/2821`, `Phi_2(1)=621/5642`, interior infinite root signs, exact `Phi_2(129/125)<Phi_2(1)`, loss `0.000115992605` (`NUMERICAL`), `p=1` vs `p=2` contrast. |
| R6 | 15 | Arbitrary-`varpi0` saturating optimizer: `h=1` root and exact `R_1` law at `1/2,1/4,11/20`, interior branch at `3/5`, degenerate `K_1=0`, `h=2` cubic root and true `varpi0_*`, `h=2` erratum-branch refutation, `h=2` universal rate bracket, `beta=12/25` boundary branch. |
| R7 | 8 | `e` bracket, Cor. 102 and repaired gap constants at `ell=2`, ratio `625/256`, exact `x-x^2/2=61407/23338112` for `x=9/3416`, ceiling chain, Smith-match threshold windows. |
| R8 | 3 | `C_A^0=1` obstruction `n/(n+1)>1-1/n`, fixed-margin failures, vanishing-margin `C_B^{min}=299/99>3` and limit `3`. |
| R9 | 16 | Corrected 19-node DAG: rank increase, DFS 3-colour and Kahn acyclicity, sink/reachability, open-leaf antichain and ancestor separation, `p=2` finite node parentage, absent legacy edge witness `n=21/20,K_1=11/10,r=3/2` (`C_B**=661`, `C_B*` denominator `-1/20`), legacy structural acyclicity, plus one injected-cycle negative control. |
| RN | 8 | Corruption controls that must reject corrupted thresholds/constants/signs; each counts as PASS when rejected. |

Total: **126 checks, 126 PASS, 0 FAIL** (`RN.*` and `R9.16` are negative controls; all 9 correctly reject their corrupted claim).

## 2. Manifest, runnable driver, and execution results

`manifest.json` records: schema `c07-repro-manifest-v1`; Python requirement `>=3.9` (tested `3.9.6`, Darwin arm64); pure-stdlib/no-import/no-file-read independence flags; the ordered list of 126 check IDs; per-suite expected PASS counts; expected result digest `c11eea820f20e69e6da2ef7dc92d72a4da1af034246a877847618ebcfe9e427f`; the corruption-control contract; and 19 pinned dependency artifacts.

The runnable driver `run_manifest.py --strict-pins` performs:

1. **Pin verification:** recomputes byte size and SHA-256 for all 19 dependencies from the snapshot. Result at final run: **19/19 `PIN OK`, 0 drift, 0 missing**. Pins are snapshot checks only; the checker does not import or execute sibling code. Mutable governance/live or in-progress artifacts are flagged so post-snapshot drift is reported distinctly and does not silently alter the mathematical certificate.
2. **Clean rerun + determinism:** executes `clean_rerun.py` twice; stdout is byte-identical and the result digest equals the manifest digest.
3. **Expectation audit:** check IDs/order, uniqueness, suite counts, pass/fail counts, and digest all match the manifest.
4. **Corruption control:** runs `clean_rerun.py --corrupt-control`, which deliberately flips `R1.1`; the driver requires nonzero exit and exactly one `FAIL` (`FAIL R1.1 ...`, `SUMMARY PASS=125 FAIL=1`). Result: **rejected as required**.
5. **Artifacts:** writes `rerun.log`, `rerun_results.json`, `summary.json`.

Final driver line:

```
MANIFEST SUMMARY overall=PASS checks=126 pass=126 fail=0 deterministic=True corruption_rejected=True pins_ok=19/19 immutable_drift=0 mutable_drift=0
```

The public sanitized script `C07_REPRO_RERUN.py` has SHA-256 `add82af456ea3d09250523caf732d11df9c74c0e36782680ccaa265d18470ceb`; running it fresh gives `SUMMARY PASS=126 FAIL=0` and the same result digest; `--corrupt-control` gives exit status 1 and one `FAIL`.

## 3. Exact dependency list (snapshot)

Full machine-readable entries (role, artifact name, byte size, SHA-256, mutability flag) are in `dependencies.json` and `manifest.json`. The 19 pinned artifacts are:

| Role | Bytes | SHA-256 |
|---|---:|---|
| campaign_ledger | 11051 | `ae143c16c790b93d3bd14091d5b71537847354fce36df295d9ad6c8de9f9a9ce` |
| campaign_dossier | 16194 | `a3c1e7132d719cc7cb326ece53231f8fcb86f3355ffa8881cae637d262ff6c1c` |
| campaign_lanes | 11382 | `552737e7c6f6a7dabf648a131513f1531941b3ca54ece374d58e66d8c14ce918` |
| campaign_directives | 5008 | `fa7fe738da8c73992ee9499fd27b6e06fb9b33bc6ae2df65f3837d581d3fb397` |
| campaign_live_ledger | 20343 | `63af56ff892604e25ebd8d94a30d8746f5c80eef58a370496ec201065f3ceb21` |
| verdict_report | 29248 | `28bc25d8b2f017594a4f8826531bc710ff1b37b30ac47142176313ff5d22aca3` |
| verdict_certificate | 24305 | `81a1f5aa86a21049fc1b243ac2fe3d6d7175403a0fa2227bd030c47375e8918a` |
| verdict_log | 5568 | `bca98558bac6f74f4e1ba722b89e29354d1b1436d77b5def9d33a891008c3897` |
| finite_horizon_report | 20461 | `ae15cebb4903210b9b87324466b4433f047f0bbdb8b16a56a8061ac1fa066f4c` |
| finite_horizon_checks | 15728 | `a72e1efac3b0a17a0c77376a06503d6e578101e23499dd0392e4b6b4950d5041` |
| asymptotics_report | 23430 | `24ea3f9199f72946817b60a0302f6afceb8f65af44672d97f99865cdf7c6d092` |
| dag_report | 28395 | `9e625232f0ca438ebb62daa9aaa5769512f6a0bf3dabc51a44570b2b853a0955` |
| dag_checks | 19778 | `b0ae57d72cc56d78575eb5ac909c1c22a16e4af90d2317eee5bb728e5a49ec37` |
| audit_report | 22281 | `6b27babbaa783706cd4b00a9c55f67b06b3b6e5e476e924da239a4c45d8f0bf5` |
| replication_checks | 34925 | `22810518cff4036248ff2ff85a39bcfcb3d725472cd0506cd136324b4d111ba1` |
| replication_log | 6966 | `18c3daccdb05abfe316995735eff29435ef2c635dca3105958227cef32984c61` |
| consumer_report | 31231 | `fff3bae6c0eaea055fc65a90767a88aa3509e02a9aa4b6a38f40939ecbb9fc31` |
| seed_report | 22478 | `37466c7ab5aa0be9ad623a8dc23d0f418d0fa9332a3de6ca88ab1c0980f6ab5d` |
| seed_checks | 17214 | `259640d8e7ce9621facab5b5c4757ceb36743f2a70dc100720a38ef26bee5f5c` |

Auxiliary consistency check: the independent replication script snapshot re-executed fresh yields `SUMMARY PASS=94 FAIL=0`, matching its checked-in log at snapshot time. An earlier in-work-window replication log was stale relative to its script and was refreshed upstream before the final pin; the final pinned snapshot is internally consistent.

## 4. Independent finding: the `h=2` half of the decimal-enclosure erratum is false

For the `h=2`, `p=1`, benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`, with `m>0`, `u_0=1`, `x_l=K_1/(n_0 2^l)`:

```
q_2(m) = ((1+m)/m) * (1/(2m+1) + 1/(4m+1))
q_2(m) = 1  <=>  8 m^3 - 7 m - 2 = 0.
```

Clean-room exact signs:

- `8(1.05454667)^3 - 7(1.05454667) - 2 < 0 < 8(1.05454668)^3 - 7(1.05454668) - 2`, and `q_2(1.05454667)>1>q_2(1.05454668)`, so the unique root satisfies `m_root in (1.05454667, 1.05454668)` (`q_2` is strictly decreasing).
- Since `beta_*=1/(1+m_root)`, exact rational inversion gives `beta_* in (1/(1+1.05454668), 1/(1+1.05454667)) = (0.48672537340451..., 0.48672537577353...)`, i.e. `varpi0_* = 0.486725374447...` (`NUMERICAL` decimal display; the bracket itself is exact).
- This true value lies strictly inside the originally printed bracket `(0.4867245868, 0.4867269559)` (and inside the wider repaired bracket `(0.4867245868, 0.4867270)`), with exact positive margins `1/(1+1.05454668) - 0.4867245868 > 0` and `0.4867269559 - 1/(1+1.05454667) > 0`.
- The value `0.486726955912272...` asserted as the "true `h=2` value" is exactly `1/(1+1.05454) = 50000/102727`; at `m=1.05454`, exact evaluation gives `q_2(1.05454) > 1` (so `m=1.05454` is strictly below the root and is not the optimizer). It is the value at the coarse lower bracket endpoint, not at the root.

Therefore the infinite-horizon half of the erratum stands: `0.416655620947... > 0.4166556209`, so printed `varpi0_*<0.4166556209` fails as an exact enclosure and is replaced by `(0.41665562094,0.41665562095)`. The `h=2` half is withdrawn: the printed `h=2` bracket already encloses the true root; the corrected statement is only that its upper endpoint `0.4867269559` is `1.2e-11` below `1/(1+1.05454)=0.486726955912...`, an endpoint-comparison detail that does not affect the true root or any conclusion (`varpi0_*<1/2` holds). No load-bearing inequality or ledger status changes; the erratum register is corrected.

## 5. Reproduction commands and scope guard

- Private package: `python3 run_manifest.py --strict-pins` (writes `rerun.log`, `rerun_results.json`, `summary.json`; exit 0 on PASS).
- Public sanitized script: `python3 C07_REPRO_RERUN.py` -> `SUMMARY PASS=126 FAIL=0`; `python3 C07_REPRO_RERUN.py --corrupt-control` -> nonzero exit with exactly one `FAIL R1.1`.
- Requirements: Python `>=3.9`, standard library only; no network, no subprocess inside the checker, no file reads inside `clean_rerun.py`.

**Scope guard.** Everything certified here is exact scalar-invariant algebra, exact finite/infinite scalar-frontier optimization, and conditional DAG bookkeeping. It does not prove or assume any actual 4D SU(2) Wilson estimate: `(M1)`-`(M4)`, all-tori `(H1)`, and `A'` diagonal-limit/regularity/nontriviality remain `OPEN`, and no finite-horizon, toy, or conditional constant is promoted to an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
