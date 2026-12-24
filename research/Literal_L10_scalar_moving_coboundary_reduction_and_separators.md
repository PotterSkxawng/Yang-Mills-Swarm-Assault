# Literal L10, (E1), (SI+), Transients, and CFN: Adjudicated Moving-Coboundary Reduction, Sharp Constants, Separators, and Acyclic Dependency DAG

## Integrator card

- **Exact claims and labels:**
  1. `PROVED` (abstract difference-equation/model class): normalization-free moving-CFN theorem with bounded `a_k(0)`, unique coefficient `B`, and sharp constant `C_v=(16/9)[2^M(C_r+2C_\theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]` for `U_*>=max(3A,4C_a,1)`; two-scale extension with bounded leading primitive `E` has valid `C_v=4[2|B|(K+\Delta)+2K(C_a+C_c)+2^M(C_r+2C_\theta)]`.
  2. `PROVED` (abstract iff): scalar reduction - in the bounded-Lipschitz class a bounded moving coboundary for `(c_k,B)` exists iff the scalar constant terms satisfy bounded partial sums `(C_const)`; state-dependent quadratic/Lipschitz terms are an automatic coboundary; only `b_k=c_{2,k}(R_*^G)` can obstruct fixed-`B` CFN.
  3. `PROVED-CONDITIONAL` (on named Smith/Balaban readings): two-scale removal of the `b_k\equiv A_L` lock for forward containment/two-sided normal-form window under Smith's cumulative bound `|\sum_{j<n}(b_j-A_L)|<=E`; weighted-forcing comparison, coupling-rate criterion, and autonomy reduction.
  4. `PROVED / ERRATA`: normalization `a_k(0)=0` dropped; residual sign corrected; uniqueness error is not summable but `o(N)`; one-loop lock non-minimal for T1/T2; barrier `h_min=1467`; `k_*=0` at `M=32,u_0=200`; saturated offsets `2^{1-k}`, averaged constant `4/h`, minimax `1` including the limit.
  5. `PROVED` (exact model/testbed checks): six prior check suites rerun with **430 PASS / 0 FAIL**; independent adjudication `checks.py` **26 PASS / 0 FAIL**, including exact Gaussian mixed derivative `theta+NR+s` and saturated Gaussian orbit.
  6. `PROVED-COUNTEREXAMPLE` (model classes only): saturated `B_eff=B_L` transient has T2/window but fails physical `(E1)` for every fixed `B`; alternating `3/10,4/5` has moving CFN with `B=11/20` but fails pointwise `(E1)`; block-drift/harmonic convergence fail `(C_const)`; slow-forcing `alpha<1` exits while `alpha>=1` is coarse-bounded; `alpha=2` weighted-bounded without moving coboundary; tube-uniform `N_k` model defeats pointwise-at-origin convergence.
  7. `PROVED` (graph): consolidated 27-node/30-edge campaign dependency DAG is acyclic and no L10/CFN conclusion reaches `SeedE,I1,I2,UVTransfer,MassGap`; inherited 37-node/35-edge consumer DAG is acyclic with all required ancestry paths and no forbidden path.
  8. `OPEN` (actual 4D SU(2) Wilson): literal L10, `(E1)`, `(SI+)`/`(SI+)_as^{32}`/bounded moving coboundary, `B_eff<=B_L`/`=B_L`, Gaussian-orbit centering, named analytic readings, mass gap.
- **Scope:** exact abstract difference-equation/cohomology theorems, conditional transfers on explicitly named Smith/Balaban inputs, exact finite arithmetic/model-class checks and counterexamples. Nothing here is an actual 4D SU(2) Wilson proof, counterexample, top-tier/a candidate result, existence theorem, or mass-gap theorem.
- **Constants:** `c_G=11/(3\pi^2)`, `c_*=17/(3\pi^4)`, `gamma_2=c_*/c_G^2=51/121` exact, `A_L=c_G\log L`, `B_L=c_*\log L`, `B_L/A_L=17/(11\pi^2)`. `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`; `c_*\ne0.058` (difference `1.739\times10^{-4}`). `M=32` in the Smith route.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary:** The moving-coboundary CFN chain for literal L10 reduces exactly to a bounded-partial-sum condition on one scalar Wilson sequence, with sharp constants and model-class separators; all actual 4D Wilson inputs remain open.
- **Opening exploited:** six overlapping prior synthesis reports with different `C_v` constants, duplicate moving-CFN/scalar-reduction proofs, and unresolved normalization/sign/rate/transient errata; no new proof-lane reports were available, so the Chief ran a line-locked adjudication plus independent checks.
- **Ledger item moved:** adjudicated the eight campaign ledger items on literal L10/(E1) moving-CFN, scalar reduction, transients/separators, errata/minimal lemma, computational tests, and consumer DAG, with direct technical consolidation of the scalar reduction/frontiers, errata/minimal lemma, separators, and dependency DAG.

## 1. Setting and inherited targets

Take `G=SU(2)` fundamental, odd block factor `L>=13` (`L=3` illustrative), `u_k=g_k^{-2}=\beta_W=4x`, `u_{k+1}=u_k-\beta^B_{k+1}`. Write `R_*^G` for the two-loop reference, `\delta_k=R_k-R_*^G`, and the one-step expansion
```
\beta^B_{k+1}=A_L+c_k(\delta_k)/u_k+r_k,
c_k(\delta)=c_k(0)+\ell_k(\delta)+Q_k(\delta,\delta),\quad |r_k|<=C_r u_k^{-2}(1+\log u_k)^M.
```
Targets: `(T1)` forward containment under coefficient `B<=B_L`; `(T2)` two-sided normal-form window under `B=B_L` in the moving coordinate `v`; `(T3)` literal pointwise `(E1)` in physical `u`, strictly stronger than T1/T2 and requiring transient centering. Named inputs `(B1)-(B3)(d),(B5'),(F1-lin),(CH2),(O4a),(O4b+),(O4c)/(LOC2*)` on `R_*^G+B_r` remain conditional and unverified against print here.

## 2. Normalization-free moving-CFN theorem and constant hierarchy

Let `E` be a Banach space, `B_r` its closed `r`-ball, `F(0)=0`, `Lip(F)<=\rho<1`, `\delta_{k+1}=F_k(\delta_k)+\Psi_k(\delta_k)` with `\|\Psi_k\|<=C_\psi/u_k`, tube closure `\rho r+C_\psi/U_*<=r`, and `\delta_0\in B_r`. A bounded moving primitive for `(c_k,B)` means bounded Lipschitz `a_k` with `\sup_k|a_k(0)|<=C_a<\infty` (not `a_k(0)=0`) and
```
a_{k+1}(F_k\delta+\Psi_k(\delta))-a_k(\delta)=c_k(\delta)-B+\theta_k(\delta),
\quad |\theta_k(\delta)|<=C_\theta u_k^{-1}(1+\log u_k)^M.
```
Then `v_k=u_k+a_k(\delta_k)/u_k` obeys
```
v_{k+1}=v_k-A_L-B/v_k+e_k,\qquad |e_k|<=C_v v_k^{-2}(1+\log v_k)^M.
```
The sharpest proved constant (under the normalized margin `A-C_c/U_*-C_rU_*^{-2}(1+\log U_*)^M>=A/2` and `U_*>=max(3A,4C_a,1)`) is
```
C_v=(16/9)[2^M(C_r+2C_\theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a].
```
The inherited `4[6A(|B|+C_c+C_a)+2|B|C_a+2^M(C_r+4C_\theta)]` is valid but looser; at the rational test point `A=2/5,B=1/16,C_c=13/80,C_a=1/10,M=0`, the sharp constant is `478/675`, the inherited one `317/100`. The two-scale extension allows `b_k=A_L+\eta_k` with bounded primitive `\alpha_k` (`\alpha_{k+1}-\alpha_k=\eta_k`, `\sup|\alpha_k|<=E`), sets `v_k=u_k+\alpha_k+a_k(\delta_k)/u_k`, cancels `\eta_k` identically, and yields `C_v=4[2|B|(K+\Delta)+2K(C_a+C_c)+2^M(C_r+2C_\theta)]` with `K=A_L+2E+C_c+C_rU_*^{-2}(1+\log U_*)^M`, `\Delta=E+C_a`. This removes the lock `b_k\equiv A_L` for T1/T2 using Smith's cumulative bound `E<\infty`; the lock remains necessary only for raw fixed-coordinate `(E1)`.

**Uniqueness of `B`.** Two bounded primitives give `d_{k+1}(F_k\delta+\Psi_k\delta)-d_k(\delta)=(B-B')+(\theta'_k-\theta_k)`. At `\delta=0`, `d_{k+1}(0)-d_k(0)=(B-B')+O(u_k^{-1}(1+\log u_k)^M)`; along an exact-shooting band `u_k>=h+A_L(N-k)/2`, summing gives `d_N(0)-d_0(0)=N(B-B')+O((\log N)^{M+1})`. The error is `o(N)`, not summable, and the left side is bounded, so `B=B'`.

## 3. Exact scalar reduction, rate frontier, and forcing thresholds

**Theorem (scalar iff).** In the bounded-Lipschitz class (`C_0:=\sup_k|c_k(0)|<\infty`, `L_c:=\sup_k Lip(c_k)<\infty`), a bounded moving primitive for `(c_k,B)` exists for some `B` iff
```
(C_const)\qquad \sup_{N>=1}\Big|\sum_{j=0}^{N-1}(c_j(0)-B)\Big|=:M_0<\infty.
```
Then `B` is unique and equals the Cesaro mean `\lim_{N\to\infty}N^{-1}\sum_{j<N}c_j(0)`; with `\alpha_0=0`, `\alpha_{k+1}=\alpha_k+c_k(0)-B`, the canonical primitive is
```
a_k(\delta)=\alpha_k-\sum_{j>=0}\big[c_{k+j}(F^j\delta)-c_{k+j}(0)\big],
```
with `|a_k(\delta)|<=M_0+L_c r/(1-\rho)` and `Lip(a_k)<=L_c/(1-\rho)`. Under `(M1)-(M2)` the state-dependent difference is automatically absorbed by `a_k^*` with `|\theta_k^*|<=(L_c/(1-\rho))C_\psi/u_k`; hence only the scalar sequence `b_k=c_{2,k}(R_*^G)` can obstruct fixed-`B` CFN. Exact `(SI+)` gives stationary `a`; tube-uniform `(SI+)_as^{32}` is absorbed with `C_r\mapsto C_r+C_0`; neither is necessary for coarse T1/T2.

**Implication hierarchy (strict).**
```
(SI+) => (SI+)_as^{32} => bounded moving coboundary (H2)
      => weighted summability (H3) => T1/T2 (with B_1<=B_L or =B_L)
```
All reverse arrows fail in model classes: alternating `c_k(0)=3/10,4/5` is H2 (mean `B=11/20`, partial sums `0,-1/4,0,-1/4,...`) but not `(SI+)` and not pointwise `(E1)`; slow forcing `\alpha=2` is H3 but has no bounded moving coboundary; `\alpha=1/2` pointwise decays but exits; saturated `B_eff=B_L` satisfies `(SI+)`/T2 but not T3.

**Sharp rate.** A defect `C u_k^{-\alpha}(1+\log u_k)^\beta` divided by `u_k` is absorbable into `u_k^{-2}(1+\log u_k)^{32}` iff `\alpha>1`, or `\alpha=1,\beta<=32`. At `\alpha=1`, `\beta=32` ratio `=1`; `\beta=33` ratio `=1+\log u_k\to\infty` (`231.26` at `u=10^{100}`). `\alpha<1` fails eventually (`\alpha=1/2,\beta=0`: ratio log10 `-25.65` at `10^{100}` but `+59.12` at `10^{300}`); `\alpha=0` (including `2^{-k}`) fails at every fixed step (log10 residual `~21.34` at `k=10,u=10^{100},M=32`). Tube uniformity in `R` is essential: `c_{2,k}(R)=1/20+N_kR` with `N_even=7/20,N_odd=3/20` has `c_{2,k}(0)\equiv1/20` yet `B_eff(k)=2/5,1/5`.

**Weighted forcing and coupling rate.** For `\eps_k=(1+\log(k+e))^{-\alpha}`, weighted sum `S_N=\sum_{k<N}\eps_k/u_k` is uniformly bounded for `\alpha>=1` (containment/pinning with explicit factor `P=\exp(B/(U_*h)+B/A^2)`, window `[h-PM,h]`) and diverges like `(\log N)^{1-\alpha}` for `0<\alpha<1`, forcing exit. General coupling decay `|\eps_k(R)|<=\omega(u_k)` is coarse-harmless iff `\int^\infty\omega(v)/v\,dv<\infty` (`\omega=O(v^{-\delta})`, `\delta>0`, or `(\log v)^{-p}`, `p>1`), while literal `(E1)` needs the much stricter `\omega(v)=O((\log v)^M/v)`; `\omega=(\log v)^{M+1}/v` fails (ratio `\sim\log v`).

## 4. Transient control and exact model-class separators

Saturated model: `R_{k+1}=R_k/2+1`, `R_0=0`, `R_*=2`, `c_2(R)=B_L-2+R`. It has exact `(SI+)`, `B_eff=c_2(R_*)=B_L`, `\delta_k=-2^{1-k}`, `c_{2,k}=B_L-2^{1-k}` and stationary primitive `a(\delta)=-2\delta` (`a(\delta/2)-a(\delta)=\delta`). Therefore:
- T2 normal-form window and moving CFN hold with `B=B_L`;
- literal pointwise `(E1)` fails for every fixed `B`: `\inf_B\sup_k|c_{2,k}-B|=1` (the supremum includes the limit `k\to\infty`); at fixed early step residual ratio diverges (`log10=24.65` at `u=10^{100},M=32`);
- averaged bound is `\sum_{k<N}2^{1-k}=4(1-2^{-N})<4`, sharp `4/h` (not `2/h`);
- centering `R_0=R_*=2` gives `c_{2,k}\equiv B_L` and restores literal `(E1)` with `M=0`.
The exact Gaussian model `M(\theta,N,s)` with `r_x=1+(\theta+NR)a_x+b_{x+e}`, `t_x=s a_xb_{x+e}`, `W_{A,1}=\sum r_x\phi_x`, `W_{A,2}=\sum t_x\phi_x^2` has `F_2=\sum(t_x+\tfrac12 r_x^2)` and exact mixed derivative `\partial_{a_0}\partial_{b_e}F_2|_0=\theta+NR+s`. Fixing `\theta=B_L-3/10`, `N=1/4`, `s=1/20`, `R_*=1` yields a single fixed affine `c_2(1)=B_L` and pure-Wilson orbit `c_{2,k}=B_L-2^{-(k+2)}`, realizing the saturated obstruction inside an exact Gaussian class with `(SI+)` and `B_eff=B_L`. Generic scalar analytic-contraction no-go: for `F(\delta)=\lambda\delta+O(\delta^2)`, `0<\lambda<1`, nonzero polynomial `p(\delta)=\ell\delta+Q\delta^2` is eventually nonzero and sign-stable along `F^k\delta_0`, so literal `(E1)` fails without exact centering; in higher dimension the exact criterion is `p(F^k\delta_0)=0` for all `k` (kernel caveat: `F=\lambda I`, `\delta_0=(1,1)`, `\ell=(1,-1)`, `Q=0`).

Alternating model `c_k(0)=3/10` (even), `4/5` (odd): `a_k(\delta)=\alpha_k-\delta/2`, `\alpha_even=0`, `\alpha_odd=-1/4`, gives exact moving coboundary with `B=11/20`; partial sums bounded by `1/4`; pointwise physical residual fails for every fixed `B`. Block drift `+1` on lengths `4,8,16,...` and `-1` on equal following blocks has partial sums `4,8,16,32,...`, hence no bounded moving primitive for any `B`; harmonic `B_L+1/(k+2)` converges but partial sum at `N=128` is `4.440899>4`, so convergence alone is insufficient. Summable `2^{-k}` has bounded primitive `\alpha_k=2(1-2^{-k})`, `B=0` (moving CFN holds, raw fixed-coordinate `(E1)` fails).

## 5. Errata and minimal local lemma adjudication

1. **Normalization erratum:** prior definition `a_k(0)=0` is inconsistent with the alternating rescue (`a_odd(0)=-1/4`) and forces `c_k(0)=B+O(u_k^{-1}\log^M u_k)`; minimax gap `1/4` exceeds the tolerance (`log10 tol=-24.35` at `u=10^{100},M=32`). Repair: allow bounded `a_k(0)`; proof and constants unchanged.
2. **Sign erratum:** exact residual identity has `-r_k+\theta_k/u_{k+1}`, not `+r_k`; absolute bounds and all constants unchanged.
3. **Uniqueness wording erratum:** `O(u^{-1}(1+\log u)^M)` is not summable along depth (grows `\sim(\log N)^{M+1}`), but `o(N)` suffices for `B=B'`.
4. **Lock non-minimality:** `b_k\equiv A_L` is not needed for T1/T2; bounded leading primitive `\alpha_k` from Smith's cumulative bound suffices, enlarging terminal window additively by `E`. Lock is retained only for raw physical `(E1)`.
5. **Constant errata:** barrier `h_min=1467` supersedes 417 (`S_lo(1466)=0.25007386>1/4`, `S_hi(1467)=0.24997155<1/4`); `k_*=0` at `M=32,u_0=200` (not 55); saturated offsets `2^{1-k}` and averaged `4/h` (not `2^{-k}`, `2/h`); minimax `1` includes `k\to\infty`; `C_v` variants ordered as sharp stationary/moving `478/675 < 317/100` inherited and two-scale valid under `E`.

**Minimal local package (consolidated `L_min++/L_min^mov/L_min^red`).** On a localized Banach tail chart with ball `B_r`:
- `(L0*/L1/L1^0)` one-step expansion `\beta^B_{k+1}=A_L+c_k^0(\delta_k)/u_k+r_k` with uniform quadratic/Lipschitz `c_k^0`, remainder `|r_k|<=C_r u_k^{-2}(1+\log u_k)^{32}`; bounded leading cumulative `|\sum_{j<n}(b_j-A_L)|<=E` (or lock `b_k\equiv A_L` only for raw pointwise `(E1)`).
- `(L2)` contraction `\delta_{k+1}=F_k(\delta_k)+\Psi_k(\delta_k)`, `F_k(0)=0`, `Lip(F_k)<=\rho<1` in a fixed Banach norm, `\|\Psi_k\|<=C_\psi/u_k`, tube closure `\rho r+C_\psi/U_*<=r`, `\delta_0=R_0-R_*^G\in B_r`.
- `(L3/L3^\Sigma)` scalar condition: bounded partial sums `\sup_N|\sum_{k<N}(b_k^0-B_1)|<=M` (or bounded moving coboundary with bounded `a_k(0)`), `B_1` unique Cesaro mean; equivalent in the bounded-Lipschitz class.
- `(L4)` coefficient match `B_1<=B_L` (T1) or `B_1=B_L` (T2).
- `(T)` transient/centering `c_k(F^k\delta_0)=B` for all `k` (or `\delta_0=0`), required only for T3 raw physical `(E1)`.
Sufficiency is the theorems above plus the normal-form barrier lemmas; clause necessity has explicit model-class witnesses (block drift/harmonic for `(L3)`, Jordan tail for fixed-norm contraction, `q_t>=1` for generation, `1/k^\alpha` weights and `\alpha=1/2` for coupling-rate, free Gaussian `B_eff` for `(L4)`, saturated transient for `(T)`).

## 6. Verification and reproducible checks

From the campaign workspace, pure Python 3 stdlib, deterministic, no file reads:
```
python3 checks.py    # SUMMARY PASS=26 FAIL=0
```
Sections: S0 exact constants/ratios; S1 normalization erratum/minimax `1/4` and sharp-vs-inherited `C_v`; S2 alternating partial sums, summable/harmonic/block-drift witnesses, sharp rate boundary and slow crossover; S3 saturated transient sum/minimax, exact Gaussian mixed derivative `7/10`, saturated Gaussian orbit, alternating pointwise residual; S4 acyclic 27-node/30-edge DAG with no L10-to-mass-gap path and open-root check. In addition, the Chief directly reran all six prior check suites on 2026-12-23: **126 + 47 + 124 + 49 + 40 + 44 = 430 PASS / 0 FAIL**. These are exact rational/algebraic/model-class checks; finite float/Decimal displays are `NUMERICAL`, never gauge or 4D Wilson evidence.

## 7. Dependency DAG, consumer bridge, and scope

The consolidated campaign DAG has 27 nodes and 30 edges; it is acyclic, its five open roots (actual scalar sequence, actual `B_eff`, transient centering, print-locked readings, and formal-statement input) have no incoming L10/CFN edge, and no path from any L10/CFN conclusion (forward containment, two-sided normal-form window, raw `(E1)`, conditional or actual-Wilson CFN, moving CFN) reaches the seed estimate, the two independent inputs, UV transfer, or the mass-gap node. The inherited consumer contract DAG has 37 nodes/35 edges, is acyclic, contains all 12 required ancestry paths, and has no path from any L10/CFN conclusion to exact shooting, UV transfer, volume residual, the mass-gap seed estimate, the dilation defect, or OPE/Ward reconstruction.

Consumer contract: conditional on named Smith/Balaban readings, `(L0*)+(L1)+(L2)+(L3)+(L4)` gives T1/T2 via moving CFN and normal-form barrier; adding `(T)` gives T3. Consumers may not assume actual-Wilson `(SI+)`, `B_eff`, or T3 from T2 alone. **Remaining actual-Wilson roots, all OPEN:** scalar sequence `b_k^0=c_{2,k}^0(R_*^G)` and bounded partial sums; pinned Balaban determinant / actual `B_eff` and `B_eff<=B_L`/`=B_L`; Gaussian-orbit transient constancy; line-locked autonomy of the rescaled step map; print verification of named readings; and independent `E,(I1),(I2)`, UV transfer, mass gap. Next decisive work: enclose the actual Gaussian-determinant `B_eff`, compute `b_k^0` and `c_2(R_*^G-L^kR_*^G)` for `k=0,1` on the same pinned step, and line-lock the autonomy/reading inputs.

External credits are inherited from the cited prior synthesis and are background/comparators only, none closing L10 or the gap: Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, Zenodo 24094979 (CC-BY-4.0; conditional Hypothesis 10.16 open, unrefereed); Balaban 1982/1984-88 DOI `10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`; an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit or mass gap; all-orders MS-bar matching outside scope); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification context only); Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only); da Silva Jr Zenodo 25508176 (MIT); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0, 3D abelian Higgs only); Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); `scottnarmstrong/balaban-lean` / `yang-mills-informalization` (Apache-2.0); Hairer et al. `humanise-yang-mills` (CC-BY-4.0); `arhancanli/yang-mills-mass-gap` (no licence, cite only; mass gap not proved); rStation AI-generated preprints (no explicit licence, cite only, not proof inputs); KITP statements and Clay "Unsolved" background only. No unlicensed material was copied, and no external claim is treated as a proof input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
