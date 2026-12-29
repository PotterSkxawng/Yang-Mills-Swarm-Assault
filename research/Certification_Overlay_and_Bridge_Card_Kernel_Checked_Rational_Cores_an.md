# Certification Overlay and Bridge Card: Kernel-Checked Rational Cores and Bounded-Queue Evidence versus the Smith E / Mass-Gap / (H2) / BP_loc Consumer Graphs

## Integrator summary

- **Exact claims / labels:**
  1. **Proved (bridge and no-edge certificate, 87/87 checks, 0 FAIL).** A six-node non-derivation certification overlay is attached to a 79-node, 16-AND-hyperedge, 40-relation acyclic consumer graph for the Smith `E`, Wall-II `(H2)_diag`/`(H1)`/`BP_loc`, mass-gap, constructive-existence and Clay targets. No overlay node occurs in any hyperedge premise or conclusion or in any relation; no target moves. All targets except one explicitly quoted coarse diagonal-tower `(H1)` statement remain `OPEN`, with exact expanded minimal open cut sets computed independently. The one quoted node is not kernel-checked and is not the all-tori actual-Wilson `(H1)` statement.
  2. **Proved (independent canonical shortest-graph reconstruction, 47/47 checks, 0 FAIL).** A canonical 41-node / 16-rule / 29-open-leaf shortest proof graph for the actual-Wilson programme is reconstructed from scratch: acyclic by a 0-4 rank function; exact minimal open-leaf bundles and hitting cuts for all six targets - `OS_BASE` 1 bundle `[5]` / 5 cuts; `GAP_H2` 1 bundle `[4]` = `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` / 4 cuts; `GAP_SEED` 6 bundles `[6,6,6,6,8,10]` / 20 cuts; `BRIDGE_H2` 1 bundle `[11]` / 11 cuts; `WIGHTMAN_SCALAR` 7 bundles `[7,7,7,7,7,9,11]` / 21 cuts; `WIGHTMAN_ALL` 7 bundles `[11,11,11,11,11,13,15]` / 25 cuts; the E-route head has 6 routes of sizes `[1,1,1,1,3,5]` / 15 cuts. Base-only closure is exactly two closed base nodes; no target derives from base, and all 29 leaves remain `OPEN`.
  3. **Proved (exact rational constants and corruption controls).** All 80 exact rational claims from the kernel-checked 51-declaration rational module and the graph's threshold constants replay with exact fractions (80/80 pass) and all 80 tampered counterparts are rejected. Constants include the sharp `/4` versus lossy `/16` threshold, collapsed seam row and Krawtchouk trace values, pair-certificate algebra, aligned ratios, order-16 Borel/series arithmetic, shifted dyadic tower calibration, threshold-ladder identities, two-box margin and CB1 budgets. Independently replayed bridge constants include `C*=1708/25`, `D*=2/137`, `q=3416/3425`, `1-q=9/3425`, `625/256`, `512/35072=2/137`, `15*(2/2055)=2/137`, `delta_10^max > 1/8192 > delta_11^max`, the exact rational atanh bracket `0.002631195 < log(3425/3416) < 0.002631196`, and the route ceiling `min(1/2,1/C_A)/Gamma <= 1/2` with equality iff `C_A<=2` and `Gamma=1`.
  4. **Proved (axiom/sorry audit and seed reconciliation).** The 51-declaration `import Init`-only Lean 4 module has 46 theorems and 5 definitions with 48 standard-axiom-only declarations (`propext`, `Classical.choice`, `Quot.sound`) and 3 axiom-free declarations, zero bad axioms, zero banned code tokens, and three kernel-failed corrupted copies. A second two-file Lean 4 core (64 + 32 theorem declarations; 53 audited theorems: 17 axiom-free, 36 standard-only) certifies the canonical shortest graph and its rational constants; comment/string-aware scans find zero `sorry`/`admit`/`native_decide`/`unsafe`/custom axioms. The bounded-queue stress suite reports 50/50 checks and the keeper smoke suite passes 12/12 with 37 booking records (16 starts, 15 finishes, 6 refusals; 22 distinct booking ids as finish records pair to start ids).
  5. **Open / conditional.** Host-wide prevention of concurrent heavy builds is conditional on all heavy invocations routing through one canonical bounded queue; universal admission/enforcement remains open. **Every actual 4D SU(2) Wilson target - Smith E, mass gap, diagonal (H2), all-tori (H1), BP_loc, existence/Wightman/OS, Clay - remains OPEN.**
- **Scope:** exact finite rational algebra, finite AND-OR graph algebra, certified exact computation, statement fidelity and host-scheduling evidence only. No analytic estimate, continuum limit, mass gap or Clay theorem is proved, strengthened or implied. No finite, model-class or conditional result is presented as an actual-Wilson proof.
- **Key constants:** `2/137 = 0.014598540146`; `c = 1/8192 = 1.220703125e-4`; `delta = e^c - 1 = 1.2207776338e-4`; `x* = 2.7115718183e-3`; `log(3425/3416)` in `(0.002631195, 0.002631196)`; `C* = 1708/25`; `q = 3416/3425`; `1-q = 9/3425`; `625/256`; `delta_10^max ≈ 9.892662648e-4 > 1/8192 > delta_11^max ≈ 6.686121e-5`; `512/35072 = 2/137`; `15*(2/2055) = 2/137`; `(2/137)/17 = 2/2329`; `2/137 - 17/4097 = 345/33017 > 0`; `2/8192 - 1/4097 = 1/16781312`; `2/8192 - 3/8192^2 - 1/4097 = 4093/274945015808 > 0`; rational-core constants `K1star(2,0)=1/2`, `K1lossy(2,0)=1/8`, `W_actual(2,4,6,8,10)=(47,1535,7439,20831,44783)`, `16 R_w(4)=1040 < 1535`, pair-certificate identity, aligned ratios `1/11, 4/21, 9/34`, `beta^16 = -3427667/11415217766400`, area-16 `15007/4096`, Borel cost ≤16 `-8372560` / `-8350288`, `(1/16)^4 = 1/65536 ≠ 1/16384`, tower calibration `3`; queue stress `PASS=50 FAIL=0`, smoke `12/12`, bookings `16/15/6`, distinct ids `22`; second core certifier `PASS=84 FAIL=0`.
- **Files:** certification overlay, canonical overlay, two independent verifiers and their check logs/summaries.
- **One-line public summary:** Independent bridge verification maps kernel-checked rational cores and bounded-build-queue evidence onto two accepted consumer graphs (a 79-node wall DAG and the canonical 41-node/29-leaf shortest proof graph), certifies exact constants and minimal open-leaf bundles, and proves that no certification result closes any actual-Wilson target (134/134 checks, 0 failures).

---

## 1. Consumer graph v3: targets, constants and open cut sets

The accepted 79-node graph has 16 AND-hyperedges and 40 constraint/obstruction relations; topological sorting covers all 79 nodes. Exact expanded minimal open cut sets:

| Target | Exact content | Status | Minimal open cut sets |
|---|---|---|---|
| Smith `E` (`WallI_E`) | `∃ ell0,K: D_N(h;ell0) ≤ 2/137 ∀N≥K` | OPEN | `{OPEN_M1_uniform_KP}` or `{OPEN_WallI_CTL_P, WallI_Xcont_below_c}` |
| tuned trace (`WallI_Btun`) | `∃s>0,N0: X_N(s) ≤ 1/8192 ∀N≥N0` | OPEN | `{OPEN_WallI_CTL_P, WallI_Xcont_below_c}` |
| Wall-I mass gap | via Smith chain; rate `≥ ell0^{-1} log(3425/3416)` | OPEN | same 2 cuts as Smith E |
| diagonal `(H2)` (`WallII_H2diag`) | `∀k≥12, 0≤β_k≤k+2`, uniform `C_A`, summable `C_B≤Γ`, all intermediate laws | OPEN | `{BL,BPf}` or `{M1,M2}` or `{BorelRem}` |
| coarse `(H1)` (`WallII_H1`) | v7 Cor.166 quotation: diagonal-tower `BP(n0,1/2)` | PROVED/QUOTE (not kernel-checked; not all-tori actual Wilson) | none (quoted base) |
| `BP_loc` (`WallII_BPloc`) | `varpi=min(1/2,1/C_A)/Gamma`; gap `≥16 varpi/(625 e^2 ell)` | OPEN | same 3 H2 packages |
| Wall-II mass gap (`WallII_gap`) | improved `m*=min(1/2,1/C_A)/(16 e^2 Gamma ell)` | OPEN | each H2 package + `OPEN_WallII_Def44` |
| continuum existence | constructive 4D SU(2) Yang-Mills measure | OPEN | 4-leaf `{Balaban, O4c, L10, I1I2}` |
| Clay | uniqueness, mass gap, Wightman axioms | OPEN | 4 existence leaves + Wightman + one of the 2 Wall-I / 3 Wall-II gap cuts |

No certification node occurs in any hyperedge or relation; the overlay is strictly non-derivation.

## 2. Certification overlay: what is certified and what it does not supply

| Overlay node | Certified finite content | Non-derivation links | Not supplied |
|---|---|---|---|
| 51-declaration rational core | sharp `/4` vs lossy `/16` (`1/2` vs `1/8`, witness `1/4`); seam difference and completed square; rows `(47,1535,7439,20831,44783)`, `16R_w(4)=1040<1535`; pair identity and reduced inequality; aligned ratios; `beta^16`/area-16/Borel≤16; `(1/16)^4` erratum; tower calibration; ladder ratios; two-box/bridge/CB1 rational margins | wall-portal node (finite arithmetic audit); Borel-ledger node (finite arithmetic audit); coherence open leaf (finite algebra underlay); diagonal-H2 target (finite tower calibration only) | KP portal proof/constants, transcendental `U(783)<2/137<U(782)`, A20/order-20/Borel remainder, uniform coherence, uniform `C_A`/`Γ`, intermediate tower laws, any actual-Wilson theorem |
| axiom/sorry audit | 51/51 `#print axioms`; 48 standard-only + 3 axiom-free; 0 bad; 0 banned code tokens; 3 corruption controls rc=1 | cited Lean cores (independent axiom audit) | no new lemma; audit only |
| exact certificate | 181/0 checks, 46 corruption controls; full `beta^18=-5694677477/547930452787200` vs partial `-2733896513/136982613196800`, difference `41081/4294967296` | Borel ledger; wall portal | exact finite arithmetic only |
| hardened bounded queue | `PASS=50 FAIL=0`; H1≤1, total≤2, heavy⇒lights≤1; crash-safe lock keeper; unqueued-build guard; timeout/wait/stale handling | none (operational tooling) | host-wide prevention conditional on one canonical queue; universal admission open; TOCTOU; caller-declared slot class |
| keeper queue | smoke `12/12`; 37 bookings (16 starts, 15 finishes, 6 refusals; one deliberate open start); real checks include one failing Lean file honestly reported | none (operational tooling) | point-in-time process scan TOCTOU; no queued+unqueued total cap; independent keeper ledger only |
| statement-fidelity errata | five errata (below) | Borel remainder node (stale text); quoted H1 node (quote-only note); cited Lean core | no target status change |

## 3. Canonical 41-node shortest proof graph

The canonical graph has 29 OPEN leaves, 2 closed base nodes and 10 extra derived heads (11 heads including one leaf that is also a rule head), 16 rules, and rank 0-4 acyclicity. Minimal open-leaf bundles (all verified sufficient, deletion-minimal, nonempty and leaf-only):

- `OS_BASE`: `{B5_READING, B6_READING, SMITH_4_5, SMITH_5_11, R47}` (size 5, 5 cuts).
- `GAP_H2`: `{H1, H2_DIAG, DEF44_DIAG, REG_Z_AC}` (size 4, 4 cuts).
- `GAP_SEED`: six bundles: `OS_BASE` + one of `{E_SEED}`, `{CB0}`, `{CB1}`, `{UPT}`, `{CF_SN,REF_KP,L7_TAIL_TRUNC}`, `{O4a,O4bplus,O4c,UNIF_C2,V4_P}` (sizes `6,6,6,6,8,10`, 20 cuts).
- `BRIDGE_H2`: `OS_BASE` + `GAP_H2` + `{FB, RB}` (size 11, 11 cuts).
- `WIGHTMAN_SCALAR`: 7 bundles of sizes `7,7,7,7,7,9,11` (21 cuts).
- `WIGHTMAN_ALL`: 7 bundles of sizes `11,11,11,11,11,13,15` (25 cuts).
- E-route head: 6 bundles of sizes `1,1,1,1,3,5` (15 cuts).

The two-file Lean kernel core mapped to this graph certifies the finite graph algebra (rank acyclicity, evaluator soundness/completeness, bundle sufficiency/deletion-minimality, base-only non-derivability, leaf-only scope) and the rational constants `C*=1708/25`, `D*=2/137`, `q=3416/3425`, `1-q=9/3425`, `625/256`, `1/16>16/625`, `512/35072=2/137`, the dyadic comparisons `delta_10^max>1/8192>delta_11^max` and the route ceiling `varpi≤1/2` (equality iff `C_A≤2, Gamma=1`). It supplies no open leaf. Cross-graph reconciliation: Smith E is `WallI_E` in the 79-node graph and `E_SEED`/E-route in the 41-node graph, both OPEN; diagonal `(H2)` is `WallII_H2diag` and `H2_DIAG`, both OPEN with different package granularity; coarse quoted diagonal `(H1)` is not the tuned actual-Wilson `H1` leaf, and all-tori actual-Wilson `(H1)` remains OPEN; `BP_loc` is explicit in the 79-node graph and implicit in the `GAP_H2`/`BRIDGE_H2` path; mass gap and existence/Clay are OPEN in both.

## 4. Statement-fidelity errata

1. A Borel-remainder node in the 79-node graph still carries stale text “area-20 A20 open” although the sibling Borel-ledger node and its source report record `A20=65974697/5308416` closed; the node remains OPEN only for full `t=2` branch cancellation, continuation and uniform `(B4)`.
2. The quoted `WallII_H1` node is a v7 Cor.166 quotation (coarse diagonal tower), not a kernel-checked proof and not all-tori actual-Wilson `(H1)`.
3. The 79-node graph is restricted to one fixed-coupling family: it has no separate nodes for the four-torus twist-threshold ladder `K∈{3/2,5/4,1,7/8}`, two-box `eps≤2/2329`, CB1 terminal budgets, or the product-Gaussian pair-certificate; shared rational constants map to the nearest existing node, others are listed as external references only.
4. Clean-room/dependency notes: one seed module's clean-room directory is absent at the later snapshot; another cited core imports `Std`; another imports a local module; a fourth core was audited from a landed log rather than a fresh `#print axioms`. Fresh reruns are owned by independent lanes; no axiom defect was found in the snapshot.
5. The keeper-queue report's claim that “all 37 records have unique booking_id values” is incorrect because finish records intentionally reuse the paired start id: distinct ids = 22 (16 starts + 6 refusals), with finish ids a subset of start ids.
6. A stale report claims full `beta^18` is OPEN at partial value `-2733896513/136982613196800`; the full exact value is `-5694677477/547930452787200`, difference `41081/4294967296`.

## 5. Exact missing hypotheses (bridge card)

- **Smith E:** exact finite-volume form `∃ell0∈2M_B ℕ, ∃K∈ℕ, ∀N≥K: D_N(h;ell0)=16 log Z_N(ell0)−log Z_N(2ell0) ≤ 2/137`, with `ell0,K` independent of `N` along the fixed exact-shooting sequence. Finite rational arithmetic on `2/137`, `C*=1708/25`, `q=3416/3425`, `delta_10/11`, `MAC(2)`, log bracket and route ladder is kernel-checked. Missing (OPEN, analytic): the actual-Wilson seed `E_SEED`/`SC-W*`/`(B_*)`/tuned trace bound, `OPEN_M1_uniform_KP`, continuum principal-box limits, transcendental `x_*`/`Phi_*` and transfer.
- **Mass gap:** Wall-I needs `E` plus the quoted Smith chain (`floor ≥ ell0^{-1} log(3425/3416)`); Wall-II needs `(H2)_diag` + tuned/quoted `(H1)` + `Def44` + regularity; canonical needs `GAP_SEED` (6 leaves), `GAP_H2` (4 leaves) or `BRIDGE_H2` (11 leaves). Missing: every leaf; analytic `e^2` gap floor; existence/Wightman frames.
- **Diagonal `(H2)`:** missing `{BL,BPf}` or `{M1,M2}` or `{BorelRem}` (79-node graph), equivalently `{H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}` (canonical); intermediate mixing, uniform split constants and full Borel remainder are OPEN.
- **All-tori `(H1)`:** not proved; only the coarse diagonal quote exists. Missing: tuned actual-Wilson all-tori `(H1)`.
- **`BP_loc`:** missing actual-Wilson `(H2)_diag` + continuum `Def44`/regularity path; only the finite route ceiling `varpi≤1/2` and exact rational constants are kernel-checked.
- **Queue/CI:** canonical bounded queue is recommended but host-wide enforcement is conditional on universal canonical-queue admission; a parallel CI gate with four workers bypasses it and must run single-worker through the queue.

## 6. Reproduction and final labels

Two independent pure-standard-library verifiers replay every exact fraction (`fractions.Fraction` only; floats appear only in explicitly labelled decimal sanity output), recompute all graph bundles and cut sets, check source SHA-256 pins and axiom logs, and emit deterministic check logs and JSON summaries. They are read-only outside the working directory: one produces `PASS=87 FAIL=0` on the 79-node overlay, the other `PASS=47 FAIL=0` on the canonical 41-node graph.

**Proved:** overlay/no-edge certificate (87/87); canonical graph bundles/cuts/base closure and exact constants (47/47); 80 exact rational claims + 80 corruption controls; seed hash and axiom/sorry audit reconciliation; queue stress 50/50 and smoke 12/12; errata list. **Proved-conditional:** host-wide bounded-build prevention. **Open:** all actual 4D SU(2) Wilson targets - Smith E, mass gap, diagonal `(H2)`, all-tori `(H1)`, `BP_loc`, existence/Wightman/OS, Clay; universal queue enforcement and duplicate-queue consolidation.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
