# Exact Counterexample to the Constant-Field Sharpness Witness, Correct `L=2` Hessian Spectrum, and Centre-Class Curvature Bound for Finite-Volume 4D SU(2) Wilson Theory

## Integrator card

- **Claims and labels:**
  1. **`COUNTEREXAMPLE` / `ERRATUM` to the constant-field sharpness witness and the claimed exact threshold `beta_CD = 1/12`.** On the `L=2` periodic 4D torus at the fully frustrated central configuration `U*` (`U*_e = (-1)^{a_e} I`, `a(x,mu)=sum_{nu>mu} x_nu mod 2`, all 96 plaquette holonomies `-I`), the claimed constant tangent field `X_e = A` is **not** an eigenvector with `Hess V_beta(X,X) = -24 beta g(X,X)`. Along `U_e(t)=U*_e exp(tA)` all plaquettes remain exactly `-I` for every `t` (the two inverse links contribute `exp(-tA)`, cancelling the two forward links); equivalently the oriented/parallel-transported local variations are `(+A,+A,-A,-A)`, so `S=0, K=0, p_0=-1` and `Hess V_p = 0` per plaquette (total `0`, not `-1536 beta |A|^2`). The companion report inserted `(+A,+A,+A,+A)` into its local formula, dropping the two inverse-link orientation signs. The curvature on this field is `(Ric + Hess V_beta)(X,X) = 128 |A|^2 > 0` for every `beta`, not `(2-24 beta)g`.
  2. **`PROVED` exact `L=2` Hessian spectrum at `U*` (independently re-certified, consistent with the companion spectral report).** At `U*`, `Hess V_beta / beta = -Q`, where `Q` is the integer oriented-plaquette curl operator `Q = sum_p s_p s_p^T` (64x64, `s_p in {+1,+1,-1,-1}` on the oriented boundary, diagonal 6, trace 384). Exact rational LDL of `16I-Q` has 61 positive, 3 zero, 0 negative pivots (`kernel dim 3`), so `0 <= Q <= 16I` with `lambda_max(Q)=16` of multiplicity 3 (spatial); with 3 Lie-algebra colours, `Hess V_beta` at `U*` has spectrum in `[-16 beta, 0]` with bottom `-16 beta` of multiplicity 9. The staggered horizontal vector `v_(x,mu)=(-1)^{sum x}(1,-1,0,0)_mu` satisfies `Qv=16v` and `div v=0`. In particular **no tangent vector at `U*` attains `-24 beta`**; the constant vector `c=(1,...,1)` lies in `ker Q` and has Hessian `0`.
  3. **`PROVED` centre-valued link-class curvature bound on `L=2`.** For every link configuration with `U_e = s_e I`, `s_e in {+-1}` (equivalently every Z_2 flux background), `Hess V_beta(X,X)/beta = M_eta = sum_p eta_p s_p s_p^T` with `eta_p = prod_{e in p} s_e`. Since `Q - M_eta = 2 sum_{eta_p=+1} s_p s_p^T >= 0` and `Q + M_eta = 2 sum_{eta_p=-1} s_p s_p^T >= 0` and `Q <= 16I`, one has `-16I <= M_eta <= 16I`. Hence `Hess V_beta >= -16 beta g` on the entire centre-valued class, with equality at `U*`. The global constant `24` is not attained anywhere in this class; the proposed sharpness witness lies in its kernel.
  4. **Corrected curvature-threshold status.** The global lower bound `Hess V_beta >= -24 beta g` remains valid but its sharpness is **not proved**; its only proposed witness fails, and within the centre class the sharp coefficient is `16`. Therefore the claimed exact `beta_CD = 1/12` is **not established**; the proved bracket remains `1/12 <= beta_CD <= 1/8`, with exact `beta_CD` in that interval `OPEN`. Actual sharpness of the global constant inside `[16,24]` for general SU(2) configurations is `OPEN`.
- **Scope:** all explicit computations are exact finite-volume actual 4D SU(2) Wilson Hessian/curvature statements on the `L=2` periodic torus with the canonical product bi-invariant metric (with the centre-class bound applying to every centre background on `L=2` and by the same Fourier bound to every torus). They are local finite-volume curvature/optimization obstructions, not a thermodynamic-limit, continuum, OS-reconstruction, mass-gap or Clay theorem. No finite-group/toy result is promoted to actual continuum Wilson.
- **Constants:** per-plaquette envelope `4` (valid, inherited); global lower bound `24` (valid, sharpness OPEN); sharp centre-class coefficient `16`; `Hess V_beta(U*)/beta` spectrum `{-16,-12,-8,-4,0}` with scalar multiplicities `{3,12,18,12,19}` (coloured `x3`: `{9,36,54,36,57}`); `Q` diag `6`, trace `384`, `lambda_max 16` multiplicity `3`; staggered vector norm squared `32`; `Ric(c,c)=2*64=128`; `Ric` coefficient `2`; corrected bracket `[1/12, 1/8]`, both endpoints exact (`2-24/12=0`, `2-16/8=0`); the companion report's claimed witness values `-16/plaquette, -1536 total, 0 at beta=1/12` are replaced by `0/plaquette, 0 total, +128` (units `|A|^2`).
- **Files:** this public report; companion deterministic exact-arithmetic check script and log submitted with this package (pure Python 3 standard library, 23 checks PASS / 0 FAIL, reads no files, no network).
- **One-line public summary:** Exact quaternion and rational-arithmetic tests refute a claimed constant-field saturation of the `-24 beta` Wilson Hessian bound at the fully frustrated `L=2` torus (the true value on that field is exactly `0`, not `-1536`), certify the actual bottom eigenvalue `-16 beta` there, and prove `-16 beta` is sharp over all centre-valued link backgrounds.
- **Opening exploited:** the contrast between the exact fully frustrated spectrum (`-16 beta`, bracket `[1/12,1/8]`) and the contrary claim that a constant tangent field at the same configuration attains `-24 beta g` and closes `beta_CD = 1/12`.
- **Ledger item moved:** the alternate-framework curvature obstruction record: the claimed exact threshold `beta_CD = 1/12` and sharpness of `-24 beta` are refuted at their proposed witness; the record reverts to the proved bracket `1/12 <= beta_CD <= 1/8` with exact threshold OPEN, adds an exact `L=2` spectral certificate and the centre-class bound `-16 beta`. Actual Wilson Clay remains `OPEN`.

---

## 1. Setup and audit target

Let `Lambda_L = (Z/LZ)^4`, `L=2`, with links `e=(x,mu)`, `x in {0,1}^4`, `mu in {0,1,2,3}` (`E=64`) and oriented plaquettes `p=(x;mu,nu)`, `mu<nu` (`P=96`). For the plaquette with links

```
e1=(x,mu), e2=(x+e_mu,nu), e3=(x+e_nu,mu), e4=(x,nu)
```

the holonomy is `U_p = g_1 g_2 g_3^{-1} g_4^{-1}`. The Wilson action is

```
V_beta(g) = beta sum_p (1 - (1/2) tr_f U_p) = beta sum_p (1 - Re U_p),
```

with `SU(2)` unit quaternions and the canonical product metric `<X,Y> = -(1/2)tr(XY)` on each `su(2) = R^3` factor; `Ric = 2g` on `SU(2)^E`. The fully frustrated configuration is

```
a(x,mu) = sum_{nu>mu} x_nu (mod 2),        U*_{(x,mu)} = (-1)^{a(x,mu)} I.
```

It has 24 negative and 40 positive links, and every one of the 96 plaquettes has `U_p = -I` (checked exactly in the companion script, checks A1-A4). The companion spectral report proved that at this configuration `Hess V_beta/beta = -Q` has bottom eigenvalue `-16` multiplicity 9 and horizontal nullity 12, giving failure of `CD(rho,infinity)` for every `beta > 1/8`. The companion sharp-envelope report agreed with `-16 beta` in that spectrum but then claimed that the global lower bound `-24 beta` is sharp because a "constant tangent field `X_e = A`" on all 64 links has, at every plaquette `P=-I`, "all four transported tangent vectors equal `A`", giving `S=4A` and `Hess V_p = -16 beta |A|^2` per plaquette, total `-1536 beta |A|^2 = -24 beta g(X,X)`.

## 2. Exact counterexample to the `-24 beta` witness

**Proposition 1 (`COUNTEREXAMPLE`, exact).** At `U*`, let `X_e = A in su(2)` be constant on all 64 links and let `g_e(t) = U*_e exp(t A)`. Then for every plaquette `p` and every real `t`,

```
U_p(t) = (s_1 h)(s_2 h)(s_3 h)^{-1}(s_4 h)^{-1} = (s_1 s_2 s_3 s_4) h h h^{-1} h^{-1} = -I,
```

where `s_i in {+-1}` are the central signs of `U*_{e_i}` and `h = exp(tA)`. Hence `V_beta(g(t))` is constant in `t`; `X` lies in the kernel of the Hessian,

```
Hess V_beta(X,X) = 0,
```

not `-24 beta g(X,X) = -1536 beta |A|^2`.

**Proof.** The central signs commute with `h`, and `(s_3 h)^{-1} = h^{-1} s_3^{-1} = s_3 h^{-1}`; multiplying gives `s_1 s_2 s_3 s_4 h h h^{-1} h^{-1} = (-1) * I = -I`, since all plaquette holonomies of `U*` are `-I`. Therefore every `Re U_p(t) = -1` identically. QED.

Equivalently, in the local Hessian formula `Hess V_p(B) = beta(p_0 |S|^2 - 2 p.K)`, the four local tangent variations must be taken with the orientation of the plaquette boundary: the two forward links carry `+A`, while the two inverse links `g_3^{-1}, g_4^{-1}` carry `-A` (the adjoint transport is trivial because `U*` is central, but the inversion sign remains). Thus

```
(B_1,B_2,B_3,B_4) = (+A,+A,-A,-A),   S = 0,   K = 0,   P=-I  =>  Hess V_p = 0.
```

The companion report's check script builds `As=[A,A,A,A]` for all four boundary links and evaluates `h = (-1)|S|^2` with `S=4A`, obtaining `-16` per plaquette; that is the Hessian of a different local variation where inverse links would carry `+A`, which does not correspond to the global field `X_e=A` on the torus. The error is visible already from the report's own quoted local formula: the same `p_0=-1, p=0` with the correct signed local variations gives `p_0 |0|^2 = 0`.

Consequences for the claimed curvature numbers: on `c=(1,...,1)` (`|A|=1`), `g(c,c)=64`, `Ric(c,c)=2*64=128`, and `Hess V_beta(c,c)=0`. Hence `(Ric+Hess V_beta)(c,c)=128 > 0` for every `beta`, in particular `+128` at `beta=1/12` (not `0`) and `+128` at `beta=1/11` (not `-128/11`). The `beta=1/12` zero claimed in the companion report does not exist on this field. The exact second-order jet computation in the companion script (checks B3-B5) verifies `U_p(t)=-I` through order 2 on all 96 plaquettes and verifies the exact cancellation for a noncentral rational quaternion `h=(3/5,4/5,0,0)`.

## 3. Actual Hessian at `U*` and the corrected threshold status

At `U*=(-1)^{a_e} I`, write `g_e=U*_e exp(X_e)`. Since all background links are central, the linearized holonomy is `Omega_p = sum_{i=1}^4 s_{p,i} X_{e_i}` with oriented signs `s_p=(+1,+1,-1,-1)`, and `Re U_p = -cos|Omega_p| = -1 + |Omega_p|^2/2 + O(X^3)`. Hence

```
V_beta(g) = const + (beta/2) sum_p |s_p . X|^2 + O(X^3),
Hess V_beta(U*)/beta = -Q,        Q = sum_p s_p s_p^T  (integer 64x64).
```

The companion script (checks C1-C6) verifies exactly:

- `Q` is symmetric, every diagonal entry is the link incidence `6`, `tr Q = 384`;
- `Q c = 0` for `c=(1,...,1)` (constant link tangent is a flat/kernel mode);
- `v_{(x,mu)} = (-1)^{x_0+x_1+x_2+x_3} a_mu`, `a=(1,-1,0,0)`, satisfies `Qv=16v`, `||v||^2=32`, and `div v=0` (gauge-horizontal);
- exact Fraction LDL of `16I-Q` with complete diagonal pivoting gives `61` positive pivots, `3` zero pivots and `0` negative pivots. Therefore `16I-Q >= 0` and `dim ker(16I-Q)=3`; so `0 <= Q <= 16I` and `lambda_max(Q)=16` with multiplicity 3 (the three spatial coexact modes at momentum `k*=(pi,pi,pi,pi)`).

With three Lie-algebra colours, `Hess V_beta(U*)` has spectrum in `[-16 beta, 0]`, bottom eigenvalue `-16 beta` of multiplicity `3*3=9`; equivalently `(Ric + Hess V_beta)(v,v)=(2-16 beta)||v||^2`, zero at `beta=1/8` and `(2/3)||v||^2` at `beta=1/12`. This independently reproduces the exact Fourier spectrum (`lambda_k=4 sum_mu sin^2(pi k_mu/2)`, bottom `-16` at the staggered momentum, scalar multiplicities `{0:19,4:12,8:18,12:12,16:3}`) and shows:

- **No tangent vector at `U*` attains `-24 beta`**: the minimum of `Hess V_beta` at `U*` is `-16 beta`, not `-24 beta`.
- The statement that `24` "cannot be lowered" is therefore invalid as a proof. The valid lower bound is `Hess V_beta >= -24 beta g`; its sharpness for general `SU(2)` configurations is `OPEN` in `[16,24]`.
- The proved `CD` bracket is exactly `1/12 <= beta_CD <= 1/8`: `CD(2-24 beta,infty)` holds for `0 <= beta < 1/12`; failure at `U*` holds for every `beta > 1/8`. The exact `beta_CD` is `OPEN`, not `1/12`.

## 4. Centre-valued link-class sharpness theorem

**Theorem 1 (`PROVED`, `L=2`; all centre backgrounds on any torus by the same Fourier bound).** Let `s_e in {+-1}` for all links, `U_e = s_e I`, and `eta_p = prod_{e in p} s_e in {+-1}` (the central holonomy sign). Then

```
Hess V_beta(U)/beta = M_eta := sum_p eta_p s_p s_p^T,
```

and

```
-16 I <= M_eta <= 16 I,        i.e.   Hess V_beta(X,X) >= -16 beta g(X,X)
```

for every tangent field `X`; equality `Hess V_beta(X,X) = -16 beta g(X,X)` is attained at `eta_p=-1` for all `p` (the configuration `U*`) on the staggered field `v`.

**Proof.** For a centre-valued configuration the quaternion holonomy is `eta_p I`, and the second variation formula at `P=eta_p I` gives `Hess V_p/beta = eta_p |s_p . X|^2`; summing gives `M_eta`. One has the exact decompositions

```
Q - M_eta = sum_p (1-eta_p) s_p s_p^T = 2 sum_{p: eta_p=+1} s_p s_p^T >= 0,
Q + M_eta = sum_p (1+eta_p) s_p s_p^T = 2 sum_{p: eta_p=-1} s_p s_p^T >= 0.
```

Thus `-Q <= M_eta <= Q`. From Section 3, `Q <= 16I` (equivalently the Fourier eigenvalues `4 sum_mu sin^2(pi k_mu/L) <= 16` on any torus), so `M_eta <= 16I` and `M_eta >= -Q >= -16I`. At `eta_p=-1` for all `p`, `M_eta=-Q` and the staggered vector gives `-16`. QED.

This certifies that no centre-valued (Z_2 flux) link background can saturate the global constant `24`; the proposed witness is a kernel zero mode, and the maximum negative Hessian coefficient in the centre class is exactly `16`. Checks D1-D4 additionally verify the decomposition on `U*`, the ordered configuration, and a mixed centre background by exact PSD LDL. Exploratory non-centre `SU(2)` samples on `L=2` (random, translation-invariant, one-link and uniform perturbations) never produced an eigenvalue below `-16`; this is numerical context only (`NUMERICAL`, not a proof) and leaves global sharpness inside `[16,24]` open.

## 5. Toy-to-Wilson and overclaim audit

1. **What survives:** the sharp per-plaquette envelope constant `4` (`Hess V_p >= -4 beta r_p^2`) is valid; the global lower bound `Hess V_beta >= -24 beta g` follows from it and remains valid; the textual geodesic-action correction `V(t)=6 beta(1+cos t)` at a single `-I` link is valid. None of these is refuted here.
2. **What fails:** the claimed saturation of `-24 beta` at `U*` by `X_e=A` is a `COUNTEREXAMPLE` (actual value `0`, not `-1536 beta |A|^2`); the claimed curvature zeros/negativity at `beta=1/12,1/11` on that field are false (`+128` on the constant field); the deduction `beta_CD=1/12` is an `ERRATUM` and must be retracted. The consumer line "exact `beta_CD=1/12`" is unsupported; use the bracket `1/12 <= beta_CD <= 1/8` and mark exact `beta_CD` `OPEN`.
3. **Root cause for downstream checks:** the companion check script used unsigned local variations `As=[A,A,A,A]` instead of the orientation-signed global trivialization `(+A,+A,-A,-A)` for inverse links; its per-plaquette test only exercised trivial-transport `P_0 exp(tA_1)...` configurations and did not test a global constant field on a torus with inverse edges. Any future exact Hessian check must transport global tangent fields with inverse-link signs (or directly use the exact global jet `U_p(t)` with inverses).
4. **Scope gate:** every statement in this report is an exact finite-volume 4D SU(2) Wilson Hessian/curvature statement (or a finite centre-background subclass). No continuum limit, transfer-matrix gap, thermodynamic mass gap or Clay claim is proved or refuted; no finite-group/toy calculation is promoted to actual 4D continuum Wilson theory.

## 6. Reproducibility and checks

The companion check script is pure Python 3 standard library (`fractions`, `itertools`), deterministic, exact integer/Fraction arithmetic, reads no files and uses no network. Running `python3 checks.py` yields **`SUMMARY PASS=23 FAIL=0`**:

| Group | Checks | Exact content |
|---|---:|---|
| A | 4 | `L=2` torus 64 links, 96 plaquettes, incidence 6; `U*` has 24 minus links and all 96 holonomies `-I` in exact quaternion arithmetic |
| B | 5 | Wrong unsigned local variation gives `-16`; correct `(+,+,-,-)` gives `S=0`; exact second-order jet `U_p(t)` is identically `-I` on all 96 plaquettes for constant `A`; total Hessian `0 != -1536`; exact finite-`h` cancellation check |
| C | 8 | `Q` symmetric, diag 6, trace 384; `Qc=0`; `Qv=16v`, `||v||^2=32`, `div v=0`; Fraction LDL `16I-Q` with 61 positive/3 zero/0 negative pivots; exact curvature on constant field `+128` at `beta=1/12`; staggered `2-16 beta` zero at `1/8`, `2/3` at `1/12` |
| D | 4 | `U*` Hessian `=-Q`; ordered Hessian `=+Q`; mixed centre background `Q-M`, `Q+M` PSD; `16<24`, centre-class sharp coefficient 16 |
| E | 2 | bracket `1/12 < 1/8` endpoints; claimed `beta_CD=1/12` fails on its witness |

## 7. Consumer bridges and status

- **Alternate-framework curvature record:** replaces the claimed exact `beta_CD=1/12` and "`-24 beta` sharp" with `ERRATUM` + `COUNTEREXAMPLE`; keeps the valid local constant `4` and valid global lower bound `-24 beta`; restores the exact bracket `[1/12,1/8]` and exact `U*` spectrum `-16 beta` multiplicity 9.
- **New exact finite-volume statement:** centre-class bound `-16 beta` (sharp at `U*`) and exact `L=2` `16I-Q` LDL certificate.
- **Open:** exact global `beta_CD` in `[1/12,1/8]`; global Hessian sharpness in `[16,24]` for general `SU(2)` link configurations; quotient metrics; non-curvature stochastic-localization; actual 4D `SU(2)` Wilson continuum existence, mass gap, and Clay statement all remain `OPEN`.

**Final status line:** `COUNTEREXAMPLE`/`ERRATUM` to the constant-field `-24 beta` witness and `beta_CD=1/12`; `PROVED` exact `L=2` `U*` spectrum `-16 beta` (mult 9) and centre-class bound `-16 beta`; **23 PASS / 0 FAIL**; actual 4D `SU(2)` Wilson Clay remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
