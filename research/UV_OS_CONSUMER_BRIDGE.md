# Bridge Certificate: UV-OS Existence Consumer Graph, Wall-I/Wall-II Contracts, and Two Exact Errata

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (finite graph/arithmetic certificate) - the 36-node constructive-existence/UV-OS consumer DAG is extended by the missing parameter-feasibility node `UV_FEAS` (`0<β_B≤1/7`, order lock, `D'γ²≤R1(β_B)`, summation condition `(γ²+C_{κ_*})γ⁴≤θ_B`, and the γ smallness conditions). Without it the seed frontier omits a load-bearing hypothesis of Smith Prop. 4.30/Thm. 4.8(v); adding `UV_FEAS` changes exactly the 14 conclusion nodes downstream of `T48_5` and leaves all other seed frontiers unchanged. `UV_FEAS` is `PROVED-CONSTRUCTIBLE` (choose `β_B=1/7` first, then `0<γ²≤15/(49D')`), not an open analytic input.
  2. `PROVED` (exact rational counterexample to the seed parameter choice) - at `A_L=1,E=0,D'=3/2`, `γ²=15/343` satisfies Prop. 4.30 at `β_B=1/7` and `β_B=1/10` but fails at `β_B=1/100`: `D'γ²=45/686>201/10000=R1(1/100)`.
  3. `PROVED` (exact open-cut-set table) - with `UV_FEAS` included, the open/gap roots are: `OS_BASE {R47}`; `OPE {I1,R47}`; `STRESS {I2,R47}`; `GAP`/`E4_COORD {E,R47}`; `E1_SCALAR`/`WIGHTMAN_SCALAR`/`CLUSTER_SCALAR {E,I2,R47}`; `E1_FRAME {AN_FRAME,E,I2,R47,SD_FRAME,WARD_FRAME}`; `WIGHTMAN_ALL {AN_FRAME,E,I2,R47,SD_FRAME,SHARP_TIME,WARD_FRAME}`. Here `R47` is `PROOF SKETCH WITH GAPS`; `I1,I2,E`, frame and sharp-time inputs are `OPEN`.
  4. `PROVED` (Wall-I consumer contract) - `E ⇔ (B_*)` with single-cubic-torus threshold `x_*=2.711571818314235×10⁻³`, `s_*=e^{x_*}−1=2.715251454291×10⁻³`, rational `x0=13/5000`, `Φ_*(x_*)=Φ_*(x0 upper)=2/137`. `MAC(2)` gives `X_{(2S)^3}(S)≤1/35072 ⇒ D(2S)≤512X≤2/137`, and `512/(2/137)=35072`. Actual Wilson `(B_*)` remains `OPEN`.
  5. `ERRATUM` / `PROVED` - the claim that `1/8192` lies in the proved equivalence interval `[δ_10^max,x_*]` is false: exact rational comparison gives `δ_10^max=25/1708·(3416/3425)^1024=9.8926626483×10⁻⁴ > 1/8192=1.220703125×10⁻⁴`. The correct repair is dyadic level `j=11`: `δ_11^max=6.6861×10⁻⁵ < 1/8192`. The equivalence at `x_*` and `x0` is unaffected.
  6. `PROVED` (Wall-II consumer contract) - `(H2)_diag + H1(Cor.166) + diagonal Def.-44 existence/nontriviality + uniform Z/AC regularity ⇒ σ(H)⊂{0}∪[m_*,∞)`, with `ϖ=min(1/2,1/C_A)/Γ`, old `m_*=16ϖ/(625e²ℓ)` and improved `m_*^imp=ϖ/(16e²ℓ)=min(1/2,1/C_A)/(16e²Γℓ)`; exact factor `m_*^imp/m_*=625/256`. Open cut-set is `{(H2)_diag, diagonal Def.-44 limit/existence/nontriviality, Z/AC regularity}`. No implication Wall-I ↔ Wall-II is inserted; the open roots stay `OPEN`.
- **Scope:** graph/consumer contract, exact rational band and dyadic constants, and two source errata. No actual 4D SU(2) Wilson existence, mass gap, OPE, Ward, E1/E4, Wightman or Clay claim is proved. Actual-Wilson inputs remain `OPEN`.
- **Constants:** `R1(1/7)=15/49`, `R2(1/7)=15/64`, `D'=3A_L/2+2E`, `E_*=(2E−A_L/2)_+`, `n0=⌈8E/A_L⌉`, `C_ν=2^{ν/2+1}/(A_L(ν−2))`, `C_8=16/3`; `C_new=426149/6250`, `q_new=426149/428125`, `1−q_new=1976/428125>23/5000`; `E_±` endpoint `±512` at `S=2,E_±=1`, ratio `35072` vs `2/137`; Wall-I `x_*,s_*,x0,δ_10^max,δ_11^max,1/35072`; Wall-II `16/625`, `1/16`, `625/256`.
- **Files:** `REPORT.md`, `bridge_certify.py`, `bridge_certify.log`, `CLAIM.md`.
- **One-line public summary:** machine-checked consumer bridge from the UV-OS proof graph to the Wall-I/Wall-II mass-gap contracts with exact constants, a missing parameter-feasibility node named, and two exact seed errata corrected.
- **Opening exploited:** the published 36-node UV-OS consumer DAG and its frontier certificate (`OS_BASE {BAL,R47}`, etc.), the sharp UV-transfer/order-lock theorem, the Smith-Wilson single-cubic-torus equivalence `E⇔(B_*)`, and the One-Cube diagonal gap contract.
- **Ledger item moved:** `C13-L8` bridge to C10/C11/C14/C15/existence-mass-gap (consumer DAG): moved from a bare seed restatement to a certified consumer graph with `UV_FEAS` erratum, exact open cut-sets for all 10 core targets, exact Wall-I/Wall-II contracts and constants, and the `δ_10^max>1/8192` Wall-I erratum.

---

## 1. Opening exploited: the 36-node consumer DAG

The seed C18 consumer DAG has 36 nodes and 50 AND-edges; it certifies source frontiers for ten existence/OS conclusions. Its key interior chain is

`BAL → T48_14 → B4plus → T48_5 → TRAJ → {CS, LF} → OS_BASE → {GAP, E4_COORD, E1_SCALAR, ...}`,

with `R47` feeding `B4plus`, `E` feeding `GAP/E4_COORD/E1_SCALAR`, `I1` feeding only `OPE`, and `I2` feeding `STRESS` and the scalar E1/Wightman branch.

Independently reproducing the seed graph in `bridge_certify.py` gives 36/36 acyclic nodes and all ten seed frontiers exactly as published (`OS_BASE {BAL,R47}`, `GAP {BAL,E,R47}`, `WIGHTMAN_ALL {AN_FRAME,BAL,E,I2,R47,SD_FRAME,SHARP_TIME,WARD_FRAME}`, etc.).

### 1.1 Missing node `UV_FEAS`

Smith `sec03.tex:2679-2705` (Prop. `s03:prop:uv`) states UV stability **assuming, besides the γ-condition,**
`D'γ²≤(1+β_B)²−1`, `2Eγ²≤1−(1+β_B)⁻²`, `(γ²+C_{κ_*})γ⁴≤θ_B`, plus finitely many further smallness conditions. Smith's Thm. 4.8(v) (`sec03.tex:631-700`) is proved through that proposition; the proof of Thm. 4.8(v) at `sec03.tex:2627` and the closing smallness collection `sec03.tex:4002-4010` rely on the same parameters.

The seed DAG's `T48_5` has only parent `B4plus`; `B4plus` has parents `T48_14,R47`; `T48_14` has parent `BAL`. Hence `UV_FEAS` is absent from the seed frontier. This is not harmless bookkeeping:

- Take `A_L=1,E=0,γ²=15/343,β_B=1/100`. Then `D'=3/2`, `D'γ²=45/686`, while `R1(1/100)=201/10000` and `45/686>201/10000`, so the first inequality of Prop. 4.30 fails.
- The same `γ²` is admissible at `β_B=1/7` (`45/686≤15/49`) and at `β_B=1/10` (`45/686≤21/100`), so the order-lock repair (`β_B=1/7` chosen first, then `γ²≤15/(49D')`) makes `UV_FEAS` constructible. It is a `PROVED-CONSTRUCTIBLE` parameter node, not an open analytic root.

**Graph result:** adding `("UV_FEAS","T48_5")` yields a 37-node acyclic DAG and changes exactly the 14 nodes downstream of `T48_5` (`T48_5,TRAJ,CS,LF,OS_BASE,STRESS,OPE,GAP,E4_COORD,E1_SCALAR,WIGHTMAN_SCALAR,CLUSTER_SCALAR,E1_FRAME,WIGHTMAN_ALL`), each gaining precisely `UV_FEAS` in its source frontier. All other seed frontiers are unchanged. `UV_FEAS` is not a member of any open/gap cut-set because it is constructible.

### 1.2 Corrected consumer frontier and open cut-set table

All conclusions are `PROVED-CONDITIONAL` on the named sources; `OPEN` marks the actual-Wilson/unproved inputs.

| Consumer target | Full source frontier (with `UV_FEAS`) | Open/gap cut-set |
|---|---|---|
| `OS_BASE` | `BAL,R47,UV_FEAS` | `{R47}` |
| `OPE` | `BAL,R47,UV_FEAS,I1` | `{I1,R47}` |
| `STRESS` | `BAL,R47,UV_FEAS,I2` | `{I2,R47}` |
| `GAP` | `BAL,R47,UV_FEAS,E` | `{E,R47}` |
| `E4_COORD` | `BAL,R47,UV_FEAS,E` | `{E,R47}` |
| `E1_SCALAR` | `BAL,R47,UV_FEAS,E,I2` | `{E,I2,R47}` |
| `WIGHTMAN_SCALAR` | `BAL,R47,UV_FEAS,E,I2` | `{E,I2,R47}` |
| `CLUSTER_SCALAR` | `BAL,R47,UV_FEAS,E,I2` | `{E,I2,R47}` |
| `E1_FRAME` | `BAL,R47,UV_FEAS,E,I2,SD_FRAME,WARD_FRAME,AN_FRAME` | `{AN_FRAME,E,I2,R47,SD_FRAME,WARD_FRAME}` |
| `WIGHTMAN_ALL` | above `+ SHARP_TIME` | `{AN_FRAME,E,I2,R47,SD_FRAME,SHARP_TIME,WARD_FRAME}` |

`BAL` is the printed Balaban package with its formal citation/wording patches; `R47` is the Remark 4.7 reading marked `PROOF SKETCH WITH GAPS`; `I1,I2,E` and the frame/sharp-time nodes are `OPEN`. External packages and model-class counterexamples reach only `EXT_COMPARE`/`INDEP`, never a Wilson conclusion; `E_±` reaches only `F14` (extensive density).

## 2. Wall-I bridge: `E ⇔ (B_*)`, MAC(2), and the dyadic coverage erratum

### 2.1 Exact contract

From the single-cubic-torus equivalence:

- `(B_*)`: on the exact-shooting Wilson sequence `β_N(h)`, with `S_N=sL^N` and `s∈2M_Bℕ`, `θ_N^cub(s)=Tr(T_{(2S_N)^3}^{S_N})−1≤e^{x_*}−1=s_*` for all `N≥K`.
- `x_*=2.711571818314235×10⁻³`, `s_*=2.715251454291×10⁻³`; rational certificate `x0=13/5000=0.0026`, `s0=e^{13/5000}−1=0.002603382931…`.
- `E ⇔ (B_*(x))` for every `x∈[δ_10^max,x_*]`; the forward proof uses `D_N(h;2^{10}ℓ0)=δ_10(N)≤δ_10^max=25/1708·(3416/3425)^1024`; the reverse proof uses `D(2S_N)≤Φ_*(X)≤Φ_*(x_*)=2/137` and the exact on-box identity `D(2S_N)=D_N(h;2s)`, so `E` holds at `ℓ0=2s`.
- Rational certificate: `Φ_*(13/5000)≤4510755686051960411795948830/315434892055266535668205698961=0.014300116441…<2/137`; forward `δ_10^max<13/5000` is exact.

MAC(2) gives the coarser linear bridge: for every positive symmetric torus system, `X_{(2S)^3}(S)≤x ⇒ D(2S)≤512x`; hence `X≤1/35072 ⇒ D(2S)≤512/35072=2/137`, and `1/35072` is the reciprocal of the `E_±` ratio `35072`. The sharp threshold `x_*` is stronger than the standard `1/8192` cubic seed by the factor `x_*/(1/8192)=22.213…`; the along-tuning fixed-side import needs `t1/t0≥R_*=2log(1/(64x_*))/log(63/32)=5.17079056…` (e.g. ratio 6). All of this is still `OPEN` for actual Wilson.

### 2.2 Exact erratum in the `[δ_10^max,x_*]` coverage claim

The source states `δ_10^max=9.8926626483×10⁻⁴` and then asserts `δ_10^max<1/8192<x_*`, concluding that `(B°)` at `x=1/8192` is covered by the `j=10` interval. Exact rational arithmetic gives

`δ_10^max = 25/1708·(3416/3425)^1024 = 9.8926626483…×10⁻⁴ > 1/8192 = 1.220703125×10⁻⁴`.

So `1/8192` is **outside** `[δ_10^max,x_*]`, and the stated reason is false. **Repair:** use dyadic level `j=11`; `δ_11^max=25/1708·(3416/3425)^2048=6.6861…×10⁻⁵ < 1/8192`. This is consistent with the source's own Remark 2.2a that `j=11` was used for the `1/8192` target. The equivalence at `x_*` and `x0`, and all `x≥δ_10^max`, is unchanged. The open root `(B_*)`/`E` is unchanged.

### 2.3 Wall-I substitution in the consumer graph

For a consumer needing `E`, the Wall-I contract substitutes `E ↔ W1_BSTAR` where `W1_BSTAR=(B_*)` is `OPEN` on actual Wilson. The full frontier of `GAP` under this substitution is `{BAL,R47,UV_FEAS,W1_BSTAR}`; `I1` and `I2` are still not needed for `GAP/E4_COORD`. The alternative conditional route `(UPT)⇒(R0)⇒E` from the defect campaign is also `OPEN`/conditional and is not a proved discharge.

## 3. Wall-II bridge: One Cube diagonal `(H2)_diag` contract

### 3.1 Exact chain and constants

- `(H1)` is supplied by Cor. 166 on the diagonal tower for `k≥12`, `0≤β_k≤k+2`, `2n0+4≤L0,k≤exp(2^k/(17k))`, with `ϖ0=1/2`.
- `(H2)_diag`: for all `j=1..k`, split inequality `S(n_j,n_{j-1};C_{A,j},C_{B,j})` at every scale of the straight-path dyadic tower (including intermediate non-Wilson laws), with `C_{A,j}≤C_A<∞` and `∏_{i=j}^k C_{B,i}≤Γ<∞`.
- Cor. 102 then gives `BP(n_k,ϖ)` with `ϖ=min(1/2,1/C_A)/Γ`.
- Repaired Theorem A′/B2 gives the continuum gap `m_*^imp=min(1/2,1/C_A)/(16e²Γℓ)` (equivalently `ϖ/(16e²ℓ)`), **provided** the diagonal Def.-44 limit exists and is nontrivial and uniform `Z_k`/AC regularity holds. The older constant is `m_*=16ϖ/(625e²ℓ)`; exact arithmetic confirms `m_*^imp=(625/256)m_*` and `(625/256)(16/625)=1/16`.

### 3.2 Open cut-set and independence

The Wall-II component is a 6-node acyclic graph: `W2_H1` and `W2_H2_DIAG` feed `W2_BP`; `W2_BP`, `W2_DEF44` and `W2_REG` feed `W2_GAP`. Its open cut-set is

`{(H2)_diag, diagonal Def.-44 limit with existence/nontriviality, uniform Z/AC regularity}`.

`W2_H1` is not in the open cut-set (conditional on the stated Cor. 166 diagonal range). The Def.-44 existence component can in principle overlap the existence assertion supplied by `OS_BASE`, but the diagonal Def.-44 limit/nontriviality and regularity are separate and `OPEN`; no edge from `OS_BASE` to `W2_GAP` is claimed. No implication `E⇒H2` or `H2⇒E` is inserted; Wall-I and Wall-II remain independent open routes.

## 4. Cross-campaign bridge map (C10/C11/C12/C14/C15/C17 → C13)

| Source campaign item | Maps to C13 consumer node | Exact status / missing input |
|---|---|---|
| C14-L1/L2/L3 (weighted density floor; exact OPE subtraction, `m=1,w=6,d_C=6` multiplicity 1373) | `I1` | `OPEN`; supplies the joining-scale local-norm OPE input used only by `OPE`. |
| C14-L2/L3/L4 (channel/subtraction `σ=1` margin, Ward/F3 from `(I2)`) | `I2` | `OPEN`; supplies increment-birth/`(FT)` used by `STRESS` and scalar E1/Wightman. |
| C13-L5 source/OCR locks | `BAL`,`R47` | Balaban/Smith printed inputs and the Remark 4.7 reading remain OCR/reading-level; no open analytic input closed. |
| C15-L2/L5 (`(UPT)⇒(R0)⇒E`, `(CB0)/(CB1)`) | Wall-I alternate to `E` | `PROVED-CONDITIONAL`/model-class; actual Wilson `(UPT)` is `OPEN`. |
| C17-L7 Borel/legal-torus consequences for `H2`/O4c | Wall-II `W2_H2_DIAG` | `OPEN` (conditional no-go `(GC*)`/`(CD−poly-W)` only). |
| C10-L8 constructive RG bridge | existence alternative | No proved edge into `BAL/R47/I1/I2/E`; `OPEN`. |
| C11-L8 O4c/LOC2/`c2∞=B_L`/`B_eff` | `BAL` hardening (determinant inputs) | `OPEN`; can harden but does not replace `I1,I2,E`. |
| C12-L8 literal L10/`(SI+)`/moving-CFN | `BAL`/§4.5 hardening | `OPEN`; literal L10 gives no `E`, `I1` or `I2`. |

No cross-campaign proved edge into an actual-Wilson conclusion is inserted; every item above is either an open root already in the cut-sets or an `OPEN` alternative.

## 5. Exact C13 constants used on the bridge

- `R1(β)=β(2+β)`, `R2(β)=R1(β)/(1+β)²`; at `β_B=1/7`: `R1=15/49`, `R2=15/64`.
- `D'=3A_L/2+2E`, `E_*=(2E−A_L/2)_+`, `n0=⌈8E/A_L⌉`; improvement region `A/E<20/49` at `β=1/7`; `γ²` gain `2E(1+β)²/D'≤64/49`.
- report refutation witness `(u0,u1,u2)=(31,51/2,29)` at `A=1,E=2,β=1/10,γ=1/5,h=29`: `D'/h=11/58≤21/100=R1`, yet `u0/u1=62/51>121/100=(1+β)²`.
- `C_ν=2^{ν/2+1}/(A_L(ν−2))`, sharp critical threshold `ν>2`; `C_8=16/3` at `A_L=1`.
- E± extensive defect interval `−16(E_++E_-)S⁴≤D_N(S)≤16(E_++E_-)S⁴`; at `S=2,E_+=E_-=1`: `±512`, ratio `512/(2/137)=35072`; `E_±` reaches only `F14`.
- Sharpened dyadic gap: `C_new=426149/6250=68.18384<C_*=1708/25`, `q_new=2C_new/137=426149/428125`, `1−q_new=1976/428125>23/5000>0.0026312>log(3425/3416)`; under `E`, gap `>23/(5000ℓ0)`.

## 6. Reproducible checks and final labels

`bridge_certify.py` (pure Python 3 stdlib, deterministic, no file reads) produced `bridge_certify.log`: **120 PASS / 0 FAIL**. It covers all constants above, the 36-node seed DAG reproduction and its 10 seed frontiers, acyclicity of both the 36-node and extended 37-node graphs, the exact 14-node `UV_FEAS` frontier delta, the `β_B=1/100` failing-parameter counterexample, all ten open/gap cut-sets, no external/toy leak, exact rational comparisons `δ_10^max>1/8192` and `δ_11^max<1/8192`, the rational `Φ_*(13/5000)<2/137` certificate, MAC(2)/`1/35072` arithmetic, and the Wall-II `625/256`/`1/16` gap factors.

**Final labels.**
- `PROVED`: finite graph/arithmetic certificate (120/0); corrected 37-node consumer frontier and open cut-sets; exact `UV_FEAS` necessity witness and constructibility; Wall-I `E⇔(B_*)` and MAC(2) constants; Wall-II conditional chain constants; exact rational constants table; exact `δ_10^max>1/8192` and `δ_11^max<1/8192` comparisons.
- `PROVED-CONDITIONAL`: all ten consumer conclusions on their exact source frontiers (`BAL,R47,UV_FEAS` plus `I1/I2/E`/frame/sharp-time as listed); Wall-II `W2_GAP` on `(H2)_diag + H1 + Def.-44 + regularity`.
- `ERRATUM`: seed DAG omitted `UV_FEAS` downstream of `T48_5`; Wall-I interval claim `δ_10^max<1/8192` is false (repair at `j=11`).
- `PROOF SKETCH WITH GAPS`: `R47` (Remark 4.7 reading at source-line level).
- `OPEN`: actual 4D SU(2) Wilson `E`/`(B_*)`, `I1`, `I2`, Wall-II `(H2)_diag`, diagonal Def.-44 limit/nontriviality, uniform Z/AC regularity, frame/sharp-time inputs, and Clay existence + mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
