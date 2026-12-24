# Weighted (I1)/I2, exact OPE subtraction, Ward/F3 and scalar reconstruction: consumer DAG, exact constants, and a sharp scale-adaptive floor theorem

**Role:** Bridge/Consumer 2. **Scope:** consumer-ready theorem statements and constants for the OPE/Ward/reconstruction chain, acyclic dependency audit, and exact finite/channel theorems. **Status label:** finite/abstract and conditional-transfer results are labelled individually; the actual 4D SU(2) Wilson inputs `(I1)`, `(I2)`, the density/operator floor, extended OPE and the one-box seed are all `OPEN`. No actual-Wilson existence, uniqueness or mass-gap claim is made.

---

## 0. Verdict card

| # | Result | Label |
|---|---|---|
| R1 | Finite-state weight admissibility `C_*(w)=max_A max_{ω∈A}w(ω)/ν(A)`, unique maximal atom-mass weight `w_*=ν(A_j)` (`C=1`), density-floor criterion, non-atomic no-go, bounded-source cap no-relief | `PROVED` (finite/abstract; inherited report/288, re-derived) |
| R2 | Tower-martingale floor loss: with at most `M` children per split, `q_{j,N}=E[p_N\|F_j]=p_j CP` satisfies `q_{j,N}≥p_j M^{-(N-j)}`; hence an atom floor of exponent `κ` implies only a `q`-floor of exponent `κ+log_L M` (and `q≤p_j`). With `M=L`, a `κ<1` floor for `q` forces atom exponent `κ_p<0`, i.e. no power saving | `PROVED` (finite tower); sharp on balanced `M`-way towers |
| R3 | **Scale-adaptive floor criterion (Theorem S):** for per-scale floor exponents `κ_j(N)`, log powers `P_j(N)`, log gains `K_j(N)`, the `d_C=6` per-step ratio to Smith's `(IB_η)` RHS is `R_j(η)=(C'/q_j)L^{E_j}` with `E_j=m(κ_j+η−1)+(P_j−K_j)log_L(1+m log L)−j`, `m=N−j`. Uniform boundedness in the deterministic channel model (`q_j≡1`) holds iff `sup_{N,j}E_j<∞`; Smith `q_j≥1` gives sufficiency with the same criterion. Physical profiles depend on `m` only: exact iff `sup_{m≥1}[m(κ(m)+η−1)+(P(m)−K(m))log_L(1+m log L)]<∞` | `PROVED-CONDITIONAL` on `(H-OPE-ext)` + exact subtraction + floor |
| R4 | Corollaries/counterexamples: constant `(κ,P,K)` recovers `η∈(0,1−κ]` if `P≤K`, `(0,1−κ)` if `P>K`; `κ(m)<1` pointwise with `κ(m)=1−1/m` fails every fixed `η>0`; finitely many fine-scale or coarse-scale anomalies of any finite exponent are harmless (constant shift); an unremoved `d≤5` channel fails every `η>0`; extra power `a^θ` on channel `d` passes iff `θ` exceeds `5−d+κ+η` (strict with positive log power) | `PROVED` algebra / `COUNTEREXAMPLE` in deterministic channel model |
| R5 | General channel/subtraction theorem (Theorem C): channel `d` ratio exponent `−j(w−6)−m(d−5−η−κ_j)+(P_j−K_j)log_L(1+m log L)`; constant `κ` exponent `σ(w,d,κ)=max(7−w,7−d+κ)`; removing `{d≤m_sub}` gives `σ_max=max(7−w,6+κ−m_sub)<2` iff `w≥6` and `m_sub≥floor(5+κ)`; at `κ=0` the unique inclusion-minimal removal set is `{0,4,5}`, i.e. `d_C≤5` | `PROVED` algebra/kinematics; actual subtraction `OPEN` |
| R6 | **Consumer DAG audit:** Smith's actual logical roots are two independent inputs `(I1)` (OPE only) and `(I2)` (increment-birth bound) plus `hyp:terminal`; `(I1)` is **not** on the Ward/F3/reconstruction path; reconstruction of the scalar sector `D_0` needs only `hyp:terminal + (I2)`, not `(I1)` and not a separate `E1` input. `(I1_ext)+(OPE_ext)+(d_C≤5 subtraction)+floor` is an optional *sufficient proof route to `(I2)`*, not a dependency of `(I2)` in Smith. DAG is acyclic; adding the optional refinement keeps it acyclic | `PROVED` (source-locator DAG audit; Kahn topological sort in `checks.py`) |
| R7 | Mass-gap constants and seed chain: `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425<1`, `m_{ℓ_0}=ℓ_0^{-1}log(1/q)≥ℓ_0^{-1}log(3425/3416)` with `log(3425/3416)=0.002631195787865213…`; `D_K≤3/274` plus `C_B(ℓ_0,h)e^{-dK}≤1/274` implies `D_N≤2/137` for all `N≥K`; one-cutoff seed propagates via dyadic doubling to `hyp:terminal` on dyadic sides `ℓ_N=2^{j_N}ℓ_0`, `N2^{-j_N}→0` | `PROVED` exact rational arithmetic + `PROVED-CONDITIONAL` on the seed; seed `OPEN` |
| R8 | Exact certified checks: `checks.py` pure-stdlib, deterministic, no file reads → `106 PASS / 0 FAIL`, covering all rational constants, Smith's Lemma-9 doubling certificate, channel sums (`192` integer + `480` fractional exact identities), minimal subtraction, scale-adaptive criterion samples and counterexamples, tower-martingale CP bounds, and DAG acyclicity/non-reachability | `PROVED` finite arithmetic |
| R9 | Actual 4D SU(2) Wilson inputs: `(I1)`, extended `(I1)`, `(H-OPE-ext)` / `R_ν`-frame OPE with exact coincident subtraction, density/operator-representative floor, seed `D_N≤2/137`, and final mass gap | `OPEN` |

---

## 1. Source anchors and notation

Source audit is against the Smith TeX manuscript (section files `sec01.tex` … `sec10.tex`; section/line locators below). The inherited exact results of the earlier report/288 reports are re-derived here and are not taken on trust.

- `(I1)`: Theorem `thm:main` inputs (`sec01.tex:85-93`) and Remark `s06:rem:UVL` (`sec06.tex:2851-2876`): the joining-scale history-weighted local-norm assertion in the OPE; "the history-weighted norm has to be produced by the density/operator representative and its scalar cavities". Used **only** in the OPE theorem `s06:thm:ope` (`sec06.tex:4763-4789`) and Theorem `thm:short-distance`(ii)-(iii); not used in scalar short-distance law or in the scalar/averaged results (`sec06.tex:2910-2911`).
- `(I2)`: Theorem `thm:main` inputs (`sec01.tex:91-92`) and `s07:prop:FT` (`sec07.tex:2098-2109`): the increment-birth bound `|Cov_{μ_a}(F_π,D_j)|≤C_{π,η}||χ||_{C^3}L^{(1+η)(j−N)}||I_j||_j/||χ||∞`, `0≤j<N`, for some `η∈(0,1)`. Enters only through `(FT)`.
- Ward/stress: `thm:ward` (`sec07.tex:2690-2737`), hypotheses local fields + `(I2)`; scalar-sector probes only.
- F3/stress contact: `sec08.tex:958-966`; Euclidean scalar covariance `thm:euclidean(ii)` (`sec08.tex:981-1029`, proof `1102-1105` uses F3, twisted identity/annulus and scalar gap F4). Frame covariance `thm:euclidean(iii)` requires additional assumptions.
- Reconstruction: `s10:reconstruction-thm` (`sec10.tex:446-471`); assumes `hyp:terminal`; proof uses (E0$'$), (E2), (E3), (E1); (E1) is `s10:os-axioms` (`sec10.tex:194-198`) via `thm:euclidean(ii)`.
- Terminal clustering `hyp:terminal` (`sec09.tex:834-840`), `thm:rate` (`sec09.tex:905-946`), `s09:lem:doubling` (`sec09.tex:4157-4170`), `s09:prop:seed` (`sec09.tex:4304-4330`), `s09:rem:seed-input` (`sec09.tex:4352-4362`).
- Remark `s07:rem:IB` (`sec07.tex:2430-2469`): `d_C≤5` channels are extracted as low parts; a remaining channel `d_C` contributes `β_N a² s_j^{d_C−7}` up to logs; `d_C=6` gives `β_N a² s_j^{−1}`; summed `O(β_N a)` up to logs with one power of `a` margin over `(FT1)`; "What a proof needs is the operator product expansion of the residual `R_ν` against the frame fields with its coincident subtractions … This is not proved here … that theorem itself takes the input `(I1)`."
- `s07:thm:producer` (`sec07.tex:1888` ff.): `||I_j||_j≤C q_j β_N a s_j^{−2}||χ||∞`, `q_j≥1`, `q_0=1` (`sec07.tex:2498`, `q_j=(1+a_{-j}/C_0)^{κ_6}` / `q_0=1`).
- Inherited exact algebra: report (14,839 PASS), report (59 PASS). This report supersedes nothing there; it extends the constant-`κ` calculation to scale-adaptive profiles and corrects the consumer-DAG placement of `(I1)`.

Notation: `L≥2` integer (Smith uses odd `L≥3`), `N≥1`, `a=L^{-N}`, `s_j=aL^j=L^{-(N-j)}`, `j=0,…,N−1`, `m=N−j∈{1,…,N}`.

---

## 2. Consumer DAG: exact roots, statements and non-circularity

### 2.1 Base DAG (Smith as written)

Nodes are theorem/lemma units; edges are source-locator dependencies. The machine-readable list is in `checks.py` §5.

**Open/named roots:** `BAL` (Balaban theorem in Smith's scoped reading), `SEED` (fixed-box defect bound), `I1` (joining-scale local-norm assertion), `I2` (increment-birth bound), `H` (`hyp:terminal`).

**Edges (base):**
```
BAL -> LFIELDS, SCALAR_SD, SD_LF, OS_BASIC, CAL
I1 -> OPE;  LFIELDS -> OPE; SCALAR_SD -> OPE
LFIELDS -> SD_LF;  SD_LF -> CAL;
I2 -> FT;  SD_LF -> FT;
SD_LF, FT, CAL -> WARD -> F3
H -> GAP_H -> AN
F3, AN, OS_BASIC, H -> EUCL_SCALAR
EUCL_SCALAR, OS_BASIC, H -> RECON -> WIGHTMAN
GAP_H -> WIGHTMAN -> JOINT_SPEC -> (with GAP_H) MASS_GAP
SEED -> H
```
One Kahn topological order (all edges forward in it):
`BAL, SEED, I1, I2, H, LFIELDS, SCALAR_SD, SD_LF, OS_BASIC, FT, CAL, GAP_H, AN, OPE, WARD, F3, EUCL_SCALAR, RECON, WIGHTMAN, JOINT_SPEC, MASS_GAP`.

**Certified facts (`checks.py` S5):**
- Base DAG acyclic (21/21 nodes ordered).
- `I1` reaches only `OPE` (and not `I2`, `WARD`, `F3`, `EUCL_SCALAR`, `RECON`, `MASS_GAP`).
- `OPE` does not reach `RECON`.
- Ancestors of `RECON` include `I2`, `H`, `SEED`; exclude `I1` and `OPE`.
- Ancestors of `OPE` include `I1`; exclude `I2` and `H`.
- No node downstream of `I2` (`RECON`, `WARD`, `F3`, `EUCL_SCALAR`, `MASS_GAP`) reaches `I2`.

### 2.2 Consumer-ready theorem statements (Smith-conditional)

**Theorem D0 (OPE branch; `PROVED-CONDITIONAL` on `I1`).** Under Balaban-as-read and the standing conventions, `I1` for the source classes/words of `s06:thm:ope` implies the operator product expansion with coefficients having engineering-dimension singularities up to fixed log powers, and finite-order matching (Theorem `thm:short-distance`(ii)-(iii)). No use of `I2` or `H`.

**Theorem D1 (Ward/stress branch; `PROVED-CONDITIONAL` on `I2`).** Under local fields and `I2`, `(FT)` holds (`s07:prop:FT`), hence there are real `x,y,z` such that `T_{μν}=x A_{μν}+y δ_{μν}A_{μμ}+z δ_{μν}S` satisfies the scalar-sector Ward identity with local contact `K`, conservation away from insertions, canonical flux normalization and nontriviality (`thm:ward`). This branch does not use `I1`.

**Theorem D2 (Scalar Euclidean covariance; `PROVED-CONDITIONAL` on `I2+H`).** Under local fields, `I2` (whence `(SD),(CAL),(LF),(FT)`, hence F3) and `hyp:terminal`, for every scalar-sector list, `f∈S_{n,≠}`, `y∈R⁴`, `R∈O(4)`, `S_n(τ_y(R·f))=S_n(f)` (`thm:euclidean(ii)`). Frame covariance `thm:euclidean(iii)` is a separate conditional statement with extra assumptions (two-frame SD, Ward on frame lists, AN, and `N=0`/list hypotheses); it is not obtained from `I2+H` alone.

**Theorem D3 (Scalar Wightman reconstruction; `PROVED-CONDITIONAL` on `I2+H`).** Under local fields, `I2`, `H` and Smith's standing data, there are a strongly continuous unitary representation `U` of the universal cover of the restricted Poincaré group on `H_0⊂H` and operator-valued tempered fields `O(x)`, `O∈D_0`, satisfying the Wightman axioms (Poincaré covariance with the tensor law, locality, spectrum condition, cyclicity, unique invariant vector), with time translations generated by `H|_{H_0}` (`s10:reconstruction-thm`, `thm:main-gap(b)`). Only the scalar sector `D_0` is reconstructed.

**Theorem D4 (Gap and clustering; `PROVED-CONDITIONAL`).** `H` alone gives `ker H=CΩ`, `spec H⊂{0}∪[m,∞)` on `H` (and `H_0`), the coordinate-direction clustering, translates at rate `m/2`, and equivalence of `H` with the mass gap (`thm:rate`, `thm:main-gap(c)` parts). `H+I2` adds `D2`/`D3`, the spectrum condition in `D_3`, the joint spectrum in `{0}∪{p_0≥√(|p|²+m²)}`, and the remaining clustering statements (`thm:main-gap(b)-(d)`).

**Theorem D5 (Seed; `PROVED` inside Smith, `PROVED-CONDITIONAL` on the seed).** If `D_N(h;ℓ_0)≤2/137` for all `N≥K` on an admissible side `ℓ_0∈2M_B N` (or `D_∞<2/137`, or `D_K≤3/274` with `C_B(ℓ_0,h)e^{-dK}≤1/274`), then with `q=C_* sup_{N≥K}D_N(h;ℓ_0)`, `C_*=1708/25`, `q≤3416/3425`, every spatial torus `(a_N Z/2^jℓ_0 Z)^3` has gap `≥m_{ℓ_0}=ℓ_0^{-1}log(1/q)≥ℓ_0^{-1}log(3425/3416)>0`; and on dyadic sides `ℓ_N=2^{j_N}ℓ_0`, `N2^{-j_N}→0`, `hyp:terminal` holds (Proposition `s09:prop:seed`). Exact constants: `3/274+1/274=4/274=2/137`, `C_*s_*=3416/3425`, `1−C_*s_*=9/3425`, `log(3425/3416)=0.002631195787865213…` (`26311/10^7<log<26312/10^7` certified by alternating rational series).

### 2.3 Optional refinement of `I2` and acyclicity guard

Add nodes `I1_EXT` (extended joining-scale local norm for `W_7=a^{-7}R_ν`, lower-mixing partners and frame fields), `OPE_EXT` (the `R_ν`-frame coincident OPE with exact subtraction of all remaining `d_C≤5` channels, including `d_C=0` or its connectedness vanishing), `SUB` (exact coincident subtraction/identification), `FLOOR` (deterministic weight floor profile `(κ_j(N),K_j(N))`), and `CHANNEL_IB` (Theorems S/C yield `(IB_η)` for some `η∈(0,1)`). Edges:
```
I1_EXT -> OPE_EXT -> CHANNEL_IB
SUB -> CHANNEL_IB;  FLOOR -> CHANNEL_IB;  CHANNEL_IB -> I2
```
Augmented DAG is acyclic (26/26 nodes; `checks.py` S5). `I2` does not reach any refinement node (no circularity); `I1_EXT` enters the ancestor set of `RECON` only through `CHANNEL_IB→I2`. The guard hypotheses are explicit: `OPE_EXT` must not use `(I2)`, Ward, `E1`, reconstruction or mass gap; `FLOOR` must not use any of them; base `I1` remains distinct from `I1_EXT`.

**Correction to inherited consumer-chain displays (report §4.3, report §3.4, audit flag).** Those displays put `(H-I1-ext)+(H-OPE-ext)` above `(IB_η) ⇒ (FT1) ⇒ Ward ⇒ F3 ⇒ E1 ⇒ reconstruction` as a single linear chain. As a *conditional sufficient route to `(I2)`* this is correct (Smith `s07:rem:IB`). As a statement of logical dependencies it over-couples: in Smith, `(I1)` is needed only for OPE, Ward/F3/reconstruction use `(I2)` and not `I1`, `(E1)` is proved from `H+(I2)` rather than an independent input, and reconstruction is only for the scalar sector `D_0`. Downstream consumers must use the two-branch base DAG (D1-D4) and may substitute the refinement subgraph only for `I2`.

---

## 3. Weight admissibility, density floor, and the tower-martingale loss

### 3.1 Finite admissibility classification (`PROVED`, finite/abstract)

Let `(Ω,F_j⊂F_l,ν)` be finite with `ν>0` on every `F_l`-atom. For a positive `F_j`-measurable weight `w` independent of `h`, the sharp constant in `w(ω)|E_ν[h|F_j](ω)|≤C ν|h|` for all bounded `F_l`-measurable `h` is
```
C_*(w) = max_{A∈Atoms(F_j)} max_{ω∈A} w(ω)/ν(A).
```
Proof: on atom `A`, `|E[h|F_j]|≤ν(|h|1_A)/ν(A)`; equality is attained by the spike `h=1_A/ν(A)` (`ν|h|=1`, `E[h|F_j]=1_A/ν(A)`). Hence `w` is `(C,j)`-admissible iff `w(ω)≤Cν(A_j(ω))`. The unique maximal weight is `w_*(ω)=p_j(ω):=ν(A_j(ω))` with `C=1`; every admissible `w=w_* b`, `0≤b≤C`. For `w` `H`-measurable (`H⊂F_j`), `C_*(w)=max_Z w_Z/min_{A⊂Z}ν(A)`; an `m`-way equal refinement multiplies the constant by `m`, a binary depth-`d` tree by `2^{d-m}`. On a non-atomic probability space every positive universal-admissible weight is `0` a.e. (spike/density-point argument). A hard cap `|h|≤B` does not relax the homogeneous ratio `C_*(w)`; only the fixed-budget absolute supremum changes to `w(ω)min(B,1/ν(A_j(ω)))`.

**Density-floor criterion (`PROVED` abstract; actual Wilson floor `OPEN`).** A prescribed floor `w_j≥f_j` is achievable with some `(C,j)`-admissible weight iff `min_{A∈Atoms(F_j)}ν(A)≥f_j/C`. For `f_j=c s_j^κ(log(1/s_j))^K` this is an atom-wise/power density floor; spikes `h=(ε/q)1_B` at subevents of mass `q` defeat any floor not produced by atom probabilities directly. The averaged UVL bound plus the tower property cannot supply this floor (`s06:rem:UVL`).

### 3.2 Proposition T - tower-martingale floor loss (`PROVED`, finite towers)

Let `F_j⊂…⊂F_N`, `p_j(ω)=ν(A_j(ω))`, and
`q_{j,N}(A)=E_ν[p_N|F_j](A)=ν(A)Σ_{B∈Atoms(F_N),B⊂A}(ν(B)/ν(A))²=ν(A)CP_{j,N}(A)≤p_j(A)`.
Then `(q_{j,N})` is a `ν`-martingale, `C_*(q_{j,N})=max_A CP_{j,N}(A)≤1` (so `q_{j,N}` is admissible with `C≤1`), and `q_{j,N}≤p_j`.

**Proposition T.** Assume every `F_i`-atom splits into at most `M` `F_{i+1}`-atoms (`M≥1`). Then for every `A∈Atoms(F_j)`,
```
M^{-(N-j)} ≤ CP_{j,N}(A) ≤ 1,        q_{j,N}(A) ≥ p_j(A) M^{-(N-j)}.
```
Consequently, if `p_j≥c s_j^κ(log(1/s_j))^K` on level-`j` atoms (with `s_j=L^{-m}`, `m=N−j`), then
```
q_{j,N} ≥ c L^{-m(κ+log_L M)} (m log L)^K,      sup_m m(κ+log_L M+η−1)+... criterion applies with κ_q=κ+log_L M.
```
Proof: at depth `m=N−j` there are at most `M^m` terminal atoms `B⊂A`; their relative masses `ρ_B=ν(B)/ν(A)` sum to `1`, so Cauchy-Schwarz gives `CP=Σρ_B²≥1/(#terms)≥M^{-m}`. The upper bound is `Σρ_B²≤(Σρ_B)²=1`; both equalities hold on a balanced `M`-way depth-`m` tower. ∎

**Consumer consequence.** Replacing the atom-mass floor by the tower-controlled martingale `q_{j,N}` does **not** weaken the required floor exponent; it costs `+log_L M`. With `M≥L` (and in a block tower `M` grows with the number of fine field values, certainly `M≥L`), a `q_{j,N}` multiplier `m(κ_q+η−1)+...` bounded requires `κ_q<1` at coarse scales `m→∞`, hence `κ_p=κ_q−log_L M<1−log_L M≤0`: a uniform atom floor (`κ_p≤0`) is forced. This is an exact obstruction to deriving a `κ∈(0,1)` power floor from tower-martingale/collision-probability data in a finite tower. It is not a Wilson no-go: actual Wilson atom probabilities are not assumed to come from a finite tower. `checks.py` S4 verifies the CP bound on uneven rational binary towers, equality on balanced `M`-way towers, and the exponent shift.

---

## 4. Theorem S - sharp scale-adaptive floor criterion

### 4.1 Setup and exact formula

Assume `(H-OPE-ext)` and exact coincident subtraction of all `d_C≤5` channels, residual order `w≥6`. At scale `j∈{0,…,N−1}`, let the floor be
```
w_j ≥ c s_j^{κ_j(N)} (1+log(1/s_j))^{K_j(N)},        κ_j(N)∈[0,∞), K_j(N)∈R,
```
and let `P_j(N)≥0` be the log power of the `d_C=6` channel coefficient. By `s07:rem:IB`, after subtracting low parts `P_{≤5}`, the `d_C=6` contribution at scale `j` contributes at most
```
B_j = C β_N a² s_j^{-1-κ_j(N)} (1+m log L)^{P_j(N)-K_j(N)},       m=N-j,
```
(the floor is used as `1/w_j≤c^{-1}s_j^{-κ_j}(log)^{-K_j}`). Smith's `(IB_η)` RHS per step uses `||I_j||_j≤C q_j β_N a s_j^{-2}||χ||∞`, `q_j≥1`, `q_0=1`:
```
RHS_j = C_{π,η} ||χ||_{C^3} L^{(1+η)(j-N)} ||I_j||_j/||χ||∞ = C' q_j β_N a s_j^{η−1}.
```
Their ratio is exactly
```
R_j(η) = (C'/q_j) · a s_j^{-(κ_j+η)} (1+m log L)^{P_j-K_j}
       = (C'/q_j) · L^{E_{N,j}(η)},
E_{N,j}(η) := m(κ_j(N)+η−1) + (P_j(N)-K_j(N)) log_L(1+m log L) − j.
```
Because `s_j=L^{-m}`, `a=L^{-N}`, `N=m+j`, this algebra is exact for integer `L` (and identical for any real `L>1`).

### 4.2 Theorem S (`PROVED-CONDITIONAL` on `(H-OPE-ext)`, exact subtraction and the floor)

Fix `η>0`. In the deterministic channel model `q_j≡1` (the sharpness test; Smith `q_j≥1` gives the sufficiency direction), the `d_C=6` per-step ratio is uniformly bounded over all `N,j` **if and only if**
```
sup_{N≥1} sup_{0≤j<N} E_{N,j}(η) < ∞.        (S)
```
In particular:
1. If the floor/log profile is a function of the physical scale `m=N−j` only, i.e. `κ(m),P(m),K(m)` independent of `N`, then for each fixed `m`, `E_{N,N-m}(η)=m(κ(m)+η−1)+(P(m)−K(m))log_L(1+m log L)−(N−m)` is maximized at `N=m` (`j=0`). Hence (S) is equivalent to
```
sup_{m≥1} [ m(κ(m)+η−1) + (P(m)−K(m)) log_L(1+m log L) ] < ∞.        (S′)
```
2. Constant `(κ,P,K)` and `P=K=0`: (S′) is `sup_{m≥1} m(κ+η−1)<∞`, i.e. `η≤1−κ`; nonempty `η>0` iff `κ<1`. With log power `P−K`: at `η=1−κ`, `(S′)` is `sup_m (P−K)log_L(1+m log L)<∞`, which holds iff `P≤K`. Thus the exact window is `(0,1−κ]` if `P≤K` and `(0,1−κ)` if `P>K`, matching report/288.
3. For `η>1−κ`, `m(κ+η−1)→+∞` and `(IB_η)` fails by a power; at `κ=1` no positive `η` works. Log gains/losses cannot move the power threshold `κ<1`; they move only the endpoint.
4. **Scale-adaptive refinements/counterexamples (`COUNTEREXAMPLE` in the deterministic model):**
   - If `κ(m)=1−1/m`, then `κ(m)<1` for every finite `m`, but for every fixed `η>0`, `m(κ(m)+η−1)=mη−1→+∞`: no `η>0` works. Pointwise `κ<1` is insufficient; one needs `limsup_{m→∞}κ(m)≤1−η` for some `η>0` (plus a log margin when `P>K`).
   - If `κ(m)=1` only on a finite set of scales (e.g. `κ(1)=100`, `κ(m)=0` for `m≥2`), then for any `η<1` on the good tail, `(S′)` holds: `sup_m` is a finite constant (`1·(100+η−1)` at `m=1`; for `η=1/2` it is `199/2`). A fixed multiplicative constant in `(IB_η)` absorbs any finite-scale anomaly of finite exponent.
   - If `κ(m)=1` on a coarse tail `m≥m_0` and `κ=0` on `m<m_0`, then `(S′)` fails every `η>0` (linear positive growth).
   - At endpoint `η=1−κ` with `P−K=1`, `(S′)` grows as `log_L m` and fails; a log gain `K−P=1` makes it negative and bounded. A log margin `κ(m)≤1−η−(P−K)log_L(1+m log L)/m+O(1/m)` is exactly what is needed.
5. For closing `(I2)` (which only asks for *some* `η∈(0,1)`), all log powers are harmless once `κ<1` uniformly at coarse scales: choose any `0<η<(1−limsupκ)/2`; the exponential `L^{-m(1−κ−η)}` beats any fixed polynomial `(1+m log L)^{P-K}`. The endpoint distinctions matter only for exact-window audits.

**Proof.** `R_j(η)=(C'/q_j)L^{E_{N,j}(η)}`. If `sup E=C<∞`, `R_j≤C'L^C` uniformly. Conversely assume `q_j≡1` and `sup E=∞`; then `R_j` is unbounded along the maximizing sequence, so `(IB_η)` fails with any uniform constant. For (S′), substituting `j=N−m` and taking the maximum over `N≥m` yields `N=m`. ∎

### 4.3 General channel `d` and subtraction Theorem C

For a remaining channel of engineering dimension `d` at residual order `w≥6` (coefficient `C r^{d-w-4}` in the `W_w` frame, smeared over shell `s_j`), the Ward source prefactor is `β_N a^{w-5}`, giving
```
B_j^{(d)} = C β_N a^{w-5} s_j^{d-w-κ_j} (1+m log L)^{P_j-K_j}.
```
Dividing by `RHS_j=C'q_j β_N a s_j^{η−1}` gives the exact identity
```
R_j^{(d)}(η) = (C'/q_j) L^{ E_{N,j}^{(d)}(η) },
E_{N,j}^{(d)}(η) = −j(w−6) − m(d−5−η−κ_j(N)) + (P_j(N)-K_j(N)) log_L(1+m log L).
```
For `q_j≡1`, the channel `d` satisfies `(IB_η)` uniformly iff `sup_{N,j} E_{N,j}^{(d)}(η)<∞`. Since `w≥6`, the term `−j(w−6)≤0`; at `j=0` the criterion is
```
sup_{m≥1} [ m(κ(m)+η+5−d) + (P(m)−K(m)) log_L(1+m log L) ] < ∞.        (C_d)
```
Consequences:

1. **`d=6` is the critical remaining channel** for constant `κ`: `(C_6)` is `m(κ+η−1)+...`, requiring `η≤1−κ` (with log endpoint as in Theorem S). For `w≥6`, `d=6` dominates all `d≥7` when `κ` is uniformly bounded: `d≥7` has `5−d≤−2`, so any `0<η<2−κ` passes.
2. **`d≤5` unremoved fails every `η>0`:** at `j=0`, `η+5−d+κ≥η>0`, so `(C_d)` diverges linearly (even if `P−K<0`, linear beats log). Exact coincident subtraction of all `d≤5` is therefore load-bearing, not cosmetic. With an extra coefficient suppression `a^θ` on channel `d`, `(C_d)` becomes `m(η+5−d+κ−θ)+...`, so the channel passes iff `θ≥5−d+κ+η` (with strictness if `P>K`); for `d=5,κ=0,η=0^+` this is `θ>0`, for `d=4` `θ>1`.
3. **Constant `κ` power exponent:** the exact channel sum `S(q)=Σ_{j=0}^{N−1}L^{q(j−N)}=(1-a^q)/(L^q−1)` (`q≠0`), `S(0)=N`, gives `σ(w,d,κ)=max(7−w,7−d+κ)` with the critical logarithm only at `d=w+κ`. After subtracting all `d≤m_sub` (downward-closed), the remaining supremum is
```
sup_{d≥m_sub+1} σ(w,d,κ) = max(7−w, 7−(m_sub+1)+κ) = max(7−w, 6+κ−m_sub).
```
Hence `σ<2` for every remaining channel **iff** `w≥6` and `m_sub≥floor(5+κ)` (equivalently `m_sub>4+κ`). Minimality is exact: leaving `d=m_sub` unsubtracted gives `σ(w,m_sub,κ)=max(7−w,7−m_sub+κ)≥2`; at `κ=0`, `m_sub=5` is the unique inclusion-minimal integer threshold, and the minimal set is `{0,4,5}` (i.e. `d_C≤5`; `d_C=0` either subtracted or killed by connectedness). Leaving `d=5` gives `σ=2` critical; `d=4` gives `σ=3`; `d=0` gives `σ=7`; `w=5` gives `σ≥2` at `d=6`. `w≥7` parity removes only the critical `d_C=6` logarithm (`w=6,d=6` raw `a^{-1}N` vs `w=7` raw `a^{-1}L(1-a)/(L-1)`), not the power margin; the even-dimensional `Λ²R⁴` representation (`dim 6`, `χ(-I)=+6`) is not excluded by central parity, so `d_C=6` must remain in the worst-case count (`PROVED` finite representation theory, inherited report §3.4).

Exact table at `κ=0` (`w=7`, Ward prefactor `β_N a²`, raw normalized by `a^{w-7}`; `L` fixed, `a=L^{-N}`):

| channel | raw post-Ward pairing | lattice bound | exponent `σ` |
|---|---|---|---|
| `d_C=0` | `a^{-7}(1-a^7)/(1-L^{-7})` | `β_N a^{-5}...` | `7` |
| `d_C=4` | `a^{-3}L^3(1-a^3)/(L^3-1)` | `β_N a^{-1}L^3(1-a^3)/(L^3-1)` | `3` |
| `d_C=5` | `a^{-2}L^2(1-a^2)/(L^2-1)` | `β_N L^2(1-a^2)/(L^2-1)` | `2` (critical; unremoved fails) |
| `d_C=6` | `a^{-1}L(1-a)/(L-1)` | `β_N a L(1-a)/(L-1)≤β_N a L/(L-1)` | `1` |
| `d_C=7` | `N` | `β_N a² N` | `0` + log |
| `d_C≥8` | `(1-a^{d_C-7})/(L^{d_C-7}-1)` | `β_N a²(...)` | `0` |

For the `d_C=6` channel with floor exponent `κ` (constant) the exact weighted raw is `Σ_{m=1}^N L^{m(1+κ)}=L^{1+κ}(L^{N(1+κ)}−1)/(L^{1+κ}−1)`, exponent `1+κ`; `(IB_η)` holds iff `η<1−κ` (or `η=1−κ` if `P≤K`). At `κ=0,P=K=0,w=7`, an explicit choice is `η=1/2`: `R_j(1/2)=(1/q_j)a^{1/2}L^{-j/2}≤a^{1/2}≤1` for `a≤1`; hence `(IB_{1/2})` holds with the same constant as the raw pairing divided by the Ward prefactor. For `0<κ<1`, choose `η=(1−κ)/2`; then `R_j≤C a^{(1−κ)/2}(1+N log L)^{P-K}→0` uniformly.

---

## 5. Full mass-gap implication chain with constants

Combine the DAG and the new refinement; every arrow is labelled with its source and every `OPEN` root is explicit.

```
[OPEN] I1 ──────────────────────────────⇒ OPE (Thm main(c)(iii)) [branch A; independent]
[OPEN] I2 ──⇒ (FT) ──⇒ WARD/F3 ──┐
[OPEN] H  ──⇒ GAP_H / AN ────────┼⇒ EUCL_SCALAR ⇒ RECON (D0) ⇒ WIGHTMAN [branch B]
                                 └⇒ JOINT_SPEC ⇒ MASS_GAP (with H + I2; H alone gives gap on H)
[OPEN] SEED: D_N(h;ℓ0)≤2/137 ∀N≥K (+ dyadic sides, N2^{-j_N}→0) ⇒ H
       with m_{ℓ0} ≥ ℓ0^{-1} log(3425/3416) = 0.002631195787865213… / ℓ0
       (single cutoff: D_K≤3/274 and C_B e^{-dK}≤1/274 ⇒ D_N≤2/137 ∀N≥K)

Optional refinement of [OPEN] I2 (does not use H, Ward, reconstruction or mass gap):
[OPEN] I1_EXT + [OPEN] OPE_EXT + [OPEN] SUB(d_C≤5) + [OPEN] FLOOR(κ<1 scale-adaptive)
   ⇒ (IB_η) for some η∈(0,1) [Theorem S/C] ⇒ I2 ⇒ branch B.
```
**Final conditional theorem.** Assume Balaban-as-read in Smith's scope, all standing Smith conventions, the seed `D_N(h;ℓ_0)≤2/137` for all `N≥K` on an admissible side plus dyadic sides `ℓ_N=2^{j_N}ℓ_0` with `N2^{-j_N}→0`, and `(I2)`. Then:
- the continuum Schwinger distributions, local fields, scalar short-distance law, stress tensor/Ward identity, scalar Euclidean covariance and scalar-sector Wightman reconstruction on `H_0⊂H` hold;
- `H` has `ker H=CΩ`, `spec H⊂{0}∪[m_{ℓ_0},∞)`, with `m_{ℓ_0}≥ℓ_0^{-1}log(3425/3416)>0`, and exponential clustering at rate `m/2` (all words; `m` for rotation-covariant words);
- if instead of the seed one has any other proof of `hyp:terminal` (terminal polymer form + covariance clustering, Dobrushin-type, two-mark coalescence, etc.), the same conclusion holds with the rate supplied by `hyp:terminal`.
- `(I1)` is needed only to add the OPE statement (branch A).

**Labels:** This final theorem is `PROVED-CONDITIONAL` on the named outstanding analytic inputs and the seed; the actual 4D SU(2) Wilson seed, `(I1)`, `(I2)` and floor are `OPEN`. No top-tier/a candidate result actual-Wilson result is claimed.

---

## 6. Adversarial audit / inherited-claim corrections

| ID | Target | Finding | Action |
|---|---|---|---|
| A1 | report §4.3, report §3.4 | Consumer displays present `(I1_ext)+OPE_ext ⇒ (IB_η) ⇒ Ward/F3/E1 ⇒ reconstruction` as a single dependency chain, making reconstruction appear to require `(I1)`/OPE and listing `E1` as an extra input. In Smith, `(I1)` is used only for OPE; Ward/F3/reconstruction use `(I2)` (and `H` for E1/reconstruction), and E1 is proved via `thm:euclidean(ii)`. | Use base DAG D0-D5; treat OPE-subtraction route only as optional sufficient proof of `I2`; do not export `(I1)` as a reconstruction prerequisite. No mathematical error in the conditional implication itself. |
| A2 | report/288 constant-`κ` window | Constant-`κ` window `(0,1−κ]`/`(0,1−κ)` is correct; scale-adaptive profiles need Theorem S. A pointwise `κ(m)<1`, e.g. `κ(m)=1−1/m`, is not enough for any fixed `η>0`. | Use (S)/(S′) as the consumer criterion for any non-constant floor profile. |
| A3 | Tower-martingale weights | `q_{j,N}=ν(A)CP_{j,N}` is an admissible `C≤1` martingale with `q≤p_j`, but with branching cap `M` it costs `+log_L M` in floor exponent (Proposition T). `q` cannot deliver a `κ∈(0,1)` floor at coarse scales when `M≥L` without an atom floor of exponent `≤1−log_L M≤0`. | Do not claim tower-martingale/collision data weakens the density-floor requirement; keep atom-probability floor as the open input. |
| A4 | Full-frame reconstruction | `s10:reconstruction-thm` is scalar sector `D_0` only; frame covariance `thm:euclidean(iii)` requires extra assumptions (two-frame SD, Ward on frame lists, AN, and `N=0`/list conditions). | Any statement of full-frame Wightman reconstruction from `I2+H` alone is an overclaim; restrict to `D_0` or add the extra hypotheses explicitly. |
| A5 | Seed constants | Checked exact: `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`, `1−C_*s_*=9/3425`, `3/274+1/274=2/137`; Smith's Lemma-9 `b_k,c_k` rational inequalities and printed gap fractions all hold exactly; `26311/10^7<log(3425/3416)<26312/10^7`. | Use these constants; no erratum in Smith's seed arithmetic. |
| A6 | `d_C=6` parity | `Λ²R⁴` (`dim 6`, `χ(-I)=+6`) is allowed by central parity; `w≥7` removes only the log at `d_C=6`. | Keep `d_C=6` as worst remaining channel; don't assume parity kills it. |
| A7 | Scale of actual claim | All channel/floor statements are exact algebra/kinematics in the deterministic channel model and conditional on `(H-OPE-ext)`/floor for Wilson; none proves the actual Wilson floor, `(I1)`, `(I2)`, seed or mass gap. | Keep `OPEN` labels; no toy-to-Wilson promotion. |

---

## 7. Reproducible certification

Run the submitted pure-stdlib script `research/W38_320_channel_checks.py` (checksum log from the same script): output **106 PASS / 0 FAIL** (exit 0; deterministic, no file reads). Coverage:
- **S0 (18):** `C_*,s_*` products, `3/274+1/274=2/137`, exact alternating rational log brackets for `log(3425/3416)`, all Lemma-9 `b_k,c_k` inequalities, `8c0+4c1+2c2+c3=C_*`, and the printed `b`/`c` gap fractions.
- **S1 (~65 check groups):** 1,440 exact integer direct-vs-closed channel-sum identities; 1,440 exact fractional-`κ` identities (`L=16,81`, `κ` quarters up to `5/4`); 192 sigma/saturation checks; exact exponent table; minimal subtraction for `κ` up to `11/4`; partial-suppression `θ` checks; exact `w=7,d=6` closed forms and `w=6` ratio.
- **S2 (~40):** exact rational scale-adaptive bracket checks: constant profiles, `κ(m)=1−1/m` failure for every tested `η`, fine-scale anomaly allowed (`κ(1)=100` → sup `199/2`), single fixed-scale anomaly constant, coarse-tail failure, unremoved `d=5` failure, partial `a^θ` pass/fail, `d=7` thresholds.
- **S3 (4):** endpoint exponent checks; labelled float samples for log-endpoint growth/decay.
- **S4 (~12):** uneven rational binary tower CP/`q` bounds, balanced `M`-way equality, floor exponent shift `κ_q=κ+1` for `M=L=2`.
- **S5 (12):** Kahn topological orders for base DAG (21 nodes) and augmented DAG (26 nodes), explicit non-reachabilities (`I1↛RECON`, `OPE↛RECON`, `RECON/WARD/MASS_GAP↛I2`, refinement roots not reachable from `I2`).

**Limitations.** Checks certify finite rational arithmetic, graph acyclicity and channel identities only. The analytic implications of Theorems D0-D5, S and C are proved in the text from the named Smith theorem statements and the exact algebra displayed; no actual Wilson estimate is verified or refuted. Source-locator strings are quoted from the Smith TeX tree as data and were not re-OCRed here.

---

## 8. Final status

- `PROVED`: finite-state admissibility/density-floor criterion (abstract), Proposition T (finite tower CP/floor loss), exact channel sums/exponents/minimal subtraction/partial suppression, exact seed and Lemma-9 rational arithmetic, DAG acyclicity.
- `PROVED-CONDITIONAL`: Theorems D0-D5 and S/C on the named Smith inputs/refinement hypotheses; final conditional mass-gap/reconstruction theorem on the seed + `(I2)`.
- `COUNTEREXAMPLE` (deterministic channel model): pointwise `κ(m)<1` with `κ(m)=1−1/m` fails every fixed `η>0`; unremoved `d≤5` fails every `η>0`; tower-martingale floor loses `log_L M` in exponent.
- `OPEN`: actual 4D SU(2) Wilson `(I1)`, extended `(I1)`, `R_ν`-frame OPE with exact `d_C≤5` coincident subtraction, atom/density floor or operator-representative lower bound, seed `D_N(h;ℓ_0)≤2/137`, `(I2)` on the Wilson trajectory, and the mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
