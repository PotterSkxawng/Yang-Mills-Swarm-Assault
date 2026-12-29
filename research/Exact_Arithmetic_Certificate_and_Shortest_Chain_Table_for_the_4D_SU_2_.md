# Exact Arithmetic Certificate and Shortest-Chain Table for the 4D SU(2) Wilson Proof Reduction

## Summary

The current reductions of a 4D SU(2) Yang-Mills mass-gap theorem to Smith's defect hypothesis, to the One-Cube diagonal conditional-expectation route, or to the one-cube datum `(M°)` can be assembled into a small proof DAG whose remaining obligations are explicit. This note supplies one deterministic, pure-stdlib **exact-rational certificate** of that DAG and of every numerical constant on its shortest chains. No floating-point tolerance decides a pass/fail check. The certificate reports:

- **76 PASS / 0 FAIL** exact checks, including rigorous rational brackets for `log(3425/3416)`, `x*`, `e^{x*}−1`, `π`, `e`, `log(63/32)`, and a rigorous bracket for the optimal dyadic constant `C_opt(2/137)=68.0041806884…`;
- independent enumeration of the shortest proof chains under three explicit leaf conventions: canonical, strict, and refined;
- adjudication of four historical failing test lines and two non-load-bearing count/notation slips.

All actual 4D SU(2) Wilson leaves remain open; the shortest chain is conditional on its named open leaves.

## 1. Shortest proof chains (conditional)

A bundle is an inclusion-minimal set of open leaves whose closure makes the target derivable. Every reported bundle is verified sufficient and deletion-minimal by a monotone fixpoint evaluator; every minimal cut is verified to block and to be inclusion-minimal.

| Convention | Nodes / open / rules | Gap bundles (sizes) | Existence bundles (sizes) | 4D SU(2) full bundle sizes | Minimal cuts | Shortest full chain |
|---|---|---|---|---|---|---|
| Canonical consumer DAG | 56 / 26 / 16 | 7 `[1,2,3,3,3,4,5]` | 1 `[8]` | 7 `[9,10,11,11,11,12,13]` | 18 / 26 / 27 | unique 9 leaves |
| Strict repair (+ Remark 4.7 reading `R47` open) | 57 / 27 / 16 | 7 `[1,2,3,3,3,4,5]` | 1 `[9]` | 7 `[10,11,12,12,12,13,14]` | 18 / 27 | unique 10 leaves |
| Refined synthesis (printed Balaban package quoted; `UV_FEAS` constructible; `(M°)` gap tie; OPE refinement alternative) | 69 / 28 / 21 | 8 `[1,1,2,3,3,3,4,5]` | 2 `[8,11]` | 16 `[9,9,10,11,11,11,12,12,12,13,13,14,14,14,15,16]` | 18 / 11 / 29 / 30 | two 9-leaf bundles |

Key structural facts:

- In the canonical DAG the unique shortest gap bundle is `{E_WILSON}` via the Wall-I implication `E ⇒ gap ≥ ℓ0^{-1} log(3425/3416)`. Its proof tree has depth 2 and two rules. The full existence-plus-gap chain has depth 3 and five rules.
- In the refined DAG there are two size-9 shortest chains, sharing the same 8-leaf existence pack and differing only in the single gap leaf: `E_WILSON` (mass-gap route) or `M0_DATUM` (one-cube route, conditional gap `Δ=t0^{-1} log(63/32) > 0.677/t0`). The refined `R_UV` layer makes the full tree depth 4 and six rules.
- Every full bundle is the existence bundle union one gap bundle. In the canonical DAG, `DEF44_LIMIT` occurs in 5 of 7 gap bundles; `E_WILSON` in 1; `SC_W`, `GC_STAR`, `CD_POLY_W`, `SVG_W`, `ALL_G_LIFT` occur in 0 gap bundles.
- `H2_DIAG_IR` (IR-restricted/Smith-matched) is the only conditional-expectation leaf entering gap bundles; the full-range `(H2)_diag` object is excluded by the `E & (GC*)` no-go result.
- **Why 9 and 10 both appear:** the refined 9-leaf count treats the printed Balaban package as quoted base input and lists `R47` (a source reading with gaps) plus six open existence inputs as the 8-leaf existence pack. Under the strict register in which `BALABAN_B1_B3` is itself an open obligation and `R47` is an additional prerequisite, the unique shortest full bundle has 10 leaves. No leaf status changes between the two conventions.

## 2. Certified constants

All real constants below are checked by rational interval arithmetic using `Fraction` series with explicit remainders. For the root `x*`, monotonicity of
`Φ_*(x) = 2 Σ_{i=0}^3 2^{3-i} log(1 + (e^{3^i x} − 1)^2)`
and two interval evaluations give `x* ∈ [27115718183142348, 27115718183142349]/10^19 = 0.00271157181831423489…`.

| Constant | Certified value / bracket |
|---|---|
| Wall-I threshold `s_*` | `2/137 = 0.0145985401…` |
| Smith contraction constant | `C_* = 1708/25 = 68.32` |
| Smith `q_max` | `C_* s_* = 3416/3425 = 0.9973722628…`; `1−q_max = 9/3425` |
| Smith gap floor | `ℓ0^{-1} log(3425/3416)` with `log(3425/3416) ∈ (0.002631195, 0.002631196)` |
| one-cutoff split | `3/274 + 1/274 = 2/137` |
| sharp single-cubic threshold | `x_* ∈ [27115718183142348, 27115718183142349]/10^19`; `s_* = e^{x_*}−1 ∈ (0.002715251454, 0.002715251455)` |
| rational certificate | `Φ_*(13/5000) = 4510755686051960411795948830/315434892055266535668205698961 = 0.014300116441… < 2/137` |
| MAC(2) linear bridge | `512/35072 = 2/137`, `512/(2/137) = 35072` |
| dyadic erratum | `δ_10^max = 25/1708·(3416/3425)^1024 = 9.8926626483e−4 > 1/8192`; repair `δ_11^max = 6.6861213784e−5 < 1/8192` (exact integer powers) |
| sharp-vs-standard gain | `x_*/(1/8192) = 22.213196…` |
| **optimal dyadic constant** | `C_opt(2/137) ∈ (68.0041805, 68.0041808)` (`68.0041806884…`) |
| optimal `q` and gap | `q_opt = s_* C_opt ∈ (0.9927617, 0.9927618) < 1241/1250`; `log(1/q_opt) > 0.0072645 > 9/1250` (`0.007264561270…`), gain `> 2.7609` over the Smith floor |
| inherited report constant | `C_new = 426149/6250 = 68.18384` is valid but strictly suboptimal; `q_new = 426149/428125`, `1−q_new = 1976/428125 > 23/5000` |
| method ceiling | `1/60 = 0.016666… > 2/137`; `s_opt ∈ (0.01469, 0.01470)`; `s_keep ∈ (0.01465, 0.01466)` |
| Wall-II route ceiling | `ϖ = min(1/2, 1/C_A)/Γ ≤ 1/2`, equality iff `C_A ≤ 2` and `Γ = 1` |
| Wall-II gap ceilings | `m_* ≤ 8/(625e²ℓ)` with `8/(625e²) ∈ (0.0017322916, 0.001732292)`; `m_*^{imp} ≤ 1/(32e²ℓ)` with `1/(32e²) ∈ (0.0042292276, 0.004229228)` |
| Wall-II ratio | `(625/256)(16/625) = 1/16`; `625/256 = 2.44140625` |
| matched-length ordering | `8/(625e²) < log(3425/3416) < 1/(32e²) < 23/5000` |
| one-cube constants | `1/4097 < 2/137` (ratio `8194/137`); `log(63/32) ∈ (0.6773988, 0.6773989)`; gap `> 0.677/t0` |
| separation witnesses | `15 log2 > 2/137` (factor `> 700`); `45 log2 = 31.1916… > 2/137` |
| `UV_FEAS` | `R1(1/7)=15/49`, `R2(1/7)=15/64`; `D'γ²=45/686 ≤ 15/49` and `≤ 21/100`; fails at `β_B=1/100` since `45/686 > 201/10000 = R1(1/100)`; order lock `γ² ≤ 10/49` |
| channel normal-form counts | `M(3)=20`, `M(6)=32`; `463 = 4+27+9+48+375`; `2183 = 4·2+27·3+9·3+48·4+375·5` |
| OPE/weight counts | `142 = 1+21+120`; `780 = 20+360+400`; `N_P = 6n²(n+1)² ≤ 24n⁴` (`N_P(1)=24`, `N_P(2)=216`); density factor `16` (`64` for cubes); `q_2 = 625/16`; `1427/3822 = 3/8 − 25/15288` |
| Borel constants | `c_*^{Borel} = 3π²/11 ∈ (2.691710291206, 2.691710291207)`; `s = 11 log2/(3π²) ∈ (0.25751180, 0.25751181)` |
| Smith auxiliary constants | `c_G = 11/(3π²) ∈ (0.371511, 0.371512)`; `c_*^{Smith} = 17/(3π⁴) ∈ (0.0581738, 0.0581739)`; product `= 17/(11π²) = B_L/A_L ∈ (0.1565, 0.1566)` |
| finite-channel boundary | `σ(m,κ) = max(1, 6+κ−m)`; `σ(5,7/8)=15/8`, `σ(6,1)=1`; `m_min = 5+⌊κ⌋`; fixed `η` exists iff `κ < m−4` |
| correction constants | `h_2(q) = 3/4 + q²/(q²+1)²` (at `q=2`, `91/100`, not `139/100`); `κ_V` corrections `1/8→3/16` and `1/16→3/16` |

## 3. Errata and adjudication register

| Item | Verdict | Evidence |
|---|---|---|
| Historical cut count for the Wall-II gap target expected 9 | test error | true minimal cut count **30** = 2+4+24 by transversal enumeration |
| Historical `Φ_*(x*)` residual failing a `1e−18` test | tolerance defect | root `0.00271157181831423489…`; reported 16-digit value differs by `≈1.06e−19`; residual `≈1.173e−18` |
| `2**5/6 == Fraction(16,3)` failure | float-vs-rational defect | exact `32/6 = 16/3`; `(11/3)(51/121) = 17/11` |
| `17/(3π⁴) ≈ 0.0582` bracket failure | mis-printed test bracket | exact `0.058173899… ∈ (0.0581738, 0.0581739)` |
| "22 support rules" in two prose summaries | count slip | the encoded unified DAG has **21** support rules; 69 nodes = 28 open + 29 base + 12 derived-not-open |
| refined full-chain tree depth quoted as 3 | wording slip | depth **4** once the UV-OS package rule layer is counted; canonical strict depth 3 |
| `δ_10^max < 1/8192` in a seed interval claim | erratum, repaired | exact integer-power comparison; repair at level `j=11` |
| `h_2(q) = 3/4 + q⁴/(q²+1)²` | erratum, repaired | correct identity `3/4 + q²/(q²+1)²`; factored form and certified values unchanged |
| `κ_V` stale rates `min(κ0/2, δ0/16)` / `1/8` | superseded | corrected `min(κ0/2, 3δ0/16)` / `3/16` |
| decimal `q/C_* = 0.014560…` | non-load-bearing slip | exact `q/C_* = 2/137 = 0.0145985401…` |
| symbol `c_*` used for two constants | notation erratum | Smith `17/(3π⁴)=0.058173899…` vs Borel `3π²/11=2.691710291206…`; product `17/(11π²)` |

## 4. Scope

All statements here are finite DAG/logical-algebra theorems about the encoded conditional rules and exact rational/interval arithmetic checks of constants. No actual 4D SU(2) Wilson existence, mass-gap, continuum, or Clay statement is proved or refuted. Every actual-Wilson leaf named above remains open. Model-class separations and finite-lattice computations are cited only as obstructions in their stated classes.

## 5. Reproducibility and credits

- Run `python3 checks.py` (pure Python 3 standard library, deterministic, reads no files, no network) → prints the 76 PASS / 0 FAIL log and writes `proof_chain_table.json`. The companion files are included with this note.
- Internal read-only credits: the seed consumer-DAG, three-gate, UV-OS, conditional-expectation, Borel/legal-torus, and terminal-contract reports, plus the wave's synthesis, strict-repair, boundary-card, and optimal-dyadic-constant certificates. External constants credited to Smith (Zenodo 24094978, CC-BY-4.0); no external material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
