# Exact character-expansion thresholds, one-cell blocked-activity tests, and attack map for SU(2) Wilson RG to weak coupling

**Type:** scouting + exact-arithmetic certificate report. **No headline theorem or no-go for the actual 4D SU(2) Wilson measure is claimed.** H1, H2, BP_loc, UV-OS and the mass gap remain open.

## Notation and scope

Canonical coupling `beta` is defined by `w_beta(U)=exp(beta cos theta)=exp((beta/2)chi_{1/2}(U))=sum_j a_j chi_j(U)`, `a_j=(2d_j/beta)I_{d_j}(beta)`, `d_j=2j+1`. Canonical ratios are `t_n=(n+1)I_{n+1}(beta)/I_1(beta)=a_{n/2}/a_0` (`n>=1`), so `t_1=2I_2/I_1`, `t_2=3I_3/I_1`; where `r_n=I_{n+1}/I_1` is written it equals `t_n/(n+1)`, and `r_m:=I_m(beta)/I_1(beta)`. The single-plaquette Kotecky-Preiss activity is `u=2I_1/beta-1` (`u(2.2)=0.740086046`). All numerical decisions below use exact rational interval arithmetic.

**Scope.** The `20e u=1` / `78e w_cube=1` ceilings are class-scoped failures of positive link-disjoint Kotecky-Preiss majorants containing the exact plaquette/cube activity; they are not a universal no-go for all polymer expansions and not a no-go for exact character expansion, signed/resummed or multiscale RG. Fixed-order truncation positivity failure is a naive finite-truncation obstruction only.

## 1. Exact thresholds at beta=2.2

- Bare single-cube activity `w_cube=4(I_2/I_1)^6=t_1^6/16=0.04016581965518684`; `78 e w_cube(2.2)=8.516197380121`, `78 e w_cube(14)=435.671837`, `78 e w_cube(0.55615)=0.005676553`. Root `78 e w_cube=1` at `beta_KP=1.40259554009424915266...`; 79-term sharpened root `1.399135764`.
- Exact ratios at `beta=2.2`: `t_1=0.928958050541`, `t_2=0.466478043980`, `I_2/I_1=0.464479025270`; `wtilde_P=4.186532884534`; `u_p=0.740086046`.
- Other certified roots: `t_1=1` at `2.446918311289...`, `t_2=1` at `3.906186964663...`, `wtilde=1` at `0.765528217952...`, `sqrt(192/17)=3.360672201667...`.
- Character-weight law `p_m=m^2*2I_m(beta)/(beta e^beta)` (`m=1,2,3,...`): `sum_m p_m=1` and `E[m^2]=1+3 beta` confirmed to 25 digits at `beta=0.55615,1,2.2,5,14`.

## 2. One-cell blocked-activity test at beta=2.2

- **Exact 4D one-cell (unit 3-cube) character activity:** `z_cell^4D=sum_{m>=2} m^2 r_m^6` is certified in `[0.040293093743018544572, 0.040293093743018544572]` (spin-tail bounded). It satisfies `79 e z_cell=8.652710778189489>1` (78-term `8.543182793655445>1`), so the Kotecky-Preiss constant-radius majorant fails at `beta=2.2`; explicit pair `(lambda,alpha)=(1/6,1/12)` in the 6-face normalisation fails (`8.6527>1/2`). For the Fernandez-Procacci tree-graph criterion with constant `mu`, the exact independence polynomial `I_78(s)=1+78s+1941s^2+19624s^3+88479s^4+183258s^5+170107s^6+62136s^7+7332s^8` of the 78-neighbour cube incompatibility graph gives `mu/(mu+I_78(mu))<1/79=0.012658<z_cell` for every `mu>0`, so the homogeneous tree-graph test also fails (sharp homogeneous threshold `w_FP=0.005674545247`).
- **Exact 2D one-cell block benchmark (planar-slice toy only, not the 4D law):** one exact block gives `z_block^2D=0.19148027169510320467`, `t_1^(1)=0.093088155293219412845`, `w_cube^(1)=4 r_2^24=4.0667414454776028e-08`. This passes the cube tree-graph/KP tests and lies below the `wtilde(0.3626)=0.413699` budget, but fails the plaquette tests (`20 e z_block^2D=10.41>1`; `z_block^2D>0.0215039`). In 4D, the coarse single-plaquette activity matches the planar value only through `O(beta^6)`, differs by factor 4 at `O(beta^8)` and flips sign at `O(beta^10)`; no certified convergent 4D blocked activity at `beta=2.2` is available.
- **Verdict (class-scoped):** any surviving single-scale blocked positive-activity gas at `beta=2.2` must certify cell activity `<=1/(79e)=0.00465670` (KP) or `<=0.00567455` (homogeneous tree-graph), a reduction factor `>=7.1-8.7`; no such certified 4D blocked activity exists, so that specific positive-activity test is killed and the live direction is non-Wilson/signed multiscale contraction.

## 3. Tree-graph thresholds by test-function class

| Class | Test function | Threshold `beta` |
|---|---|---|
| Unit-cube gas, 79 incompatible incl. self | KP constant radius | `1.399135764115840` |
| Unit-cube gas, 78-term variant | KP constant radius | `1.402595540094249` |
| Unit-cube gas | Dobrushin constant `mu` | `1.400860612480315` |
| Unit-cube gas | improved Dobrushin constant `mu` | `1.403058665806643` |
| Unit-cube gas | Fernandez-Procacci Theorem 1, constant `mu` (exact `I_78`) | `1.454086143788349` |
| Single-plaquette gas, 20 neighbours | KP constant / FP constant (exact `I_20=1+20s+134s^2+356s^3+325s^4`) | `0.382436596` / `0.413293239346` |
| Recorded non-constant profile ("tree") | non-constant test functions (quoted) | `2.144940249` (still `<2.2`) |

For the full multi-sheet sheet gas, monotonicity of absolute-value majorants gives upper bounds `beta_TG(multi-sheet, constant FP)<=1.454086143788` and KP-class `<=1.399135764`; the exact full-gas tree-graph threshold and the degree-aware weighted all-order tail majorant at fixed `beta=0.55615` remain open.

## 4. External map and non-4D import decisions

Usable external tools: Kotecky-Preiss (Comm. Math. Phys. 103, 1986), Fernandez-Procacci tree-graph bound (Comm. Math. Phys. 274, 2007; arXiv:math-ph/0605041), Ueltschi (2004/2017), Osterwalder-Seiler (1978), Balaban's RG, Bauerschmidt-Brydges-Slade LNM 2242. Adjacent/Abelian/Higgs weak-coupling results (Chatterjee 2018, 2024; Chatterjee-Yakir 2025; Nissim 2025; Grady 2013; Misumi 2026; Shen 2026; Piazza-Shen 2026; Francescato 3D) are method templates/comparators only. Contested 2026 character-polymer construction claims (Faizal-Shabir) and heuristic TRG/LQG/real-time items are not usable premises. Non-4D imports killed as direct inputs to 4D SU(2): Z2/Ising strong-coupling finite-box results, planar exact RG `r_n->r_n^{4^j}`, strong-coupling/v7 boxes (`beta_*~0.0424`, `beta<=0.35`), fixed-`N` truncation positivity, 2D/3D/anisotropic/Higgs/'t Hooft strong-regime results. All external items are cite-only; no external code or unlicensed material is copied.

## 5. Reproducibility

Deterministic pure-Python-3-stdlib scripts with exact `Fraction` Bessel enclosures and interval arithmetic; external metadata fetched via arXiv API/Crossref and treated as data only. Scope: exact arithmetic, class-scoped thresholds and attack planning only; no actual 4D SU(2) Wilson theorem or counterexample is asserted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
