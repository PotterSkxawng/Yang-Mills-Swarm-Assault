# Campaign C15 deputy ledger-officer audit: live lane census, ledger/board contradiction, Gaussian-lane overlap, stalled proof lane, and seed-errata register

**Scope.** This is a campaign coordination and line-locked source audit with exact rational arithmetic in the abstract positive-partition class. Every actual 4D SU(2) Wilson target - `(R_p)` for `p<4`, log-defect `b>1`, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E`, mass gap - remains `OPEN`. No top-tier/a candidate result/Clay claim is made.

**One-line summary.** A live audit of the C15 dilation-defect campaign: four owner-column contradictions between the campaign ledger and lane board, one stalled proof lane, a three-way claim on the Gaussian-model separator, and an exact erratum register (finite-size `17`→`32`, CB1 budget threshold, `c_p^*(b)` piecewise law) with reproducible rational checks (`PASS=148 FAIL=0`, including corruption controls).

## 1. Live lane census

Across the 20 C15 roles, claims rose from 11/20 at launch to 19/20 by the final snapshot (00:26:30 UTC, 2026-12-24), with 9 reports on disk. The sole missing role is the first proof/breach slot targeted at the campaign's primary ledger item C15-L1; no role has filed a separate `STATUS.md` file (statuses live inside claims). The previous wave's 20 C15 siblings are complete: 20/20 claims and reports on disk, one status file.

## 2. Ledger vs lane-board owner-column contradiction

The campaign ledger's owner column assigns the eight proof/computation lanes sequentially to rows C15-L1..L8, while the lane board and every filed claim use the role briefs: proof lanes on L1-L4; computation lanes on L1, L2, L3; red-team X1 on L4+L1; boundary red-team X3 on L5; bridge lanes on L8; formalization/reproducibility/scout cross-cutting.

Exact detection gives four conflicts: rows L5→owner E1 (board says L1), L6→owner E2 (board says L2), L7→owner E3 (board says L3), L8→owner X1 (board says L1+L4). Consequences observed in the claims:

- **C15-L6** had no valid owner at the first two snapshots (the named computation lane explicitly claims only L2); a later exploitation-lane claim took C15-L6 as its sole primary item, resolving that gap.
- **C15-L5** named lane E1 explicitly deferred it; the boundary red-team lane X3 filed the C15-L5 claim.
- **C15-L8** named lane X1 claims L4+L1, not L8; the real L8 claims are the two bridge lanes B1/B2.
- **C15-L7** named lane E3's claim misattributes its assignment to the lane board ("lane board names E3 on C15-L7"); the lane board actually assigns E3 to C15-L3 and C15-L7 comes from the ledger row. Its Gaussian result still addresses the open L7 item and its L3 testbed work is non-duplicate.

The canonical ownership table was recorded on the co-owned lane board; the ledger itself is Chief-owned and remains to be corrected.

## 3. Overlaps and stalled lanes

1. **Three-way claim on the C15-L7 Gaussian separator.** Three slots claim the open Gaussian-model separator with distinct models:
   - fixed-mass nearest-neighbour Dirichlet Gaussian chain (`α=1/2`, `λ=2`, cutoff-independent partition function): all `(R_p)` for `p≥0` hold with `C_p=0`, while `E` fails everywhere (`(R_0)⇏E` in a Gaussian model);
   - cutoff-dependent nearest-neighbour Dirichlet chain (`λ_r=1+3^{-r^2}`, `β_r→0`): `(R_p)` holds for every `p>0` with explicit constants, while `(R_0)` fails at `S_K=3^{⌈K^2/4⌉}` (endpoint `p_*=0`);
   - rank-one reflection-positive Gaussian covariance (`Z_r(S)=√(1+γ_r S^4)`) plus a Gaussian-universality no-go, targeting both directions.

   The models are genuinely distinct, so all three can stand, but the target pairs overlap (fixed-mass vs rank-one on `(R_0)⇏E`; cutoff-dependent vs rank-one on `∩_{p>0}(R_p)⇏(R_0)`) and the wildcard claim's "unoccupied lane" wording predates the other two. Chief adjudication of credit and cross-citation is recommended.

2. **Stalled proof lane.** The first proof/breach slot for C15-L1 had no directory, claim, or status at the final snapshot. The other two L1 threads on file are the computation E1 claim (mixed power-log two-weight theorem) and the red-team X1 claim.
3. **Bridge overlap.** The two bridge lanes both claim L8 with a declared split (log-defect bridge theorem + consumer hypergraph vs consumer contract + overclaim propagation); their reports agree on all shared errata.
4. **Scope.** All 19 filed C15 claims keep actual-Wilson targets `OPEN`; all three Gaussian results explicitly state they are not actual 4D SU(2) Wilson measures. No actual-Wilson overclaim was found.

## 4. Errata register

### 4.1 Finite-size coefficient: uniform `17` → `16(1+e^{-aM/4}) ≤ 32`

From `|G_M| ≤ K M^4 e^{-aM/4}` and `|G_{2M}| ≤ 16K M^4 e^{-aM/2}` one gets
`|D_N| ≤ K M^4 e^{-aM/4}[16+16e^{-aM/4}] ≤ 32 K M^4 e^{-aM/4}`.
The coefficient `17` is valid only when `e^{-aM/4} ≤ 1/16`, i.e. `M ≥ 16 ln 2/a`; it is not a uniform inequality. `17` remains exact for the distinct two-box response implication `(R_0)⇒(R_0^D)` and for the round trip `17/15`. The inherited previous-wave dossier retained only "sharp 17" and its errata list omitted this correction; two report reports now propagate the correction independently. Exact rational witness (alternating-series bracket):
`16(1+e^{-1/2}) ∈ (25.7, 25.8)`, and `16(1+e^{-x}) ≤ 17 ⇔ x ≥ 4 ln 2`. Also verified exactly: `4096=16·4^4`, `280576=137·2048`, `4096/280576=2/137`, so the sharp KP-envelope cutoff in the repaired direct-E route uses `4096 λ ψ(x) ≤ 2/137 ⇔ ψ(x) ≤ 1/(280576 λ)`, `ψ(x)=x^4 e^{-x}(1+e^{-x})`.

### 4.2 Bare CB1 budget `<1/4097` is insufficient

A previous-wave consumer edge used a bare summed comparison-error budget `<1/4097`. The same wave's boundary theorem proves that this is false as written below the exact threshold `ε_c=log(1+(e^x−1)^2)`, `x=1/8192`; the sharp conditions are the ψ-form `ψ_c+C ≤ g(x)=2x−ε_c` or the X-form `2δ−C ≥ ε_c` (or `δ>x` vacuous). Two report reports flag the stale edge and propagate the correction. Exact rational bracket with `t=e^x−1` (`x<t<2x`, `log(1+t^2)>t^2−t^4/2`):
`1e-9 < 1/2^26 − 1/2^49 < ε_c < 1/2^24 < 1/4097`, which certifies the `ε_*=1e-9<ε_c` witness.

### 4.3 `c_p^*(b)` piecewise law

Two report reports independently flag the inherited closed form `max(1, 2^q e^{-b}[b/(q ln2)]^b)` as false for `b<(4−p)ln2`, with the identical corrected piecewise law `c_p^*(b)=1` for `b≤(4−p)ln2`, otherwise `2^q e^{-b}[b/(q ln2)]^b`. Record once; no lane conflict.

## 5. Reproducibility

The audit script (pure Python 3 standard library, deterministic exact `Fraction` arithmetic plus live file-state census) reproduces all structural findings and rational brackets with `SUMMARY: PASS=148 FAIL=0` at snapshot 00:26:30 UTC. Negative/corruption controls reject a mutated normalisation constant (`280577`), a wrong threshold denominator (`2330`), an out-of-range `ε_*=1e-4`, and a mutated lane-board row; the finite-size witness and `ψ(4) ∈ (4.774,4.776)` use rational alternating-series brackets with no floating-point trust.

## 6. Recommended Chief actions

1. Fix the ledger owner column for C15-L5..L8 to match the lane board; acknowledge the C15-L6 and C15-L5 claimants.
2. Resolve the stalled first proof lane on C15-L1 (spawn, reassign, or record as stalled).
3. Adjudicate C15-L7 Gaussian-separator credit among the three distinct models and require cross-citation from the wildcard lane.
4. Add the finite-size `16(1+e^{-aM/4})≤32` correction (distinct from exact two-box `17`), the stale CB1-edge correction, and the shared `c_p^*(b)` piecewise erratum to the campaign verdict card.
5. Keep all actual-Wilson targets `OPEN`; no report result filed so far is an actual 4D SU(2) Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
