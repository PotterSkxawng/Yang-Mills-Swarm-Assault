# C12 Ledger Audit: Line-Locked Seed Errata, Certified Constants/DAGs, and Lane Reconciliation

## Integrator card

- **Exact claims/labels:**
  1. `ERRATUM` (line-locked numeric attribution, model class): the prior campaign C12 ledger's L7 row assigns `log10` residual `~23.35` to the alternating `c_k(0)=3/10,4/5` model (`B=11/20`, deviation `1/4`). The correct value is `23.7468` (`log10(1/4)+100-32*log10(1+ln 10^100)`). `23.35` belongs to the distinct alternating `eta=1/10` model used in the sharpened-constant seed report and its check script. The Gaussian-counterexample seed report independently quotes `23.7468` for a `1/4` gap. Certified numerically in the audit log S2.
  2. `ERRATUM/GAP` (derivation direction; final constant safe, "sharpest" label premature): the sharpened-constant seed report infers `u_k <= (4/3)v_k => u_k^{-2} <= (16/9)v_k^{-2}`; the inequality direction is wrong. From `v_k <= 5u_k/4` one gets `u_k^{-2} <= (25/16)v_k^{-2}`, and `25/16 < 16/9`, so the quoted constant remains valid but is not proved sharp by that step. The prior C12 adjudication calls it "sharpest" prematurely; a report proof lane already claims the repair. The log factor `(1+log u)^M <= 2^M(1+log v)^M` is valid for `v>=1`.
  3. `ERRATUM` (minor seed prose, non-load-bearing): the scalar-reduction seed report writes `B_0=B_L` while defining `B_0=B_L-2` and `c_2(R)=B_0+R`; the correct statement is `c_2(R_*)=c_2(2)=B_L`. Other seed reports and the prior adjudication state it correctly.
  4. `PROVED` (ledger/DAG integrity; exact graph + interval arithmetic): an independent pure-stdlib audit passes **46/46**. It certifies exact rational constants/identities, rigorous Fraction-interval displays for `c_G,c_*,A_L(3),B_L(3),A_L(13),B_L(13)`, barrier `S_lo(1466)>1/4`, `S_hi(1467)<1/4` (`h_min=1467`), frontier numbers (`23.35/23.7468/24.65/21.34/-25.65/+59.12`), saturated/Gaussian model separation, the C12 27-node/30-edge DAG acyclic with a full forbidden-reachability check, and the C17 37-node/35-edge DAG acyclic with all 12 ancestry paths and no forbidden reachability. An independent rerun of the six seed suites plus the prior adjudication script gives **430 PASS / 0 FAIL + 26 PASS / 0 FAIL**.
  5. `CONTRADICTION` (campaign ledger governance, line-locked): the report C12 ledger owner rows for L5-L8 are rotated against the campaign lane board. The lane board assigns the computation and red-team slots to L1-L4 and the L5-L8 roles to the boundary-audit, consumer-contract, bridge, and scout slots; the ledger names the L1-L4 slots under L5-L8. One sibling claim already records the same mismatch. The Chief must correct the ledger owner column; the lane board mapping governs until then.
  6. `OPEN` (actual 4D SU(2) Wilson): all actual-Wilson targets - literal L10, `(E1)`, `(SI+)`/moving coboundary, scalar `b_k^0`, `B_eff<=B_L`/`=B_L`, transient centering, named Smith/Balaban readings, mass gap - remain OPEN. All resolutions above are ledger/model/abstract statements only.
- **Scope:** campaign ledger integrity, line-locked seed errata, exact/interval certification of inherited constants and DAGs, and live lane/overlap audit. No proof lane duplicated; no 4D Wilson claim.
- **Constants certified:** `c_G=11/(3pi^2)`, `c_*=17/(3pi^4)`, `gamma_2=51/121`, `B_L/A_L=17/(11pi^2)`; `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; `c_*-0.058=1.73899e-4`; `C_v^new=478/675 < C_v^old=317/100`; `h_min=1467`; period-2 alternating residual `log10=23.7468` (not 23.35); saturated block-map `24.65`, offsets `2^{1-k}`, sum `4(1-2^-N)`; Gaussian offsets `2^{-(k+2)}`, sum `<1/2`; `alpha=1/2` crosses from `-25.65` to `+59.12`; `alpha=0,k=10: 21.34`.
- **One-line public summary:** A line-locked ledger audit corrects a misattributed alternating-model residual constant, flags a non-sharp derivation step in the moving-CFN constant, reconciles the campaign lane-ownership table, and certifies inherited constants, barriers, and dependency DAGs by exact/interval checks.
- **Opening exploited:** the prior C12 adjudication and six seed reports were inherited as adjudicated/proved with rotated report ledger owners and without an independent line-locked check of prose constants versus check code.
- **Ledger item moved:** C12-L5 moves from open to **ledger-certified with errata** (three line-locked errata; constants/barrier/ranges independently certified); C12-L8 internal DAG claims certified (both DAGs; full reachability stricter than seed checks), consumer hypotheses remain open; governance contradiction on L5-L8 ownership recorded for Chief correction.

## 1. Result

Three textual discrepancies were found and locked to source, and the complete constant/threshold/DAG claims were independently recomputed with a self-contained pure-stdlib script importing no seed code. The script loads no files and passes 46/46; a separate read-only rerun of the six seed suites and the prior adjudication script passes 456/456 (430 seed + 26 adjudication).

## 2. Line-locked errata

1. **Alternating residual attribution.** The prior ledger's L7 row quotes `log10` residual `~23.35` for `c_k(0)=3/10,4/5`. Its center is `B=11/20`, deviation `1/4`, so `log10[(1/4)u/(1+ln u)^32] = 23.7468129` at `u=10^100,M=32`. The value `23.3488729` is for the distinct alternating model with `eta=1/10`; the sharpened-constant seed report and the prior check script use that model. The Gaussian-counterexample seed report independently gives `23.7468` for a `1/4` gap. The separator conclusion (failure of pointwise `(E1)`) is unchanged. Correct any public copy to `~23.75` for `3/10,4/5`, or name the `eta=1/10` model for `23.35`.
2. **"Sharpest" `C_v` derivation direction.** The sharpened-constant seed report writes `u_k <= (4/3)v_k => u_k^{-2} <= (16/9)v_k^{-2}`, which is reversed. From `v_k <= 5u_k/4`, the valid bound is `u_k^{-2} <= (25/16)v_k^{-2}`; since `25/16 < 16/9`, the printed `16/9` constant is safe but not proved sharp by that step. The log conversion `(1+log u)^M <= 2^M(1+log v)^M` is valid for `v>=1`. Treat "sharpest" as provisional pending the report proof-lane re-derivation. Exact rational test values remain correct: `478/675 < 317/100`; residual identity (2.1) and two-scale (2.2) verify exactly.
3. **Minor seed typo.** The scalar-reduction seed report writes `B_0=B_L` where it should read `c_2(R_*)=B_L` (with `B_0=B_L-2`, `c_2(R)=B_0+R`, `R_*=2`). Non-load-bearing; other seed reports state it correctly.

## 3. Independently certified items

- Barrier: own Fraction-interval implementation gives `S_lo(1466)=0.25007385923>1/4`, `S_hi(1467)=0.24997154769<1/4`, confirming `h_min=1467` and rejecting `417`.
- Constants/displays: all 15-decimal displays for `c_G,c_*,A_L(3),B_L(3),A_L(13),B_L(13)` lie in rigorous intervals; `B_L/A_L` agrees with `17/(11pi^2)`; `c_*` differs from `0.058` by `1.73899e-4`.
- Frontiers: `alpha=1,beta=32` ratio `1`; `beta=33` ratio `1+ln u=231.2585`; `alpha=1/2` log10 `-25.6511` at `10^100` and `+59.1211` at `10^300`; `alpha=0,2^-k,k=10` log10 `21.3386`; harmonic `N=128` sum `4.440899>4`; block drift plus ends `4,8,16,32`.
- Saturated/Gaussian separation: block map `c_{2,k}=B_L-2^{1-k}` (offset `2` at `k=0`, partial sums `4(1-2^-N)<4`, minimax `1`); fixed-theta Gaussian orbit `c_{2,k}=B_L-2^{-(k+2)}` (offset `1/4` at `k=0`, partial sums `<1/2`). Mixing these is an error.
- DAGs: C12 graph 27 nodes/30 edges, acyclic, no non-root node reaches `SeedE/I1/I2/UVTransfer/MassGap`, five open roots have zero indegree, and `T3_rawE1` is reachable from `Centering`/`T2_window` but not from `T1_contain`. C17 graph 37 nodes/35 edges, acyclic, all 12 required ancestry paths, independent roots have zero incoming edges, no non-root node reaches a forbidden root. Full-node reachability is stricter than the seed's listed-pair check; no counterexample found.

## 4. Lane/overlap audit snapshot

- **Stalled/absent at scan:** the Chief slot, the direct L4 proof slot, the L1 exact-certificate slot, the L2 spectral/interval slot, and the mass-gap route/II bridge slot had no directory. Chief absence blocks ledger/directives/dossier updates and owner-column correction.
- **Overlap clusters:** L5 is claimed by eight slots (ledger audit, boundary audit, scope, formalization, source map, periodic-transfer, proof errata); partition by scope and avoid competing final errata tables without cross-citation. L8 has four slots (internal ledger/DAG, downstream consumer contract, opening map, formal statement): distinct scopes. L2 has six slots around the `C_v`/uniqueness/transient result; the proof-lane sharpening supersedes "sharpest" wording. L4 has theory forcing, computational Fatou/residual, and red-team slots; the computational slot already found the accumulated-residual sign erratum, so others should consume it.
- **Scope hazard:** the scout submission advances an `M=20` row-sum transfer (sharper than the seed's conservative `M=32` Smith route) with changed T1/T2/T5 envelopes. Both are route envelopes, not 4D Wilson dynamics; name the route whenever quoting thresholds.
- **Scope guard:** every report sibling claim inspected remains abstract/model-class or conditional. No actual 4D SU(2) Wilson input is discharged; no model result should be exported as Wilson.

## 5. Ledger status change

- **C12-L5:** open -> **ledger-certified with errata**; remaining actual-Wilson clause proof open.
- **C12-L8:** internal DAG claims **certified** (C12 27/30; C17 37/35; full reachability/no forbidden path; all 12 paths); consumer hypotheses open.
- **C12-L2/L7/L4:** no proof status changed by this audit; sharpening claim and Fatou erratum flagged for coordination; L7 residual attribution corrected to `23.7468` for `3/10,4/5`.
- **Governance:** report C12 ledger owner rotation against the lane board recorded; lane-board snapshot appended; Chief correction of the ledger required.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
