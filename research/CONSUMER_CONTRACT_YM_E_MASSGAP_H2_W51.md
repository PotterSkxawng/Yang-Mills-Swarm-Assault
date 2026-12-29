# Consumer-Ready E, Mass-Gap and H2 Cards: Independent Re-Derivation and Actual-Wilson Scope Gate

## Summary card

- **Claims and labels:** (i) `PROVED-CONDITIONAL` on quoted Smith/v4 inputs: finite-volume equivalence `E <=> (B_*(x))` for every `x in [delta_10^max, x_*]`, with exact constants below. (ii) `PROVED-CONDITIONAL` on the quoted One Cube inputs `(H1)` and `(H2)_diag`: block-spin propagation `BP(n_k,varpi)` and the continuum gap rate, with an exact finite-`n` interpolation between baseline and improved constants. (iii) `PROVED` (abstract) and `PROVED-CONDITIONAL` for actual Wilson: three-route mass-gap blueprint with all actual-Wilson leaves `OPEN`. (iv) `PROVED` exact arithmetic facts: two inclusion-minimal route requirements, five inclusion-minimal cut sets, and non-minimality of the six-leaf open-input set. (v) `NUMERICAL` regex snapshot: no overclaim pattern in the campaign files scanned; every claim and report carries a scope guard.
- **Scope:** actual 4D SU(2) Wilson existence, uniqueness, continuum limit and mass gap remain `OPEN`; no theorem in this report is an actual-Wilson proof. Quoted Smith/v4 and One-Cube theorems are treated as conditional inputs. Model, finite-matrix and finite-volume statements are isolated.
- **Constants:** exact table below; every value independently re-derived by a pure Python 3 standard-library checker (62 PASS, 0 FAIL, no import of the prior checker).
- **Reproducibility:** companion checker `consumer_contract_ym_e_massgap_h2_w51.py` and its captured output `consumer_contract_ym_e_massgap_h2_w51_output.txt`.
- **One-line summary:** Independent exact re-derivation of the E, H2 and mass-gap consumer constants, corrected scope labels, an exact finite-n gap rate, sharper hitting-set analysis, and a live actual-Wilson scope gate.

## 1. E card

**Setting.** `G=SU(2)`, fundamental representation, odd block factor `L>=13`, odd modulus `M_B`, terminal `h>=h_F`, spacing `a_N=L^{-N}`, exact-shooting coupling `beta_N(h)`, periodic 4-tori of side `S in 2 M_B N`, raw Wilson partition functions `Z_N(S)`. Define
`D_N(h;S) := 16 log Z_N(S) - log Z_N(2S)`
and
`(E): exists ell_0 in 2M_B N, K: D_N(h; ell_0) <= 2/137 for all N>=K`.
For `S_N=s L^N`, let `theta_N^cub(s)=Tr(T_{(2S_N)^3}^{S_N})-1` be the normalized excited transfer trace on the cubic spatial torus of side `2S_N`. Define
`Phi_*(x) := 2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)`,
`x_*^E := unique positive root of Phi_*(x)=2/137`,
`delta_10^max := (25/1708)(3416/3425)^1024 = 9.8926626483265938e-4`,
`(B_*(x)): exists s in 2M_B N, K: theta_N^cub(s) <= e^x-1 for all N>=K`.

**Theorem (label `PROVED-CONDITIONAL` on quoted Smith Prop. 4.36, Lemma 10.75 and v4 Lemma 34/PSTS positivity).** `(E) <=> (B_*(x))` for every `x in [delta_10^max, x_*^E]`.
Forward: dyadic doubling `delta_j(N)<=C_*^{-1} q_N^{2^j}` with `q_N=C_* D_N(h;ell_0)<=q_max=3416/3425`, `C_*=1708/25`; at `j=10`, `s=2^10 ell_0` gives `X_{(2S)^3}(S)<=D_N(h;2^10 ell_0)<=delta_10^max<=x`. Reverse: convex elongation gives `theta_i(S)<=e^{3^i x}-1`; time-squaring `theta_i(2S)<=theta_i(S)^2` and `log(1+theta_i(4S))>=0` give `D_N(h;2s)<=Phi_*(x)<=Phi_*(x_*^E)=2/137` with `ell_0=2s`.
**Dyadic table:** `delta_10^max=9.89266e-4` is the first dyadic bound below `x_*^E`; `delta_11^max=6.68612e-5 < 1/8192 < 1/4097 < delta_10^max`; `delta_9^max=3.80525e-3 > x_*^E`. Thus `j=11` is the first level below the cubic seeds and `j=10` the first below `x_*^E`.
**Rational alternative:** `x_0=13/5000=0.0026`, `Phi_*(x_0)=0.013389842535 <= 4510755686051960411795948830/315434892055266535668205698961 = 0.014300116441 < 2/137`; `(E)<=>(B_*(x_0))`. The fraction is a rational upper bound, not the exact value.
**Scope warning:** `E` is a finite-volume equivalence class (`E <=> B_*` under quoted inputs), not `mass gap <=> B_*`, and not an actual-Wilson proof. `E` yields a uniform dyadic transfer gap at least `ell_0^{-1} log(3425/3416) = 0.002631195787...` on the constructed Smith chain, conditional on existence and reconstruction inputs.

## 2. H2 card and the exact finite-n gap rate

**Definitions (quoted One Cube).** On `Lambda_L`, `K=L^{-4} sum_x P_x`; `BP_loc(n,varpi)` is cube-resampling Poincare contraction with `eps=varpi n^4/L^4`; `(H2)` is the split inequality
`mu'(Var(f|c))/C_A + E_n^c(F_f)/C_B <= E'_{n'}(f)` for all real `f`;
`(H1)` is `BP(n_0,varpi_0)` (a quoted corollary supplies it on diagonal tori and couplings in its stated range with `varpi_0=1/2`).

**Theorem (label `PROVED-CONDITIONAL` on `(H1)`, `(H2)_diag` and the quoted One-Cube algebra).** If `(H1)` with parameter `varpi_0` and `(H2)` hold for `j=1..k` with `C_{A,j}<=C_A<infinity` and `prod_{i=j}^k C_{B,i}<=Gamma<infinity`, uniformly in `k,j,L_{0,k}`, then `BP(n_k,varpi)` holds with
`varpi = min(varpi_0, 1/C_A)/Gamma` (specialize `varpi_0=1/2` for the quoted Cor-166 `(H1)`).
If in addition the diagonal limit exists with `H != C Omega` and uniform `Z`/AC regularity holds, then the continuum transfer operator has `sigma(H) subset {0} union [m, infinity)` with `0` simple, where the exact finite-`n` rate is
`m(n) = varpi/(e^2 q_n ell)`, `q_n=(2+1/n)^4`.
- **Baseline (any `n_k>=2`):** `m_* = 16 varpi/(625 e^2 ell)`, since `q_n <= q_2=625/16` and `1/q_2=16/625`. This is the `n=2` value and is sharp when `n_k` stays bounded.
- **Improved (only along `n_k -> infinity`):** `m_*^imp = varpi/(16 e^2 ell)`, since `q_n -> 16`; ratio `m_*^imp/m_* = 625/256 = 2.44140625`.
For a bounded sequence `n_k<=N`, `liminf 1/q_{n_k} <= 1/q_N < 1/16`, so the improved constant is unavailable.
**Quantifier warning:** `(H1)` is quoted on diagonal tori and couplings; Smith `E` lives on exact-shooting `beta_N(h)`; One Cube `BP_loc` lives on all large tori at each cutoff with `n_k a_k<=ell`. Do not mix cutoff families without a named tuning or geometry bridge. `H2` alone has no coarsest-scale control: flat-Haar refinement satisfies it with `C_A=C_B=1,Gamma=1` while `(H1)` and `BP` fail.

## 3. Mass-gap consumer blueprint

Three conditional routes; all actual-Wilson inputs are `OPEN`.

1. **Finite-volume purity route (Smith).** `E` (or equivalent `B_*`/FVC) plus quoted Smith Prop. 10.76/Thm. 10.18 plus the Smith existence stack (Balaban `(B1)-(B3)`, `(I1)` OPE, `(I2)` increment-birth/stress, `(SP)`/UV transfer, literal L10 containment) plus Smith OS/Wightman extras implies the continuum mass gap, with `m_{ell_0}>=ell_0^{-1} log(3425/3416)`.
2. **Block-spin route (One Cube).** `(H1)+(H2)_diag => BP(n_k,varpi) => BP_loc(n_k,varpi)`, plus the diagonal limit and nontriviality, plus uniform `Z`/AC regularity, gives the continuum gap `m(n_k)` (baseline `m_*`; improved `m_*^imp` only if `n_k -> infinity`), plus the same separate Smith existence/OS package for the full Clay statement.
3. **Cutoff-scaling route (repaired).** `(E-OS)_sub + (UG-W)_sub(c) + (NT)` implies a nontrivial reflection-positive continuum theory with unique vacuum and mass gap at least `c`. Here `(NT)` (some bounded local real `f` has `Var_omega(f)>0`, equivalently finite-volume `(NT-W)`) is logically necessary: an exact rational two-state reversible positive transfer family has rescaled gap `Delta_N=N log((2N+1)/(2N-1))->1` and satisfies `(E-OS)_sub`, `(UG-W)_sub(1)` and even `X_N(10)<1/8192`, yet converges to the trivial state. Use the formal statement with `(NT)` separate from `(E-OS)_sub`.

**OPEN actual-Wilson leaves in the consumer contract:** (1) `E`-class `{E,B_*,FVC}`; (2) `(H2)_diag` with uniform `C_A` and summable product `Gamma`; (3) diagonal limit existence and nontriviality; (4) uniform `Z`/AC regularity; (5) Smith existence stack; (6) Smith OS/Wightman extras. In addition the cutoff-scaling route has its three OPEN hypotheses `(E-OS)_sub`, `(UG-W)_sub(c)` and `(NT-W)`. None is proved for actual weak-coupling 4D SU(2) Wilson.

## 4. Exact constants (independently recomputed)

| Constant | Certified value or bracket |
|---|---|
| `D_*`, `C_*`, `q_max` | `2/137`, `1708/25`, `3416/3425`; `C_* D_*=q_max`, `D_*=C_*^{-1} q_max` |
| `delta_10^max` | `9.8926626483e-4` (14 digits checked) |
| `delta_11^max` | `6.686121378e-5` |
| `delta_12^max` | `3.054192247e-7` |
| first dyadic levels | `j=11` first below `1/8192` and `1/4097`; `j=10` first below `x_*^E` |
| `x_*^E` | `0.002711571818314...` in `(0.002711571818314, 0.002711571818315)` (15-digit rigorous bracket) |
| `s_*` | `e^{x_*^E}-1 = 0.0027152514543...` in bracket |
| `x_0`, `s_0` | `13/5000=0.0026`; `e^{x_0}-1=0.0026033829...`; `Phi_*(x_0)<=0.014300116441<2/137` exact rational bound |
| `log(3425/3416)` | `0.002631195787...` |
| `varpi` | `min(varpi_0,1/C_A)/Gamma`; `varpi_0=1/2` for the quoted Cor-166 `(H1)` |
| finite-`n` rate | `m(n)=varpi/(e^2 q_n ell)`, `q_n=(2+1/n)^4`; `16/625 <= 1/q_n < 1/16` for all `n>=2`; `1/q_2=16/625`; `1/q_n -> 1/16` |
| baseline / improved | `16/625=0.0256` vs `1/16=0.0625`; ratio `256/625=0.4096`; improved factor `625/256=2.44140625`; improved only if `n_k -> infinity` |
| `q_*` | `0.00091324251713402...` (17-digit rigorous bracket), `f^{-1}(1/548)` for `f(t)=2log(1+t)-log(1+t^2)` |
| flux gaps | generic `log(1/q_*)=6.998509085989...`; orbit-3 `8.097121374657...`; sevenfold `8.944419235033...`; old `8.943506036 = log(7/(q_*(1+q_*)))` |
| `eta_*`, `s_5`, `D` | `eta_*=e^{1/2055}-1=4.867364226148e-4`; `s_5=0.7879123951...`; `D=0.014596763304 < 2/137=0.014598540146`; `2^(31/32)>1.9` |
| `eps_c`, `x_M` | `eps_c=1.4902980201...e-8`; `x_M=0.00012204796621...` solves `g(x_M)=1/4097`; distinct from `x_*^E` by factor `22.22` |
| extended label | `D_M>=15 log M-14+o(1)>=178` at `M=10^6` (direct interval `193.232679`); not a pure-link Wilson measure |
| model pair | traces `{0,3,5,6}` vs `{1,2,4,7}`: `Tr=14`, `Tr^2=70` both, `Tr^3=368` vs `416`; gaps `0.182322` vs `0.559616` |

## 5. Cut-set refinement and corrected wording

The consumer dependency graph has 16 nodes and is acyclic. Treating the six open consumer inputs as the only free leaves:

- **Inclusion-minimal sufficient leaf sets:** `{E, SmithExistence, SmithOS}` (three leaves) and `{H2_diag, Def44, AC, SmithExistence, SmithOS}` (five leaves).
- **Inclusion-minimal cut sets:** `{SmithExistence}`, `{SmithOS}`, `{E,H2_diag}`, `{E,Def44}`, `{E,AC}`.
- **Six-leaf open-input set:** `{E,H2_diag,Def44,AC,SmithExistence,SmithOS}` blocks every route and closing all six completes the blueprint, but it is not inclusion-minimal and "all six leaves needed" is false if read as logical necessity. Correct wording: all six are the complete list of distinct OPEN actual-Wilson inputs; either route's own leaf set suffices for that route.
- Model and extended-label counterexamples are isolated with no edge to the mass-gap target.

## 6. Corrections to inherited wording

1. **Label correction:** a prior consumer card called the E-contract `PROVED` with a parenthetical conditional qualifier on quoted Smith/v4 inputs. Correct label: `PROVED-CONDITIONAL`.
2. **Cut-set wording:** six-leaf set is complete and sufficient but not inclusion-minimal; five minimal cut sets listed above.
3. **Notation collision:** the symbol `x_*` was used both for the E threshold `0.0027115718...` and for the terminal threshold `1.2204796621e-4`. Use `x_*^E` and `x_M=g^{-1}(1/4097)`, which differ by factor `22.22`.
4. **Flux gap:** the old value `8.9435` equals `log(7/(q_*(1+q_*)))=8.943506036`, not `log(7/q_*)=8.944419235`. Generic value is `6.998509086`, orbit-3 is `8.097121375`. Do not use factor 7 generically.
5. **Improved H2 constant:** only valid along `n_k -> infinity`; exact finite-`n` rate is `m(n)=varpi/(e^2(2+1/n)^4 ell)`, baseline is the sharp `n=2` value.
6. **`S1_5`:** strictly stronger than `E`, not weakest or equivalent; positive two-mode neutral model gives `D=0.014596763304<2/137` while `theta(l0/32)/s5=2^(31/32)>1.9`. Retired as target.
7. **`g` monotonicity:** `g'(X)=2(2-e^X)/(1+(e^X-1)^2)` vanishes at `ln 2`, negative at `X=1`; main thresholds use `[0,x_M]`. `eps_c=1.4902980201e-8`.
8. **Cutoff-scaling hypotheses:** use `(E-OS)_sub + (UG-W)_sub(c) + (NT)` with `(NT)` separate; it is necessary by the exact trivial-limit counterexample.
9. **Margin terminology:** the number `2.2346286173e-8` is `1/8192 - x_M`, not a slack in `g`.

No other E/H2/flux/S1_5 constant failed independent recomputation.

## 7. Actual-Wilson scope gate

A deterministic regex scope gate scanned the campaign's current claim and report files at snapshot: 20 slots, 20 claim files, 11 reports and 8 public reports. It found zero overclaim-pattern findings and every claim/report file mentioning Wilson, mass gap or Clay carried an explicit scope guard. Patterns checked: unrestricted Clay or mass-gap proof claims, unconditional claims, bare mass-gap-proved claims, stale factor-7 `8.9435`, `S1_5` weakest or equivalent, `g` increasing on `[0,1]`, and `mass gap <=> B_*`, with a correction-word allowlist. This is a heuristic snapshot, not semantic verification; no model, finite-volume, conditional or abstract result is promoted to an actual 4D SU(2) Wilson existence or mass-gap proof. All actual-Wilson Clay items remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
