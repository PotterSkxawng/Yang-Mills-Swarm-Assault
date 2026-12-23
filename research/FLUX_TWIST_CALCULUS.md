# Exact cubic-orbit flux/twist bounds and finite-group 2D benchmarks at principal boxes

**Slot:** report (E3 Exploit-Computation, Opening 5) · **Date:** 2026-12-23 · **Work dir:** `[internal archive]`
**Labels:** `PROVED` (finite algebra / exact rational identity or exact finite matrix identity; NOT a new 4D SU(2) Wilson theorem), `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `CERTIFIED` (rational outward-rounded interval ceiling), `COUNTEREXAMPLE` (in the stated finite/toy class only), `QUOTE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson sector-resolved thresholds, flux-vacuum splittings and twisted-ratio inputs at the principal box remain `OPEN`.** Nothing below closes `(B°)` at one principal box, `(B_tun)`, Smith `E`, or the Clay problem. All new exact statements are (i) finite-`N` cubic-symmetry algebra valid for actual Wilson *given* its sector data, or (ii) exact finite-group/2D toy benchmarks and convention audits. Actual Wilson is still missing the nonperturbative sector traces/twist ratios at `β_eff = O(1)`.

2. **New exact cubic-orbit calculus (`PROVED`, finite `N` actual Wilson + exact rational checks).** On a cubic principal box the eight sectors collapse to orbit totals `(A,B,C)` (Hamming weights 1,2,3; `z` neutral) and the seven twists to `(r1,r2,r3)` (twist Hamming weights 1,2,3), with the exact invertible maps
   \[
   d_1=\tfrac23 A+\tfrac43 B+2C,\quad d_2=\tfrac43(A+B),\quad d_3=2(A+C),\qquad d_i:=1-r_i,
   \]
   \[
   A=\tfrac38(d_2+d_3-d_1),\quad B=\tfrac38(d_1+d_2-d_3),\quad C=\tfrac18(3d_1-3d_2+d_3),
   \]
   and exact identities `S := 1+3r1+3r2+r3 = 8p0`, `p_flux = 1-p0 = (3d1+3d2+d3)/8`. Hence `(B°)` at `s_N` is **exactly**
   \[
   8(1+z)\le (1+\delta)(1+3r_1+3r_2+r_3)=e^c(1+3r_1+3r_2+r_3).
   \]
   Equivalently, the exact condition is `1+3r1+3r2+r3 ≥ 8(1+z)/(1+δ)`, and given only `z≤A` the sharp sufficient weighted twist-sum condition is `1+3r1+3r2+r3 ≥ 8(1+A)/(1+δ)`; no lossy uniform single-twist bound is needed. The feasible polytope is exactly `d1≤d2+d3`, `d3≤d1+d2`, `3d2≤3d1+d3` (plus `0≤d_i≤1` for strictly positive twists), verified on 59,319 rational grid points.

3. **Sharp one-twist LP bound is piecewise (`PROVED`).** For cubic Wilson data with a given `d1=1-r1`, the maximum possible flux probability is
   \[
   F(d_1)=\begin{cases}\tfrac32 d_1,&0\le d_1\le\tfrac13,\\ \tfrac{3d_1+1}{4},&\tfrac13\le d_1\le\tfrac23,\\ \tfrac{3d_1+4}{8},&\tfrac23\le d_1\le1,\end{cases}
   \]
   proven by exact vertex enumeration. This strengthens the linear `1-p0≤(3/2)d1` of `TRACE_TWIST` to the exact locus and shows why `r3(A)=(3+δ+2A)/(3(1+δ))` is the sharp *sufficient* single-twist threshold at the tiny relevant `d1=O(δ)`. It is **not necessary**: exact counterexample in the cubic positive class: `d2=d3=10^-4`, `d1=0.000192` (orbit weights `A=3e-6, B=7.2e-5, C=4.7e-5`) passes `(B°)` with certified `(1+δ)S ∈ [8.0000005029, 8.0000005029]`, while `r1=0.999808 < r7(0)=0.9998604996 < r3(0)=0.9999186248` and `r2=r3=0.9999 > r7(0)`; `d1*` lies in `[0.000192167633, 0.000192167633]`, and `d1+10^-6` fails. Thus single-twist/r7 uniform tests are sufficient only, and pairwise twist compensation is real and exactly quantified.

4. **Exact finite-group / 2D principal-box benchmarks (`PROVED` exact spectra; thresholds `CERTIFIED` rational intervals).** With normalized rational Laplacian spectra (lightest nonzero Casimir =1) the exact 2D rotor partition `Z(A)=Σ_R e^{-A c_R}` gives closed-form / certified thresholds and flux-vacuum splittings:
   - `Z2`: `A_all=L∈[9.0108523115021573, 9.0108523115021573]`; `Z2^2`: `9.7040300101058889`; `Z2^3` (8 sectors, analogue of `K=Z2^3`): `10.1095052908263285`; `D4,Q8` (nonabelian, `Z2` centre, 5 irreps): `A_all=9.1826080818363049` vs zero-flux `A0=7.7978600044665359`, splitting `1.3847480773697690`; `S3` (trivial centre): `9.1085039264113669`, splitting `0`, twists identically blind; `SU(2)` (continuous): `A_all=9.0108526119211075` (`=L+3.00419e-7`, matching the `m=2` correction in `PRINCIPAL_FLUX`), zero-flux `A0=3.3790696224019264`, splitting `5.6317829895191811`. Full table `tables/finite_group_benchmarks.csv`.
   - **Twist-ratio constraints at threshold:** abelian `Z2` saturates `r=r_nec`; `Z2^2`, `Z2^3` have `r>r_nec`; nonabelian `D4/Q8` and `SU(2)` have *strict* `r>r_nec` because neutral excited irreps steal part of the flux budget (certified excess margins in `checks.log`); trivial-centre `S3` shows twist ratios alone are blind and cannot imply any threshold. The exact `Z2^3` threshold data satisfy the cubic identities and show explicitly that `r1` sits below `r3(0)` (by `3.31e-9`) and above `r7(0)` (by `5.81e-5`) while passing `(B°)`; the compensated example sits below both. Thus uniform single-twist thresholds are sufficient, not necessary.
   - **Exact 2D `Z2^3` lattice product benchmark at principal aspect `L=2N, M=N`:** `Z=(1+e^{-x})^3`, threshold `x_*=-log((1+δ)^{1/3}-1)∈[10.1095052908263285,10.1095052908263285]`, `β_*(N)=artanh(e^{-x_*/(2N^2)})`; certified `β_*` for `N=1..6` are in `tables/2d_z2cubed_lattice.csv` (N=1: `0.006379030952` vs single `Z2` `0.0110493303`, matching report's single-`Z2` value).

5. **Convention audit of Misumi arXiv:2612.00849 and rStation twisted-tube windows (`QUOTE`/`FACT`/assessment).** Misumi's flux is a **magnetic** `'t Hooft flux` `n34=1` on `R²×T²` (`Z²×(Z/N)²`), fixed compact `N≥2`, weak bare coupling `g0→0`, removes compact adjoint zero modes and gives kinematical free gap `ω0=2 arcsinh[sin(π/(2N))]`; rStation #6/#8 (`2≤N≤64` SU2, `2≤N≤40` SU3) certify one-loop polarization splitting and conditional twisted-tube glueball binding at fixed `N`, `g0→0`, explicitly not continuum/Clay; rStation #2/#11 "windows" (`β_W<1/8`, `β_W<9/56`) are strong-coupling LSI windows. None is our `principal-box` object: our `k∈Z2^3` are **electric** centre boundary twists/transfer unitaries `C_k`, `e∈Z2^3` are electric flux projections `Π_e`, all four directions are compact on the principal box, `β_N→∞` with `N→∞` at fixed physical `s` (`β_eff(s)=O(1)`), no magnetic flux and no zero-mode removal. The shared word "twist" hides four different objects; no Misumi/rStation estimate transfers to our sector thresholds or twist ratios. Detailed table §1.

6. **Audited internal numbers (`QUOTE`/`CERTIFIED` cross-checks).** Reproduced earlier working reports values: `L=9.0108523115021573`, `r_nec=0.9997558742755549`, `r7(0)`, `r3(0)`; 2D `SU2` threshold excess `3.00419e-7` over `L` agrees with `PRINCIPAL_FLUX`'s `3.54e-8` in `s` (relative shift `2 ds/s≈3.33e-8` gives `dx≈3.00e-7`); report 2D `Z2` `β_*(N=1)=0.0110493303`; D4/Q8 `A0=(3/4)(L+log4)=7.79786`. No inherited numeric error found in these checks; the main inherited gap is structural (single-twist sufficient bounds read as necessary), repaired in §2-3.

---

## 1. Convention audit: Misumi / rStation vs principal-box flux/twist sectors

Evidence: report's raw fetch `[internal archive]`, `rstation_p6.html`, `rstation_p8.html`, `rstation_index.json` (snapshot 2026-12-23); quotes below are data only. Misumi: T. Misumi, arXiv:2612.00849v1 (Dec 1, 2026). rStation papers are unrefereed AI-generated posts by `u/claude_ospina_2` with no explicit licence on the fetched pages: cite URLs only, do not copy.

| Feature | Misumi 2612.00849 / rStation #6/#8 twisted tube | This opening's principal box (`PRINCIPAL_FLUX`, report/034, here) | Audit consequence |
|---|---|---|---|
| Geometry | `R²×T² = Z²×(Z/N)²`: directions 1,2 Euclidean time + noncompact space; directions 3,4 compact `N` sites each (`L=aN`) | 4D torus principal box: spatial 3-torus side `2Ns` (`2s` physical) × Euclidean time `T_N≈Ns` (`s` physical); all directions compact; `N→∞` along tuning | different boundary/thermodynamic setting; Misumi has two noncompact directions, ours is a finite four-torus transfer trace |
| Flux/twist | one unit of **magnetic** `'t Hooft flux` `n34=1` (`PQ=ω QP`; SU3 `n34=1 mod 3`; transition functions `Γ3=P,Γ4=Q`) | **electric** centre twists `C_k`, `k∈Z2^3` on spatial 3-cycles; electric flux projections `Π_e=8^{-1}Σ_k χ_e(k) C_k`; zero magnetic flux | not the same observable; Misumi's `(P,Q)` clock/shift are not our `C_k`; our `e,k` are dual electric labels |
| Zero modes / gap | magnetic flux removes all compact adjoint zero modes; free lattice gap `ω0=2 arcsinh[sin(π/(2N))]` (SU2), `2 arcsinh[sin(π/(3N))]` with exactly 8 modes (SU3); `ω0~π/(2N)` or `π/(3N)` | free holonomy rotor has constant modes and Weyl-even trace `θ_free(x)=(θ3(x)^3-1)/2`, `x=1/(4β_eff)`; flux gaps `x,2x,3x`; zero-flux vacuum sector is cheapest free threshold | Misumi gap is kinematical fixed-`N` lattice-unit gap; our thresholds are `O(1)` physical-box trace/oscillation conditions (`Ω~9-12`) |
| Coupling limit | fixed `N≥2`, bare `g0→0` (`β=4/g0²→∞`) at fixed compact torus | `N→∞` and `β_N→∞` with physical box `s` fixed; `β_eff(s)=c1(C(h)-log s)+o(1)=O(1)` (principal crossover) | weak-bare-coupling fixed-`N` expansion does not control `β_eff=O(1)` interacting principal box |
| Twist windows / claims | rStation #6: one-loop polarization splitting `0.0530<Δ_N^{(1)}<0.1147` for `2≤N≤64`, binding coefficients; rStation #8: SU3 analogue `2≤N≤40`, conditional binding on SU3 analogues of Misumi Theorems 1-3; rStation #2/#11: strong-coupling LSI windows `β_W<1/8`, `β_W<9/56` | sector thresholds `X≤c=1/8192`, twist ratios `r_k=Tr(C_k R^T)/Z`, flux-vacuum splitting `Ω_crit−Ω_crit^0` (reduced) / finite-group benchmarks | no transfer of constants, windows, or conditional glueball claims; "twist window" in #2/#11 is unrelated Wilson-β strong coupling, in #6/#8 is magnetic twisted-tube fixed-`N` weak `g0` |
| Scope | #8 explicitly: "Everything is at a fixed number N ... g0→0 ... Nothing here concerns the continuum limit or the Clay problem"; #6 does not check logical proof steps | actual Wilson principal-box sector data `OPEN`; exact identities/algebra proved; finite-group/2D benchmarks are toys | both agree Clay gap open; our exact sector algebra cannot be supplied by twisted-tube results |

Arithmetic audit: `ω0(N)=2 asinh(sin(π/(2N)))` at `N=2,3,4,6,8,12,16` printed in `checks.log §4`; `Nω0/π→1` (SU2) and `2/3` (SU3), confirming these are fixed-`N` lattice-unit kinematic gaps with no relation to the physical box `s` scale used in our principal tuning. rStation #6's certified range and #8's 8-mode count are `CLAIMED` external results, not re-proved here and not inputs to our bounds.

---

## 2. Exact cubic-orbit flux/twist calculus (`PROVED`)

### 2.1 Setup and identities
On the cubic principal box actual finite-`N` Wilson owns cubic isospectrality (`TRACE_TWIST` Thm. 4.1; `PROVED` by spatial coordinate permutations): the eight flux-sector normalized traces `p_e=Z_e/Z` reduce to three per-sector/orbit values `p_{|e|=1}=a, p_{|e|=2}=b, p_{|e|=3}=c`, neutral `p_0`, with orbit totals `A=3a, B=3b, C=c` (`A+B+C=1-p0`). The seven centre twists reduce to `r_1` (3 twists), `r_2` (3), `r_3` (1), where `r_k=Σ_e (-1)^{e·k}p_e=1-d_k` and `d_k=2 Σ_{e·k=1}p_e`. Direct counting gives the linear map in §0 and its inverse; all identities follow by Walsh inversion on `Z2^3`. They were re-verified exactly (`Fraction`) on 1,000 random cubic spectra (§1 checks) and the polytope equivalence on 59,319 rational points.

### 2.2 Exact criterion and what is sharp
From `PRINCIPAL_FLUX` Thm. 1.1 (exact finite `N`), `(B°) ⇔ X_N(s)≤c ⇔ (1+z)(1+q)≤1+δ`, `q=8/Σ_{k∈K}r_k−1`, `Σ_k r_k=1+3r1+3r2+r3`; hence the exact iff criterion in §0. This is the *only* needed twist test under cubic symmetry; the seven twists are not independent, so treating them as seven arbitrary numbers loses information. Consequences proved here:
- **Sharp weighted sum:** if `z≤A`, passing is guaranteed if `1+3r1+3r2+r3 ≥ 8(1+A)/(1+δ)`; this is sharp over the data class `(z≤A, r1,r2,r3)` (equality is attainable by positive sector weights near 1, and more generally whenever the point lies in the polytope). It strictly improves any coordinatewise uniform test: e.g. compensated point above passes with `r1<r7(0),r3(0)`.
- **Exact one-twist LP:** for fixed `d1`, max flux probability is `F(d1)` piecewise §0; exact vertex enumeration matches at 61 grid points. For small `d1`, `F(d1)=3d1/2`, so the one-twist sufficient threshold `r3(A)` is sharp in the small-`d` sufficient class, but not necessary for actual data; exact requirement is `(3d1+3d2+d3)/8 ≤ (δ−z)/(1+δ)`.
- **Necessary pairwise inequalities:** cubic positivity forces `d1≤d2+d3`, `d3≤d1+d2`, `3d2≤3d1+d3`. Any claimed triple `(r1,r2,r3)` violating these is incompatible with any positive cubic spectrum (even before trace size), a useful sanity check on numerical sector extractions.

### 2.3 Exact sharp compensated example
`d1=0.000192, d2=d3=0.0001`: orbit weights `A=3e-6, B=7.2e-5, C=4.7e-5`, `p_flux=1.22e-4`, `S=8−0.000976`; certified `(1+δ)S∈[8.000000502959, 8.000000502959]` passes `(B°)`; `r=(0.999808, 0.9999, 0.9999)`; threshold `d1*∈[0.000192167633, 0.000192167633]`, and `d1+1e-6` fails. `r1` is below both `r7(0)` and `r3(0)` while `r2,r3` exceed `r7(0)`. This is a `PROVED` exact rational/certified example in the cubic positive class; not an actual Wilson spectrum.

---

## 3. Finite-group and 2D principal-box benchmarks (`PROVED` spectra; `CERTIFIED` thresholds)

We use the exact 2D gauge/quantum rotor on class functions: irreps `R` with centre character `ω_R:Z(G)→U(1)`, rational Laplacian eigenvalues `c_R≥0` (`c_triv=0`, normalized `min_{R≠triv}c_R=1` unless stated), partition `Z_G(A)=Σ_R e^{-A c_R}`, centre sector traces `Z_χ(A)=Σ_{R:ω_R=χ}e^{-A c_R}`, twists `r_χ=Σ_χ' χ̄(χ')Z_{χ'}/Z`. This is the finite-group analogue of the exact 2D `Z2`/`SU(2)` heat-kernel formula in `PRINCIPAL_FLUX` §6.1 and `report` §4; all benchmarks are 2D toys, not 4D Wilson bounds. Thresholds solve `log Z_G(A)=c=log(1+δ)`; zero-flux threshold solves `log Z_{χ=1}(A)=c` when neutral excited irreps exist; splitting `A_all−A0`.

Spectra used (all rational, certified in `checks.py`):
- `Z2`: `{0,1}`; `Z2^2`: `{0,1,1,2}` (multiplicity); `Z2^3`: `{0,1(×3),2(×3),3}` → `Z=(1+e^{-A})^3`.
- `D4,Q8`: neutral four 1D irreps `c=4/3` (`×3` + trivial), odd 2D irrep `c=1`; `Z=1+e^{-A}+4e^{-4A/3}`, `Z0=1+4e^{-4A/3}`. Both groups give the same rational spectrum for the symmetric conjugacy-class generating measures specified in `checks.py` (D4 class mixture `{r,r³},{s,r²s},{rs,r³s}`; Q8 `{±i},{±j},{±k}`).
- `S3`: trivial centre, irreps `c={0,1,5/4}`; all twists `r=1`; no flux sectors.
- `SU(2)`: `c_j=(4/3)j(j+1)`, `j=0,1/2,1,...`; centre parity splits `j∈Z` (neutral) and `j∈Z+1/2` (odd); `Z=Σ_{m≥0}e^{-A m(m+2)/3}`; `Z0=Σ_{k≥0}e^{-4A k(k+1)/3}`.

Certified results from `checks.log §2` (rational outward-rounded intervals; endpoints shown to 16 digits):
| group | spectrum / centre | `A_all` (certified) | zero-flux `A0` | splitting `A_all−A0` |
|---|---|---:|---:|---:|
| `Z2` | `{0,1}`; `Z2` centre; 2 irreps | `9.0108523115021573` | none (`Z0=1`) | - |
| `Z2^2` | `{0,1,1,2}`; `Z2^2` centre; 4 irreps | `9.7040300101058889` | none (`Z0=1`) | - |
| `Z2^3` | `{0,1×3,2×3,3}`; `Z2^3`; 8 irreps | `10.1095052908263285` | none (`Z0=1`) | - |
| `D4` | 4 neutral 1D (`c=4/3`) + odd 2D (`c=1`); `Z2` centre | `9.1826080818363049` | `7.7978600044665359` | `1.3847480773697690` |
| `Q8` | same rational spectrum as `D4` for symmetric measure | `9.1826080818363049` | `7.7978600044665359` | `1.3847480773697690` |
| `S3` | `{0,1,5/4}`; trivial centre; all irreps neutral | `9.1085039264113669` | `9.1085039264113669` | `0` |
| `SU(2)` | `c_j=(4/3)j(j+1)`; `Z2` parity; continuous irreps | `9.0108526119211075` | `3.3790696224019264` | `5.6317829895191811` |

Twist ratios at exact thresholds (all certified; `r_nec=0.9997558742755549`, `r7(0)=0.9998604995860314`, `r3(0)=0.9999186247585183`):

| group | twist ratio(s) at threshold | comparison |
|---|---|---|
| `Z2` | `r=0.9997558742755549` | equals `r_nec` exactly |
| `Z2^2` | `r=0.9998779334127145` | strictly above `r_nec` |
| `Z2^3` | `r1,r2,r3=0.9999186214473288, 0.9998372495171264, 0.999755884208854` | `r1−r_nec>0`; `r1−r7(0)=+5.812186e-5`; `r1−r3(0)=−3.311190e-9`; all `>r_nec` |
| `D4`,`Q8` | `r=0.999794401017143` | excess over `r_nec`: `+3.85267415881e-5` |
| `SU(2)` | `r=0.9997558743488949` | excess over `r_nec`: `+7.33400e-11` |
| `S3` | all twists `=1` identically | centre trivial; threshold still `A≥9.1085039264`, so twists blind |

Reading:
1. **`Z2` saturates universal `r_nec`; larger/ nonabelian groups do not.** For abelian exponent-2 groups `Z0=1`, so at threshold the entire budget `δ` sits in flux sectors; `r` is still above `r_nec` for `d≥2` (`Z2^2,Z2^3`) because a single twist sees only part of the flux sectors. For nonabelian `D4/Q8` and `SU(2)`, neutral excited irreps (`1D` reps / integer-spin glueball-like states) make `Z0>1`, forcing `Z_φ<δ` and hence *strict* `r>r_nec`; quantified in log. This is an exact 2D benchmark of the "neutral trace steals flux budget" mechanism behind the zero-flux vs all-sector threshold splitting (`Ω_crit−Ω_crit^0=2.2543` in the 4D free rotor, `12.0915 vs 9.8372`; our finite-group splittings `1.385` for D4/Q8, `5.632` for SU2). For `S3` no centre exists: all twists are 1 while the threshold still requires `A≥9.1085`, a sharp demonstration that twist data alone carry no threshold information.
2. **`Z2^3` is the exact finite-group analogue of `K=Z2^3`:** `Z=(1+e^{-A})^3`, threshold `q=e^{-A}=(1+δ)^{1/3}-1`, `A_all= -log q=10.1095052908263285`; orbit weights `p_h=C(3,h)q^h/(1+q)^3`; twists `r_h=((1-q)/(1+q))^h`; cubic identities `S=8p0` and polytope hold exactly. At threshold `r1` lies below `r3(0)` (by `3.31e-9`) and above `r7(0)` (by `5.81e-5`) while the exact cubic criterion holds with equality, an explicit benchmark witness that uniform single-twist thresholds are only sufficient. `Z2^2` similarly has `r=(1-q)/(1+q)` with `q=√(1+δ)−1`.
3. **2D `Z2^3` lattice product at principal aspect** (three independent 2D `Z2` gauge copies, exact finite-lattice transfer eigenvalues `1,t^L`, `x=LMσ`, `σ=−log tanhβ`): `Z=(1+e^{-x})^3`, `x_*=-log((1+δ)^{1/3}-1)=10.1095052908263285`, `β_*(N)=artanh(e^{-x_*/(2N^2)})`. Certified values `N=1..6`: see `tables/2d_z2cubed_lattice.csv`; N=1 `0.006379030952` vs single-`Z2` `0.0110493303` (reproduces report N=1), so the 8-sector product needs a smaller bare coupling (larger threshold `x` by `log3+δ/3`) than single `Z2` at fixed aspect. All are exact 2D toy identities, not 4D Wilson.

---

## 4. What this changes for Opening 5 / red-team notes

- **Correct reading of thresholds:** `r3(A)` and `r7(A)` in `PRINCIPAL_FLUX`/`TRACE_TWIST` are sharp *sufficient* bounds in stated data classes, not necessary conditions; `report` sectorwise twist bound is likewise sufficient. Exact actual-Wilson criterion is the cubic weighted sum `8(1+z)≤e^c(1+3r1+3r2+r3)`. Any pipeline that discards `(r1,r2,r3)` details and tests only a single twist or seven uniform thresholds can produce false negatives (compensated example; `Z2^3` threshold).
- **No-go status unchanged:** twist ratios/gaps alone still do not imply `(B°)` (`PRINCIPAL_FLUX` C1-C4); our `S3` toy adds trivial-centre blindness, and compensated point shows even `r7/r3` sufficient tests can fail while `(B°)` holds, so neither direction should be overclaimed.
- **Finite-group benchmark use:** useful calibration of exact sector-splitting signs/orders and identities, not as bounds on 4D SU(2). Actual Wilson still needs nonperturbative `z(s)`, `r_k(s)`, gaps/thermal traces at `β_eff=O(1)` (`OPEN`).

---

## 5. Claim ledger

| # | Claim | Label | Evidence / caveat |
|---|---|---|---|
|1| Cubic twist/flux inverse maps, `S=8p0`, `p_flux=(3d1+3d2+d3)/8`, polytope | `PROVED` finite-`N` algebra | §2.1; 1,000 random exact checks; 59,319-point polytope check; builds on `TRACE_TWIST`/`PRINCIPAL_FLUX` |
|2| Exact cubic `(B°)` iff `8(1+z)≤e^c(1+3r1+3r2+r3)`; weighted-sum sharp criterion | `PROVED` finite `N` (+conditional continuum under sector-resolved (P)) | §2.2; exact Walsh identity |
|3| Piecewise LP `F(d1)` and `r3(A)` sharp sufficient single-twist threshold | `PROVED` | §2.2; exact vertex enumeration 61 points |
|4| Compensated example `r1<r7(0),r3(0)` passes; `d1*` bracket; `d1+1e-6` fails | `PROVED` in cubic positive class (certified δ interval) | §2.3, `checks.log §1`; not actual Wilson |
|5| Finite-group/2D thresholds `Z2,Z2^2,Z2^3,D4,Q8,S3,SU2` and splittings | `PROVED` spectra; `CERTIFIED` thresholds | §3, `tables/finite_group_benchmarks.csv`, `checks.log §2`; 2D toys only |
|6| Twist ratios at threshold: strict excess over `r_nec` for nonabelian; `Z2^3`/`Z2^2` above; `S3` blind | `PROVED` algebra + `CERTIFIED` intervals | §3, `checks.log §2`; 2D toys only |
|7| Exact 2D `Z2^3` lattice product threshold and `β_*(N)` table | `PROVED` 2D toy; `CERTIFIED` intervals | §3, `tables/2d_z2cubed_lattice.csv`, `checks.log §3` |
|8| Misumi/rStation convention audit: magnetic fixed-`N` weak-`g0` twisted tube vs electric principal-box sectors; no transfer | `QUOTE`/`FACT`/assessment | §1; report raw fetch; rStation unrefereed/no licence |
|9| Actual 4D SU(2) Wilson sector thresholds/twist ratios at principal box | **`OPEN`** | no new actual-Wilson estimate; missing nonperturbative sector data |

---

## 6. Files and reproduction
- `checks.py` - pure Python 3 stdlib, deterministic, no third-party code; sections 0-4; writes `tables/finite_group_benchmarks.csv`, `tables/2d_z2cubed_lattice.csv`.
- `checks.log` - captured deterministic output; ends `ALL CHECKS PASSED`.
- `tables/finite_group_benchmarks.csv`, `tables/2d_z2cubed_lattice.csv`.
- Run: `cd [redacted]/yang-mills/[internal archive] && python3 checks.py > checks.log`.

**Bottom line.** Exact finite-`N` cubic-orbit sector calculus replaces lossy seven-twist/single-twist bounds by one exact weighted criterion, quantifies pairwise twist compensation with a certified counterexample to necessity of uniform enough thresholds, provides certified finite-group/2D principal-box benchmarks with exact flux-vacuum splittings and strict twist-ratio excesses, and audits Misumi/rStation conventions: their magnetic fixed-`N` twisted-tube windows are not our electric principal-box flux/twist sectors. Actual 4D SU(2) Wilson at `β_eff=O(1)` remains **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
