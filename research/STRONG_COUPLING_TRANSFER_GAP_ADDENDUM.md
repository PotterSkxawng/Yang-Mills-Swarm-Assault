# Unconditional Strong-Coupling Volume-Uniform Transfer Gap for 4D SU(2) Wilson Theory, Erratum to the Positive-Polymer Strong-Coupling Route, and Sharp Absolute-Bound Radius

**Scope.** Actual 4D SU(2) Wilson lattice gauge theory on finite periodic spatial tori `Lambda_L^3` (`L>=2`), isotropic row-to-row transfer operator `T_{L,beta}=D^{1/2}KD^{1/2}` restricted to gauge-invariant functions, and **strong coupling only** (`0<beta<beta_*≈0.0117`, e.g. `beta=1/100`). This is a partial result: it is not a weak-coupling or continuum mass-gap proof, not an all-coupling closure, and not a counterexample/kill. Continuum existence, uniqueness, Smith `E`, `(H2)`, `(H1)`, `BP_loc`, UV-OS, mass gap and Clay remain open.

## 1. Transfer operator, exact erratum, and signed polymer expansion

Let `Lambda_L=(Z/LZ)^3`, `N_e=N_p=3L^3`, `w_beta(g)=exp((beta/2)ReTr g)`, `D(U)=prod_p w_beta(U_p)`, `K(U,U')=prod_e w_beta(U_e(U'_e)^{-1})`, and `T=D^{1/2}KD^{1/2}` on `H_inv`. The eigenvalues satisfy `lambda_0>lambda_1>=...>=0`; set `gamma_T=1-lambda_1/lambda_0`, `Delta_T=-log(lambda_1/lambda_0)`.

**Erratum.** An earlier positive-polymer strong-coupling theorem wrote the finite-lattice partition function as `Z=sum_j prod_p w_{j_p} prod_e N_e(j)` with `N_e(j)=dim Inv(otimes_{p ni e}V_{j_p})>=0`. This factorization is false: link integrals do not reduce to a product of local dimensions. Exact counterexamples: the unit 3-cube boundary with spin `1/2` on all six faces has amplitude `1/16` (not `prod_e N_e=1`), and the explicit 28-plaquette cubical `RP^2` embedded in the 4D lattice has all-fundamental amplitude `-2^{-27}<0`, impossible for nonnegative per-support weights. In addition, the printed Kotecky-Preiss incompatibility sum omitted polymers adjacent to a single-plaquette polymer (closed-neighborhood factor `<=21`).

**Signed polymer decomposition (valid).** On the temporal-gauge cell complex of `Z_n=Tr(T^n)`, objects are spatial plaquettes and temporal bonds (`6L^3 n` objects); each spatial link variable is incident to `6` objects. Expanding weights in SU(2) characters gives a **signed** polymer gas `Z_n=c_0^{6L^3 n} sum_{compatible {P}} prod w(P)` with absolute bounds
`|w(P)| <= B(beta)^{|P|} <= A(beta)^{|P|}`, where
`B(beta)=sum_{m>=2} m^2 I_m(beta)/I_1(beta)` (from `|chi_j|<=2j+1`) and `A(beta)=sum_{m>=2} m^5 I_m(beta)/I_1(beta)`. Every nonzero polymer is **closed** (every touched link has degree `>=2`), so its incompatible-object closed neighborhood is at most `12|P|` (not `21|P|`). Support counting uses the exact degree-20 slot-tree generating function `U=x(1+U)^{19}`, `R=x(1+U)^{20}`, with radius `rho=18^{18}/19^{19}=0.019887796789...` and `sum_s N_s r^s <= u(1+u)` where `r=u/(1+u)^{19}`.

## 2. Unconditional small-coupling theorem

A self-contained tree-graph/Mayer branching proof (the Tutte/NBC inequality `|phi^T|<=#spanning trees` plus the rooted-tree induction) gives convergence of the signed polymer cluster expansion for scaled activity `B_act=z_0 B(beta)` iff `12 S(B_act e^alpha)<=alpha` for some `alpha>0`. Setting `r=B_act e^alpha`, this is equivalent to
`B_act <= B_* := sup_{u>0} u(1+u)^{-19} exp(-12u(1+u)) = 0.0118339889...`,
certified bracketed by `0.0118339845 < B_* < 0.0118348359`. The cylindrical finite-size bound `|log Z_n - n log lambda_0| <= C_L n z_0^{-n}` then yields `lambda_1/lambda_0 <= 1/z_0` with no quoted Osterwalder-Seiler, reflection positivity, or Kotecky-Preiss input.

**Theorem.** Let `beta_*` be the unique root of `B(beta_*)=B_*`; certified bracket `beta_* in (117/10000,59/5000)=(0.0117,0.0118)`. For every `L>=2` and every `0<beta<beta_*`,
```
lambda_1(T_{L,beta})/lambda_0(T_{L,beta}) <= B(beta)/B_*,
gamma_T(L,beta) >= 1 - B(beta)/B_*,      Delta_T(L,beta) >= log(B_*/B(beta)),
```
uniformly in `L`, on the full gauge-invariant sector `H_inv` (and hence on the neutral sector). In particular, at `beta=1/100` (inside the window):
```
B(1/100)=0.010037541562...,  z_0>=1.178972409...,
lambda_1/lambda_0 <= 0.848196269...,  gamma_T >= 0.151803730...,  Delta_T >= log(1.178972409...)>0.16.
```
At `beta=1/1250` one gets `z_0>=14.788043898...`, `gamma_T>=0.932377804...`, `Delta_T>=log(14.788043898...)>2.6`.

## 3. Sharpness and exact obstruction at `beta=0.1`

The supremum `B_*` is the exact threshold of the `12/20/B` absolute tree-graph bound: for any `beta` with `B(beta)>=B_*`, no positive scaling `z_0>=1` satisfies the induction. Moreover `B_*<=rho=0.019887796789...<0.02`, while exact Bessel enclosures give
```
B(1/10)=0.103790604809... > rho.
```
Thus at `beta=0.1` even the absolute support generating series `sum_s N_s B(beta)^s` diverges; no absolute polymer/Mayer convergence of this form is possible at `beta=0.1`. Reaching `beta=0.1` would require an absolute support growth radius at least `0.1038` (growth constant `<=9.63` vs slot-tree `50.28`). The window `beta=1/100` is reached; `beta=0.1` is obstructed for this absolute bound class.

## 4. Deterministic checks

A pure-Python standard-library exact `Fraction` check suite (positive Bessel series with geometric tails; alternating-series `exp(-x)` enclosures; exact slot-tree coefficients and radius; exact concavity enclosure of `B_*` via `L''<=-5`; corruption controls) reports **`SUMMARY PASS=39 FAIL=0`** (exit 0) for the optimized radius checks, and `63 PASS / 0 FAIL` for the preceding strong-coupling/erratum checks. All constants in the theorem are exact rational enclosures; no floating-point inequality is load-bearing.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
