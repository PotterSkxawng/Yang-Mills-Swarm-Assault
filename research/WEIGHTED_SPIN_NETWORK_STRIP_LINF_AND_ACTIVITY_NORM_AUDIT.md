# Weighted spin-network norms: L-infinity dual-norm growth on planar strips and the activity-vs-log-density (CF)_SN audit

## Integrator card

- **Exact claims and labels.**
  1. **PROVED (finite-graph SU(2) spin-network norm theorem).** On the `1 x k` planar plaquette strip `P_k` (`F=k`, `V=2k+2`, `E=3k+1`, `chi=1`), for every fixed dimension `d>=2` let `e_i = chi_d(U_{f_i})` (`i=1..k`) be the `k` single-face spin-`(d-1)/2` orthonormal spin-network basis vectors and let `w_d>0` be a fixed face-local weight. Then the `L^infinity` dual norm `C_op(P_k;w) = sup_{||f||_inf<=1} sum_alpha w_alpha |<f,e_alpha>|` satisfies
     `C_op(P_k;w) >= (w_d/sqrt(3)) * k/sqrt(k+d-1)`.
     For canonical constant-1 `SU(2)` weights `w_d = c/d`, `c^2=(pi^2/6-1)^(-1)`, taking `d=2` gives `w_2>3/5` and the exact rational lower bound `C_op(P_k;w)^2 >= 3k^2/(25(k+1))` (unbounded, `~0.346 sqrt(k)` on the strip). For product-edge canonical weights the `d=2` state has weight `w_2^4>(3/5)^4=81/625`, giving `C_op(P_k;w)^2 >= 2187 k^2/(390625(k+1))`. This upgrades the inherited Hilbert-Schmidt-constant bound `C_w^2 >= k S` to the actual `L^infinity` dual norm needed to transfer `L^infinity`/KP smallness.
  2. **PROVED (support-normalized weighted Plancherel repair, exact constant 1).** If on every support `P` the weights are normalized by `sum_alpha w_{P,alpha}^2 <= 1`, then for every `w_P in H_P`, `sum_alpha w_{P,alpha}|<w_P,e_alpha>| <= ||w_P||_2 <= ||w_P||_inf`; hence the weighted connected-activity KP norm is `<=` the `L^infinity` connected-activity KP norm with the same exponent `a` and budget `theta_W` (no extra factor). More generally a uniform dual-norm bound `sup_P C_op(P,w) <= C` gives factor `C`.
  3. **ERRATUM / PROVED-CONDITIONAL (one-site norm specification).** The official polymer definition of `(CF)_SN` in the shared specification writes `e^{-W}=sum_Gamma prod_{P in Gamma} w^c(P)`, so `w^c` are polymer **activities** (`w=f/g-1` on one site). The inherited Q8/SU(2) counterexample and `Omega`-threshold chain instead bounds coefficients of the **log-density** `W=-log(f/g)`. The two readings are inequivalent:
     - **Activity reading (official):** the sharp same-budget criterion is `C_G(w)<=1` (no `Omega`). The published `c*=1/C_unw` table is correct and sharp; normalized uniform weights are safe for all six table groups (Z2 attains the boundary `C=1` safely). The unweighted Q8 counterexample (`a=1, eps=1/11, theta*=1/4`; also `a=5/2, eps=1/20, theta*=5/8`) and the SU(2) `phi=sign(cos theta)` counterexample survive under the activity norm with simpler exact certificates.
     - **Log-density reading:** the sharp criterion is `Omega C_G(w)<=1`, `Omega=atanh(1/(4e))/(1/(4e))≈1.002833881`; the inherited adapted-reference counterexample and `c*_RT=1/(Omega C_unw)` table are valid **for this reading only**. At the published `c*` for Q8, the inherited adapted-reference witness has `e^a ||w_pm||_{CF,c*}=e*eta≈0.249810<1/4=theta_W` under the activity norm (both parities satisfy the bound) while `e^a ||W_pm||_{CF,c*}>=e*(eta+eta^3/3)≈0.250513>1/4` under the log-density norm. The log-density reading does not by itself give `(CF)_SN => (UCA*)` without an extra cluster-expansion lemma.
     Consequently statements that the published `c*` table is not a same-budget threshold, that normalized uniform Z2 fails, or that the normalized canonical SU(2) `1/d` profile needs a `1/Omega` rescaling are valid only for the log-density reading, not for the official activity definition.
  4. **PROVED / audit (inherited constants).** Exact Q8 character-table and dual-norm computations (`C_unw=7/4`, `phi` norms `3/2`, Plancherel `3/4`), the even-irrep (`d` even only) superseded-constant correction (`pi/sqrt(24)` vs full `sqrt(pi^2/6-1)`), wrapping `17/32`, threshold identities, composite-budget witness, Mobius arithmetic, and recoupling `6j` signs/seam basis dependence are rechecked. Two printed decimals in the inherited strip script log are minor slips (`0.8030508...` vs true `0.8030778...`; `0.2868206...` vs true `0.2869202...`); all exact interval inequalities there remain valid.
- **Scope.** Finite planar strip graphs on `SU(2)`, finite-group Q8 and `SU(2)` one-site class-function model classes, and finite exact recoupling/constant audits. No actual 4D `SU(2)` Wilson estimate, counterexample, terminal-density `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, seed `E`, or mass gap is proved; all actual-Wilson targets remain `OPEN`.
- **Constants.** `C_op(P_k;w) >= (w_d/sqrt(3)) k/sqrt(k+d-1)`; canonical `d=2`: `w_2>3/5`, `C_op^2 >= 3k^2/(25(k+1))`; product-edge factor `>81/625`; Q8 `C_unw=7/4`, `c*=4/7`; `eta=919/10000`, `e*eta<1/4`, `e*(eta+eta^3/3)>1/4`; `Omega≈1.002833881`; full SU(2) sum `pi^2/6-1≈0.644934067`, even-`d` sum `pi^2/24≈0.411233517`.
- **Files.** `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY: PASS=117 FAIL=0`, pure Python 3 standard library, deterministic, no file reads, no network). Reproduce: `python3 checks.py > checks.log`.
- **One-line public summary.** The actual `L^infinity` dual weighted spin-network norm on `1 x k` strips grows at least like `c sqrt(k)` for fixed face-local or product-edge canonical weights, support-normalized weights repair the bound with constant 1, and the inherited Q8/SU(2) `(UCA*)` vs `(CF)_SN` counterexample and `Omega` threshold audit splits into two inequivalent readings (polymer activity vs log-density), with exact consequences for both.
- **Opening exploited.** (i) The inherited support-indexed spin-network weight note proved only growth of the Hilbert-Schmidt constant `C_w=(sum w_alpha^2)^(1/2)` on strips and verified its support-normalized repair only on toy vectors; (ii) the inherited Q8/`SU(2)` counterexample and `Omega`-threshold chain was built from the log-density `W=-log(f/g)` while the shared specification defines `(CF)_SN` on the connected polymer activities of `e^{-W}`; the common-specification note already distinguished these two readings.
- **Ledger item moved.** Actual-Wilson `(CF)_SN`, weighted spin-network norms, and recoupling positivity or a Q8/SU(2) counterexample: the strip obstruction is upgraded from the `L^2` constant to the `L^infinity` dual norm with an explicit `sqrt(k)` lower bound; the support-normalized repair is stated exactly; and the finite-model counterexample/threshold layer is corrected by splitting the sharp criteria `C_G(w)<=1` (activity, published `c*` table stands, Q8/SU(2) failures survive) versus `Omega C_G(w)<=1` (log-density, inherited `c*_RT` table). The actual-Wilson weighted `(CF)_SN` remains `OPEN` under both readings.

---

## 1. Weighted spin-network norms: `L^2` constant versus `L^infinity` dual norm

Let `G=SU(2)` with normalized Haar measure, `Gamma=(V,E)` a finite connected graph, and `H_Gamma=L^2(G^E)^G` the gauge-invariant subspace with an orthonormal spin-network basis `{e_alpha}`. For weights `w_alpha>=0` define

```
||W||_{w,1} := sum_alpha w_alpha |<W,e_alpha>|,
C_2(w)^2 := sum_alpha w_alpha^2,
C_op(Gamma,w) := sup_{||f||_inf <= 1} ||f||_{w,1}.
```

Cauchy-Schwarz plus Parseval gives

```
||W||_{w,1} <= C_2(w) ||W||_2 <= C_2(w) ||W||_inf.            (1)
```

`C_2(w)` is sharp for the `L^2` inequality (equality at coefficients proportional to `w`), but it is **not** the `L^infinity` operator norm `C_op`: the finite-group Q8 example already has `C_unw=7/4 < sqrt(m-1)=2`, and normalized weights give `7/8<1`. Thus a growing `C_2(w)` proves only that the Hilbert-Schmidt route (1) fails; it does not by itself prove that no better uniform `L^infinity` bound exists. The theorem below supplies the missing `L^infinity` dual-norm lower bound for face-local weights on strips.

---

## 2. Theorem 1: `L^infinity` dual-norm growth on the `1 x k` planar strip

### 2.1 Strip graph and single-face states

Let `P_k` be the planar strip of `k` unit squares `[i,i+1]x[0,1]` in a coordinate 2-plane of `Z^4`, with vertices `(i,y)`, `i=0..k`, `y in {0,1}`, horizontal edges `b_i,t_i` (`i=0..k-1`), vertical edges `v_i` (`i=0..k`), and faces `f_i=(b_i,v_{i+1},t_i,v_i)` oriented around the square. Then

```
V=2k+2, E=3k+1, F=k, chi=V-E+F=1,
```

`P_k` is connected, every edge lies in one or two faces, four vertices have degree 2 and `2(k-1)` have degree 3, and each face owns the two horizontal edges `b_i,t_i` that lie in no other face.

For each `d>=2` put `j=(d-1)/2` and define `e_{i,d}(U) := chi_d(U_{f_i})`, where `U_{f_i}` is the holonomy around face `f_i` and `chi_d(theta)=sin(d theta)/sin theta` is the `SU(2)` character of the spin-`j` irrep. As a spin-network basis vector, `e_{i,d}` has spin `j` on the four edges of face `i` and spin 0 on every other edge. At the four degree-2 vertices the two incident labels are equal (`j,j`), and at each degree-3 vertex the incident labels are `(j,0,j)`, which satisfy the `SU(2)` fusion rule (`|j-j|=0<=0<=2j` and parity `2j+0+2j` even). Every vertex intertwiner is unique, so `e_{i,d}` is a genuine orthonormal spin-network basis vector in `H_{P_k}`. For `i != i'`, choosing the horizontal edge `b_i` (or `b_{i'}`) that lies in only one of the two faces and integrating over its holonomy gives `<e_{i,d},e_{i',d}>=0`; hence `{e_{i,d}: i=1..k}` is an orthonormal set. This holds for every `k>=1` and `d>=2` (exact graph/state feasibility checked for `k=1..8`, `d=2..8`).

### 2.2 Character algebra and exact moments

`SU(2)` character multiplication gives, for `d>=2`,

```
chi_d^2 = chi_1 + chi_3 + ... + chi_{2d-1} = 1 + sum_{m=1}^{d-1} chi_{2m+1}.
```

(As polynomials in `t=2cos theta`, `chi_d=U_{d-1}(t/2)`; exact polynomial checks for `d=2..8`.) Define

```
S(U) := sum_{i=1}^k e_{i,d}(U)^2 = k + sum_{i=1}^k sum_{m=1}^{d-1} chi_{2m+1}(U_{f_i}).
```

Each nontrivial character is orthogonal to 1 and has `L^2` norm 1. For `i != i'`, every product `chi_{2m+1}(U_{f_i}) chi_{2n+1}(U_{f_{i'}})` has zero integral: integrate over the horizontal edge belonging only to face `f_i` (the other factor is independent of that edge), using `int_{SU(2)} chi_r(A g B) dg = int chi_r = 0` for `r>=3`. Therefore

```
int S dmu = k,        int S^2 dmu = k^2 + k(d-1).               (2)
```

### 2.3 Khintchine and interpolation lemmas (self-contained)

**Lemma 2.1 (Khintchine `L^1` bound).** For independent Rademacher signs `eps_i in {+-1}` and real functions `e_i` on a probability space, with `S=sum_i e_i^2`,

```
E_eps |sum_i eps_i e_i| >= sqrt(S/3)   pointwise.
```

*Proof.* Let `X=sum_i eps_i e_i`. Then `E X^2=S` and, by independence and `eps_i^2=1`, `E X^4 = sum_i e_i^4 + 6 sum_{i<j} e_i^2 e_j^2 = 3S^2 - 2 sum_i e_i^4 <= 3S^2`. Holder with exponents `(3/2,3)` gives `E X^2 = E(|X|^{2/3}|X|^{4/3}) <= (E|X|)^{2/3}(E|X|^4)^{1/3}`. Hence `E|X| >= (E X^2)^{3/2}/(E X^4)^{1/2} >= S^{3/2}/(sqrt(3) S)=sqrt(S/3)`. ∎

**Lemma 2.2 (interpolation for `Y=sqrt(S)`).** For `Y>=0` on a probability space, `(int Y^2)^{3/2} <= (int Y)(int Y^4)^{1/2}`. Hence `int Y >= (int Y^2)^{3/2}/(int Y^4)^{1/2}`.

*Proof.* `int Y^2 = int Y^{2/3} Y^{4/3} <= (int Y)^{2/3}(int Y^4)^{1/3}` by Holder with exponents `(3/2,3)`, then rearrange. ∎

### 2.4 Main strip bound

Apply Lemma 2.1 pointwise to `e_i=e_{i,d}` and integrate over Haar measure:

```
E_eps ||sum_i eps_i e_{i,d}||_1
  >= (1/sqrt(3)) int sqrt(S) dmu
  >= (1/sqrt(3)) * k^{3/2} / sqrt(k^2+k(d-1))
  = (1/sqrt(3)) * k / sqrt(k+d-1).
```

Therefore some sign pattern `eps in {+-1}^k` attains at least this value. Put `h=sum_i eps_i e_{i,d}` and `f=sign(h)` (with `f=0` where `h=0`); then `||f||_inf<=1` and, if each `e_{i,d}` carries face-local weight `w_d`,

```
sum_alpha w_alpha |<f,e_alpha>| >= w_d sum_i eps_i <f,e_{i,d}>
  = w_d int f h = w_d ||h||_1 >= (w_d/sqrt(3)) * k / sqrt(k+d-1).
```

Taking the supremum over `||f||_inf<=1` proves

```
C_op(P_k;w) >= (w_d/sqrt(3)) * k/sqrt(k+d-1).                    (3)
```

**Corollaries (exact rational certificates).**

1. **Canonical constant-1 face weights** `w_d=c/d`, `c^2=(pi^2/6-1)^(-1)`: since `pi^2/6-1<13/20` (certified by `pi<355/113`), `w_2^2=1/(4(pi^2/6-1))>5/13>9/25`, so `w_2>3/5`. With `d=2`, (3) gives
   `C_op(P_k;w)^2 >= 3k^2/(25(k+1))`. For `k=100,1000,10000` this exceeds `11,100,1000`, so `C_op` is unbounded on strips (and grows at least like `(sqrt(3)/5)sqrt(k)`).
2. **Product-edge canonical weights** (edge weight `1` for spin 0, `w_d=c/d` for spin `(d-1)/2`): the single-face state `e_{i,2}` has weight `w_2^4>(3/5)^4=81/625`, so (3) gives `C_op(P_k;w)^2 >= 2187 k^2/(390625(k+1))`, exceeding `49` already at `k=10000`.
3. **General fixed spin `d`** with `w_d>0`: `C_op(P_k;w) ~ (w_d/sqrt(3)) sqrt(k)` for fixed `d`; no support-independent `L^infinity` dual-norm constant exists for any fixed face-local weight on any fixed nontrivial spin.

**Scope of the obstruction.** Unbounded `C_op(P_k;w)` rules out any support-independent constant `C` in `weighted norm <= C * L^infinity KP norm`. It does not by itself assert divergence of the exponentially weighted KP sum `sum_k e^{a k} C_op(P_k) w_k` for every `a>0` (the strip bound is polynomial `sqrt(k)` in `k=|P_k|`); that sum can converge if `||w_{P_k}||_inf` decays exponentially. The exact repair in Section 3 removes the support-dependent constant entirely by normalizing weights per support.

---

## 3. Support-normalized repair (exact theorem)

Let `H_P` have orthonormal basis `{e_{P,alpha}}` and choose nonnegative weights with `sum_alpha w_{P,alpha}^2 <= 1` on each connected support `P`. For `w_P in H_P`,

```
sum_alpha w_{P,alpha}|<w_P,e_{P,alpha}>|
  <= (sum_alpha w_{P,alpha}^2)^{1/2} (sum_alpha |<w_P,e_{P,alpha}>|^2)^{1/2}
  <= ||w_P||_2 <= ||w_P||_inf.                                   (4)
```

Therefore the weighted connected-activity KP norm obeys

```
sup_x sum_{P containing x} e^{a|P|} sum_alpha w_{P,alpha}|<w^c_P,e_{P,alpha}>|
  <= sup_x sum_{P containing x} e^{a|P|} ||w^c_P||_inf.           (5)
```

The right side is the usual `L^infinity` connected-activity KP norm. Hence support-normalized weighted `(CF)_SN` with constant `<= theta_W` follows from the `L^infinity` connected-activity KP bound with the **same** `a, theta_W`; equality in Cauchy-Schwarz occurs at coefficients proportional to `w_{P,alpha}` (sharp in `L^2`). More generally, if a support family has `sup_P C_op(P,w)<=C`, the same argument gives factor `C` instead of 1. The repair requires the weights to be allowed to depend on `P`; it is a variant of the weighted norm, not a proof of the original unweighted `(CF)_SN` for actual Wilson.

---

## 4. Activity versus log-density in the one-site `(UCA*)`/`(CF)_SN` audit

### 4.1 Two inequivalent objects

The shared `(CF)_SN` specification uses the polymer expansion relative to a fixed reference measure `nu_0`,

```
e^{-W(U)} = sum_Gamma prod_{P in Gamma} w^c(P; U_P),             (6)
```

so `w^c` are the connected **polymer activities** of `e^{-W}=rho/nu_0`; on a one-site model with reference density `g` and density `f`, `w=f/g-1` (and on one support `w^c=w`). The full `(CF)_SN` norm bounds the absolute sum of the spin-network/character coefficients of `w^c(P)` with KP weight `e^{a|P|}`. The common-specification note explicitly distinguishes this definitional reading from a second reading that bounds coefficients of the log-density `W=-log(f/g)`; the implication to `(UCA*)` is immediate in the first (take `w_* = w_0 + w^c`) and needs a separate cluster-expansion lemma in the second.

Both the inherited Q8/`SU(2)` counterexample and the later `Omega` threshold correction were computed with `W=-log(f/g)` while being stated for `(CF)_SN`. We now separate the two one-site norms and give the exact sharp criteria.

Let `G` be a finite group or `SU(2)`, `g>0` normalized, `f>0` normalized, `w=f/g-1`, `W=-log(f/g)`, and for weights `w_rho` on nontrivial irreps put

```
||F||_{CF,w} := sum_{rho != 1} w_rho |a_rho(F)|,
C_G(w) := sup { ||F||_{CF,w} : sup |F| <= 1 }.
```

On a one-site model the KP clause controls `sup|w|` (`e^a sup|w| <= theta_W`); `(CF)_SN` in the activity reading requires `e^a ||w||_{CF,w} <= theta_W`, and in the log-density reading requires `e^a ||W||_{CF,w} <= theta_W`.

### 4.2 Theorem 2A: activity reading sharp criterion `C_G(w)<=1`

**Claim.** In the one-site model with `(CF)_SN` defined on the polymer activity `w`, the uniform same-budget transfer `(UCA*) => (CF)_SN` holds for all `a>0` and `theta_W`, `theta_0` with `theta_0+theta_W<=theta_*<=a/4` iff `C_G(w)<=1`.

*Proof.* For fixed weights, `F -> ||F||_{CF,w}` is a convex function of the class-function values (a sum of absolute values of linear functionals), so on the box `{sup|F|<=eps}` its maximum is attained at a vertex `eps h`, `h in {+-1}^classes`, and equals `eps C_G(w)`. Thus `e^a sup|w|<=theta_W` implies `e^a ||w||_{CF,w} <= C_G(w) theta_W`, proving sufficiency of `C_G(w)<=1`. At `C_G(w)=1` equality is attained for `w=eps h`, `eps=e^{-a}theta_W`. Conversely, if `C_G(w)>1`, choose a sign vertex `h` with `c_h:=||h||_{CF,w}>1`. Since `h` takes both signs and is nonconstant, define the adapted positive normalized reference `g=1/(2 mu(h=+1))` where `h=+1` and `g=1/(2 mu(h=-1))` where `h=-1`; then `mu(g)=1` and `mu(gh)=0`. Choose `eps` with `theta_W e^{-a}/c_h < eps < theta_W e^{-a}` (possible as `c_h>1`, and `eps<e^{-a}a/4<=1/(4e)<1`). Then `f_pm=g(1+-eps h)` are positive normalized, `w_pm=+-eps h`, `e^a sup|w_pm|=e^a eps<theta_W` (KP holds), but `e^a||w_pm||_{CF,w}=e^a eps c_h>theta_W`, so `(CF)_SN` fails. ∎

**Consequences.** The published `c*=1/C_unw` table is exactly the sharp same-budget threshold in the activity reading. For all six table groups normalized uniform weights have `C_norm=C_unw/sqrt(m-1)<=1` (Q8/D4 `7/8`, S3/Z3 `4/3/sqrt(2)`, Z4 `3/2/sqrt(3)`, Z2 `=1` boundary with equality, not failure). On `SU(2)` the inherited theorem that `C_SU2(w)<infinity` iff `w in l^2` with `||w||_2/pi <= C_SU2(w) <= ||w||_2` applies verbatim to activities; the sharp same-budget criterion is `C_SU2(w)<=1` (no `Omega`). In particular the canonical normalized `w_d=c/d`, `c^2=(pi^2/6-1)^(-1)`, has `||w||_2=1`, hence `C_SU2(w)<=1` and is safe at the boundary; no `1/Omega` rescaling is needed in the activity reading.

### 4.3 Theorem 2B: log-density reading sharp criterion `Omega C_G(w)<=1`

If `(CF)_SN` is defined on `W=-log(1+w)`, then `sup|w|<=eps` implies `W` lies in a box of half-width `atanh(eps)` plus a constant, so `||W||_{CF,w}<=atanh(eps)C_G(w)`. Since `atanh(eps)/eps` is increasing on `(0,1)` and `eps<=e^{-a}a/4<=1/(4e)`, the factor is bounded by `Omega=atanh(1/(4e))/(1/(4e))≈1.002833881`, giving sufficiency of `Omega C_G(w)<=1`. The adapted-reference construction with `eps` close to `1/(4e)` proves sharpness; at `Omega C=1` equality is attained with `eps=1/(4e)`, `a=1`, `theta_W=1/4`. For finite groups this yields `c*_RT=1/(Omega C_unw)`; the inherited six-group table and its Z2 failure at normalized `w=1` are correct **for the log-density norm**. `Omega` is a conversion factor between `atanh(w)` and `w`, not a correction to the activity threshold.

### 4.4 Exact Q8/SU(2) table

All entries are one-site model-class computations (not actual 4D Wilson).

| model / parameters | activity reading `e^a||w||_{CF,w}` vs `theta_W` | log-density reading `e^a||W||_{CF,w}` vs `theta_W` |
|---|---|---|---|
| Q8 `phi=(-1,1,-1,0,1)`, `a=1, eps=1/11, theta*=1/4`, unweighted | `3e/22≈0.370675 > 1/4`: **fails** (both parities) | `W_+-W_-=-L phi`, `L=log(6/5)>9/50`; difference norm `3L/2>27/100 > 5/27 > 1/(2e)` (upper `2 theta_W e^{-a}`): fails |
| Q8 same, `a=5/2, eps=1/20, theta*=5/8` | `3e^{5/2}/40≈0.913687 > 5/8`: **fails** | `L=log(21/19)>1/10`, lower `>3/20` vs upper `(5/4)e^{-5/2}<3/20`: fails |
| SU(2) `phi=sign(cos theta)`, `a=5/2, eps=1/20, theta*=5/8`, unweighted | unweighted character `l^1=infty`; first two modes give `e^{5/2} S_2/20 >5/8`: **fails** | inherited 7-mode certificate `L S_7>1/(2e)`: fails |
| Q8 adapted `h*=(1,-1,1,1,-1)`, `g=(4/5 on +,4/3 on -)`, `eta=919/10000`, `a=1, theta_W=theta*=1/4`, `c*=4/7` | `||w_+-||_{CF,c*}=eta`, `e*eta≈0.249810<1/4`: **both parities PASS** | `||W_+-||_{CF,c*}=atanh(eta)`, `e*atanh(eta)>=e(eta+eta^3/3)≈0.250513>1/4`: fails |
| Z2 normalized uniform `w=1`, `a=1, theta=1/4`, `eps=1/(4e)` | `C=1`, `e*eps=1/4`: **boundary equality, safe** | `e atanh(eps)>e eps=1/4`: fails |

For the Q8 adapted witness, `g>0`, `mean(g)=1`, `mean(g h*)=0`, `f_pm=g(1+-eta h*)` are positive normalized, and the activity is `w_pm=+-eta h*`. Since `c*||h*||_{CF,1}=(4/7)(7/4)=1`, the activity norm is exactly `eta`, so both activity bounds hold strictly (`e*eta<1/4`, certified with `e<2.72`). Under the log-density norm, `-log(1+eta h*)=c-atanh(eta)h*` on the two signs `h*=+-1`, giving norm `atanh(eta)` at `c*`; the certified lower bound `atanh(x)>x+x^3/3` and `e>2.718` give `e*(eta+eta^3/3)>1/4`. Thus this adapted witness is **not** a counterexample under the activity reading; it is a counterexample only under the log-density reading.

### 4.5 Why the unweighted failures survive in the activity reading

The original conclusion `(UCA*) does not imply unweighted (CF)_SN` survives for the one-site model classes, with shorter direct certificates:

- **Q8:** for `phi=(-1,1,-1,0,1)`, `mean(phi)=0`, `sup|phi|=1`, unweighted `||phi||_{CF,1}=3/2` and Plancherel `3/4` (exact recomputation). With `f_pm=1+-eps phi`, activity `w_pm=+-eps phi`. At `a=1,eps=1/11,theta*=1/4`, `e^1 sup|w_pm|=e/11≈0.24712<1/4` while `e^1||w_pm||_{CF,1}=3e/22≈0.37067>1/4`; both parities fail the activity `(CF)_SN` bound. At the earlier `a=5/2,eps=1/20,theta*=5/8`, `e^{5/2}/20<5/8` while `3e^{5/2}/40>5/8` (certified by `e^5<625/4` and `e^5>625/9`).
- **SU(2):** `phi(theta)=sign(cos theta)` has exact even coefficients `a_{2k}=8(-1)^{k-1}k/((4k^2-1)pi)` and odd coefficients zero; unweighted activity norm is infinite. Already the first two modes give `S_2=56/(15pi)` and `e^{5/2}(1/20)S_2>5/8` (rational certificate with `e>2.718`, `pi<355/113`).

### 4.6 What remains conditional

The activity reading's sharp criterion `C_G(w)<=1` is a theorem about the one-site class-function model. It does not construct an actual-Wilson terminal density or prove actual-Wilson weighted `(CF)_SN`; the kernel `C_G(w)` for full spin networks (matrix coefficients, multiplicity `d^2`) is outside this class-function statement and is tracked by the parallel character-basis lane. Conversely the log-density results are correct for the log-density object but need the extra cluster-expansion lemma before they bound the polymer activities used in `(UCA*)`. Both actual-Wilson targets remain `OPEN`.

---

## 5. Checks, inherited constants, and errata

`checks.py` (pure Python 3 standard library, deterministic, no file reads) passes `117/117`:

- **Section 0:** certified rational brackets `2.718<e<2.72`, `333/106<pi<355/113`, `e^5` bounds.
- **Sections A-B:** Q8 character orthogonality (all 25 pairs), `phi` coefficients `(0,-1/2,0,1/2,-1/2)`, `l^1=3/2`, Plancherel `3/4`, dual formula and class-vertex enumeration `C_unw=7/4`, extremal `h*`, sharp `c*=4/7`, all exact counterexample inequalities, `SU(2)` coefficient formula `d=2..61`, `chi_d^2` decompositions, adapted-reference identities and the activity-PASS/log-FAIL contrast, Z2 boundary, and six-group normalized-weight inequality.
- **Section C:** strip counts/connectivity/degrees/unique edges `k=1..12`, single-face state fusion feasibility and distinctness `k=1..8,d=2..8`, exact polynomial identity `chi_d^2=1+chi_3+...+chi_{2d-1}` `d=2..8`, Gram check of `int S=k`, `int S^2=k^2+k(d-1)`, Rademacher fourth-moment identity, canonical `w_2>3/5`, exact rational dual-norm lower bounds at `k=100,1000,10000`, product-edge and `d=3` bounds, and support-normalized Cauchy-Schwarz/sharpness checks.
- **Section D:** inherited constants: strip partial sums `S_face(D=20)` and `S_edge(D=10)` exact fractions, `20 S_face>17(pi_hi^2/6-1)`, full Basel sum domination, the even-irrep (`d` even only) superseded-constant erratum (`pi^2/24` vs `pi^2/6-1`, gap `pi^2/8-1>0`; alpha-2 analog), wrapping `17/32`, spectral threshold identities, composite-budget witness, Mobius amplitudes. The two decimal slips for `sqrt(pi^2/6-1)` and `sqrt(pi^4/90-1)` printed in the inherited strip log are flagged; the exact interval assertions remain valid.
- **Sections E-F:** exact 6j signs `{1/2 1/2 0;1/2 1/2 0}=-1/2`, `{1/2 1/2 1;1/2 1/2 1}=+1/6`, `{1/2 1/2 1;1/2 3/2 1}=-1/3` (70-digit Decimal Racah), seam coefficient sums `4/3` vs `1`, and corruption/negative controls.

**Recoupling positivity status.** Unchanged: standard `6j` recoupling is sign-indefinite and the seam tensor is operator-positive but not coefficient-positive (`4/3` vs `1` in two basis expansions); closed-support lattice positivity remains outside this report and `OPEN`.

---

## 6. Ledger status change and consumer guidance

**Opening exploited -> result -> ledger status change.**

- **Opening:** the inherited strip-weight argument bounded only the `L^2` constant `C_2(w)^2>=kS`, while the inherited Q8/`SU(2)` `(UCA*)` vs `(CF)_SN` and `Omega` threshold chain bounded log-density coefficients `-log(f/g)` although the shared `(CF)_SN` specification is written on connected polymer activities of `e^{-W}`.
- **Result:** (i) the `L^infinity` dual norm `C_op(P_k;w)` is proved to grow at least like `(w_d/sqrt(3))sqrt(k)` on strips for every fixed `d>=2`, with exact canonical rational bound `C_op^2>=3k^2/(25(k+1))` and product-edge bound; (ii) support-normalized weights give exact constant 1 for the `L^infinity` repair, uniform `C_op<=C` gives factor `C`; (iii) the one-site threshold layer splits into activity reading `C_G(w)<=1` (published `c*=1/C_unw` correct and sharp, all six normalized uniform weights safe, canonical normalized SU2 `1/d` safe) versus log-density reading `Omega C_G(w)<=1` (inherited `c*_RT` table correct only there; adapted-reference witness at `c*` passes activity and fails log-density); (iv) unweighted Q8 and SU(2) `(UCA*) => (CF)_SN` failures survive under the activity norm with simpler exact certificates.
- **Ledger change:** weighted spin-network norm obstruction upgraded from `L^2` to `L^infinity` dual norm; support-normalized repair established with exact constants; finite-model Q8/SU(2) counterexample status confirmed under the official activity definition; the `Omega`/`c*_RT` correction is segregated as a log-density-norm result and must not be applied to the activity threshold. **Actual-Wilson weighted `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, closed-support positivity, and mass gap remain `OPEN`.**

**Consumer implications.**

1. Any use of the weighted norm theorem in a KP chain must say whether `(CF)_SN` is an activity bound or a log-density bound; the activity definition is the one matching `e^{-W}=sum prod w^c` and the composite link `(REF)_KP+(CF)_SN => (UCA*)`.
2. For an activity norm, use the sharp criterion `C_G(w)<=1` (finite groups) or `C_SU2(w)<=1` (`SU(2)` one-site), with the published `c*` table and no `Omega` factor. For a log-density norm, use `Omega C<=1` and label the result as a log-density variant pending the extra cluster-expansion step.
3. For support-indexed spin-network weights, fixed canonical face-local or product-edge weights cannot have a support-independent `L^infinity` constant on strips; use support-normalized weights (`sum w_{P,alpha}^2<=1`) with the exact constant-1 bound (5), or retain an explicitly support-dependent factor and check summability against `e^{-a|P|}`.
4. Do not cite the inherited adapted-reference `eta=919/10000` witness as a counterexample to the activity `(CF)_SN`: both parities satisfy it (`e*eta<1/4`); it is a counterexample only to the log-density reading.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
