# Non-extractability of the two-loop coefficient from Smith's printed remainder bound: holomorphic and kernel-class obstructions, and the exact missing two-loop expansion

## Integrator card

- **Exact claims / labels.**
  1. **Line-locked audit (`PROVED` source verdict).** The printed proof of Smith's Proposition 4.15 (`sec03.tex` SHA-256 `513bc045…bb5142`, lines 1161-1226) bounds the coupling increment by `|\beta(g)-b_k| <= ½(2R+1)^4 R^2 (3C_V g^3 + K_3 g^2 log^14(1/g)) + C_5 S_2 g^4` with `R=(8/\delta_1)log(1/g)` (lines 1214-1216), hence only `|\beta(g)-b_k|/g^2 <= C(1+log(1/g))^{20}` (eq. (DS1), line 727). It gives **no limit and no finite bound** for the ratio `(\beta(g)-b_k)/g^2`; the two-loop coefficient `c_{2,k}` is not extracted.
  2. **Holomorphic analytic-class obstruction (`PROVED` abstract; `COUNTEREXAMPLE` in the analytic estimate class used by the proof).** In the class of holomorphic families on the bidisc satisfying exactly the estimates used at the start of the proof (`|F_g|<=2M_0`, uniform convergence to `\tilde\ell`, `|\phi_g|<=2K_1 N_b^3 g^2` on the real square with `N_b<=g^{-1/8}`), the family `E_g(z)=g^2 q(g) z_1 z_2`, `q(g)=t^{14}\sin(\log t)`, `t=\log(1/g)` (for `g<=e^{-200}`), satisfies every such estimate yet `\partial_1\partial_2 E_g(0)/g^2 = t^{14}\sin(\log t)` has no limit and is unbounded (both signs infinitely often). Hence no argument from the displayed estimates alone can define `c_{2,k}`.
  3. **Kernel-class sharpness (`PROVED` abstract).** Inside the class of kernel pairs satisfying the two displayed estimates (1207) `|\Pi(g;x)-\Pi^Z(x)|<=3C_V g^3+K_3 g^2 log^{14}(1/g)` (`|x|<=R(g)`) and (1210) `|\Pi(g;x)|,|\Pi^Z(x)|<=C_5 e^{-\delta_1|x|}`, the printed exponent `20` is attained: the explicit box-supported kernel `D_g` below has second moment `\asymp g^2 \log^{20}(1/g)`. Thus the printed two inequalities are equivalent (in order) to an `O(g^2 log^{20})` bound and cannot yield an `o(g^2)` remainder.
  4. **Exact missing assertion `(2LKE)` (`OPEN` input, named).** The C12 one-step expansion needs a genuine two-loop kernel expansion `\beta^B_{k+1}=b_k+c_{2,k} g_k^2+O(g_k^4(1+\log(1/g_k))^M)` (equivalently `b_k+c_{2,k}/u_k+O(u_k^{-2}(1+\log u_k)^M)`). Claims 1-3 prove it is **not implied** by the printed estimates; it is an independent analytic input. When supplied (with step-uniform constants), it gives the `u`-dependent `(SI+)_{as}` form used by the C12 chain.
- **Scope:** line-locked source audit of the printed Smith text (CC-BY-4.0, Zenodo 24094979, unrefereed), exact abstract analysis, and explicit countermodels in the estimate classes actually used by the printed proof. The countermodels are **not** asserted to be Wilson block maps. No actual 4D SU(2) Wilson input is discharged: literal L10, `(E1)`, `(SI+)`/`(SI+)_{as}^{32}`, bounded moving coboundary, `B_eff<=B_L`/`=B_L`, transient centering, and mass gap remain `OPEN`. No toy-to-Wilson claim.
- **Constants:** `c_G=11/(3π^2)`, `c_*=17/(3π^4)`, `γ_2=c_*/c_G^2=51/121`, `A_L=c_G\log L`, `B_L=c_*\log L`; `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`. Printed estimate exponents: `K_2 N_b^3 g^2 log^2` → `K_3 g^2 log^{14}` with `K_3=K_2(4L^8c_\ell^4)^3` and `N_b<=4L^8c_\ell^4 log^4(1/g)`; `(2R+1)^4R^2=O(log^6)`; `14+6=20`. Countermodel exponents `14`, `20`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic; reads only `sec03.tex`, read-only; `SUMMARY PASS=59 FAIL=0`).
- **One-line public summary:** Smith's printed two-loop remainder bound is compatible with a non-existent, unbounded oscillatory two-loop coefficient; the exact additional two-loop kernel expansion `(2LKE)` required by the literal-L10 chain is isolated and named.
- **Opening exploited:** the unoccupied residual of the source-line verdict (`c_{2,k}` is not printed) and the campaign's `(SI+)`/`(SI+)_{as}^{32}` input: whether the printed estimate class itself can extract `(\beta(g)-b_k)/g^2`. Distinct from the autonomy/collapse lane, the `C_v` constants lane, the signed/multi-scale forcing lanes, and the computational testbeds.
- **Ledger item moved:** **C12-L1** - `(SI+)`/`(SI+)_{as}^{32}` actual-Wilson root sharpened: the two-loop coefficient is **not extractable from the printed Smith Proposition 4.15 estimates** (holomorphic countermodel + kernel-class `log^{20}` sharpness); the exact missing input `(2LKE)` is named. **C12-L5** - the printed exponent `20` is identified as the exact product `14+6` of the two-constants estimate (`2+3·4`) and the second-moment cut-off (`4+2`), not a two-loop remainder exponent. Actual 4D SU(2) Wilson items remain `OPEN`.

---

## 1. Question and setup

Smith's trajectory theorem (`sec03.tex:632-699`) is built from the coupling recursion `u_{k+1}=u_k-\beta^B_{k+1}(g_0,\dots,g_k)`, `u_k=g_k^{-2}` (`sec03.tex:112-119`). The only printed estimate on the increment is Proposition 4.15 / eq. (DS1) (`sec03.tex:726-728`):

```
|beta^B_{j+1}(g_0,...,g_j) - b_j| <= C_1 g_j^2 (1 + log(1/g_j))^20 ,    g_j <= gamma_B .        (DS1)
```

The C12 conditional chain for literal L10 / `(E1)` needs the one-step expansion (`(NF1)` / `(L1)`)

```
beta^B_{k+1} = b_k + c_k(delta_k)/u_k + r_k ,     |r_k| <= C_r u_k^{-2}(1 + log u_k)^M ,           (1.1)
```

i.e. a finite coefficient `c_k` of `1/u_k` and a remainder one full power of `g` smaller than (DS1). Writing `g = u^{-1/2}`, `log(1/g) = ½ log u`, the needed expansion is a two-loop kernel expansion

```
beta^B_{k+1} = b_k + c_{2,k} g_k^2 + O(g_k^4 (1 + log(1/g_k))^M) .                                     (2LKE)
```

The source verdicts of earlier report/earlier report and the sibling claim earlier report (autonomy/collapse) and earlier report (source/credit map) establish that `c_{2,k}` is not *printed* and that Smith's printed text attaches `k`-labels (`C^{(k)}`, `log Z^{(k)}`, `b_j`) without printing step equality. They do not decide whether the printed **analytic estimate class** is capable of yielding `c_{2,k}`. This report attacks that residual.

**Dictionary (unchanged).** `G=SU(2)` fundamental, odd block factor `L>=13`; `c_G=11/(3π^2)`, `c_*=17/(3π^4)`, `γ_2=c_*/c_G^2=51/121`, `A_L=c_G log L`, `B_L=c_* log L`; `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`. All Smith outputs are `QUOTE`/source-locked only (unrefereed text); model-class results are labelled abstract.

---

## 2. Line-locked audit of the printed estimate chain (`PROVED` source verdict)

Source: `the working archive/report-C-smith-audit/paper_src/gen/sec03.tex`, 4022 lines, SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142` (checked in `checks.py` S1).

| Line window | Printed content | Role |
|---|---|---|
| 719-736 | Proposition 4.9 (`s03:prop:increments`): (a) eq. (DS1) `|\beta^B_{j+1}-b_j| <= C_1 g_j^2(1+\log(1/g_j))^{20}`; (b) eq. (DS2) `|B_n-c_G n\log L|<=E`; (c) continuity | the only increment estimate |
| 1161-1168 | Proposition 4.15 (`s03:prop:twoloop`): `b_k=\lim_{g\to0+}\beta(g)` exists; equals the coefficient of the Gaussian factor `\log Z^{(k)}` alone; `C_1` independent of `k`, depth, torus, history | `b_k` is defined as the `g\to0` limit, not `c_{2,k}` |
| 1170-1192 | proof: `F_g(A)=E^{(k+1)}_T(U_A)-E^{(k+1)}_T(U_0)` bounded by `2M_0` on `\mathbb D_{r_0}`; `F_g\to\tilde\ell` uniformly on `\mathbb D_{r_0/2}`; `\varphi_g=F_g-\tilde\ell` obeys `|\varphi_g|<=4M_0` on `\mathbb D_{r_0/2}` and `|\varphi_g|<=2K_1N_b^3g^2` on the real square; Lemma `twoconst` gives eq. (torusPi): `|\Pi^{(T)}_{\mu\nu}(g;x)-\Pi^{(T),Z}_{\mu\nu}(x)|<=K_2N_b^3g^2\log^2(1/g)`, `K_2=576eK_1/r_0^2` | here `\Pi^{(T),Z}` is the coupling-free Gaussian-factor kernel; no `g^2` coefficient is extracted |
| 1199-1209 | `R(g)=(8/\delta_1)\log(1/g)`; torus side `\ell\in[\ell(g),L\ell(g)]`, `\ell(g)\le c_\ell\log(1/g)`; `N_b<=4L^8c_\ell^4\log^4(1/g)<=g^{-1/8}`, `e^{-\kappa_V\ell}<=g^3`; for `|x|<=R(g)`: `|\Pi_{\mu\nu}(g;x)-\Pi^Z_{\mu\nu}(x)|<=3C_Vg^3+K_3g^2\log^{14}(1/g)`, `K_3=K_2(4L^8c_\ell^4)^3` | log exponent `14=2+3\cdot4` |
| 1210-1219 | both kernels bounded by `C_5e^{-\delta_1|x|}`; splitting at `|x|=R(g)`: `|\beta(g)-\sum_x\Pi^Z_{\mu\nu}(x)x_\mu x_\nu| <= ½(2R+1)^4R^2(3C_Vg^3+K_3g^2\log^{14}(1/g)) + C_5S_2g^4`, `S_2=\sum_x|x|^2e^{-\delta_1|x|/2}`; "which is at most a constant times `g^2(1+\log(1/g))^{20}`"; define `b_k=\sum_x\Pi^Z_{\mu\nu}(x)x_\mu x_\nu` | log exponent `20=14+6`; only an upper bound |
| 1220-1225 | for `g\in(g_3,\gamma_{\rm B}]` use `|\beta(g)-b_k|<=D_0`; proves (DS1) and existence of the `b_k` limit | no statement at order `g^2` |

**Consequence 1 (what follows).** Dividing (DS1) by `g^2` gives only

```
|(\beta(g)-b_k)/g^2| <= C (1 + log(1/g))^{20} -> infinity .                                              (2.1)
```

This proves neither existence of `\lim_{g\to0+}(\beta(g)-b_k)/g^2` nor even boundedness of the ratio. Proposition 4.15 proves existence of the **zero-loop** limit `b_k` and a `g^2 log^{20}` **upper bound**; it says nothing about a coefficient of order `g^2`. (Equivalently, in `u`: `|\beta-b_k|<=C u^{-1}(1+½\log u)^{20}`; its ratio to the target remainder `u^{-2}(1+\log u)^M` is `u(1+½\log u)^{20}/(1+\log u)^M\to\infty`, so (DS1) is strictly larger than the target for every fixed `M`.)

**Logarithmic budget (`PROVED` arithmetic, checks S2).** The printed exponent is the exact product

```
14 = 2 + 3*4     : log^2 from eq. (torusPi)  x  N_b^3 ~ log^{12} from N_b <= 4L^8 c_l^4 log^4(1/g),
6  = 4 + 2       : (2R+1)^4 ~ log^4 sites in |x|_\infty <= R  x  R^2 ~ log^2 moment,
20 = 14 + 6      : final exponent of (DS1).
```

The `g^3` term contributes `g^3 R^6 = O(g^3 log^6) <= O(g^2 log^{20})`, and the tail `C_5S_2g^4 = O(g^4)`. So the excess over `o(g^2)` is driven entirely by the product `log^{14}` (two-constants lemma at torus side `\sim\log(1/g)`) times `\log^6` (second-moment summation cutoff). This identifies `M=20` as the printed **one-step upper-bound** exponent - not a two-loop remainder exponent.

---

## 3. Obstruction Theorem A: holomorphic analytic-class non-extractability (`PROVED` abstract; `COUNTEREXAMPLE` in the proof's estimate class)

**Theorem A.** Fix `r=1`, `M_0>0`, `K_1=1`. There is a family `{E_g}_{0<g<=e^{-200}}` of entire functions such that:
1. `|E_g(A)-E_g(0)|\le 2M_0` on the bidisc `\mathbb D_1=\{|z_1|,|z_2|<1\}` and `E_g\to 0` uniformly on compact subsets as `g\to0+`;
2. for every real `A\in(-1,1)^2`, `|E_g(A)|\le 2K_1 N_b(g)^3 g^2` with `N_b(g)=g^{-1/8}`;
3. yet `(\partial_1\partial_2E_g(0))/g^2` has no limit as `g\to0+` and is unbounded.

*Proof.* Let `t=\log(1/g)` (so `g=e^{-t}`, `t\to\infty` as `g\to0+`), and define

```
q(g) := t^{14} sin(log t) ,        E_g(z) := g^2 q(g) z_1 z_2 .
```

Then `\partial_1\partial_2 E_g(0)=g^2 q(g)` exactly (the bivariate polynomial identity `\partial_1\partial_2(z_1z_2)=1` is checked exactly in `checks.py` S3.1-S3.2). On `\mathbb D_1`: `|E_g|\le g^2 t^{14} = e^{-2t}t^{14}`, which tends to `0` as `t\to\infty`; hence (1) holds for `g` small (indeed for all `t\ge200`, `e^{-2t}t^{14}\le2M_0` for any `M_0>0`). On the real square: `|E_g(A)|\le e^{-2t}t^{14}`; the right side of (2) is `2g^{-3/8}g^2=2e^{-\frac{13}{8}t}`. The inequality `e^{-2t}t^{14}\le2e^{-\frac{13}{8}t}` is `h(t):=t^{14}e^{-\frac38 t}\le2`. Since `h'(t)=h(t)(14/t-3/8)` is negative for `t>112/3`, and `h(200)=200^{14}e^{-75}=0.4388...<2`, (2) holds for all `t\ge200` (i.e. `g\le e^{-200}`). Finally, along `t=e^n` (`n=10,11,...`), `q=t^{14}\sin(n)=e^{14n}\sin(n)`, which is unbounded and changes sign infinitely often (`\sin n` changes sign at least 6 times for `10\le n\le29`; `|q(e^{-e^{25}})|=e^{350}|\sin25|>10^{100}`). Hence the ratio has no limit. ∎

*Interpretation.* In the proof of Proposition 4.15 the estimates (1)-(2) are exactly what is known about `F_g-\tilde\ell` before the two-constants lemma (lines 1173-1186): holomorphy and a bidisc bound, plus a real-square `O(N_b^3g^2)` closeness. Theorem A shows that **no derivation using only those estimates can produce a two-loop limit**: the estimate class contains functions whose second background derivative has an arbitrary oscillatory `g^2 log^{14}(1/g)` term. The printed proof then adds the two-constants lemma, which yields only the upper bound `O(N_b^3g^2\log^2)=O(g^2\log^{14})`; dividing by `g^2` still leaves an unbounded `\log^{14}` factor. The obstruction is therefore structural, not an artifact of missing pages.

*Honest scope.* `E_g` is a holomorphic function on the bidisc, not asserted to arise from the Wilson fluctuation integral (B3)(b); Theorem A is a counterexample in the analytic estimate class used by the printed argument, not an actual-Wilson counterexample.

---

## 4. Obstruction Theorem B: kernel-class sharpness of the `log^{20}` loss (`PROVED` abstract)

**Theorem B.** Fix `\delta_1=1`, `C_5=10`, `K_3\ge1`, `C_V\ge0`. In the class of pairs of kernels `\Pi^Z,\Pi(g;\cdot):\mathbb Z^4\to\mathbb R` satisfying the two displayed bounds of the printed proof, namely

```
(A)  |\Pi(g;x)-\Pi^Z(x)| <= 3C_V g^3 + K_3 g^2 log^{14}(1/g)      for |x|_1 <= R(g)=8 log(1/g),
(B)  |\Pi(g;x)|, |\Pi^Z(x)| <= C_5 e^{-|x|_1}                     for all x in Z^4,
```

there is an explicit family with `|\beta(g)-b_k| \ge c\, g^2 \log^{20}(1/g)` (and `\beta(g)-b_k>0`) along `g\to0+`, where `\beta(g)=\sum_x\Pi_{\mu\nu}(g;x)x_\mu x_\nu`, `b_k=\sum_x\Pi^Z_{\mu\nu}(x)x_\mu x_\nu`. Hence the two displayed bounds are equivalent (in order of magnitude) to the printed `O(g^2\log^{20})` bound and cannot yield an `o(g^2)` estimate.

*Construction and proof.* Take `\Pi^Z\equiv0`. For `t=\log(1/g)\ge200` put

```
X(t) := log C_5 + 2t - 14 log t ,      m := floor(X(t)/4) ,      A_g := g^2 t^{14} = e^{-2t} t^{14} ,     S_g := {x in Z^4 : 1 <= x_1,x_2,x_3,x_4 <= m} ,
D_g(x) := A_g 1_{S_g}(x) ,             \Pi(g;x) := D_g(x) .
```

- `X(t)=2t-14\log t+\log10 > 8t?` No; we need `4m\le X(t)\le R=8t`: for `t\ge200`, `X(t)=2t-14\log t+\log10\in(0,8t)` and `4m\le X(t)`. On `S_g`, `|x|_1=\sum x_i\le4m\le X(t)`, so `C_5 e^{-|x|_1}\ge C_5 e^{-X(t)}=e^{-2t}t^{14}=A_g=|\Pi(g;x)|`; outside `S_g`, `\Pi(g;x)=0\le C_5e^{-|x|_1}`. Thus (B) holds. Also `|\Pi(g;x)-\Pi^Z(x)|\le A_g=g^2t^{14}\le K_3g^2t^{14}` and `|x|_1\le4m\le X(t)\le8t=R(g)`, so (A) holds (with `3C_Vg^3\ge0`).
- Second moment: with `\Sigma_m:=\sum_{j=1}^{m}j=m(m+1)/2` and using that all summands are positive,

```
\beta(g)-b_k = \sum_{x\in S_g} A_g x_1x_2 = A_g (\Sigma_m)^2 m^2
             >= A_g (m^2/2)^2 m^2 = A_g m^6/4 .
```

Since `m=\lfloor X(t)/4\rfloor\sim t/2`, `m^6\asymp t^6/64`, so `\beta(g)-b_k\ge c\, g^2 t^{14+6}=c\,g^2\log^{20}(1/g)` with an absolute `c>0` (at `t=200,400,800` the lower bound `(A_g/g^2)\Sigma_m^2m^2=t^{14}\Sigma_m^2m^2` has `\log_{10}=43.1,49.3,55.5`, `checks.py` S4). ∎

*Interpretation.* Theorems A and B together pin down the failure: (i) with holomorphic/analytic structure only, the second derivative ratio can fail to exist or stay bounded; (ii) with the two printed kernel bounds, the worst-case ratio is `\asymp\log^{20}(1/g)`. In neither case can `(\beta(g)-b_k)/g^2` be shown to possess a finite limit or an `o(1)` error. The printed exponent `20` is thus exactly the sharp upper-bound loss of this proof architecture.

---

## 5. The exact missing assertion `(2LKE)` and its relation to the C12 chain

**Definition `(2LKE)_{M,C}`.** There exist numbers/functions `c_{2,k}` (for each admitted history, or as a functional `c_{2,k}(\delta_k)` of the tube state) and `C<\infty` such that for all admitted histories with `g_k\le\gamma_{\rm B}`

```
|beta^B_{k+1}(g_0,...,g_k) - b_k - c_{2,k} g_k^2| <= C g_k^4 (1+log(1/g_k))^M .
```

Equivalently, with `u_k=g_k^{-2}` and `g_k^4=u_k^{-2}`, `\log(1/g_k)=½\log u_k`,

```
|beta^B_{k+1} - b_k - c_{2,k}/u_k| <= C u_k^{-2}(1+log u_k)^M .                                        (5.1)
```

**Proposition (elementary; `PROVED`).**
1. `(2LKE)_{M,C}` implies (5.1) (trivial substitution, checks S5).
2. The printed estimates do not imply `(2LKE)` for any `M,C`: Theorem A gives a holomorphic family satisfying the proof's hypotheses with no two-loop limit; Theorem B gives kernel pairs satisfying the printed kernel bounds with ratio `\ge c\log^{20}(1/g)`. In particular, `(2LKE)` is an **independent analytic input** not derivable from Proposition 4.15.
3. If `c_{2,k}\equiv c_2(\delta_k)` is independent of the history/torus and uniformly bounded, `(2LKE)` is exactly the one-step hypothesis `(L1)`/`(NF1)` used to define the scalar sequence `b_k^0=c_{2,k}(R_*^G)` and the effective coefficient `B_eff`; without `(2LKE)` that sequence is not defined from the printed bounds. With autonomy of the rescaled step (earlier report Theorem 3; earlier report; sibling earlier report lane) it gives the `u`-dependent `(SI+)_{as}^{M}` form `c_k(\delta;u)=c_2(\delta)+\varepsilon_k(\delta;u)`, `|\varepsilon_k|\le C_0u^{-1}(1+\log u)^M`, which collapses/handles as in earlier report/earlier report with `C_r'=C_r+C_0`.

*Placement relative to the ledger.* `(2LKE)` is precisely what C12-L1 needs before any `(SI+)`, scalar `b_k^0`, or `B_eff` discussion; the printed Smith route supplies only its zero-loop part `b_k` and the `O(g^2\log^{20})` bound. This is a sharpening, not a restatement, of "`c_{2,k}` is not printed": Theorems A-B show the printed estimates cannot even force existence/boundedness of `c_{2,k}`, and quantify the exact loss (`\log^{20}=` two-constants `14` + second-moment `6`).

**Formal remark (label `PROOF SKETCH WITH GAPS`; not used in any proof above).** In (B3)(b) (`sec03.tex:168-186`), `\mathbf E^{(k+1)}(g_k,U)=\log\int d\mu_{C^{(k)}(U)}(B)\mathbf 1_{S_{g_k}}\exp(g_k^{-2}V_U(g_kB)+W_U(g_kB))`. Since `V_U(z)=\sum_{n\ge3}V_n(z)` and `W_U(z)=\sum_{n\ge1}W_n(z)` (`W_U(0)=0`), formally `\mathbf E^{(k+1)}=g_kA_1(U)+g_k^2A_2(U)+O(g_k^3)` with `A_1=\mu(V_3+W_1)`, `A_2=\mu(V_4+W_2)+½\operatorname{Var}(V_3+W_1)`. The candidate two-loop coefficient would be (up to the `\log Z` term which gives `b_k`) the background second variation of `A_2` along `U_{k+1}(e^{iB})`; the printed `O(g^2\log^{20})` bound does not control this extraction uniformly in the number of bonds, the old action `\mathbf E_k` (which enters `W`), or the cutoff `\mathbf 1_{S_{g_k}}`. Turning this formal expansion into `(2LKE)` with uniform constants is exactly the missing analytic work.

---

## 6. Opening exploited -> result -> ledger status change

**Opening exploited.** earlier report/earlier report recorded that Smith's Proposition 4.15 prints only `O(g^2\log^{20})` and no `c_{2,k}`; earlier report/earlier report handle autonomy/collapse; earlier report Attack 1 routed the two-loop extraction as an unclaimed target. No prior report tested the printed estimate class itself.

**Result.** (i) Line-locked audit of the printed chain with exact budget `20=14+6`; (ii) Theorem A: holomorphic analytic-class countermodel showing `(\beta-b_k)/g^2` need not exist or be bounded; (iii) Theorem B: kernel-class sharpness showing the printed two bounds are equivalent to `\Theta(g^2\log^{20})` worst case; (iv) exact missing assertion `(2LKE)` named, its non-implication proved, its `u`-form and role for the C12 `(SI+)_{as}` chain stated. Labels: source audit `PROVED`; Theorems A/B `PROVED` abstract with `COUNTEREXAMPLE` in the stated analytic/kernel classes (not Wilson models); `(2LKE)` `OPEN`.

**Ledger status change.** C12-L1: sharpened - actual-Wilson `(SI+)`/`(SI+)_{as}^{32}`/bounded moving coboundary remain `OPEN`; the printed route is obstructed from extracting the two-loop coefficient (not merely silent), and the exact additional input `(2LKE)` is named. C12-L5: `M=20` identified as the exact printed upper-bound exponent `14+6`, not a two-loop remainder. C12-L8 consumers: any citation of Proposition 4.15 as supplying a two-loop coefficient/remainder must cite `(2LKE)` instead. Actual 4D SU(2) Wilson targets unchanged `OPEN`.

---

## 7. Reproducibility

`python3 the working archive/earlier report/checks.py` (pure Python 3 stdlib; deterministic; reads only `the working archive/report-C-smith-audit/paper_src/gen/sec03.tex`, read-only; writes `checks.log`) ends with `SUMMARY PASS=59 FAIL=0`. Sections:
- S0 constants and `g↔u` identity; S1 source line-locked tokens, SHA-256, label occurrences; S2 exact exponent budget (`14, 6, 20`, coefficient check at `t=200`);
- S3 holomorphic countermodel: exact polynomial derivative identities, real-square smallness `t^{14}e^{-3t/8}\le8` at `t=200`, monotone decay for `t>112/3`, sample bounds at `g=10^{-100},…,10^{-300}`, oscillation/growth, consistency with the two-constants upper bound;
- S4 kernel-class sharpness: `X(t)`, support and decay inequalities, exact log-space identity `e^{-X}=A_g/C_5`, explicit second-moment lower bound `t^{14}(\Sigma_m)^2m^2` with `\log_{10}` values `43.1, 49.3, 55.5` at `t=200,400,800`;
- S5 `u↔g` translation and `(2LKE)` implication; S6 negative/corruption controls.

All labels: `PROVED` = exact algebra/line-locked source; `COUNTEREXAMPLE` = explicit model in the stated analytic/kernel class; `NUMERICAL` = finite displays only; actual 4D SU(2) Wilson L10/`(E1)`/`(SI+)`/`B_eff`/transient/mass gap = `OPEN`.

## 8. Credits and scope

Primary source: A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap…*, Zenodo 24094979 (CC-BY-4.0; unrefereed), local TeX snapshot `the working archive/report-C-smith-audit/paper_src/gen/sec03.tex` (SHA-256 `513bc045…bb5142`, `smith.txt` hash matches `CHECKSUMS.txt`). Internal seeds: earlier report/276/277/284/286/289; earlier report/239; earlier report; report C12 LANES/LEDGER/DIRECTIVES/LIVE_LEDGER; sibling earlier report/239 claims read for non-duplication only. No external unlicensed material; no actual-Wilson claim; no Clay/mass-gap claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
