# earlier report - Integrator card and full proof: maximal `BP_loc(n',1)` repair for full-support layered sign-character separators

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (finite-group constrained pure-link layered model; class theorem): in the full-support layered sign-character separator of earlier report/earlier report (finite group `G` with a nontrivial homomorphism `chi:G->{0,1}`, `g=chi`, legal `b=2^k>=2`, `n0>=2`, even `L0>=2n0+4`, `M=bL0`, `n'=bn0`, `0<m<1`), for every local real function `f` supported in a box of side `<= M/2` (gauge-invariant or not),
     `E_{n'}(f) = n'^{-4} sum_x mu((f-P_x f)^2) >= Var_mu(f)`.
     Hence `BP_loc(n', varpi=1)` holds with the maximal rate `1`, and `||K^t f - mu(f)||_2 <= (1 - n'^4/M^4)^t ||f-mu(f)||_2`. This strictly repairs the withdrawn earlier report `1-m^4` proof (refuted by earlier report witness `1/10>1/16`) and exceeds the delegated repair target `1-m^2`.
  2. `PROVED` (class theorem, full-support nonabelian separator with maximal `BP_loc`): combining (1) with the phase-rule-independent earlier report/earlier report winding-line obstruction `C_A >= (9/16)m^2 L0/n0`, every composite split in this full-support layered model forces `(H2)_diag` failure; hence
     `E + FVC + (H1) + RP/rank-one transfer + BP_loc(n',1) !=> (H2)_diag`
     in the constrained pure-link class for every finite `G` with a nontrivial `Z2` quotient (including nonabelian `S3, D8, S4`, and `m=1/2` giving `C_A >= 9L0/(64 n0)`).
  3. `PROVED` (exact coefficient/identity): for a basis mode `phi` with nonempty matched inside support on hit direction-1 lines `T_t` in each hit time slice `t`, the exact cube conditional expectation is
     `P_x phi = m^{sum_t |T_t|} prod_t delta_t^{|T_t| mod 2} chi(D_{T_t}) phi_out`,
     where `delta_t = E[tau_t | exterior non-hit line holonomies] = O_out/E_out` is the earlier report posterior mean, and every matched output has squared norm `<= m^{2 sum_t |T_t|} <= m^2`. The key new point is that matched outputs for distinct modes are exactly orthogonal, so the variance sum is diagonal and matched cubes are sparse: `n'^4 E_{n'}(phi) = #inter(phi) - sum_{x matched} ||P_x phi||^2`, with `#inter >= (2n'-1)n'^3` and `#matched <= n'^3`, so `savings <= m^2 n'^3 < (n'-1)n'^3 = (2n'-1)n'^3 - n'^4 <= excess` for `n'>=2`.
  4. `COUNTEREXAMPLE` (inherited earlier report, reproduced exactly): the earlier report per-mode bound `||P_x phi||^2 <= m^4` is false; exact witness `m=1/2`, `M=4`, `n=2`, `K=2` non-hit lines gives `m^2 E[delta^2] = 1/10 > 1/16 = m^4`, while `1/10 <= 1/4 = m^2`. The corrected per-mode ceiling `m^2` is valid but is NOT what determines the `BP_loc` rate; sparsity of matched cubes upgrades the rate all the way to `1`.
- **Scope.** Finite-group, finite-dimensional, constrained pure-link layered models only. NOT an actual finite-beta 4D SU(2) Wilson Gibbs measure theorem. Actual-Wilson `E`, `(H1)`, `(H2)_diag`, `BP_loc`, `SC-W*`, `FT-W*`, mass gap, and Clay remain `OPEN`. The deterministic common-mode `BP_loc(n',1)` separator of earlier report already proved the class-level `BP_loc(1)` statement with singular support; our result proves `BP_loc(n',1)` for the FULL-SUPPORT sign-character layered model with explicit density bounds `(1-m)^{|S|} <= dmu/dHaar <= (1+m)^{|S|}` and nonabelian examples.
- **Constants.** `m^4=1/16`, `1-m^4=15/16`, `m^2=1/4`, delegated target `1-m^2=3/4`, proved rate `1`; exact posterior values at `m=1/2`: `K=1: 1/4`, `K=2: 2/5`, `K=3: 29/56`, `K=4: 124/205`; witness `m^2 E[delta^2]=1/10`; `K=M^2-n'^2>=240` in legal 4D geometry; excess identity `(2n'-1)n'^3 - n'^4 = (n'-1)n'^3 >= n'^3` for `n'>=2`.
- **Files.** `the working archive report/REPORT.md`, `checks.py`, `checks.log` (**221 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction`, deterministic, reads no files), `CLAIM.md`.
- **One-line public summary.** Exact repair of the refuted layered-separator `BP_loc` proof: matched-cube sparsity plus exterior orthogonality proves the maximal rate `BP_loc(n',1)` for the full-support nonabelian sign-character layered model, so the class-level `(H2)_diag` separator survives with strengthened hypothesis `BP_loc(n',1)`.
- **Opening exploited.** earlier report exact erratum (`1/10>1/16`) refuting earlier report's `m^4` phase bound and leaving `BP_loc(n',1-m^2)` OPEN pending an exterior-orthogonality audit; together with the earlier report/earlier report layered sign-character model and `C_A >= (9/16)m^2 L0/n0` obstruction.
- **Ledger item moved.** C18-L6 (repair/exploit layered separator and mass-gap routeI bridge proposal; restores and strengthens the `BP_loc` input); secondary C18-L1/C08-L2/L7 class-level `BP_loc` and separator status: "full-support sign-character `BP_loc` proof invalid, repair `1-m^2` OPEN" -> "`BP_loc(n',1)` PROVED in the full-support sign-character layered class; full-support nonabelian separator proved with maximal `BP_loc(n',1)`".

---

## 1. Setting and inherited opening

The full-support layered sign-character model (earlier report; earlier report §1.1; earlier report §1) fixes a finite group `G` with a nontrivial homomorphism `chi:G->{0,1}`, `g=chi` (`Gmax=1`, `v=E_Haar chi^2=1`, mean `0`), `b=2^k>=2`, `n0>=2`, even `L0>=2n0+4`, `M=bL0`, `n'=bn0`, and `0<m<1`. On the 4D torus `Lambda_M^4` with direction-1 lines `l_{y,t}` (`y in (Z_M)^2`, `t in Z_M`):

1. On each time slice `t`, draw latent `tau_t in {+1,-1}` uniformly; conditional on `tau_t`, draw line holonomies `sigma_{y,t} in G` independently with density `q_{tau_t}(h)=(1+tau_t m chi(h))/|G|`; conditional on `sigma_{y,t}`, draw the `M` direction-1 links on each line i.i.d. Haar subject to product `sigma_{y,t}`. Other spatial links are i.i.d. Haar and time slices are independent.
2. Temporal links (direction 4) and directions 2,3 links are i.i.d. Haar independent of everything, with no temporal plaquette weights.

Any box `B` of side `<= M/2` meets each direction-1 line in a proper subset; therefore the `mu`-marginal of links in `B` is exactly product Haar. This is the product-Haar marginal used for the orthogonal basis expansion.

**Inherited erratum (earlier report).** earlier report Lemma 2.3 asserted `P_x phi=0` for odd matched-line sets and `||P_x phi||^2 <= m^4`. earlier report showed the correct transition kernel retains the non-hit line posterior mean `delta_out = E[tau_t | exterior non-hit line holonomies]`, giving per-mode `||P_x phi||^2 = m^2 E[delta_out^2]` for one matched line, which can exceed `m^4` (`1/10>1/16`). earlier report left the repair target `BP_loc(n', 1-m^2)` OPEN pending an "exterior-orthogonality audit". Here we carry out that audit and prove the maximal rate `1`.

## 2. Exact conditional expectation and matched-cube sparsity (`PROVED`)

Fix a local real function `f` supported in a box `B` of side `<= M/2`, and a cube translate `V_x` of side `n'` (`4<=n'<M/2`). Expand `f` in the product-Haar orthonormal basis of links in `B`: for each link `e`, either the constant `1` or a real Peter-Weyl matrix coefficient `sqrt(d_rho) rho_{ij}(U_e)`; for Z2-quotient sign purposes the only mode surviving against `chi` on an inside link is the one-dimensional representation `chi`. Write `f = sum_A c_A chi_A` for modes `chi_A = prod_{e in A} chi_e` with `A subset links(B)` (for nonabelian `G` the same argument applies matrix-element-wise; only the `chi` representation can contract with the kernel's `chi` factors).

Let `A` have nonempty support. Partition its intersection with `V_x` across the time slices `t` met by `V_x`. For slice `t`, let `H_t` be the `n'^2` direction-1 lines met by `V_x` (each meets `V_x` in a proper segment of `n'` links), and let `V_x` contain `n'` time slices. Averaging the interior links of `V_x` against the conditional density gives:

**Lemma 2.1 (exact phase/posterior formula).** `P_x chi_A = 0` unless for every slice `t`, the inside support `A cap links(V_x) cap slice t` is exactly the union of all `n'` inside links of a (possibly empty) subset `T_t subset H_t`, and every one of those links carries `chi`. In that matched case,
\[
P_x \chi_A = m^{\sum_t |T_t|}\;\prod_t \delta_t^{\,|T_t|\bmod 2}\;\chi(D_{T_t})\;\chi_{A\setminus V_x},
\]
where `D_l` is the product of the `M-n'` exterior links of hit line `l`, `D_{T_t} = prod_{l in T_t} D_l`, and
\[
\delta_t=\frac{O_{{\rm out},t}}{E_{{\rm out},t}},\qquad
E_{{\rm out},t}=\sum_{S\subset \text{non-hit lines of slice }t,\ |S|\ {\rm even}} m^{|S|}\prod_{l\in S}\chi(\sigma_l),\qquad
O_{{\rm out},t}=\sum_{|S|\ {\rm odd}} m^{|S|}\prod_{l\in S}\chi(\sigma_l).
\]
If `A cap V_x = empty`, then `P_x chi_A = chi_A`. In particular, for every matched mode,
\[
\|P_x\chi_A\|_2^2 = m^{2\sum_t |T_t|}\prod_t \mathbb{E}[\delta_t^{\,2(|T_t|\bmod 2)}]\;\le m^{2\sum_t|T_t|}\le m^2.
\]

*Proof.* Conditional on exterior links, the density of interior links relative to Haar factors over slices `t` in `V_x`; for slice `t`, summing `tau_t` gives
\[
\sum_{\tau_t=\pm1}\prod_{l\in H_t}\bigl(1+\tau_t m\chi(A_l)\chi(D_l)\bigr)\prod_{l\notin H_t}\bigl(1+\tau_t m\chi(\sigma_l)\bigr),
\]
where `A_l` is the product of the `n'` inside links of hit line `l` and `A_l D_l = sigma_l`. Integrating over interior Haar links kills every term except those where the mode uses `chi` on all `n'` inside links of the selected lines `T_t` (and `1` on every other inside link); the denominator is the all-`1` interior integral. The ratio is the displayed product over slices: each `T_t` contributes `m^{|T_t|}chi(D_{T_t})` and, when `|T_t|` is odd, the ratio of the `tau_t=-1` and `+1` non-hit sums is `delta_t`. Squaring uses that under the exterior marginal `chi(D_{T_t})` has modulus `1`, and `|delta_t|<=1`; the expectation of `delta_t^2` is the earlier report posterior second moment. ∎

**Lemma 2.2 (orthogonality of matched outputs).** For a fixed cube `V_x`, the functions `P_x chi_A`, over distinct matched basis modes `chi_A`, are pairwise orthogonal in `L^2(mu)`; more precisely, `P_x f = f_out^x + sum_{A matched} c_A P_x chi_A` with `f_out^x = sum_{A cap V_x=empty} c_A chi_A`, and the three groups are mutually orthogonal. Consequently
\[
\|P_x f\|_2^2=\|f_{\rm out}^x\|_2^2+\sum_{A\ {\rm matched}} |c_A|^2 \|P_x\chi_A\|_2^2 .
\]

*Proof.* Every link outside `V_x` on a hit line lies in a proper subset of its line (there are `M-n' > M/2` exterior links, and `B` has side `<=M/2`, so no basis mode supported in `B` can cover all exterior links of a hit line). By finite-group Haar conditioning, any proper subset of links of a line has the same law as unconditional i.i.d. Haar and is independent of the line product `sigma_l` and of `tau_t`; across lines and slices these proper-subset variables are product Haar. Also `delta_t` depends only on non-hit line holonomies `chi(sigma_l)`, which are independent of all proper-subset link variables in `B`. Hence:
- If `T_t != T'_t` for some slice, `chi(D_{T_t})` vs `chi(D_{T'_t})` differ on the full exterior segment of some hit line; the product has a nontrivial proper `chi`-character on that line, whose Haar integral is zero.
- If `T_t=T'_t` for all `t` but `chi_{A\setminus V_x} != chi_{A'\setminus V_x}`, product-Haar orthonormality on `B\setminus V_x` (a union of proper subsets of lines) gives zero; the `delta_t` factor is independent and bounded.
- Modes with `A cap V_x=empty` are supported on `B\setminus V_x`, proper subsets of lines; if they overlap a matched output on a hit line, they cannot cover the full exterior segment (side bound), so the same character orthogonality applies; two distinct outside modes are orthogonal by product Haar.
Finally `P_x` is an orthogonal projection and `f_out^x` is exterior-measurable, so `P_x f_out^x=f_out^x`. ∎

**Lemma 2.3 (diagonal second-moment identity and sparsity bound).** For every local `f` supported in `B` (side `<=M/2`),
\[
n'^4 E_{n'}(f)=\sum_A |c_A|^2\Bigl(\#\{x: A\cap V_x\ne\emptyset\}-\sum_{x\ {\rm matched\ to}\ A}\|P_x\chi_A\|_2^2\Bigr),
\]
and for every mode `chi_A` the parenthesized quantity is `>= n'^4`. Hence `E_{n'}(f) >= Var_mu(f)=sum_A |c_A|^2`.

*Proof.* For one cube, `P_x` is an orthogonal projection onto exterior-measurable functions; by Lemma 2.2,
\[
\|f-P_xf\|_2^2=\|f\|_2^2-\|P_xf\|_2^2
=\|f_{\rm in}^x\|_2^2-\sum_{A\ {\rm matched}}|c_A|^2\|P_x\chi_A\|_2^2,
\]
where `f_in^x` collects modes with `A cap V_x != empty`. Summing over all `M^4` cube translates `x` and using orthonormality `||f||^2=sum |c_A|^2` gives the identity. For a mode with no matched cube for any `x` (including single-link modes), the second term vanishes and `#inter >= n'^4` because every fixed link belongs to exactly `n'^4` cubes (indeed any nonempty `A` meets at least `n'^4` cubes). If `chi_A` is matched to at least one cube, then `A` contains all `n'` inside links of at least one hit direction-1 line for that cube, i.e. a consecutive `n'`-link segment on some line. A cube of side `n'` contains a link at longitudinal coordinate `i` for exactly `n'` longitudinal starts, so the union of cube-start sets over the `n'` links of that segment has longitudinal start range of size `2n'-1` and `n'` choices in each of the other three coordinates: `#inter >= (2n'-1)n'^3`. Any matched cube must align the longitudinal start with the fixed segment (at most one longitudinal start), leaving at most `n'` choices in each of the other three coordinates: `#matched <= n'^3`. By Lemma 2.1 each matched cube has `||P_x chi_A||^2 <= m^2`, so the total subtraction is `<= m^2 n'^3`. Since `n' >= 4` (indeed `n'>=2` suffices),
\[
(2n'-1)n'^3-n'^4=(n'-1)n'^3\ge n'^3>m^2 n'^3.
\]
Thus `#inter - savings > n'^4`. ∎

## 3. Main theorem and separator (`PROVED`)

**Theorem 3.1 (maximal fine-scale `BP_loc` for the full-support sign-character layered model).** In the setting of §1, for every finite group `G` with a nontrivial `chi:G->{0,1}`, every legal `b=2^k>=2`, `n0>=2`, even `L0>=2n0+4`, `M=bL0`, `n'=bn0`, and every `0<m<1`, the full-support layered measure `mu` satisfies
\[
E_{n'}(f)\ge \operatorname{Var}_\mu(f)\quad\text{for every local real }f\text{ supported in a box of side }\le M/2,
\]
equivalently `BP_loc(n',1)` holds, with contraction
\[
\|K^t f-\mu(f)\|_2\le (1-n'^4/M^4)^t\|f-\mu(f)\|_2\qquad(t\ge0),
\]
where `E_{n'}(f)=n'^{-4}\sum_x\mu((f-P_xf)^2)` and `K=M^{-4}\sum_x P_x`. The rate `1` is the maximal `varpi` and is attained by single-link basis modes (`E_{n'}(\chi_A)/Var=1`); the bound is strict for modes containing a full `n'`-link line segment.

*Proof.* Lemma 2.3 gives `E_{n'}>=Var`. For the chain contraction, `<f,(I-K)f> = (n'^4/M^4) E_{n'}(f) >= (n'^4/M^4) Var(f)`, so `||Kf-\mu(f)||^2 <= (1-n'^4/M^4)||f-\mu(f)||^2`; positivity/self-adjointness of `K` (averages of conditional expectations) gives the `t`-th power bound. Single-link modes have `#inter=n'^4` and no matched cube, giving equality. ∎

**Theorem 3.2 (full-support nonabelian separator with maximal `BP_loc`).** In the same model, every composite split `S(n',n0;C_A,C_B)` forces
\[
C_A\ge \frac{9}{16}m^2\frac{L_0}{n_0}
\]
(`=9L0/(64 n0)` at `m=1/2`), which diverges along `L0=2^j` with fixed `n0`; hence `(H2)_diag` fails, while `(H1) BP(n0,1)` holds, `E/FVC` hold (`D=0`, rank-one/reflection-positive time transfer), and `BP_loc(n',1)` holds by Theorem 3.1. Therefore
\[
\boxed{\ E+\mathrm{FVC}+(H1)+\mathrm{RP/rank\text{-}one\ transfer}+BP_{\rm loc}(n',1)\ \not\Rightarrow\ (H2)_{\rm diag}\ }
\]
in the full-support constrained pure-link class for every finite `G` with a nontrivial `Z2` quotient (nonabelian `S3,D8,S4` included). This strictly strengthens the earlier report statement by replacing its withdrawn `BP_loc(n',15/16)` hypothesis with the maximal `BP_loc(n',1)`, and it does so on the full-support sign-character family (not only the singular deterministic common-mode model of earlier report).

*Proof.* The `C_A` bound uses only the winding-line witness `f_4`, `Var(f_4)>=m^2`, and `E'_{n'}(f_4)<=16n0/(9L0)` (earlier report Thm 1; earlier report §4.3), independent of the phase bound. The other properties are earlier report/earlier report and Theorem 3.1. ∎

## 4. Ledger change, scope wall, and verification

- **Opening -> result -> ledger status.** Opening: earlier report refuted earlier report's `BP_loc(1-m^4)` proof and left `BP_loc(n',1-m^2)` OPEN. Result: exact posterior/phase formula + orthogonality + matched-cube sparsity prove `BP_loc(n',1)` and the full-support nonabelian `(H2)_diag` separator with maximal `BP_loc`. Ledger C18-L6 moves from "layered `BP_loc` hypothesis withdrawn / repair OPEN" to "full-support sign-character `BP_loc(n',1)` PROVED; full-support nonabelian separator PROVED"; C08-L2/L7 class-level status updated accordingly.
- **Scope wall.** This is a finite-group, finite-dimensional, constrained pure-link layered-model theorem (no temporal plaquettes, not a finite-beta 4D SU(2) Wilson Gibbs measure). It does not prove or refute actual-Wilson `E`, `(H1)`, `(H2)_diag`, `BP_loc`, `SC-W*`, `FT-W*`, mass gap, or Clay. For actual Wilson the missing input remains the isotropic finite-beta plaquette/temporal-spatial curvature coupling controlling wrapping/hidden holonomy modes.
- **Checks.** `checks.py` -> `checks.log`: **221 PASS / 0 FAIL** (pure Python 3 stdlib, exact `Fraction`, deterministic, reads no files). Sections: S0 constants and counting inequalities `savings<=m^2 n'^3<(n'-1)n'^3=excess` over rational grid `n'=2..11`; legal 4D geometry `n'>=4`, `K=M^2-n'^2>=240`; S1 exact posterior moments `E[delta^2]=1/4,2/5,29/56,124/205` for `K=1..4`, earlier report witness `1/10>1/16`, degenerate `K=1`, bounds over `K=1..8`; S2 `S3` sign homomorphism and exact proper-subset independence on `S3`/`Z2` lines; S3 brute-force exact reduced `M=4,n=2` line-slice conditional expectation verifying the phase/posterior formula, norm bound `<=m^2`, orthogonality of distinct `T` outputs, and `1/10` norm; S4 matched-cube counts and norm ceilings over rational `m`.
- **Inherited credits.** earlier report (layered model, `C_A` obstruction), earlier report (phase-selection attempt and separator), earlier report (exact erratum, posterior formula, `1/10>1/16` witness), earlier report (scope discipline on flat-support no-go). No external material used or copied.

**Final label ledger.** `PROVED`: Theorem 3.1 (`BP_loc(n',1)` full-support sign-character layered model), Theorem 3.2 (full-support nonabelian separator with maximal `BP_loc`), Lemma 2.1 exact formula, Lemma 2.2 orthogonality, Lemma 2.3 diagonal identity/sparsity bound, all exact checks (221 PASS). `COUNTEREXAMPLE`: inherited earlier report `m^4` per-mode bound refuted by earlier report witness `1/10>1/16` (reproduced). `OPEN`: actual 4D SU(2) Wilson `E`, `(H1)`, `(H2)_diag`, `BP_loc`, `SC-W*`, `FT-W*`, mass gap, Clay; extension to arbitrary real class functions beyond sign characters.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
