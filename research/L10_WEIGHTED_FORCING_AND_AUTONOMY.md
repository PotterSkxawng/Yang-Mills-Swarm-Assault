# Weighted forcing, coupling-rate asymptotic `(SI+)`, autonomy, and transient no-go for L10 / `(E1)`

**Scope:** existence-side L10/E1 tail-tube analysis. **Labels:** `PROVED` = exact algebra/analysis under displayed hypotheses; `PROVED-CONDITIONAL` = conditional on named Smith/Balaban readings; `NUMERICAL`; `COUNTEREXAMPLE` = stated model class only; `OPEN` = actual 4D SU(2) Wilson input. No statement below is an unconditional actual Wilson L10, existence, or mass-gap theorem.

## 0. Bottom line

1. **Unconditional literal L10 / `(E1)` / `(SI+)` for actual 4D SU(2) Wilson remains `OPEN`.** This report proves sharp abstract difference-equation criteria, a structural reduction of `(SI+)` to one-step autonomy, model-class no-go statements, and exact checks; it supplies no actual Wilson `B_eff`, `(SI+)`, or UV transfer.
2. **Sharp weighted-forcing theorem (`PROVED`).** For the forced CFN recursion `v_{k+1}=v_k-A-B/v_k+f_k+e_k` with `f_k=eta_k/v_k`, bounded partial sums `S_k=sum_{j<k} f_j` yield an exact comparison identity `w_k:=v_k-S_k`, `w_{k+1}=w_k-A-B/w_k+e_k+B S_k/(w_k v_k)`. Hence `|S_k|<=M` changes only the `O(v^{-2}(log v)^M)` remainder (constant `C_r' = 4 C_r kappa_M + 2|B|M`), preserving forward containment (`B<=B_L`), the two-sided normal-form window (`B=B_L`), and exit (`B>B_L`) with `C_h^dagger` enlarged by `O(M)`. This supersedes the description of bounded partial sums as the maximal harmless class: for a nonhomogeneous coefficient `c_{2,k}=c_2+eps_k` the exact scalar criterion is boundedness of the harmonic convolution `T_N^h(eps)=sum_{m=0}^{N-1} eps_{N-1-m}/(h+A m)`.
   - `eps_k=1/k` is harmless for the coarse window although `sum eps_k` diverges; more generally `eps_k=k^{-alpha}` (`alpha>0`) and any bounded-partial-sum sequence are harmless; `eps_k=1/(log k)^p` is harmless for `p>=1` (for `p=1` it shifts the terminal asymptote by a bounded constant), fatal for `p<1`; `eps_k=1/loglog k` is fatal; `eps_k=mu>0` produces a `(mu/A_L) log N` drift, violating every fixed two-sided window.
3. **Sharp coupling-decay asymptotic `(SI+)` (`PROVED` abstract).** If the tube-uniform defect obeys `|c_{2,k}(R)-c_2(R)|<=omega(v)` with `omega>=0` and `integral^infinity omega(v)/v dv < infinity` (e.g. `omega(v)=O(v^{-delta})`, `delta>0`, or `omega(v)=O((log v)^{-p})`, `p>1`), the coarse window and averaged bound survive; if `omega(v)=(log v)^{-p}`, `p<=1`, the accumulated forcing diverges (`p=1` like `log log N`, `p<1` like `(log N)^{1-p}`). For **literal pointwise `(E1)`** the sharp uniform coupling-rate threshold is `omega(v)=O((log v)^M/v)`; in particular `omega(v)=O(1/v)` (the asymptotic `(SI+)` of prior audits) suffices under the transient criterion, while `omega(v)=(log v)^{M+1}/v` fails.
4. **Autonomy reduction (`PROVED-CONDITIONAL` / structural bridge).** In the rescaled unit-lattice coordinates the step construction is the same map at every step (source lines: step-k objects written on the unit lattice; constants independent of step, depth, torus; increments depend on the history, not depth or torus). **If** the pure-background vertex/covariance functional is part of this single autonomous step, then `c_{2,k}(R)=c_2(R)` identically: `(SI+)` follows from autonomy plus the existing `(SI)` lock, with no new analytic estimate. The alternating-`N_k` and alternating-`theta_k` counterexamples necessarily change the step functional with `k` (non-autonomous). Actual Wilson `(SI+)` is `OPEN` only until the absence of an explicit `k` dependence in the pure-background functional is line-checked (and the named `(B5')/(O4c)` readings verified).
5. **Generic transient no-go for literal `(E1)` (`PROVED` in the model class).** With `c(delta)=B_eff+ell(delta)+Q(delta,delta)` and Gaussian orbit `delta_k^G=F^k delta_0`, literal fixed-`B` `(E1)` holds iff `c(delta_k^G)=B` for all `k`. In one dimension, for any analytic contraction `F(delta)=lambda delta+O(delta^2)` (`0<lambda<1`) and `delta_0!=0`, a nonzero polynomial `p(delta)=ell delta+Q delta^2` has `p(F^k delta_0)` eventually nonzero and sign-stable; hence nontrivial transient feedback automatically kills literal `(E1)` without parameter tuning. A higher-dimensional kernel caveat is explicit (`F=lambda I`, `delta_0=(1,1)`, `ell=(1,-1)` gives `ell(F^k delta_0)=0` although `ell!=0`).
6. **Erratum against prior CFN equation (`PROVED`).** For `c_{2,k}=c_2+eps_k` the extra term in `e_k:=v_{k+1}-v_k+A_L+B_eff/v_k` is `-eps_k/u_k`, not `+eps_k/u_k`. Absolute-value bounds are unchanged, but the sign determines the drift direction: positive `eps` decreases `v`, consistent with `B_eff>B_L` exit.
7. **Revised minimal package `L_min^forall`.** Exact `(SI+)` is sufficient but not necessary for the coarse window: the harmless class for coarse conclusions is characterized by bounded accumulated forcing (Theorem 1), containing bounded partial sums, `eps_k=1/k^alpha`, and the coupling-rate class of Theorem 2; pointwise `(E1)` has the much stricter fixed-step threshold of item 3 and item 5. The remaining actual-Wilson inputs are unchanged: `B_eff<=B_L` or `=B_L`, the one-step autonomy line-check, the Gaussian-orbit transient condition, and the named Smith/Balaban readings.

## 1. Setting and exact normal-form equation

Fix `A_L=c_G log L>0`, `B_L=c_* log L`, `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `B_L/A_L=17/(11 pi^2)`; `A_L(13)=0.9529069178957410...`, `B_L(13)=0.1492131059978967...`. Let `delta_k=R_k-R_*^G` and let `c(delta)=B_eff+ell(delta)+Q(delta,delta)` be the one-step coefficient on a tube `B_r`. Under the tail package `delta_{k+1}=F(delta_k)+Psi_k(delta_k)` with `Lip(F)<=rho<1`, `||Psi_k||<=C_psi/u_k`, and `a(delta)=-sum_{n>=0}[c(F^n delta)-B_eff]` (nonlinear iteration `F^n`), set `v_k=u_k+a(delta_k)/u_k`. The exact identity for a step-dependent coefficient `c_{2,k}=c+eps_k` is

```
u_{k+1} = u_k - A_L - [c(delta_k)+eps_k]/u_k + r_k,
v_{k+1}-v_k+A_L+B_eff/v_k = -eps_k/u_k + r_k + Delta a_k/u_k
      + a_{k+1}(u_k-u_{k+1})/(u_k u_{k+1}) - B_eff a_k/(u_k^2 v_k).        (1)
```

Here `Delta a_k=a(delta_{k+1})-a(F delta_k)`; `|Delta a_k|<=Lip(a) C_psi/u_k`. Thus (1) is the normal-form recursion

```
v_{k+1}=v_k-A_L-B_eff/v_k+f_k+e_k,   f_k=-eps_k/v_k,   |e_k|<=C_r v_k^{-2}(1+log v_k)^M (M=32),   (2)
```

up to `O(v_k^{-3})` from replacing `u_k` by `v_k` in the bounded forcing. Equation (1) proves the sign `-eps_k/u_k` (checked exactly over `Q`; prior `+` is an erratum).

## 2. Theorem 1: bounded accumulated forcing comparison (`PROVED`)

**Theorem 1.** Consider (2) on a tube `v_k>=h_0>0`, `0<=k<=N`, with `S_k:=sum_{j<k} f_j`, `S_0=0`. Assume `|S_k|<=M` and `w_k:=v_k-S_k` satisfies `w_k>=2M` (then `v_k>=w_k/2`). Then

```
w_{k+1}=w_k-A_L-B_eff/w_k+e_k+B_eff S_k/(w_k v_k),        (3)
|B_eff S_k/(w_k v_k)| <= 2|B_eff| M / w_k^2.               (4)
```

For `w_k>=U_*>0`, `v_k in [w_k/2,3w_k/2]` gives `v_k^{-2}<=4w_k^{-2}` and `(1+log v_k)^M <= (1+log(3/2))^M (1+log w_k)^M` (and lower comparability). Hence `w` obeys the same normal-form recursion with `B_eff` and remainder constant

```
C_r' := 4 C_r (1+log(3/2))^M + 2|B_eff| M.                 (5)
```

Consequently the normal-form barrier theorem applied to `w` gives, uniformly for `0<=k<=N`:
- if `B_eff<=B_L`, forward containment with terminal shift enlarged by `M`;
- if `B_eff=B_L`, a two-sided window with constant `C_h^dagger` enlarged by `M+O_h(M)`;
- if `B_eff>B_L`, tube exit;
and `|v_k-w_k|=|S_k|<=M`, so the same conclusions hold in the physical coordinate up to `M`.

*Proof.* Subtract `S_{k+1}=S_k+f_k` from `v_{k+1}=v_k-A_L-B_eff/v_k+f_k+e_k`; use `v_k=w_k+S_k`; (4) follows from `w_k v_k>=w_k^2/2`; (5) follows by summing the bounds. `PROVED` algebra/difference-equation; exact rational verification in `checks.py` S1 and nonlinear orbit verification in S3. The Fatou/barrier step is the standard normal-form theorem already audited in the L10 line.

**Consequence for `eps_k` independent of state.** With `f_k=-eps_k/v_k`, `S_N=-sum_{j<N} eps_j/v_j`. On a normal-form tube `v_j` is comparable to `h_0+A_L(N-j)` (up to fixed constants), so boundedness of `S_N` is equivalent, up to fixed constants, to boundedness of the harmonic convolution

```
T_N^{h_0}(eps) := sum_{m=0}^{N-1} eps_{N-1-m}/(h_0+A_L m).       (6)
```

Special exact classes (`PROVED`):
- **bounded partial sums:** if `|E_k|<=M_E`, `E_k=sum_{j<k} eps_j`, then summation by parts with monotone weights `1/v_j` gives `|S_N|<=2M_E/h_0`; this is harmless. Example: any zero-mean oscillatory `eps_k` with bounded partial sums.
- **divergent partial sums but harmless:** if `sup_{j>=J}|eps_j|<=C/log j` (for `j>=2`), split `j<N/2` and `j>=N/2`; the first sum is bounded by `sup|eps|/(cA_L)`, the second by `C log N/log(N/2)<=2C`, hence `S_N` is uniformly bounded. Thus `eps_k=1/k^alpha` (`alpha>0`, including harmonic `alpha=1`) and `eps_k=1/log k` are harmless for the coarse window even though their partial sums diverge. The exact closed form for `eps_k=1/(k+1)` and `h_0=A_L m`, `v_j=h_0+A_L(N-j)`, is `S_N=(1/[A_L(m+N+1)])(H_N+H_{m+N}-H_m)->0`, while `H_N->infinity`; exact `Fraction` check S2.
- **fatal positive classes:** if `eps_k=(log k)^{-p}` with `0<=p<1` (including constant `p=0`), and `eps_k>=0`, the tube upper comparability `v_{N-m}<=C(h_0+A_L m)` gives `|S_N|>=c sum_{m<=N/2} eps_{N-m}/(h_0+A_L m) >= c (log N)^{1-p}/A_L -> infinity`; for `p=1` it grows like `c log log N` only in the coupling-dependent case (Theorem 2), while step-index `eps_k=1/log k` gives a bounded constant shift `~1/A_L` (NUMERICAL S2: `1.0135,0.9853,0.9792,0.9778` at `N=100,1000,5000,20000`). For `eps_k=1/loglog k`, `|S_N|>=c log N/loglog N -> infinity` (`2.56 -> 4.00` by `N=20000` in S2). When `S_N->-infinity` (positive `eps`), comparison gives `v_N=w_N+S_N` with `w_N` window-bounded, so `|v_N-h_0|->infinity`: no fixed `C_h^dagger` two-sided window exists.

*Remark (sharp correction).* Prior wording called bounded partial sums the "maximal harmless weakening" for coarse conclusions. That is false: `eps_k=1/k` has divergent `sum eps_k` and is still coarse-harmless. The maximal scalar coarse criterion is (6); bounded partial sums is one sufficient subcase.

## 3. Theorem 2: coupling-rate asymptotic `(SI+)` (`PROVED` abstract)

Suppose `c_{2,k}(R)=c_2(R)+eps_k(R)` with tube bound `|eps_k(R)|<=omega(v_k)` (or `omega_k(R)<=omega(v_k)` uniformly in `k`) for a nonnegative function `omega`. Then the accumulated forcing in (2) is bounded independently of `N` iff

```
sum_{m>=0} omega(h_0+A_L m)/(h_0+A_L m) < infinity   <=>   integral_{v0}^{infinity} omega(v)/v dv < infinity    (7)
```

for fixed `h_0` (monotone `omega`; comparability constants absorbed). Consequences:
- `omega(v)=O(v^{-delta})` any `delta>0` satisfies (7);
- `omega(v)=(log v)^{-p}` satisfies (7) iff `p>1`; `p=1` gives divergence `log log V`, `p<1` divergence `(log V)^{1-p}/(1-p)`; `omega=1/loglog v` diverges; numerical checks S4 (`omega=(log v)^{-2}` tail decreases; `(log v)^{-1}`, `(log v)^{-1/2}`, `1/loglog v` tails diverge; exact integral identity checked).
- **pointwise `(E1)`:** if the Gaussian transient criterion `c(delta_k^G)=B` holds, the residual term from `eps_k` is `omega(u_k)/u_k`. Literal `(E1)` (remainder `C_*u_k^{-2}(1+log u_k)^M`) holds iff `omega(u_k)=O((log u_k)^M/u_k)`. Thus `omega(v)=O(1/v)` suffices (ratio `(log v/(1+log v))^M<=1`), while `omega(v)=(log v)^{M+1}/v` fails (`ratio=log v`; at `u=10^{100}`, `M=32`, ratio `2.00e2`, S5). Hence the asymptotic `(SI+)` of prior audits is sufficient for both coarse and pointwise conclusions, but substantially weaker coupling decay suffices for coarse conclusions alone.

## 4. Theorem 3: autonomy reduction of `(SI+)` (`PROVED-CONDITIONAL`, structural)

Read the printed step construction in the rescaled unit-lattice coordinates. The source states that step-`k` objects are written on the unit lattice; constants depend only on `G,L` and fixed localization/averaging parameters, not on step, depth, torus or coupling history; and the increments are defined in infinite volume and depend on the history `(g_0,...,g_k)` only, not on depth or torus. If the pure-background vertex/covariance functional `c_{2,k}` is obtained from the same one-step map `T` evaluated on the current inherited tail `R_k` (and current coupling `u_k`) with no explicit occurrence of `k`, then by definition

```
c_{2,k}(R)=c_2(R) for every k and every tube R.           (8)
```

Thus autonomy of the one-step map gives full step-homogeneity `(SI+)` with no extra analytic estimate; exact `(SI+)` reduces to the statement lock that the rescaled step map is autonomous (already implicit in the step-independent constants and unit-lattice formulation). The explicit `theta_k` and `N_k` counterexamples (step-alternating coefficients with identical `G_k,b_k,L`) necessarily have `T_k!=T`: they do not satisfy autonomy, so they do not contradict (8). Actual Wilson `(SI+)` remains `OPEN` only pending a line-by-line check that the pure-background functional has no explicit `k` dependence (and pending the named `(B5')/(O4c)` readings); label `PROVED-CONDITIONAL` on that autonomy reading, `OPEN` unconditionally.

## 5. Theorem 4: generic transient no-go for literal `(E1)` (`PROVED` model class)

Under Theorem T (`B_eff=c_2(R_*^G)`, `delta_k^G=F^k delta_0`), expansion around the Gaussian orbit gives

```
beta^B_{k+1}=A_L+c_2(R_k^G)/u_k+O(u_k^{-2}(1+log u_k)^M).   (9)
```

Since `u_k->infinity` at every fixed step along exact shooting, literal fixed-`B` `(E1)` holds iff `c(delta_k^G)=B` for all `k>=0`. Because `delta_k^G->0` and `c` is continuous, `B=B_eff` and `p(delta):=ell(delta)+Q(delta,delta)` must vanish on `{F^k delta_0}`.
- **Scalar analytic contraction.** Let `F:R->R` satisfy `F(delta)=lambda delta+O(delta^2)` with `0<lambda<1`, and `delta_0!=0`. If `p(delta)=ell delta+Q delta^2` is nonzero with lowest nonzero coefficient `a_m delta^m` (`m=1` or `2`), then `F^k(delta_0)=lambda^k delta_0(1+O(lambda^k))`, so `p(F^k delta_0)=a_m lambda^{km} delta_0^m(1+O(lambda^k))`, eventually nonzero and sign-stable. Hence literal `(E1)` with pure-Wilson initial data holds iff `p` vanishes identically on the scalar ball (`c` constant) or one starts centered (`delta_0=0`/`R_0=R_*^G`). No tuning of the transient can rescue nonzero feedback. Exact scalar checks S6 (`lambda=1/2, ell=1/3, Q=1/5`, residual ratio `2.37e22` at `k=5,u=10^{100},M=32`).
- **Higher-dimensional kernel caveat.** For `F=lambda I` on `R^2`, `delta_0=(1,1)`, `ell=(1,-1)`, `Q=0`, one has `ell(F^k delta_0)=0` for all `k` while `ell!=0`; so the scalar no-go needs a nondegenerate orbit/cyclic condition. The exact criterion is always `p(F^k delta_0)=0` for all `k` (checked S6).
- **Summable in step is still pointwise-fatal.** For step-index `eps_k=2^{-k}` (independent of `u`), at fixed `k` the physical residual ratio is `|eps_k|u_k/(1+log u_k)^M -> infinity`; at `k=10,u=10^{100},M=32`, log10 ratio `21.3386` (S5). In contrast, a coupling-dependent error `eps_k=O(1/u_k)` gives `O(1/u_k^2)`, harmless to literal `(E1)` under the transient criterion (Theorem 2).

## 6. Saturated `B_eff=B_L`, `L_min^forall`, and erratum

For the exact block-map class `R_{k+1}=R_k/2+1`, `R_0=0`, `R_*=2`, `c_2(R)=B_0+R`, `B_0=B_L-2`, one has `B_eff=c_2(R_*)=B_L`, `delta_k=-2^{1-k}`, `c_{2,k}=B_L-2^{1-k}`, primitive `a(delta)=-2delta` (`a(delta/2)-a(delta)=delta`), averaged offset sum `sum_{k<N}2^{1-k}=4(1-2^{-N})<4`; literal `(E1)` fails for every fixed `B` (S7 exact). This is the saturation example for the transient clause.

**Revised minimal package `L_min^forall` (`PROVED-CONDITIONAL` sufficiency; model-class necessity).** Replace `(L1+)` step-homogeneity by
- `(L1^forall)`: `beta_{k+1}^B=A_L+[c_2(R_k)+eps_k(R_k)]/u_k+r_k`, fixed quadratic `c_2`, `|r_k|<=C_ru_k^{-2}(1+log u_k)^M`, and one of: (a) bounded weighted forcing `sup_N|sum_{j<N}eps_j(R_j)/u_j|<infinity` (coarse window), (b) coupling-rate `|eps_k(R)|<=omega(u_k)` with `integral^infinity omega(v)/v dv<infinity` (coarse), (c) moving-bounded-coboundary representation (supplementary moving-coboundary analysis), or (d) pointwise `(E1)` threshold `sup|eps_k(R_k)|<=C(u_k)^{-1}(1+log u_k)^M` plus the Gaussian-orbit transient condition `c_2(R_k^G)=B` (or centering).
- `(L2+)`, `(L3)`, `(T)` as before.

Necessity: dropping `(L1^forall)` type conditions fails by `eps=mu` (log drift), `eps=1/loglog k` (drift), `eps=1/k` for pointwise `(E1)` (fails despite coarse-harmless), `eps=(log u)^{M+1}/u` for pointwise, and saturation `B_L-2^{1-k}` for `(T)`. Exact `(SI+)` is sufficient but not necessary for coarse conclusions; the precise obstruction is accumulated forcing, not failure of step-independence alone.

## 7. Dependency DAG, consumer bridge, and checks

```
Smith/Balaban structural readings (B1)-(B3)(d),(B5'),(O4b+),(O4c)[via (LOC2*)],
(F1-lin),(CH2) + (SI) [G,b,L lock] + Autonomy (Theorem 3) => c_2 step-homogeneous
  => Theorem T normal form with B_eff=c_2(R_*^G)
       + Theorem 1 (bounded accumulated forcing) => coarse containment/window/exit
       + Theorem 2 (coupling-rate integrability)  => coarse and pointwise thresholds
       + Theorem 4 (transient criterion)           => literal pointwise (E1) iff c_2(R_k^G)=B
       + L3 (B_eff <= B_L or =B_L)                 => actual Wilson tube/window (OPEN)
Remaining actual roots: R1 autonomy line-check / (SI+) printed lock; R2 named readings;
R3 compute/bound B_eff<=B_L or =B_L; R4 Gaussian-orbit transient constancy; R5 UV/IR seed E,
(I1),(I2), mass gap (independent, unchanged).
```

Consumer bridge: C16/B_eff computation is independent of Theorems 1-2 (they consume whatever `B_eff` is fixed by `c_2`); C18 Balaban/Smith print locks should include the autonomy line-check of Theorem 3; the moving-coboundary analysis supplies a complementary harmless class (c); the harmonic-convolution/comparison criterion (Theorem 1), coupling-rate threshold (Theorem 2), autonomy reduction (Theorem 3), and generic transient no-go (Theorem 4) are independent of it.

**Reproducible checks:** `python3 checks.py` (pure Python 3 stdlib, deterministic, reads no files) -> `checks_output.txt`, **47 PASS / 0 FAIL**, covering constants/T1 (`log10 u=29.793447`), exact comparison identity, exact closed forms for `1/k` and constant forcing, numeric convolution examples, actual nonlinear orbit comparison, coupling-decay sums/integrals, pointwise exponents/fixed-step ratio `21.3386`, scalar/kernel transient examples, saturated model, and sign erratum. All gauge statements remain `PROVED-CONDITIONAL` on named Smith/Balaban readings; actual 4D SU(2) Wilson L10/E1/mass gap remains `OPEN`.

## 8. Credits and licences

External credits are as recorded in the report synthesis without new fetching: Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification context only); an external public claim package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit, no mass gap); Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only; no gap); Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, Zenodo `24094979` (CC-BY-4.0; conditional, unrefereed source of audited Balaban/Smith readings); Balaban 1982/1984-88 DOI `10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0; 3D abelian Higgs only); S. Armstrong `balaban-lean`/`yang-mills-informalization` (Apache-2.0); Hairer et al. `humanise-yang-mills` (CC-BY-4.0); `arhancanli/yang-mills-mass-gap` (no licence, cite only; mass gap NOT proved); da Silva Jr Zenodo `25508176` (MIT; seed open); rStation papers (AI-generated, no explicit licence, cite only; not proof inputs). No unlicensed material was copied; all external claims are unrefereed context, not proof inputs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
