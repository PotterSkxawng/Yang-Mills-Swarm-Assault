# earlier report - Exact 2D Z2 Wilson H2 testbed: coarse-sector defect 273/257 and strict route-ceiling loss 257/546

## Integrator card

- **Ledger item moved:** C22-L3 (close or obstruct the smallest open leaf in the Wall-II/H2 chain: `H2_DIAG_IR` / `(H2)_diag`) with a certified finite-model obstruction and theorem card; secondary C22-L7 exact finite-model constants. **Actual-Wilson `H2_DIAG_IR`/`(H2)_diag`, `DEF44_LIMIT`, `REG_AC`, mass gap remain `OPEN`.**
- **Exact claims / labels:**
  1. **`PROVED` (exact finite-group computation, 2D Z2 Wilson `4x2 -> 2x1` model at `m=tanh(beta_W)=1/2`).** In the gauge-invariant space `A'`, the lifted coarse character `g(v)=(-1)^{v0}` has exact mean `0`, variance `1`, coarse cube energy `B(g)=65025/66049`, fine cube energy `E'_{2}(Jg)=21675/23387`, and exact defect ratio `B/E' = (65025/66049)/(21675/23387) = 273/257 > 1`.
  2. **`PROVED` (exact 7x7 rational PSD certificate).** On the full 7-dimensional coarse mean-zero gauge-invariant sector spanned by the characters of `(H=h0+h1, v0, v1)`, the exact matrices `B=<g,L_c g>_{mu^c}` and `E=<Jg,L'Jg>_mu` satisfy `(273/257) E - B >= 0` (exact rational symmetric elimination), with equality attained at `g=(-1)^{v0}` (and at masks `4,6`). Hence the sharp coarse-sector defect supremum is exactly `beta_c = 273/257`.
  3. **`PROVED` / sharp finite-model obstruction (`COUNTEREXAMPLE` to route-ceiling equality at positive coupling in this model class).** Every H2 split pair `(C_A,C_B)` on this rung satisfies `C_B >= 273/257`; any dyadic tower containing this rung has `Gamma >= C_B >= 273/257`; hence the Cor.102 rate satisfies `varpi = min(1/2,1/C_A)/Gamma <= (1/2)/(273/257) = 257/546 = 0.470695970696... < 1/2` (exact gap `1/2 - 257/546 = 8/273`). The route-ceiling equality case `varpi=1/2` (equivalently `C_A<=2, Gamma=1`) is impossible in this positive-coupling finite-group Wilson model.
  4. **`NUMERICAL` diagnostic only (not used in any certificate):** the coarse-sector ratio `273/257` is not claimed to be the full-fine-space `beta`; the exact finite check below only certifies the coarse-sector sharp value and the consequent lower bound on `C_B` and `Gamma`.
  5. **`OPEN` (unchanged):** actual 4D SU(2) Wilson `(H2)` on `A'`/full space, uniform all-tori/all-beta `(H2)_diag`, `DEF44_LIMIT`, `REG_AC`, mass gap and Clay. No toy-to-Wilson promotion is made.
- **Scope:** exact finite-group 2D Z2 Wilson Gibbs measure on the `4x2 -> 2x1` straight blocking geometry with fine cube side `n'=2` and coarse cube side `n=1`, `0 < m = tanh(beta_W) = 1/2`; exact rational arithmetic (`Fraction`) on all `2^16` link configurations and all 512 gauge-invariant orbits. Not 4D, not SU(2), not continuum, not actual Wilson.
- **Constants:** `Z=16842752`; `orbW=Z/128=131584`; `B(g)=65025/66049`; `E'_{2}(Jg)=21675/23387`; `B/E'=273/257`; sharp coarse-sector `beta_c=273/257`; route-rate ceiling `varpi <= 257/546`; ceiling gap `8/273`; density-ratio comparison in the 2D analog `R=3^8=6561`, density pair `C_A=C_B=2R^2=86093442`.
- **Files:** `the working archive/earlier report/CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`25 PASS / 0 FAIL`, pure Python 3 standard library, deterministic, wall time `~2.3 s`).
- **One-line public summary:** An exact rational computation on the finite 2D Z2 Wilson `4x2 -> 2x1` model proves the sharp coarse-sector H2 defect ratio `273/257>1` and forces the strict route-rate ceiling `varpi<=257/546<1/2`, a finite-model obstruction to the Wall-II/H2 route-ceiling equality at positive coupling.
- **Opening exploited -> result -> ledger status change:** earlier report Theorems 1-3 leave the unfilled H2 leaf as *torus/coupling-uniform `C_A` plus summable `C_B` excess / bounded dyadic product*; earlier report route ceiling gives `varpi<=1/2` with equality iff `C_A<=2, Gamma=1`; earlier report supplies the exact `2D Z2 4x2 -> 2x1` model conventions and inherited checks. Exact enumeration here produces the rational witness `273/257`, the exact 7x7 PSD sharpness certificate, and the strict finite-model ceiling `257/546`. **C22-L3 moves from bare `OPEN` to `OPEN with certified finite-model obstruction + exact theorem card`; the actual-Wilson leaf remains `OPEN`.**

---

## 1. Opening exploited and model

The Campaign C22 Wall-II/H2 frontier was reduced by earlier report to the exact remaining failing lemma: uniform `C_A` plus admissible `C_B,j` with summable excess `C_B,j <= 1 + delta_j`, `sum_j delta_j < infinity` (equivalently `prod C_B,j <= Gamma` uniformly). earlier report proved the arithmetic route ceiling

```
varpi = min(1/2, 1/C_A) / Gamma <= 1/2,
equality iff C_A <= 2 and Gamma = 1.
```

A finite low-dimensional positive-coupling Wilson model cannot prove the actual 4D SU(2) leaf, but it can test whether the ceiling equality is generic and produce exact certified constants at a genuine finite-group gauge measure. We use the earlier report `2D Z2 4x2 -> 2x1` model unchanged in conventions:

- Fine torus `Lambda_{4x2}`: `16` links `h(x,y), v(x,y)`, `8` plaquettes; weight `w(U)=prod_p (q + p s_p)` with `p/q=m=tanh(beta_W)=1/2`, so `w(U)=3^{#(+ plaquettes)}`; partition function `Z=sum_U w(U)=16842752`.
- Coarse torus `Lambda_{2x1}`; coarse link bits `h0,h1,v0,v1` are the straight pair products; coarse gauge invariants are `H=h0+h1`, `v0`, `v1`.
- Fine cube side `n'=2`; cube Dirichlet form `L' = (1/4) sum_{8 fine cubes} (I-P'_x)`, and `E'_{2}(f)=E_mu[f L' f]`; coarse cube side `n=1`, coarse form `L_c=sum_{2 coarse cubes}(I-Q_y)`.
- `A'` is the fine gauge-invariant subspace (`512` gauge orbits, each of `128` link configurations with constant Wilson weight); `J` is the isometry lifting coarse gauge-invariant functions; `A(f)=Var_mu(f|c)` and `B(f)=E_n^c(Cf)` in the SDPI/H2 dictionary.

The inherited earlier report calibration values are recovered consistently: `E^c(F)=131074/66049` and `E'(UF)=45918/23387 = 2*(21675/23387)`. The present exact coarse witness below has `B = E^c(F)-1 = 65025/66049 = 255^2/257^2`.

## 2. Exact witness and sharp coarse-sector constant

Take the coarse gauge-invariant character `g(v)=(-1)^{v0}` (character mask `2` of the three coarse invariants `(H,v0,v1)`), and let `f=Jg`, i.e. `f(U)=(-1)^{v(0,0)+v(0,1)}`. Direct exact enumeration of all `2^16` link configurations gives:

```
mean_mu(f) = 0,        Var_mu(f) = 1,
B(g)      = E_n^c(g)            = 65025/66049,
E'_{2}(Jg) = <Jg, L' Jg>_mu     = 21675/23387.
```

Therefore

```
B(g) / E'_{2}(Jg) = (65025/66049) / (21675/23387) = 273/257 = 1.0622568093385214... > 1.
```

For H2 with constants `(C_A,C_B)` on this rung, testing the coarse-function case `f=Jg` gives `A(f)=0` and the necessary condition

```
B(g)/C_B <= E'_{2}(Jg)    =>    C_B >= B(g)/E'_{2}(Jg) = 273/257.
```

To certify that `273/257` is sharp in the entire coarse gauge-invariant mean-zero sector (not merely one vector), let `g_1,...,g_7` be the seven nonconstant characters of `(H,v0,v1)`. Exact enumeration builds the `7x7` rational matrices `B_ij=<g_i,L_c g_j>_{mu^c}` and `E_ij=<Jg_i,L'Jg_j>_mu`; `checks.py` verifies:

1. `E` and `B` are positive definite by exact rational `LDL^T` elimination.
2. `(273/257) E - B` is positive semidefinite by exact rational symmetric elimination.
3. `g=(-1)^{v0}` attains equality (`H e_2=0`); masks `4` and `6` also have exact diagonal ratio `273/257`; masks `1,3,5,7` have ratio `1`.

Thus the exact sharp coarse-sector constant is

```
beta_c := max_{0 != g in coarse gauge-invariant mean-zero} B(g)/E'_{2}(Jg) = 273/257.
```

**Theorem card (finite model, `PROVED`).** In the 2D Z2 Wilson `4x2 -> 2x1` model at `m=1/2`, every H2 pair on `A'` obeys `C_B >= 273/257`; every dyadic tower whose rung has this law obeys `Gamma >= 273/257`; consequently the Cor.102 rate obeys

```
varpi = min(1/2,1/C_A)/Gamma <= (1/2)/(273/257) = 257/546 < 1/2,
1/2 - 257/546 = 8/273 > 0.
```

In particular the earlier report route-ceiling equality `varpi=1/2` (equivalently `C_A<=2, Gamma=1`) cannot occur in this positive-coupling finite-group Wilson model.

## 3. Toy-to-Wilson overclaim audit

- **Do not promote this to actual Wilson.** The result is a finite 2D Z2 gauge model (abelian, 2-dimensional, fixed `4x2` torus, one blocking scale, `m=1/2`). It does not prove or refute any actual 4D SU(2) Wilson statement; `H2_DIAG_IR`, `(H2)_diag`, `DEF44_LIMIT`, `REG_AC`, the mass gap and Clay remain `OPEN`.
- **No inherited overclaim adopted.** earlier report labels `(H2)_diag` `OPEN` and calls the `varpi<=1/2` arithmetic `PROVED`; earlier report labels its all-coupling fixed-torus/rung-uniform one-step H2 `PROVED` while explicitly keeping volume/coupling-uniform `(H2)` and summability `OPEN` (its constants `2R^2` blow up with volume/coupling and do not give bounded `Gamma`). This report keeps that split.
- **Flagged inference.** Any reading of the route ceiling `varpi<=1/2` as *attained at positive coupling* is false already in this exact finite-group positive-coupling model: attainment is only the zero-coupling/product-Haar-type endpoint or requires `Gamma=1`; here `Gamma>=273/257` forces strict loss `<=257/546`. This does not assert the same numerical ceiling for actual 4D SU(2) Wilson; it is a finite-model sharp obstruction to route-ceiling attainment in the positive-coupling testbed class.
- **Relation to earlier report.** Same finite model conventions, different object: earlier report computes the full-space four-block `W/K_g` floors (`273/269` etc.) and a coupled-Schur failure; this report computes the gauge-invariant coarse-sector H2 defect and Cor.102 ceiling (`273/257`, `257/546`) with its own independent 7x7 PSD certificate. The shared inherited denominators are used as a calibration check, not copied as a result.
- **Density-ratio route is loose here.** The 2D analog of earlier report's bounded-density bound uses `R=((1+m)/(1-m))^P=3^8=6561` and gives `C_A=C_B=2R^2=86093442`, versus the exact coarse floor `273/257`; this is a model-class illustration only, not a Wilson constant.

## 4. Checks, reproducibility, corruption tests

`checks.py` is pure Python 3 standard library (`fractions.Fraction`), deterministic, no file/network reads; it writes `checks.log`. Result: **25 PASS / 0 FAIL** (`~2.3 s`). It verifies:

- `Z=16842752`, orbit identity `Z/128=131584`, 16 coarse states positive with correct probability normalization;
- witness mean `0`, variance `1`, `B=65025/66049`, `E'=21675/23387`, ratio exactly `273/257`;
- exact `7x7` `B,E` matrices, positive definiteness of both, `(273/257)E-B` PSD, equality attained (`H e_2=0`), diagonal ratios for masks;
- exact Cor.102 consequence `257/546 < 1/2` with gap `8/273`, impossibility of `Gamma=1`, and density-ratio comparison;
- corruption tests: false bound `256/257` rejected by the exact PSD test, perturbed matrix `H-E_11` rejected, wrong weight normalization rejected, common rescaling leaves the ratio invariant.

Reproduce from `the working archive/earlier report/`: `python3 checks.py` (exit `0` iff `FAIL=0`).

## 5. Labels, credits, limitations, remaining OPEN items

- **Labels:** exact finite-group computation and sharp coarse-sector constant `PROVED`; finite-model route-ceiling obstruction `COUNTEREXAMPLE`/sharp ceiling in its stated model class; all actual 4D SU(2) Wilson H2/Wall-II targets `OPEN`.
- **Credits/openings:** earlier report (remaining failing lemma = uniform `C_A` + summable `C_B` excess); earlier report (H2-GAP contract and `varpi<=1/2` route ceiling); earlier report (exact 2D Z2 Wilson `4x2 -> 2x1` model conventions and inherited calibration); earlier report (`dag.json` H2_DIAG_IR / Cor.102 bundle); earlier report and `research/SDPI_H2.md` (exact Schur/Gram SDPI framework); `research/WALLS_EQ.md` (Wall-II contracts and constrained-class separators). No external downloaded material.
- **Limitations / non-claims:** single finite 2D Z2 torus and single blocking rung; exact `beta_c=273/257` is the coarse gauge-invariant sector value, not an exact full-fine-space `beta`; no all-tori, all-beta, continuum, 4D, SU(2), mass-gap or Clay conclusion. No public claim of closing C22-L3's actual-Wilson leaf.
- **Remaining OPEN:** actual-Wilson `H2_DIAG_IR`/`(H2)_diag`, all-tori uniform `C_A` plus summable `C_B` excess / bounded dyadic `Gamma`, `DEF44_LIMIT`, `REG_AC`, existence/Wightman and mass gap; earlier report (P3) owns the direct proof attack and earlier report Chief integrates this finite-model obstruction and theorem card.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
