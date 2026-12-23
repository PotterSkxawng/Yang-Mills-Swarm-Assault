# report REPORT - R2 Referee/Replication: Opening 22 (Seam/offset weighted Gram and boundary layers)

**Slot:** report (R2 Referee/Replication, Opening 22) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict card (read this first)

1. **Actual 4D SU(2) Wilson weighted `O(n'^3)` cross-seam Gram bound: `OPEN`.** No proof and no refutation for actual Wilson at any `β_W>0` exists in the audited inputs or is produced here. The conditional consumer chain `(BL) ⇒ p=1 (X_avg) ⇒ C_B ≤ 1+K/√n'` (summable along dyadic towers) is unchanged; literal `C_B≤1+K/n'` still needs p=2 or `R=O(n'^3)` and is blocked as before. No breakthrough claim is made.
2. **Independent replication passed (`PROVED` exact arithmetic):** 16 offset classes, active-face parity, per-offset/per-cube seam counts `T=n^4,C=n^3,I=n^3(n-1)` and `|T|=4n^4`, `|C|=4n^3`, `|I|=4n^3(n-1)`, seam fraction `2/n'`; `SEAM_TERMS` projection/synthesis algebra; an earlier working report finite-torus Rayleigh values and `B(s)`; an earlier working report Gaussian conditional covariance/limit (`15/45632`); an earlier working report n=1 exact norm and packing; an earlier working report sparse-monomial expectation.
3. **NEW exact erratum to report's `W(n')` (`PROVED` / `COUNTEREXAMPLE` to the printed row-sum identification).** report's `W(n')=(2n'-1)^4-(2n'-4)^4=96n'^3-360n'^2+504n'-255` is **not** the exact row sum of the fine-cube cut-set overlap graph `w(x,x')=1_{C(x)∩C(x')≠∅}`. The true exact full row sum is
   \[
   T_{\rm full}(n')=64(n'-1)^3-24(n'-1)^2+8(n'-1)-1
   =64n'^3-216n'^2+248n'-97,
   \]
   verified by direct enumeration for `n'=2,4,6,8,10` (`47,1535,7439,20831,44783`). report's `W` overcounts by `32a^3-48a^2+64a-14` (`a=n'-1`; `+34` at `n'=2`, `+610` at `n'=4`), because `D_{e_0}-D_{e_0}` differences with odd anchor parity translate the cube off the fixed straight-path grid; e.g. at `n'=2`, `Δ=(0,0,1,1) mod 12` lies in `D-D` but `C(0)∩C(Δ)=∅`. The valid Schur constants are the smaller per-offset `16R_w(n)` (`R_w=(n'-1)^4-(n'-2)^4`) or the true full row sum `T_{\rm full}`; all remain `Θ(n'^3)`. report's per-offset `R_w` is correct.
4. **Exact per-offset full row-sum decomposition (`PROVED`).** For a shift `Δ` with offset `w'=Δ mod 2`, the number of `Δ` with `C(0)∩C(Δ)≠∅` is
   \[
   C_s(n)=4a^3-\binom{s}{2}a^2+\binom{s}{3}a-\binom{s}{4},\qquad a=n'-1=2n-1,\quad s=\#\{j:w'_j=0\};
   \]
   summing over the `C(4,s)` offset classes gives `T_full`. Verified for `n'=2..10` (`src/referee_checks.py` §B).
5. **Weighted/ boundary-only refutation status (`COUNTEREXAMPLE` only for non-Wilson classes; `OPEN` for Wilson):**
   - **Product additive iid-fibre Gaussian:** full-chaos diagonalisation (an earlier working report, re-derived) gives exact `n=1` norms `||S_w||=L^4/2`, `||S||=8L^4` for every `L≥2`, and spacing-`n` packing lower bounds `||S_w||≥k^4 n'^3/16`, `||S||≥k^4 n'^3`, `k=⌊L/n⌋`. Thus the **boundary-supported** packing family reaches `Θ(n'^4)` only with growing aspect ratio `L/n' ~ k/2 ≳ n'^{1/4}`; on bounded-aspect tori `L≤Λ_0 n'` it is `Ω(Λ_0^4 n'^3)` and its upper bound `O(Λ_0^4 n'^3)` is the open exact ceiling (conjecture `Φ_w≤L^4/(2n)=Λ^4 n'^3`; proved at `n=1` and in 1D, checked in 2D).
   - **Global coarse-fibre/RP families at the minimal torus `L=2n+4`:** an earlier working report latent-Z Gaussian (`||S_w||≥(15/45632+o(1))n'^4`), an earlier working report asymmetric-fibre Gaussian (`Ray(s,n)=2B(s)/3 n^4+O(n^3)`, `B(s)=960s^2/[23(46-15s)(46+15s)]>0` for `s≠0`), and an earlier working report RP block/fibre replication (`δ_RP V²/2`, `Θ(n'^4)`) show `O(n'^3)` with any aspect-independent/ bounded-aspect constant fails in those Gaussian classes. They are not Wilson.
6. **`L`-aspect quantifier settlement (`PROVED` audit):** see §5. Three inequivalent regimes must be stated: (a) **`L`-uniform at fixed `n'`** - false in product Gaussian (`n=1`: `||S||=8L^4`), and `(BC_K)` is false with `L`-independent `K` for actual Wilson `0≤β_W≤1/300` (`BL_BCK`); (b) **bounded aspect `L≤Λ_0 n'`** - product additive model is `O(Λ_0^4 n'^3)` conditionally on its ceiling conjecture; global cross-mode/RP families violate `O(n'^3)` even at minimal aspect `1+2/n`; actual Wilson `OPEN`; (c) **unbounded aspect** - no aspect-uniform constant in the product additive class (`||S_w||/n'^3 ≳ Λ^4`), while per-offset overlap `R_w` and coordinate-supported first-chaos bound `2n'^3` are `L`-uniform.
7. **Errata queue (verified):**
   - `SEAM_TERMS.md` (5.7) / §5.2: `||S_lin||=n'^3/2` and `C_∂=1/2` are a factor 2 low in `L^2(μ^c)` norm; correct `||S_lin||=n'^3`, `C_∂^{lin}=1`, per-offset `||S_{w,lin}||=n'^3/16=n^3/2`. `ε_X^{lin}=1/n'` and p=2 refutation unchanged. (Independently confirmed by report/157/161/162 and here.)
   - an earlier working report `W(n')` row-sum identification/constant: replace `96n'^3-...` by true `T_full=64n'^3-216n'^2+248n'-97`; the `D-D` derivation must exclude odd-parity anchors. Both still `O(n'^3)`; no change to qualitative conditional Schur conclusion.
   - an earlier working report lists `(n,L)=(1,3)` (`n'=2`, fine torus side 6) as "first explicit member"; `L=3` is below the standard/minimal legal v7 torus `L=2n+4=6` (if that convention is required). The argument is unaffected: at legal `L=6`, `||S_w||=L^4/2=648≫16=n'^4` already; at standard `L=2n+4`, `k=⌊L/n⌋` gives ratios `k^4=1296,256,81,81,16,16,...` for `n=1,2,3,4,5,...` (for `n≥5`, ratio `16`).
   - an earlier working report §3/report conclude product-Gaussian aspect-uniform `O(n'^3)` false and `Θ(n'^4)` only for `L/n'≳n'^{1/4}`; confirmed. Their `n'^4` term at minimal torus is `O(n'^3)` with constant `~1/e` per offset; distinguish from global cross-mode families.
   - an earlier working report line 66 says `R_w=(2n-1)^4-(2n-2)^4~32n^3`; in `n'=2n` units this is `(n'-1)^4-(n'-2)^4~4n'^3` - consistent; `16R_w~64n'^3` not `~512n^3`; check downstream constants use `16R_w≤64n'^3`.
   - an earlier working report §1.2 line "union over μ of R_μ(D-D)" also counts all fine shifts including mixed parity; true full row formula above is the corrected exact count.
8. **What is new/independent here:** exact per-offset full row-sum formula `C_s(n)` and `T_full(n')`; exact identification of the report overcount mechanism and an explicit spurious shift; independent Fraction replication of an earlier working report dense matrix formula `Q(1_T)=5085/5797` and finite/asymptotic Rayleigh; independent dense Gaussian replication of an earlier working report equal-latent regression and limit `15/45632`; exact checks of an earlier working report n=1 partition/packing and an earlier working report sparse expectation values; consolidated `L`-aspect quantifier table.

---

## 1. Exact geometry replication (`PROVED`; `src/referee_checks.py` §A)

Fine torus side `2L`, coarse side `L`, `b=2`, `n'=2n`; `x=2y-w`, `w∈{0,1}^4`, `y∈Λ_L` is a bijection `Λ_L×{0,1}^4→Λ_{2L}`. For `C_w(y)` cut paths (`w_μ=0`: `z_μ=y_μ+n-1`, `w_μ=1`: `z_μ=y_μ-1`; transverse `z_ν∈{y_ν,...,y_ν+n-1}`):
- Literal 4D fine-link incidence vs combinatorial `C(x)` for `n=1,L=3` (fine torus side 6, all `6^4=1296` cubes): **0 mismatches**.
- Exhaustive all 16 offsets for `n'=2,4` (`L=2n+4`): `|C(x)|=4n^3` (`4,32`), `n^3` cut paths per axis (`1,8`), active-face parity exact, union over `y` is all `4L^4` coarse paths.
- `n'=4`: `|T|=64, |C|=32, |I|=32`; fixed path per offset: `(T,C,I)=(n^4,n^3,n^3(n-1))=(16,8,8)`. `n'=6` earlier exhaustive run also passed (`|C|=108`, `27` per axis).
- Seam fraction `|C|/|T|=1/n=2/n'`; for a fixed path `#cut cubes per offset =n^3`, over all 16 offsets `2n'^3` (reconfirmed by `cut_cubes_of_path` in §B).

---

## 2. Exact overlap row sums and the report erratum (`PROVED`; code §B)

Fix a fine cube at the origin; `C(0)` consists of `4n^3` paths. For a cube shift `Δ=2y'-w'` in offset `w'`, `C(0)∩C(Δ)≠∅` iff `y'` lies in `∪_{μ=0}^3 E_μ(w')`, where
\[
E_\mu(w')=\{y':\ y'_\mu=L_\mu,\ y'_\nu\in[-(n-1),\,n-1]\ (\nu\ne\mu)\},\qquad L_\mu=0\ (w'_\mu=0),\quad L_\mu=n\ (w'_\mu=1).
\]
Because `0∈[-(n-1),n-1]` but `n∉[-(n-1),n-1]` (for `n≥1`), for `s=#`zeros in `w'`, the `4-s` events with `w'_μ=1` are pairwise disjoint and disjoint from the union of the `s` events with `w'_μ=0`. With `a=2n-1`,
\[
C_s(n)=\Bigl(\sum_{j=1}^s(-1)^{j+1}\binom{s}{j}a^{4-j}\Bigr)+(4-s)a^3
=4a^3-\binom{s}{2}a^2+\binom{s}{3}a-\binom{s}{4}.
\]
Hence `C_4=R_w=a^4-(a-1)^4=(n'-1)^4-(n'-2)^4`, and
\[
T_{\rm full}(n')=\sum_{s=0}^4\binom4s C_s(n)=64a^3-24a^2+8a-1
=64n'^3-216n'^2+248n'-97.
\]
Direct enumeration (`full_row_support`) matches for `n'=2,4,6,8,10`:

| `n'` | `T_full` | `R_w` | `16 R_w` | report `W` | overcount `W-T_full` |
|---:|---:|---:|---:|---:|---:|
| 2 | 47 | 1 | 16 | 81 | +34 |
| 4 | 1535 | 65 | 1040 | 2145 | +610 |
| 6 | 7439 | 369 | 5904 | 10545 | +3106 |
| 8 | 20831 | 1105 | 17680 | 29889 | +9058 |
| 10 | 44783 | 2465 | 39440 | 64785 | +20002 |

At `n'=2`, `|∪_μ R_μ(D-D)|=81` (mod 12) vs true row `47`; a spurious shift is `Δ=(0,0,1,1)` (check `C(0)∩C(Δ)=∅`). report's `W=(2n'-1)^4-(2n'-4)^4=96a^3-72a^2+72a-15` arises from differences `b-a` of two cubes `a,b∈D_{e_0}` cutting the *same anchored path* `e_0`; when `a` is odd (`a` not a coarse translate), translating back to cube `0` shifts the straight-path grid anchor, so `Δ` need not have `C(0)∩C(Δ)≠∅`. Correct constants:
- **Full Gram Schur:** `||S||≤T_full(n')·C_orth` if seam innovations are support-localized and orthogonal on disjoint cut sets (or summable decay); `T_full~64n'^3`.
- **Per-offset triangle:** `||S||≤∑_w||S_w||≤16R_w(n)=64n'^3-96n'^2+64n'-16` under per-offset orthogonality; tighter lower-order terms than full row (at `n'=4`: `1040` vs `1535`), both leading `64n'^3`.
- **Coordinate-supported first chaos (`0≤D_x≤I`, `D_x=P_{C(x)}D_xP_{C(x)}`):** `||S_w||≤n^3`, `||S||≤16n^3=2n'^3`, `L`-uniform (`PROVED`, report §1.3; re-derived).

No qualitative change to report's conditional `O(n'^3)` conclusion; only its claimed exact count/derivation is corrected.

---

## 3. report asymmetric-fibre family replication (`PROVED` algebra; exact finite fractions)

Model: `M=4L^4` paths, `U^+,U^-` independent centred Gaussian vectors with `C_±=I_M+(2∓s)J_M/M`, `c=(U^++U^-)/2`, `d=(U^+-U^-)/2`, `0≤s≤2`. Then `C_c=(C_++C_-)/4=I_M/2+J_M/M` independent of `s`; `Cov(c,d)=-s J_M/(2M)`; spectra `{1,3-s}`, `{1,3+s}` in `[1,5]`; all entries `≥0`; RP cross-blocks `((2∓s)/M)J_{|A|}⪰0` under any fixed-point-free torus pairing (possible since `L=2n+4` even).

**Dense Fraction check (`src/referee_checks.py` C0).** For `(M,T,C,k_+,s)=(10,4,2,1,1)`, independent covariance Schur complement (fine exterior observes `O` both halves, `C_+` upper half, `C_-` lower half) reproduces formula (2.7) exactly as rational matrices and gives `Q(1_T)=5085/5797` matching (2.8).

**Exact finite-torus Rayleigh values** (`Ray = L^4/(3M/2)∑_k C(4,k)Q_k`, `L=2n+4`):

| `n` | `n'` | `Ray(s=0)` | `Ray(s=1)` | `Ray(s=2)` |
|---:|---:|---:|---:|---:|
| 2 | 4 | 21.427399 | 21.435451 | 21.478862 |
| 4 | 8 | 173.286400 | 173.832308 | 176.763062 |
| 8 | 16 | 1411.243479 | 1432.204867 | 1543.945444 |

These match the report table to all printed digits (`21.42740, 21.43545; 173.2864, 173.8323; 1411.243, 1432.205`).

**Exact algebra for the leading term.** With `q=T/M=4n^4/[4(2n+4)^4]→1/16`, `f(s)=16(2-s)/(46-15s)`,
\[
Q_w=Mq^2\Bigl[\frac1{3-2q}-\frac{f(s)+f(-s)}4\Bigr]+O(n^3),\qquad
B(s)=\frac8{23}-\frac{f(s)+f(-s)}4=\frac{960s^2}{23(46-15s)(46+15s)},
\]
and `Ray(s,n)=(2B(s)/3)n^4+O_s(n^3)`. The identity for `B(s)` is verified exactly (`s=0,1,2,1/3`). `B(0)=0`, `B(s)>0` for `0<|s|≤2`; e.g. `2B(1)/3=0.01471501...`, `2B(2)/3=0.09153318...`. Exact values `Ray/n'^3` at `s=1`: `0.339516 (n=4), 0.349659 (n=8), 0.367866 (n=16), 0.400180 (n=32)` match report; the `n^4` term dominates asymptotically despite slow crossover. Label: `PROVED` for finite rationals/algebra and exact asymptotic leading term; `COUNTEREXAMPLE` to abstract `O(n'^3)` on standard tori for every fixed `s∈(0,2]`; not Wilson.

---

## 4. report latent-Z + report/162 product-Gaussian replication

### 4.1 report latent-Z Gaussian (`src/referee_checks.py` §D)

Model: `N=4L^4`, `c_e=aZ+ξ_e`, `d_e=aZ+η_e`, `a²=1/N`, `X_{e,0}=c_e+d_e`, `X_{e,1}=c_e-d_e`. Independent exact dense Gaussian residual computation for `(N,M,m_+,m_-)=(5,2,1,1)` and `(6,3,2,1)` agrees exactly with the category-resolved symmetric regression formula (`37/260`, `13/64`; `logs/referee_checks.log` §D). Real geometry `n'=4` (`k_+=0`, all four cut directions outside `X_1`) gives the exact rational/float
`S_w/n'^4 = 7.832858e-3`, matching report's printed `7.832858e-3` for `n'=4` (their `n'=8,16` entries `3.970681e-3, 2.087015e-3` are quoted, not re-evaluated exactly here). At `q=1/16` without cut terms the exact regression ratio is `R_x=0.0003287167...` at `N=128` and `N=512`, matching the exact target `15/45632=0.000328716694...`; with cut terms `o(1)` this gives
\[
R_x\to\frac{15}{45632}=0.000328716694\ldots,\qquad \|S_w\|\ge(L^4 R_x)\sim\frac{15}{45632}(n')^4
\]
(using `L^4~n'^4/16`; matches report's exact Fraction target). `PROVED` exact limit structure + finite fractions; `COUNTEREXAMPLE` in Gaussian class.

### 4.2 report full-chaos additive product Gaussian (`PROVED`; code §E)

In the additive iid-fibre model `c_e=(X_0+X_1)/2`, `Var c=1/2`, product Hermite `H_1(c)=c` gives `D_x` eigenvalue `2^{-|K∩C(x)|}` iff `K∩I(x)=∅` and `K∩C(x)≠∅`; with `K` of degree-one links `Φ_w(K)=∑_y 2^{-|K∩C_w(y)|}1_{\{K∩I_w(y)=∅,\ K∩C_w(y)≠∅\}}`. Re-derived and used in code:
- `n=1` (`n'=2`): for each offset `w`, `{C_w(y)}_y` partitions the `4L^4` coarse links (verified `L=2,3,4`); every block has 4 links; with `K_0`= all direction-0 links, `K_0∩C_w(y)` has exactly one link for every block, so `Φ_w(K_0)=L^4/2`; upper bound `≤L^4·(1/2)` gives `||S_w||=L^4/2`; same `K_0` attains `∑_w=L^4/2·16=8L^4`, so `||S||=8L^4`.
- Packing `K_pack` on `n=2,L=4` (`k=2`): direct evaluation gives `Φ_w(K_pack)=k^4n^3/2=64` for all 16 offsets (`||S_w||≥64=k^4n'^3/16`; total `≥1024=k^4n'^3`). General proof: boxes `T_w(y)` contain at most one grid point when spacing `n`, each fixed link has `n^3` cut cubes per offset, so `Φ_w=k^4n^3/2`.
- Aspect consequence: `k=⌊L/n⌋≈2L/n'=2Λ`; `||S||/n'^3≥k^4≈16Λ^4` (per offset `≈Λ^4`). Along `L=Θ(n^{5/4})`, `||S_w||≥n'^4`, `||S||≥16n'^4`; boundary-support-only `Θ(n'^4)` family.
- **report sparse expectation:** with link probability `p=1/(4n^4)`, exact `E[λ_A(S_w)]=L^4(1-p)^{|I|}[(1-p/2)^{|C|}-(1-p)^{|C|}]`. This is an annealed lower bound on some explicit `A` (boundary-supported); values in log §E match report's `430.3, 667.8, 1016.0, 1486.5, 2095.3` at `n'=4,6,8,10,12` and `~L^4/(e n')`. `PROVED` expectation; matching upper `λ_A≤C_dΛ^d n'^{d-1}` remains `OPEN`.

---

## 5. `L`-aspect quantifier audit (`PROVED` audit)

| Statement | Quantitative form | Status / witness |
|---|---|---|
| Per-offset cut-overlap Schur | `R_w=(n'-1)^4-(n'-2)^4~4n'^3`, independent of `L` (no wrap if `L>2n-1`) | `PROVED`; 16R_w≤64n'^3 |
| Full fine-cube cut overlap | `T_full=64n'^3-216n'^2+248n'-97~64n'^3` | `PROVED`; corrects report `W~96n'^3` |
| Coordinate-supported first chaos | `||S_w||≤n^3`, `||S||≤16n^3=2n'^3`, all `L` | `PROVED`, `L`-uniform |
| Product additive full chaos, fixed `n`, `L→∞` | `n=1`: `||S_w||=L^4/2`, `||S||=8L^4` | `PROVED`; no `L`-uniform `O(n'^3)` |
| Product additive full chaos, unbounded aspect `Λ=L/n'→∞` | `||S_w||/n'^3≥(⌊L/n⌋)^4/16≈Λ^4`, `||S||/n'^3≥k^4` | `PROVED` lower; `O(Λ^4 n'^3)` ceiling `OPEN` (conjecture `Φ_w≤L^4/(2n)=Λ^4n'^3`) |
| Product additive, bounded aspect `Λ≤Λ_0` | lower `Ω(Λ_0^4 n'^3)`; at `Λ≤1+2/n` constant `~1/e` per offset; upper `O(Λ_0^4 n'^3)` conjectural | lower `PROVED`; upper `OPEN`; no `n'^4` at fixed aspect in this product class |
| Global cross-mode/RP Gaussians, minimal torus `L=2n+4` (aspect `→1`) | report `(15/45632+o(1))n'^4` per offset; report `Ray~2B(s)/3 n^4`; report `δ_RP V²/2=Θ(n'^4)` | `PROVED` in models / `COUNTEREXAMPLE` to universal `O(n'^3)`; no aspect restriction saves them |
| Actual Wilson `(BL)` with bounded aspect `L≤Λ_0n'` | constants may depend on `Λ_0,β_W`; `(Loc)` false in finite-range Gibbs; `(BC_K)` fails with `L`-independent `K` for Wilson `0≤β_W≤1/300` | actual Wilson `(BL)` `OPEN`; `(BC_K)` route `COUNTEREXAMPLE` (BL_BCK) |
| Consumer chain | If `||S||≤C_∂ n'^3` with `C_∂` uniform in the tower (bounded aspect/`β_W`), then `ε_X≤C_∂/(ϖn')`, `C_B≤1+K/√n'`; if `C_∂` grows with `L`, no `L`-uniform tower constant | `PROVED-CONDITIONAL` (`SEAM_TERMS` §5.3; earlier working reports) |

**Verdict on quantifiers:** any public statement of the weighted Gram bound must specify the `L`-quantifier and aspect ratio. The surviving clean algebraic statements are per-offset `16R_w` and `L`-uniform coordinate-supported `2n'^3`; on bounded-aspect tori the product additive class has a sharp `Λ^4` lower bound (conjectured matching), while global cross-mode/RP nonlocal families violate the `n'^3` power even at minimal aspect. None settles actual SU(2) Wilson `(BL)`.

---

## 6. Files, reproducibility, status ledger

All files in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib.

- `src/geom_audit.py` - initial independent geometry/overlap audit (`logs/geom_audit.log`: 4D/2D direct row counts vs report/formula; `n'=2`: direct 47 vs W=81; `n'=4`: 1535 vs2145).
- `src/referee_checks.py` - main exact checks:
  - §A literal-vs-combinatorial seam geometry, all 16 offsets/parity, counts;
  - §B exact full row sum `T_full`, per-offset `C_s`, spurious shift, report erratum;
  - §C report dense Fraction covariance/formula, exact finite-torus Ray values, `B(s)` identity;
  - §D report dense-vs-regression Gaussian checks, finite values, `15/45632`;
  - §E report n=1 partition/norm, packing, report sparse expectation, linear-chaos constants;
  - prints `ALL report REFEREE CHECKS PASSED`.
- `logs/referee_checks.log` - output of `python3 src/referee_checks.py`.
- `REPORT.md` - this report.

| Claim | Label | Evidence |
|---|---|---|
| 16 offsets, seam counts, seam fraction `2/n'`, active-face parity | `PROVED` | §1; exact enumeration `n'=2,4`, literal `n=1,L=3`; report/157/162 |
| Per-offset overlap row `R_w=(n'-1)^4-(n'-2)^4` | `PROVED` | §2; direct `n'=2..10`; report |
| True full overlap row `T_full=64n'^3-216n'^2+248n'-97` | `PROVED` (new, corrects report) | §2; direct `n'=2..10`; `C_s` derivation |
| report `W(n')=96n'^3-...` as exact row sum | `COUNTEREXAMPLE` / erratum | §2; spurious `Δ=(0,0,1,1)`; overcount formula |
| Linear chaos `||S_lin||=n'^3`, `C_∂=1`, `||S_{w,lin}||=n'^3/16` | `PROVED` (erratum to SEAM_TERMS) | §3?/code §E; report/157/161/162 |
| report asymmetric-fibre finite values, `B(s)`, `Ray~2B(s)/3 n^4` | `PROVED` algebra + exact Fractions | §3; dense matrix match `5085/5797`; tables |
| report latent-Z limit `15/45632`, `n'^4` per offset | `PROVED` limit + exact finite fractions | §4.1; code §D |
| report n=1 `||S_w||=L^4/2`, `||S||=8L^4`; packing `k^4 n'^3/16` | `PROVED` | §4.2; code §E |
| Product additive `Φ_w≤L^4/(2n)` (4D) | `OPEN` (conjecture; checked `n=1`, 1D, 2D partial) | §4.2; report |
| report sparse expectation formula/values | `PROVED` expectation | §4.2; code §E |
| Actual 4D SU(2) Wilson weighted `O(n'^3)` / `(BL)` / `(X_avg)` | `OPEN` | no proof/refutation; report/157/158/162 non-Wilson only |
| Conditional consumer chain | `PROVED-CONDITIONAL` | SEAM_TERMS §5.3; XAVG_RP; unchanged |

---

## 7. Explicit OPEN items / blockers / recommended next steps

1. **Actual Wilson weighted Gram bound** `||S_w||≤C_∂(β_W,Λ_0)n'^3` on bounded-aspect tori: `OPEN`. Required Wilson-specific input: quantitative finite-range/strong-coupling decay or orthogonality of the seam innovations `A_{w,y}h_y`, not more incidence geometry (all 16-offset counts, RP, bounded covariance, and `L`-uniform coordinate support are already extracted; nonlocal counterexamples saturate `n'^4`).
2. **Product additive exact ceiling** `Φ_w(K)≤L^4/(2n)=Λ^4n'^3` in 4D: `OPEN` (proved `n=1`, exact 1D; 2D brute force `n=2,L=3` gives max `2≤9/4`; matching upper in 2D numerically supported only). Not needed for the refutation/general `O(n'^3)` statements.
3. **Wilson analogue of high-chaos sparse-monomial coherence** `Λ^4 n'^3` and of global coarse-fibre cross-mode `Θ(n'^4)`: `OPEN`; `BL_BCK` gives actual-Wilson `(BC_K)` failure with `L`-independent `K` for `0≤β_W≤1/300` (not `||S||` failure; at `β_W=0` `D_x=0`).
4. **`(Loc)` at actual Wilson `β_W>0`**: `OPEN` (expected false at order `β_W^{depth}`; finite-range Gibbs counterexamples `BL_BCK`, report Gaussian); tail-decomposition replacement `D_x=Q_{x,d}D_xQ_{x,d}+E_{x,d}` remains conditional/proof-sketch.
5. **Public wording:** do not cite report `W(n')` as exact row sum; use `R_w` (per offset) or `T_full` (full cube graph); use `||S_lin||=n'^3`, `C_∂=1`; state `L`-aspect quantifiers with every weighted Gram claim.

---

## 8. Public submission

Prepared for the permanent integrator via `the release process/submit_public.py --wave report --slot report`; see submission status in final reply/log (private inbox only; no direct `the public repository` edits).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
