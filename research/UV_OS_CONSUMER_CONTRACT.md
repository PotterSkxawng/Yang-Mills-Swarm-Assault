# Campaign C18 B2: Consumer contract, proof-DAG certificate, and cross-slot adjudication for the UV-OS existence chain

**Role:** Bridge/Consumer 2 (B2), Campaign C18 (UV-OS transfer, constructive continuum, Balaban/Smith print locks). **Date:** 2026-12-23.
**Reproducibility files:** `REPORT.md`; `certify_consumer.py` → `certify_consumer.log` (**135 PASS / 0 FAIL**, pure stdlib, deterministic, no file reads); `audit_tex_anchors.py` → `tex_anchors.log` (**47 PASS / 0 FAIL**, read-only Smith TeX anchor/SHA-256 audit).

## 0. Verdict card

| # | Consumer result | Label |
|---|---|---|
| 1 | **Consumer Reduction Theorem** with explicit source frontiers: `OS_BASE` (Thm 1.1(a)(b)(e)(f) + scalar short-distance law) needs `{BAL, R47}`; `OPE` adds `I1`; `STRESS` adds `I2`; `GAP` and `E4_COORD` add `E`; `E1_SCALAR`, scalar `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR` need `{BAL, R47, E, I2}`. `I1` is not needed for E1/gap/E4; `I2` is not needed for E4/gap; `E` is never used to construct existence/local fields/Hilbert space. | `PROVED-CONDITIONAL` on the named open inputs |
| 2 | **No circularity / no toy-to-Wilson leak** certified on a 36-node AND-dependency DAG: acyclic topological order 36/36; exact source frontiers for 10 consumer statements; `E,I1,I2` absent from existence ancestry; `E±` independence reaches only extensive node `F14`; external/toy nodes reach no Wilson conclusion. | `PROVED` graph certificate |
| 3 | **Exact constant certificate:** all 4 printed `c_k−c_of_b` differences and 3 printed `b`-differences in Smith Lemma 10.75 verified as exact `Fraction`s; `C_*=1708/25`, `C_*s_*=3416/3425`; rigorous rational enclosure `0.0026311 < log(3425/3416) < 0.0026312` (width `<1e-100`); `D(v)` identity verified for all 24 direction orderings; `β_B=1/7` thresholds `15/49,15/64`. | `PROVED` |
| 4 | **a prior report sharpened gap rate integrated and independently re-certified:** `C_new=426149/6250`, `q_new=426149/428125`, `1−q_new=1976/428125 > 23/5000`, so under `E`, `m ≥ ℓ0^{-1} log(1/q_new) > 23/(5000ℓ0) > ℓ0^{-1}log(3425/3416)`. Trace term sharpened from `j≥2`. Erratum: A prior report `certify.py` docstring says `68.18344`; exact value/report `426149/6250=68.18384`. | `PROVED` arithmetic; consumer update |
| 5 | **Cross-slot adjudication:** A prior report's sharp band-only criterion is `(C1) D'γ²≤R1`, `(C2) ε γ²≤R2`, `ε=max(2E−A_L/2,0)`. A prior report's terminal-`h` criterion is valid for `n=N`, and for all `n≤N` **only under** A prior report step-invariance/positive increments (`½A_L≤𝓑_{j+1}≤3A_L/2`); it is false from the printed band alone (exact witness `(u0,u1,u2)=(31,51/2,29)`). A prior report gives a `PROVED-CONDITIONAL` repair of the Remark 4.7 lower-window lock, not of the CRE/LF source reading. | `PROVED` / `COUNTEREXAMPLE` / `PROVED-CONDITIONAL` |
| 6 | **Model separators** (model-class, not Wilson): `C_m(t,x)=e^{−m(|t|+|x|_1)}` is OS+R-P+E3+translations+full B4+mass gap `m`+E4_coord at rate `m`, and fails E1 and rotational Ward by exact exponent mismatch (`S_1(1,0,0,0)=1≠2=S_1(½,½,½,½)`, equal Euclidean norm 1; Ward factor `x1−x2=1` at `x=(0;2,1,0,0)`). Massless 4D scalar is O(4)-invariant but has no exponential E4 rate (`G0(32e)/e^{-32}>10^6`). | `COUNTEREXAMPLE` |
| 7 | **External audit:** the external public Oct package (`yang-mills-group/YM` pin `319ecd5…`, Apache-2.0), Goldstein-Guevara 3D QED3 (`ae79815…`, Apache-2.0), Armstrong `balaban-lean` (`493e9eb…`, Apache-2.0), bharathsrivats (`43ed001…`, Apache-2.0), Shoal protocol: none supplies `E`, `(I1)`, `(I2)`, Remark 4.7 reading, or a 4D weak-coupling estimate. | `FACT` (credit ledger below) |

## 1. Consumer-ready theorem statements

### 1.1 Premise ledger (named once)

- `BAL`: Balaban's theorem as stated in Smith `sec03.tex:131-283`, clauses `(B1)-(B6)` (CRE CMP 119, RG1 CMP 109, RG2 CMP 116, PBG CMP 99, UV3/VAR CMP 102, LF1/LF2 CMP 122 I-II), at its printed/OCR-audited scope; `(B4)` is used through the `R47` reading below. `(B2)` unprinted `(3.132)` clause is bypassed by Smith Lemma 4.22(O1); B1/B2 citation corrections remain formal patches (prior reports).
- `R47`: Smith Remark 4.7 (`sec03.tex:558-598`) reading of `(B4)`: comparisons `(2.6)`, summation `(2.46)` with `κ_*≥7`, upper half `(0.31)` every step, lower half on windows `m≥n0=⌈8E/A_L⌉`, envelope. It is explicitly "a reading ... not a printed statement" (`sec03.tex:590-592`); status `PROOF SKETCH WITH GAPS` until a page-image/line sweep of CRE/LF1/LF2.
- `I1`: joining-scale local-norm OPE input (`Thm 1.1`, `(I1)`), `OPEN`.
- `I2`: increment-birth `(IB)`/Ward input (`Prop 8.35`, `sec07.tex:2098-2112`), `OPEN`.
- `E`: Hypothesis 10.16 terminal clustering with rate `m>0` (`sec09.tex:834-840`), equivalently the mass gap/seed `D_N(h;ℓ0)≤2/137` for all `N≥K` at one admissible side (Smith Lemma 10.75/Prop 10.76; Prop 10.76 also allows `D∞<2/137` or one-cutoff `D_K≤3/274` with `C_B e^{−dK}≤1/274`). `OPEN`.
- Extra only for frame/all-field: `SD_FRAME`, `WARD_FRAME`, `AN_FRAME`, `SHARP_TIME`, all `OPEN`.
- `STEP_INV`: A prior report step-invariance `b_j≡b` from Smith `(B3)(c)`/`lem:secondmoment` + step-uniform constants; `PROVED-CONDITIONAL` on the canonical unit-lattice identification in a prior report §1. It gives `b_j=A_L`, `½A_L≤𝓑_{j+1}≤3A_L/2` along every admitted history, hence the all-step lower bound `u_k−u_n≥(A_L/2)(n−k)` and `u_n≥h` for all `n≤N`. It closes the trajectory *lower-window* defect, not the CRE/LF source-reading `R47` and not `(I1),(I2),E`.

### 1.2 Theorem A (Existence-OS core; `PROVED-CONDITIONAL` on `BAL,R47`)

Assume `BAL` and the `R47` reading. Along the exact-shooting Wilson family `(Λ_N,a_N=L^{-N},β_N(h))` with admissible sides `ℓ_N=2^{j_N}ℓ0`, `N2^{-j_N}→0`, there is a common extraction and a limiting hierarchy `S_n` for the gauge-invariant scalar dictionary `D` containing the curvature density `O_s`, satisfying:
- `E0'` tempered linear growth, `E2` reflection positivity, `E3` symmetry, translation invariance, `B4` covariance, derivative/contact extension;
- renormalized gauge-invariant local fields of all dimensions, with 21-component dimension-4 frame and `O_s` unmixed;
- the scalar short-distance law `S(O_s(f1,r);O_s(f2,r)) = ḡ(r)^4 r^{-8}[3 dim g/π^4 ∫∫ f1f2/|x−y|^8 + o(1)]`, `ḡ(r)^{-2}=c_G log(1/r)+h`, and nontriviality;
- separable Hilbert space `H≥0`, vacuum `Ω`, Hamiltonian/translation semigroup.

No `I1`, `I2` or `E` is used here. **Exact frontier:** `{BAL, R47}`.

### 1.3 Theorem B (Enrichments; `PROVED-CONDITIONAL`)

Under the same assumptions:
1. **OPE** (Theorem 1.1(c) full OPE): add `I1`. Frontier `{BAL, R47, I1}`. (`I1` is used only here; `sec01.tex:253`.)
2. **Stress tensor Ward** (Theorem 1.1(d)): add `I2`. Frontier `{BAL, R47, I2}`. (`I2` enters through `(FT)`; `sec01.tex:254`.)
3. **Spectral gap + coordinate clustering** (assume `E`): `ker H=CΩ`, `spec H⊂{0}∪[m,∞)` with `m≤Δ_⊥<∞`, and `E4_coord` exponential clustering at rate `m` for coordinate directions; no `I2` or `I1`. Frontier `{BAL, R47, E}`.
   **Sharpened certified rate (a prior report, re-certified here):** with `s_*=2/137`, `C_new=426149/6250`, `q_new=2C_new/137=426149/428125`, for `δ0=D_N(h;ℓ0)≤s_*` one has `δ_{j+1}≤C_new δ_j^2`, `0<δ_j≤C_new^{-1} q_new^{2^j}`, and
   `gap(H_{T^{(j)}}) ≥ ℓ0^{-1} log(1/q_new) > 23/(5000 ℓ0) > ℓ0^{-1} log(3425/3416)`,
   `ϑ(2^{j−1}ℓ0/a_N) ≤ (2/C_new) q_new^{2^{j−1}}` (`j≥1`); the trace term is strictly sharper than Smith's for `j≥2`.
4. **Scalar E1 covariance + scalar Wightman** (add `E` and `I2`): the scalar-sector Schwinger distributions are `O(4)`-covariant on tests vanishing on all coincidence diagonals (`E1_scalar`), and Theorem 11.5 yields Poincaré representation and operator-valued tempered distributions for every `O∈D_0` on `H_0`, with Wightman axioms and gap `m` on `H_0` (scalar sector only). Frontier `{BAL, R47, E, I2}`. `I1` is not used.
5. **Frame/all-field extension:** `E1_frame` additionally requires `SD_FRAME, WARD_FRAME, AN_FRAME`; standard all-field Wightman/sharp-time operator fields additionally require `SHARP_TIME` and contact reconstruction. Both are `OPEN`.
6. **a prior report conditional repair:** under `BAL`, `R47` and `STEP_INV`, the all-step two-sided bound `A_L/2≤(u_k−u_n)/(n−k)≤3A_L/2` holds along every admitted trajectory and removes the Remark 4.7 last-`n0` lower-window caveat; it does not prove `R47`'s source reading or `I1,I2,E`.

### 1.4 No circularity (`PROVED` graph certificate)

The 36-node consumer graph records AND-dependencies (each listed parent is required) with edges only from verified theorem/proof statements. Its component order is acyclic (`36/36`), and:
- ancestors of `T48_14, B4plus, T48_5, TRAJ, CS, LF, OS_BASE` contain none of `I1,I2,E,Epm,TOY_*,EXT_*`;
- `E` never enters existence/local-fields/Hilbert/nontriviality;
- `I1` reaches only `OPE`; `I2` does not reach `GAP` or `E4_COORD`;
- `Epm` (LF2 p.356 `E_-,E_+ independent of k,T_η,U_k`) reaches only `F14/extensive` and none of `GAP,E1,E4,WIGHTMAN,OPE`;
- external/toy nodes terminate in `EXT_COMPARE`/`INDEP` and have no direct or transitive path to any Wilson conclusion.

## 2. Certified computation (`certify_consumer.py` → 135 PASS / 0 FAIL)

- **Smith Lemma 10.75 table:** exact checks `b_k s_*<1/4`, `(b_k s_*ρ_k)^2<2`, `c_k≥c_of_b(b_k)`, and equality with all four printed differences `810980851/313935760100`, `55503632953889346/18966345793528796825`, `16057194115959632684/4223874889356401239775`, `10230784753180262157/362261506669584023836`; three differences `19/34250, 87/137000, 29/34250`; `8c0+4c1+2c2+c3=1708/25`; all 24 direction orderings of `D(v)=Σ 2^{3−k}p_{μ_k}(v+Σ_{l<k}e_{μ_l})=16f(v)−f(v+1)`.
- **Log enclosure:** `log(3425/3416)=log(1+9/3416)` bracketed by alternating partial sums `S_60<S_61`, width `x^61/61<10^{-100}`; certified `0.0026311<log<0.0026312` (40-digit literal `0.0026311957878651824082…`).
- **a prior report certificate:** exact rational `(b',c')` inequalities, `C_new=426149/6250`, `q_new=426149/428125`, `1−q_new=1976/428125>23/5000`, trace prefactor comparison at `j=2`.
- **Band adjudication:** witness `(31,51/2,29)` at `A=1,E=2,β=1/10,γ=1/5` satisfies all band inequalities and `D'/h≤R1`, yet `u0/u1=62/51>121/100=(1+β)^2`; `(C1) D'γ²=11/50>21/100` fails while `(C2) εγ²=7/50≤21/121` holds; its increments `(11/2,−7/2)` violate the prior report per-step interval `[1/2,3/2]`, reconciling the two results.
- **Model separators:** exact rational equal-norm mismatch `|(1,0,0,0)|=|(½,½,½,½)|=1` vs `S_1=1≠2`; rotational Ward factor `x1−x2=1` at `x=(0;2,1,0,0)`; exact lower bound `e^{32}>Σ_{k≤25}32^k/k!>4·10·32^2·10^6` certifying `G0(32e)/e^{-32}>10^6` while `e^{−m|t|}`-product remains O(4)-symmetric only for the isotropic massless law.

## 3. Proof-DAG frontiers (consumer table)

| Consumer statement | Source premises (all required in the proof DAG) | Additional open items not in graph? |
|---|---|---|
| `OS_BASE` (Thm 1.1(a)(b)(e)(f), scalar short-distance) | `BAL, R47` | none beyond these |
| `OPE` (Thm 1.1(c)) | `BAL, R47, I1` | OPE field classes |
| `STRESS` (Thm 1.1(d)) | `BAL, R47, I2` | `R_ν`-frame OPE with `d_C≤5` subtraction |
| `GAP`, `E4_COORD` | `BAL, R47, E` | seed `E`; no `I2` |
| `E1_SCALAR`, `WIGHTMAN_SCALAR`, `CLUSTER_SCALAR` | `BAL, R47, E, I2` | no `I1`; scalar sector only |
| `E1_FRAME` | `BAL, R47, E, I2, SD_FRAME, WARD_FRAME, AN_FRAME` | all frame assumptions `OPEN` |
| `WIGHTMAN_ALL` | above + `SHARP_TIME` | sharp-time fields/contacts `OPEN` |
| `F14` extensive / `E±` | `Epm` | no `GAP/E1/E4/WIGHTMAN` edge |

**Open frontier of the core existence-gap contract:** `{BAL (printed package + formal patches), R47 (source reading), E}`; add `I2` for scalar E1/Wightman, `I1` only for OPE, and the three frame inputs + `SHARP_TIME` for all-field closure. `STEP_INV` is an additional `PROVED-CONDITIONAL` trajectory strengthening, not a substitute for any of `R47,I1,I2,E`.

## 4. Toy-to-Wilson overclaim audit

No edge connects any external formal package or model-class counterexample to a Wilson conclusion. The full-B4 anisotropic Gaussian (`a prior report` Theorem 1, independently re-certified here) is a `COUNTEREXAMPLE` to deriving E1 from OS-minus-E1 + B4 + mass gap + E4; the massless scalar is a `COUNTEREXAMPLE` to deriving E4/gap from OS + O(4) covariance. Neither is a 4D SU(2) Wilson model. The actual-Wilson seed `E`, `I1`, `I2`, Remark 4.7 source reading, all-field E1/Wightman/contacts, uniqueness, and mass gap remain `OPEN`.

## 5. Source anchors and credits

- Smith TeX snapshot anchors (SHA-256 in `tex_anchors.log`): `sec01.tex:80` Thm 1.1, `:253-254` I1/I2 scope, `:186` Thm main-gap; `sec03.tex:131-283` Balaban `(B1)-(B6)`, `:215` literal `(0.31)`, `:558-598` Remark 4.7, `:2673-2674` `β_B∈(0,1/7]`, `κ_*>6`, `:2679` UV stability, `:3087` F14; `sec04.tex:3249` continuum Schwinger; `sec05.tex:2060` local fields; `sec07.tex:2690-2691` Ward + `(I2)`; `sec08.tex:958/967/981/998` F3/F4/euclidean/(SD); `sec09.tex:834` Hyp terminal, `:4154-4158` Lemma 10.75, `:4245-4252` printed rational table, `:4304-4316` Prop 10.76, `:4803` mass-gap; `sec10.tex:104` OS axioms, `:194` E1 proof, `:447` Wightman, `:582` no sharp-time fields disclaimer.
- Credits/licences: T. Balaban CMP 85/86/99/102/109/116/119/122 (publisher OCR extracts; no page images); A. T. Smith Zenodo 24094979 (CC-BY-4.0; unrefereed); the external public October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; no unique limit/no mass gap); L. Alpöge & E. Sussman (no licence; cite only, not copied); M. Goldstein & A. Guevara `marikgoldstein/qed3-mass-gap` commit `ae798153…` (Apache-2.0; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0; 3D abelian Higgs, not 4D YM); S. Armstrong `scottnarmstrong/balaban-lean` commit `493e9eb9…` (Apache-2.0; O(N) spin RG, two registered `sorry` roots); B. G. Srivats `bharathsrivats/fisher-lorentz-formalization` commit `43ed0011…` (Apache-2.0; strong-coupling area law, not gap); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (protocol only). Campaign inputs credited: prior reports, prior reports.

## 6. Reproduction and final labels

```
python3 certify_consumer.py   # 135 PASS / 0 FAIL
python3 audit_tex_anchors.py   # 47 PASS / 0 FAIL
```

**Labels:** Consumer Reduction Theorem and frontier table `PROVED-CONDITIONAL` on named premises; graph acyclicity/frontiers, exact constant tables, log enclosure, a prior report re-certification, band witness, model separators `PROVED` / `COUNTEREXAMPLE`; `R47` source reading `PROOF SKETCH WITH GAPS`; `STEP_INV` repair `PROVED-CONDITIONAL`; actual 4D SU(2) Wilson `E`, `(I1)`, `(I2)`, all-field E1/Wightman/sharp-time fields, uniqueness, mass gap and Clay problem `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
