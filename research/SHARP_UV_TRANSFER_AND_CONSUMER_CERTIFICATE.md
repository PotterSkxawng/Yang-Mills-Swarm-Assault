# Sharp UV-transfer comparison threshold, B4/Hyp formal lock, and UV-OS consumer certificate

**Scope.** Independent algebra, source/Lean statement-fidelity audit, and consumer-chain certificate for the constructive 4D Yang-Mills existence route. All finite checks are pure-stdlib exact arithmetic (91 PASS / 0 FAIL in the accompanying verification script).

## 1. Sharp comparison threshold (PROVED)

Let `A_L>0`, `E≥0`, `γ>0`, `D'=3A_L/2+2E`, and call a finite inverse-coupling history `u_k=g_k^{-2}` band-admissible with threshold `γ` if
\[
u_k\ge\gamma^{-2},\qquad |u_{k+1}-u_k|\le D',\qquad
\tfrac12 A_L(n-k)-2E\le u_k-u_n\le D'(n-k)\quad(0\le k\le n).
\]
These are the window-band lemma and admitted-history condition of the Smith/Balaban UV trajectory.

**Theorem.** For `β≥0`, the two cross-scale comparisons
\[
g_n\le(1+\beta)\sqrt{n-m}\,g_m,\qquad g_m\le(1+\beta)g_n\qquad(0\le m<n)
\]
hold for every band-admissible history if and only if
\[
(1+\beta)^2\ge 1+D'\gamma^2 .
\]
Hence the sharp comparison parameter is `β_c(γ)=√(1+D'γ^2)−1>0`, and for fixed `β` the exact feasibility is `γ^2≤((1+β)^2−1)/D'`.

**Proof sketch.** First inequality: `g_n^2/g_m^2=1+(u_m-u_n)/u_n≤1+D'tγ^2≤1+((1+β)^2−1)t≤(1+β)^2 t` with `t=n−m≥1`. Second: if `δ=u_m−u_n≥0` the ratio is `≤1`; if `δ<0`, then `u_n/u_m=1+|δ|/u_m≤1+|δ|γ^2` with `|δ|≤2E−A_L t/2≤D'`. Sharpness: the two-step history `u_1=γ^{-2}`, `u_0=γ^{-2}+D'` satisfies the band and requires `1+β≥√(1+D'γ^2)`. ∎

**Consequences.** In Smith Prop. 4.30, the first condition `D'γ^2≤(1+β_B)^2−1` is necessary and sufficient for both comparison inequalities; the second displayed condition `2Eγ^2≤1−(1+β_B)^{-2}` is redundant (it can be strictly stronger when `E` dominates `A_L`; dropping it enlarges feasible `γ^2`, e.g. by factor `1.1755` at `D'=1, E=9/20, β_B=1/7`). Choosing `γ>0` first and setting `β_B=√(1+D'γ^2)−1∈(0,1/7]` removes the `β_B`-before-`γ` order defect; `β_B=0` remains impossible for the comparison conclusion because `D'>0`.

## 2. Lean `B4/Hyp` lock (formal proof + scan)

- Smith Theorem 1.1 states that Bałaban's theorem is used “through the reading of its coupling hypothesis (B4) recorded in Remark 4.7” and through three added lemmas; `(I1)` and `(I2)` are explicit unproved inputs. Theorem 4.1(B4) itself still literally assumes the printed two-sided `(0.31)`; Remark 4.7 replaces it by comparisons `(2.6)`, summation `(2.44)-(2.46)`, and upper/window lower halves of `(0.31)` - a reading, not a printed statement.
- Lean `Existence/BalabanB4.lean` defines `Hyp` as couplings `≤γ_B`, the two comparison inequalities `(2.6)`, and the power-sum inequality `(2.44)-(2.46)`. It already encodes the Remark 4.7 reading, with no literal `(0.31)`; comments calling this “(B1)-(B4) as printed” are inaccurate. It also allows `0≤βB` (while already requiring `7≤κs`, unlike the paper's `κ_*>6`).
- **Vacuousness at `β_B=0`:** If `β_B=0`, the adjacent comparison `g_{m+1}≤g_m` and `g_m≤g_{m+1}` forces `g_{m+1}=g_m` for every `m`; thus `Hyp` holds only for constant histories. The exact-shooting trajectory at depth `N` satisfies `u_0=β_N(h)≥½(h+A_LN)>h=u_N` for large `N`, hence is nonconstant. Therefore a `β_B=0` witness of `BalabanB4.Statement` is vacuous on the Wilson trajectory.
- Consequently `RGIn.hβB : 0<p.b4c.βB` in Lean (`Main10_1.exists_rgflow`, `MGw_8.RGIn`) is an extra formal premise relative to the paper. Primary sources CRE p.255 (`β_0>0` may be chosen arbitrarily small) and LF2 p.389 (`take β_0=1/7`) supply positivity. Repair: replace `0≤βB` in `BalabanB4.Statement` and `B4C.body` by `0<βB≤1/7` (expose as fields/update the six-way destructor), then `RGIn.hβB` follows from `p.b4c_spec` and can be removed. Also align `κ_*≥7` in the paper and annotate that Remark 4.7 is embedded in Lean's `Hyp`, so the table entry “Remark 4.7 not used” is not read as contradicting Theorem 1.1.

## 3. Consumer certificate and exact constants (PROVED-CONDITIONAL dependency)

- `Balaban (B1)-(B3) + Remark-4.7 reading + 0<βB≤1/7 + κ_*≥7 + added/reserve/F14 lemmas + (I1) + (I2) ⇒` existence Theorem 1.1 (`(I1)` enters only OPE; `(I2)` only Ward/FT).
- `Existence + E ⇒ E4_coord` and `ker H=CΩ`, `spec H⊂{0}∪[m,∞)`; `Existence + E + (I2) ⇒ E1_scalar(D0,S_{n,≠})` and scalar Wightman on `H0`; frame/all-field E1 additionally needs `(SD)`, frame-list Ward identities and frame-list `(AN)`; standard all-field contacts/Wightman and sharp-time operator fields remain open.
- mass-gap route: `E ⇔ FVC` up to dyadic dilation (`j≥12`); `E ⇒ m_{ℓ0}≥ℓ0^{-1}log(3425/3416)=0.0026311958/ℓ0`. block-averaging route `(H1)+(H2)_diag ⇒ BP ⇒` continuum gap is independent; no cross-wall implication is proved.
- **Minimal cuts among `{I1,I2,E}`:** existence requires `{I1}` and `{I2}` separately; dyadic gap requires `{E}`; scalar E1/Wightman requires `{E}` and `{I2}`; E4 coordinate requires `{E}`; all mass-gap conclusions together are cut by any one of `{I1}`, `{I2}`, `{E}`. Full standard all-field closure needs `{I1,I2,E}` plus the formal B4/βB/κ_* locks and frame/contact extras.

Verified exact constants: `C_*=1708/25=68.32`, `q≤3416/3425=0.99737226<1`, dyadic doubling `δ_{j+1}≤C_*δ_j²`, sharp base-box rates `ℓ0γ0≥(6.998509,6.304447,5.609463,4.912619)` on the four transverse tori (`t_i=0.0009132425,0.0018281576,0.0036630365,0.0073532072`), generic flux rate `log(1/t_i)` (the factor-7 `log(7/t_i)` needs ≥7 lowest-flux states), MAC `Φ(1/8192)=2.3014910e-4<2/137`, FVC `η*=e^{1/2055}−1=4.867364e-4`, `C_opt=2054.50004`. All rational constants of Smith Lemma 10.75, including the four `c_k` bounds and three recursion slacks, verified directly.

External artifacts audited in the prior wave do not discharge any open premise: the external public October package (`yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) proves existence-type Wightman QFT from Wilson lattices but explicitly states no unique infinite-volume limit and no mass gap; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0) is 3D abelian Higgs and reuses `scottnarmstrong/balaban-lean` (Apache-2.0, unfinished O(N) model); Shoal and bharathsrivats supply statement-fidelity/strong-coupling baselines only; Alpöge-Sussman has no licence (cite only).

## 4. Scalar E1 does not imply all-field E1 (COUNTEREXAMPLE, Gaussian OS class)

Take the product of the 4D massive free scalar field `φ` (its scalar sector `D_0` is fully `O(4)`-covariant) with an independent anisotropic massive generalized free field `ψ_λ` of dispersion `ω_λ(p)^2=m^2+|p|^2+λΣ_i p_i^4`, `0<λ≪1`. The product satisfies E0 temperedness, E2 reflection positivity, E3 symmetry, translations, `B_4` covariance, gap `≥m`, coordinate E4, and scalar-sector E1; its `B_4`-invariant symbol is not `O(4)`-invariant, so full E1 fails on lists containing `ψ_λ`. Thus scalar-sector covariance, gap and coordinate clustering do not force covariance of a dictionary containing non-scalar/frame fields; the extra frame hypotheses of Smith Thm. 9.21(iii) cannot be dropped without a separate argument.

## 5. Labels (stated once)

Sharp threshold and order repair (Theorem, §1), exact rational verification (§3), and the formal vacuity/scan facts (§2) are **PROVED**. The dependency/consumer chain is **PROVED-CONDITIONAL**. The product Gaussian model (§4) is a **COUNTEREXAMPLE** in the continuum Gaussian OS class, not a 4D Wilson counterexample. The printed Balaban page-image source sweep and the actual 4D SU(2) Wilson inputs `(I1)`, `(I2)`, `E`, frame `(SD)/(AN)`, all-field contacts/sharp-time fields and Wall-II `(H2)_diag` are **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
