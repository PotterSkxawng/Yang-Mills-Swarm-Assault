# Obstruction and robustness certificate for the canonical shortest actual-Wilson proof chain and consumer DAG

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (finite graph and exact arithmetic; 69 checks pass, 0 fail, pure standard-library replay). An independent bitmask/antichain re-encoding of the canonical 41-node/16-rule actual-Wilson proof DAG reproduces all exact bundle and cut tables: `OS_BASE` 1 bundle `[5]`, 5 cuts; `E_PLUS` 6 bundles `[1,1,1,1,3,5]`, 15 cuts; `GAP_SEED` 6 bundles `[6,6,6,6,8,10]`, 20 cuts; `GAP_H2` unique bundle `[4]`, 4 cuts; `BRIDGE_H2` unique bundle `[11]`, 11 cuts; `WIGHTMAN_SCALAR` 7 bundles `[7,7,7,7,7,9,11]`, 21 cuts; `WIGHTMAN_ALL` 7 bundles `[11,11,11,11,11,13,15]`, 25 cuts. All bundles are sufficient and deletion-minimal; all cuts block and are inclusion-minimal; exhaustive enumeration of every blocking subset of size at most the number of bundles confirms cut completeness.
  2. `PROVED` (exact shortest-chain characterization). The intersection of all `GAP_SEED` bundles is exactly the 5-leaf OS cut `OS5 = {B5_READING,B6_READING,SMITH_4.5,SMITH_5-11,R47}` and every bundle needs at least one E-route leaf: shortest OS-plus-gap chain length is exactly 6, with 4 tied shortest bundles (`E_SEED`, `CB0`, `CB1`, `UPT`). The intersection of all `WIGHTMAN_ALL` bundles is exactly 10 leaves (`OS5`, `I2`, `AN_FRAME`, `SD_FRAME`, `WARD_FRAME`, `SHARP_TIME`) and every bundle needs at least one E-route leaf: shortest all-field length is exactly 11, with 5 tied shortest bundles (`E_HYP`, `E_SEED`, `CB0`, `CB1`, `UPT`). `WIGHTMAN_SCALAR` shortest length 7 has the same 5 ties; `GAP_H2` is the unique 4-leaf bundle `{H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}`; `BRIDGE_H2` is the unique 11-leaf bundle.
  3. `PROVED` (64-variant sharp robustness classification). Six binary convention/rule switches (BAL imported vs open; `H1` supplied vs open; qualitative `OS_BASE + E_HYP -> GAP_SEED`; direct-seed route collapse; removal of the `E_HYP` open leaf; C14 four-root alternative to `I2`) were exhaustively enumerated (64 variants, 448 target evaluations). Closed-form shortest-length formulas hold for all: `OS_BASE = 5+b`, `GAP_SEED = 6+b`, `GAP_H2 = 4-h`, `BRIDGE_H2 = 11+b-h`, `WIGHTMAN_SCALAR = 7+b`, `WIGHTMAN_ALL = 11+b`, where `b` is the BAL-open flag and `h` the `H1`-supplied flag. Thus the canonical actual-Wilson cardinalities **6 / 11 / 4 are invariant** under the qualitative gap edge, presence/absence of the `E_HYP` leaf, C14 refinement, and E-route collapse; they shift only under the two leaf-granularity switches (`+1` for BAL open, `-1` for `H1` supplied on `GAP_H2`/`BRIDGE_H2`). Cut families and tie counts are not invariant: C14 changes `WIGHTMAN_SCALAR/ALL` cuts `21->24` and `25->28`; direct-seed collapse changes cuts `15->1`, `20->6`, `21->7`, `25->11`; the qualitative gap edge keeps `GAP_SEED` cut count 20 while shifting its 15 non-singleton cuts from size 6 to size 7; removing the `E_HYP` leaf keeps cut counts 21/25 while E-cut sizes shift 7->6 and ties drop 5->4.
  4. `COUNTEREXAMPLE` / `ERRATUM` (finite graph and bookkeeping; cardinalities survive).
     - **E-1 (node bookkeeping).** "41 nodes = 29 open leaves + 2 base + 10 derived" is not a partition: `E_HYP` is both an open leaf and a rule output, so there are 11 distinct rule outputs and 28 open-only leaves. Exact partition: `28 open-only + 2 base + 11 derived = 41` with `E_HYP` double-role. Total node count and all bundle/cut results are unaffected; the inherited validation line checking derived nodes only against themselves is a tautology and should check every node is open, base, or derived.
     - **E-2 (non-unique shortest bundles).** Naming a single shortest bundle is only a representative: exact tie counts are 4 for `GAP_SEED` and 5 for `WIGHTMAN_SCALAR`/`WIGHTMAN_ALL`; any uniqueness wording is false, while the 6/11 cardinalities remain exact.
     - **E-3 (consumer-DAG frontier scope).** The statement-locked consumer contract's "unique 11-leaf bundle, 11 cuts" holds only in its reduced graph that suppresses the canonical E-routes. In the full canonical closure, `B_ex^SL = OS5 + {E_HYP,I2} + {AN_FRAME,SD_FRAME,WARD_FRAME,SHARP_TIME}` is 1 of 7 minimal `WIGHTMAN_ALL` bundles and the exact cut family has 25 cuts (10 singletons + 15 size-7 cuts), not 11; 14 minimal cuts are lost if 11 is quoted for the canonical DAG. Even with E-routes collapsed to the direct seed plus `E_HYP`, two tied 11-leaf bundles remain and the exact cuts are 10 singletons plus `{E_HYP,E_SEED}` (11 cuts, not 11 singletons). Frontier size 11 is robust; the unique-bundle/11-cut statement needs the reduced-graph qualification.
  5. `PROVED` (smallest open-leaf obstruction and exact missing lemma; leaf remains `OPEN`). The smallest open bundle is `GAP_H2 = {H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}` (4 leaves). Exact minimal cut family: the four singleton cuts `{H1}`, `{H2_DIAG}`, `{DEF44_DIAG}`, `{REG_Z_AC}`. An exhaustive 16-subset truth table shows only the full four-leaf set derives `GAP_H2`; there is no smaller shortcut and no cross-branch rule from the OS/E branch. Exact missing lemma: the conjunction of the four named actual-Wilson inputs, each `OPEN`, none implied by another accepted node - coarse `BP(n0,1/2)` along the actual tuning outside its quoted range (`H1`); diagonal `(H2)_diag` with uniform `C_A` and bounded product `Gamma` (`H2_DIAG`); existence/nontriviality of the Def.-44 diagonal limit (`DEF44_DIAG`, with short-range/zero-coupling and abstract product-Bernoulli no-compression obstructions); uniform observable renormalization / AC regularity with bounded `Z` (`REG_Z_AC`, with an abstract block-inflated Bernoulli unbounded-`Z` counterexample). `OS_BASE` is the unique 5-leaf bundle with the five singleton cuts; its 32-subset truth table confirms only the full OS5 derives it.
  6. `COUNTEREXAMPLE` (actual state-dependent `DS1/DS2` model-parameter class) and `PROOF SKETCH WITH GAPS` leaf `R47`. The `R47` obstruction is re-certified in exact rational arithmetic. For `A=4`, `v=10^9`, `E=101/100`, `eta=2=A/2`, `e=99/50`, the `N=2` history `b_0=501/100`, `b_1=99/50`, `epsilon_0=0`, `epsilon_1=-99/50`, `u_2=h_1=v+101/50`, `u_1=u_2`, `u_0=v+703/100` satisfies `(DS2)` with deviations `(+E,-E)`, has zero last increment `u_1-u_2=0`, and satisfies actual `(DS1)` strictly: certified bounds give `r(1+2.02e-9)>0.999`, hence `C_1 phi(g_1)=2r(1+2.02e-9)>1.998>1.98=|epsilon_1|`; `r(1+4e-9)>0.999` gives `bar_e_*>1.998`, worst-case thresholds `<0.501` and `<1.001`, and `E=1.01` exceeds both. The main-tuple history `A=E=10^11`, `v=10^12`, `epsilon=0` has `u_1-u_2=-10^11<0`. Hence the literal all-window lower half is not a theorem of `DS1/DS2` in the sharp regime `2E+e_*>=A` (or `>3A/4` for the fixed `A/4` form); the exact minimal missing lemma is the source-use reading that Balaban `(B4)` via Smith Remark 4.7 uses only the comparison/summation/upper-half and window lower-half inputs, or independently assuming `2E+e_*<A`. `R47` remains `PROOF SKETCH WITH GAPS`; all tuned actual-Wilson leaves remain `OPEN`.
- **Scope.** Exact finite AND-OR graph algebra, exact rational arithmetic, and counterexamples in the actual state-dependent `DS1/DS2` model-parameter class only. No actual 4D SU(2) Wilson existence, continuum, Wightman, mass-gap or Clay theorem is proved or refuted; no toy, model, conditional or adjacent-dimension result is promoted to actual Wilson.
- **Constants.** 41 nodes (`28 open-only + 2 base + 11 derived`; 29 open incl. `E_HYP` double-role), 16 rules; bundle/cut table as above; shortest ties 4/5/5; 64 variants / 448 evaluations; cut formulas `os_cuts=5+b`, `e_cuts=15` (or 1 collapsed), `gap_cuts=os_cuts+e_cuts`, `scalar_cuts=os_cuts+e_cuts+(4 if C14 else 1)`, `wall_cuts=scalar_cuts+4`; C14 cuts 24/28; `B_ex^SL` one of 7 bundles and 25 cuts (not 11); R47 tuple `A=4, v=10^9, E=101/100, eta=2, e=99/50, b0=501/100, b1=99/50, eps1=-99/50, u2=v+101/50, u0=v+703/100`, rational `r` bounds `>0.999`, `bar_e_*>1.998`, thresholds `<0.501/<1.001`; main tuple `A=E=10^11, v=10^12, eps=0, u1-u2=-10^11`.
- **Artifacts.** Pure standard-library deterministic checker and log (69 pass, 0 fail); machine-checkable log contains full bundle tie lists, all 15 non-singleton cut families, leaf-incidence table, perturbation invariants, and exact rational checks.
- **One-line public summary.** An independent exact enumeration certifies the 6/11/4-leaf canonical actual-Wilson frontier cardinalities are robust across 64 convention variants, identifies the exact minimal cut families and the four-leaf `GAP_H2` missing lemma, and issues three finite-graph/bookkeeping errata without closing any actual-Wilson leaf.
- **Opening exploited.** The canonical 41-node/16-rule proof-chain certificate (bundle/cut tables and constants), the statement-locked consumer contract (`E_HYP` frontier, `GAP_H2` four-leaf card, overclaim register), the sharp actual-DS1 obstruction for `R47`, the eta-band theorem, and the abstract no-compression counterexamples for `DEF44_LIMIT` and bounded-`Z` `REG_AC`.

---

## 1. Independent evaluator and exact tables

Open leaves, base inputs and rules are encoded as an acyclic hypergraph with bitmask closure. A provided-leaves mask `X` is closed from `BASE | X` by firing any rule whose premises are present; monotonicity and acyclicity make the least fixpoint unique. Minimal bundles (minimal sufficient open-leaf sets) are computed topologically with an inclusion-antichain recursion; minimal cuts are computed as minimal transversals of the bundle family. Every bundle is re-checked for sufficiency and single-leaf deletion minimality; every cut is re-checked for blocking and single-leaf minimality.

Completeness is checked exhaustively: any minimal transversal of `k` bundles has size at most `k` (each element of an inclusion-minimal transversal has a private bundle that no other element hits; private bundles are distinct), so every subset of the bundle-union leaves of size `0..k` is tested to confirm that every blocking subset contains one of the computed minimal cuts.

| Target | Bundles | Bundle sizes | Cuts | Cut-size profile |
|---|---:|---|---:|---|
| `OS_BASE` | 1 | `[5]` | 5 | `{1:5}` |
| `E_PLUS` | 6 | `[1,1,1,1,3,5]` | 15 | `{6:15}` |
| `GAP_SEED` | 6 | `[6,6,6,6,8,10]` | 20 | `{1:5,6:15}` |
| `GAP_H2` | 1 | `[4]` | 4 | `{1:4}` |
| `BRIDGE_H2` | 1 | `[11]` | 11 | `{1:11}` |
| `WIGHTMAN_SCALAR` | 7 | `[7,7,7,7,7,9,11]` | 21 | `{1:6,7:15}` |
| `WIGHTMAN_ALL` | 7 | `[11,11,11,11,11,13,15]` | 25 | `{1:10,7:15}` |

All tables reproduce the canonical certificate exactly and add certified cut-size profiles and completeness.

---

## 2. Exact shortest-chain structure

- **`OS_BASE`.** Unique bundle `OS5` (5 leaves); five singleton cuts; only the full 5-leaf set derives it (exhaustive over 32 subsets).
- **`E_PLUS`.** Six routes `{E_SEED}`, `{CB0}`, `{CB1}`, `{UPT}`, `{CF_SN,REF_KP,L7_TAIL_TRUNC}`, `{O4a,O4bplus,O4c,UNIF_C2,V4_P}`; 15 cuts of size 6, each `{E_SEED,CB0,CB1,UPT,p,o}` with `p` one of 3 polymer premises and `o` one of 5 O4 premises.
- **`GAP_SEED`.** Bundles `OS5 union R` over the six E-routes; sizes `6,6,6,6,8,10`. Shortest length **6**, 4 ties (`E_SEED`, `CB0`, `CB1`, `UPT`). Common intersection is `OS5`; every bundle needs an E-route leaf. Cuts: 5 OS singletons plus the 15 E-route cuts (20).
- **`GAP_H2`.** Unique bundle `{H1,H2_DIAG,DEF44_DIAG,REG_Z_AC}`; four singleton cuts; only the full 4-leaf set derives it (exhaustive over 16 subsets).
- **`BRIDGE_H2`.** Unique bundle `OS5 union GAP_H2 union {FB,RB}` (11 leaves); 11 singleton cuts.
- **`WIGHTMAN_SCALAR`.** Seven bundles `OS5 union {I2} union R` plus `E_HYP`; shortest length **7**, 5 ties; cuts 6 singletons (`OS5`, `I2`) plus 15 size-7 cuts (`{E_HYP}` union an E-route cut).
- **`WIGHTMAN_ALL`.** Seven bundles `OS5 union {I2} union FRAMES4 union R` plus `E_HYP`; shortest length **11**, 5 ties; common intersection is the 10 leaves `OS5 union {I2} union FRAMES4`; every bundle adds at least one E-route leaf; cuts 10 singletons plus the 15 size-7 cuts (25).

---

## 3. Sharp robustness across a 64-variant perturbation grid

Six binary switches were exhausted over all 64 settings and all seven targets (448 validated evaluations):

1. `b`: BAL imported base vs open leaf.
2. `h`: `H1` supplied on the quoted Cor.166 range vs open.
3. `q`: add qualitative gap rule `OS_BASE + E_HYP -> GAP_SEED`.
4. `s`: collapse `E_PLUS` to the direct-seed route only (reduced-consumer-graph style).
5. `e`: remove the `E_HYP` open leaf (retain only derivation from `E_PLUS`).
6. `c`: add the C14 four-root alternative to `I2`.

**Closed-form invariants (verified in every variant):** shortest lengths `OS_BASE=5+b`, `E_PLUS=1`, `GAP_SEED=6+b`, `GAP_H2=4-h`, `BRIDGE_H2=11+b-h`, `WIGHTMAN_SCALAR=7+b`, `WIGHTMAN_ALL=11+b`; cut counts `C(OS_BASE)=5+b`, `C(E_PLUS)=15` or `1` if collapsed, `C(GAP_SEED)=C(OS_BASE)+C(E_PLUS)`, `C(GAP_H2)=4-h`, `C(BRIDGE_H2)=L(BRIDGE_H2)`, `C(WIGHTMAN_SCALAR)=C(OS_BASE)+C(E_PLUS)+(4 if c else 1)`, `C(WIGHTMAN_ALL)=C(WIGHTMAN_SCALAR)+4`.

| Switch | Shortest lengths | Cut counts | Cut family / tie effects |
|---|---|---|---|
| `b` BAL open | +1 on all OS-dependent targets (GAP_H2 stays 4) | 5→6, 20→21, 12, 22, 26 | one OS leaf added to cuts |
| `h` H1 supplied | GAP_H2 4→3, BRIDGE 11→10 | 4→3, 11→10 | removes `H1` singleton cut |
| `q` qualitative E_HYP gap | none | GAP_SEED stays 20 | 15 GAP_SEED cuts shift 6→7 (add `E_HYP`); ties 4→5 |
| `s` direct-seed collapse | none | E_PLUS 15→1, GAP_SEED 20→6, SCALAR 21→7, ALL 25→11 | cut families shrink to direct-seed cuts |
| `e` no E_HYP leaf | none | SCALAR 21, ALL 25 unchanged | E-cut size 7→6; ties 5→4 |
| `c` C14 refinement | none | SCALAR 21→24, ALL 25→28 | `{I2}` singleton replaced by four pairs `{I2,root}` |

**Robustness verdict.** In the actual-Wilson convention (BAL imported, `H1` open, full E-routes, `E_HYP` leaf plus derivation, C14 off the shortest chain), frontier cardinalities `6 / 11 / 4 / 11` are invariant under `q`, `s`, `e`, `c`; only the two explicit leaf-granularity switches `b`, `h` move them by exactly `+1` and `-1`. Cut families and tie counts are convention-sensitive. This is the exact sense in which the canonical frontier is sharp and robust, and the exact sense in which uniqueness claims fail.

---

## 4. Errata and counterexamples

- **E-1 (node bookkeeping).** The 41-node count is `28 open-only + 2 base + 11 distinct rule outputs`, with `E_HYP` both open leaf and rule output; the inherited "29 + 2 + 10" partition undercounts distinct derived nodes by one unless the `E_HYP` double-role is stated. Totals and tables are unaffected.
- **E-2 (tied shortest bundles).** Exact shortest ties: 4 for `GAP_SEED`; 5 for `WIGHTMAN_SCALAR` and `WIGHTMAN_ALL`. Single-bundle descriptions are representatives, not unique optima.
- **E-3 (SL consumer frontier scope).** The reduced statement-locked graph reports a unique 11-leaf bundle and 11 cuts; in the full canonical closure that bundle is 1 of 7 minimal `WIGHTMAN_ALL` bundles and the exact cut family has 25 cuts (10 singletons + 15 size-7 cuts), 14 more than quoted. Even under direct-seed route collapse, two 11-leaf bundles remain and exact cuts are 10 singletons plus `{E_HYP,E_SEED}`. Quote the reduced-graph qualification; frontier size 11 is robust.

---

## 5. Smallest open leaf and the `R47` recheck

**`GAP_H2`** is the smallest open bundle (4 leaves). Its exact minimal cuts are the four singleton sets `{H1}`, `{H2_DIAG}`, `{DEF44_DIAG}`, `{REG_Z_AC}`, and only the full four-leaf set derives it (16-subset truth table). Missing lemma: conjunction of (i) coarse `BP(n0,1/2)` along actual tuning outside the quoted Cor.166 range (`H1`), (ii) diagonal `(H2)_diag` with uniform `C_A` and bounded product `Gamma` (`H2_DIAG`), (iii) existence/nontriviality of the Def.-44 diagonal limit (`DEF44_DIAG`, obstructed in short-range/zero-coupling model regimes and non-compressible in the abstract Bernoulli class), and (iv) uniform renormalization/AC regularity with bounded `Z` (`REG_Z_AC`, whose bounded-`Z` clause has an abstract block-inflated Bernoulli counterexample). All four actual-Wilson inputs remain `OPEN`.

**`R47`** remains `PROOF SKETCH WITH GAPS`. Exact rational recheck: with `A=4`, `v=10^9`, `E=101/100`, `eta=2`, `e=99/50`, the `N=2` history `b_0=501/100`, `b_1=99/50`, `epsilon_0=0`, `epsilon_1=-99/50`, `u_2=h_1=v+101/50`, `u_1=u_2`, `u_0=v+703/100` satisfies `(DS2)`, has `u_1-u_2=0`, and satisfies actual `(DS1)` strictly via certified `r(1+2.02e-9)>0.999` (`C_1 phi(g_1)>1.998>1.98`). Certified `r(1+4e-9)>0.999` gives `bar_e_*>1.998`, worst-case thresholds `<0.501` and `<1.001`, so `E=1.01` exceeds both; the main tuple `A=E=10^11`, `v=10^12`, `epsilon=0` has `u_1-u_2=-10^11<0`. Hence the literal all-window lower half is not a theorem of `DS1/DS2` in the sharp regime; the exact minimal missing lemma is the source-use reading of the Balaban `(B4)` / Smith Remark 4.7 window argument, or independently assuming `2E+e_*<A`.

---

## 6. Reproducibility and scope

The pure Python 3 standard-library checker is deterministic and reads no external files; it prints **69 PASS / 0 FAIL** and writes the complete certificate log. All rational decisions use exact fractions; all graph decisions use exact bitmask arithmetic. Scope is limited to finite AND-OR graph algebra, exact rational arithmetic, and counterexamples in the actual state-dependent `DS1/DS2` model-parameter class. No actual 4D SU(2) Wilson existence, continuum, Wightman, mass-gap or Clay theorem is proved or refuted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
