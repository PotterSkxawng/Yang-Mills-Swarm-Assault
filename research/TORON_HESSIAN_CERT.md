# Certified Hessian Rank, Positive-Definiteness and Singular-Toron Scaling for the SU(2) Wilson Flat-Stratum Laplace Lemma

## Result card

- **Main exact result (`PROVED`, exact rational finite-`L` algebra, `L=2`).** On the periodic `L=2` four-torus (`Lambda_2=(Z/2)^4`) with the actual 4D SU(2) Wilson action, at the rational noncentral constant flat toron `q=(3/5,4/5,0,0)` the linearized curvature `D=d_A` is an exact rational `288 x 192` matrix (`nnz=1920`) with `rank_Q(D)=141=9L^4-3=c_L` and `nullity_Q(D)=51=3L^4+3=dim M_reg`. The Hessian `H=D^T D` is PSD, and on the `141`-dimensional rational complement its Gram matrix is strictly positive definite by exact rational `LDL^T` (all `141` pivots in `[2,6]`, positive; reconstruction exact). At the central toron `q=1`, `rank_Q(D)=135`, `nullity=57=45+12` (45 gauge-orbit plus 12 harmonic modes).
- **Exact rank certificate.** `51` explicit rational kernel vectors satisfy `D X=0` exactly: `47` gauge tangents `X_{x,mu}=q^{-1}H(x)q-H(x+mu)` plus `4` Cartan toron tangents `X_{x,mu}=delta_{mu,nu}E_0`. Their exact `51 x 51` minor determinant is `-36864/625 != 0` (so `rank_Q D <= 141`). The exact `141 x 141` pivot minor determinant is `12230590464/244140625 != 0` (so `rank_Q D >= 141`).
- **Scaling (`NUMERICAL`, exact determinants).** Along rational Cayley torons `q(s)=((1-s^2)/(1+s^2),2s/(1+s^2),0,0)` at `s=1/2,1/4,1/8,1/16`, rank remains `141` and the exact minor determinant satisfies `log10|det| = 1.6998, 1.3221, -0.1218, -1.8367`, with `det/s^6 = 3206.18, 85984.53, 198017.14, 244356.17`; the last-pair effective exponent is `5.697 -> 6`. This matches six singular values vanishing linearly in `s` (six Hessian eigenvalues `~s^2`, `det(H_normal) ~ s^12`).
- **Exact erratum (`ERRATUM PROVED` by arithmetic; log mechanism `PROOF SKETCH WITH GAPS`, matching the campaign's corrected adjudication and independent referee finding).** In the companion finite-torus Gibbs-collapse report, the central-stratum contribution is displayed as `O(beta^{-(9L^4-9)/2-2}) = O(beta^{-(9L^4-5)/2}) = O(beta^{-c_L/2-1})`, claimed `o(beta^{-c_L/2})`. For `L=2` (`c_L=141`), `(9L^4-5)/2=139/2=c_L/2-1`, so this is `beta^{-c_L/2+1}`, not the printed `beta^{-c_L/2-1}` (`-c_L/2-1=-143/2`; exponent gap `2`, factor `beta^2`). The central count is therefore `beta` times larger than `beta^{-c_L/2}`. Refined singular-Laplace scaling at the 12 harmonic kernel modes (quartic curvature form `Q(h)=sum_{mu<nu}|[h_mu,h_nu]|^2` with 6-dimensional collinear zero cone) gives `Theta(beta^{-3} log beta)` and hence `Z=Theta(beta^{-c_L/2} log beta)`. The companion Lemma 3 upper bound `Z<=C beta^{-c_L/2}` and Lemma 4 positive tube mass on `M_reg` are false as stated; mass concentrates near central flat connections, and the repaired constants are `sigma_L^2=1`, `limsup beta*gap^{gi}_ct <= L/6` (random scan `<=1/(24L^3)`).
- **Scope.** Actual 4D SU(2) Wilson action on the finite periodic `L=2` torus; exact finite-dimensional algebraic/PSD/rank certificate, with general-`L` formulas from the standard dimension/cohomology count (proof in text). Scaling is numerical from exact determinants; the logarithmic asymptotic is a proof sketch corroborated by the campaign adjudication. **No continuum, infinite-volume, existence or mass-gap statement is proved; block/coarse localization kernels and volume-uniform bounds remain `OPEN`.**
- **Constants.** `L=2`: sites `16`, links `64`, plaquettes `96`, `dim X=192`; `dim M_reg=51`, `c_L=141`, `dim M_cent=45`, central kernel `57=45+12`, central rank `135`; exact minors `12230590464/244140625` and `-36864/625`; `LDL` pivots `141` positive in `[2,6]`; erratum exponents `-139/2` vs printed `-143/2`.
- **Files.** `TORON_HESSIAN_CERT.py` (certificate generator and verifier), `TORON_HESSIAN_CERT.log`, `TORON_HESSIAN_CERT.json`, this report.
- **One-line summary.** Exact rational linear algebra certifies the flat-toron Hessian rank `141`, kernel `51` and positive normal block for the actual 4D SU(2) Wilson action on the `L=2` torus, and records an exact exponent erratum with singular scaling in the companion Laplace lemma.

---

## 1. Exact rational linearization

Identify `SU(2)` with unit quaternions `u=(u0,u1,u2,u3)` (`Re Tr U=2u0`, `U^{-1}=\bar U`). On `Lambda_2=(Z/2)^4` there are `16` sites, `64` oriented links, `96` plaquettes (`6L^4`). The Wilson action is `E(U)=sum_p (1-(1/2)Re Tr U_p)` with `U_p=U_{y,mu}U_{y+e_mu,nu}U_{y+e_nu,mu}^{-1}U_{y,nu}^{-1}`.

At `q=(3/5,4/5,0,0)` (unit quaternion), every constant-`q` plaquette holonomy is the identity, so `E=0`. Write a tangent vector as a right perturbation `U_l(eps)=q exp(eps X_l)`, `X_l in su(2)~=R^3`, with Lie basis `E_0=i,E_1=j,E_2=k`. For each plaquette and each Lie component, compute the exact dual-number derivative (`eps^2=0`); the derivative of an inverse link is `-q^{-1} dU q^{-1}`. The resulting `D` has `288` rows (`96` plaquettes x `3`), `192` columns (`64` links x `3`) and `1920` nonzero rational entries; it is the exact linearized curvature `d_A`.

## 2. Kernel and rank

- **Gauge tangents.** For `H(x) in su(2)` (`48` parameters) the gauge variation `g(x) q g(x+mu)^{-1}` with `g(x)=exp(eps H(x))` is `q exp(eps X)` with `X_{x,mu}=q^{-1}H(x)q-H(x+mu)`. Constant `H` along the `E_0` centralizer line of `q` maps to zero; the remaining `47` parameter basis vectors give `47` independent vectors with exact `D X=0`.
- **Toron tangents.** For each direction `nu`, setting `X_{x,mu}=E_0` on links of direction `nu` and zero elsewhere gives `D X=0` exactly since `E_0` commutes with `q`; these `4` vectors vary the four cycle holonomies in the maximal torus.
- The `51` vectors have exact `51 x 51` minor determinant `-36864/625 != 0`, so `rank_Q D <= 192-51 = 141`. The exact `141 x 141` pivot minor determinant is `12230590464/244140625 != 0`, so `rank_Q D >= 141`. Hence `rank_Q D=141=9L^4-3` and `nullity=51=3L^4+3`; the kernel is exactly the tangent space to the regular flat stratum `M_reg` at `q` (`47` gauge orbit plus `4` toron moduli).

## 3. PSD / Sylvester certificate

`H=D^T D` is positive semidefinite since `X^T H X=||DX||^2>=0`. The `141` pivot columns `C` have an invertible exact minor, so `G=D_C^T D_C` is strictly positive definite; exact rational `LDL^T` produces `141` pivots all strictly positive (minimum `2`, maximum `6`) and exact reconstruction `G=L diag(D) L^T`. This certifies strict positivity of the normal Hessian block on the complement to `ker D=T_q M_reg` at `L=2`. At the central toron `q=1`, exact rank is `135` (`nullity 57=45 gauge + 12 harmonic`); thus the rank drops by `6` from noncentral `141` to central `135`, the exact source of the six small singular modes.

## 4. Scaling along Cayley torons

For `q(s)=((1-s^2)/(1+s^2),2s/(1+s^2),0,0)` (with `q(1/2)=(3/5,4/5,0,0)`), exact rank is `141` modulo a large prime for `s=1/2,1/4,1/8,1/16`, and the exact rational determinant of the same `141 x 141` minor gives:

| `s` | rank | `log10|det|` | `det/s^6` |
|---:|---:|---:|---:|
| 1/2 | 141 | 1.699807372 | 3206.175906594816 |
| 1/4 | 141 | 1.322060368 | 85984.52880676456 |
| 1/8 | 141 | -0.1218371391 | 198017.1396538561 |
| 1/16 | 141 | -1.836696579 | 244356.1739389657 |

The ratios approach a positive limit and the effective exponent `5.697 -> 6`. Combined with the exact rank jump `135 -> 141`, six singular values vanish linearly in `s`, i.e. six normal Hessian eigenvalues scale as `s^2`, `det(H_normal) ~ s^12`.

## 5. Erratum and singular Laplace mechanism

The companion finite-torus Gibbs-collapse report estimates the central-stratum contribution as `O(beta^{-(9L^4-9)/2-2})=O(beta^{-(9L^4-5)/2})=O(beta^{-c_L/2-1})` and concludes `o(beta^{-c_L/2})`. For `L=2`, `(9L^4-5)/2=139/2=c_L/2-1`, so `beta^{-(9L^4-5)/2}=beta^{-c_L/2+1}`, not `beta^{-c_L/2-1}` (`-143/2`); the equality is off by `2` in the exponent. Hence that count is `beta` times larger than `beta^{-c_L/2}`, not smaller.

The exact spectral certificate supports the refined picture: at a central flat connection `ker D` has `12` harmonic modes, the quartic curvature form `Q(h)=sum_{mu<nu}|[h_mu,h_nu]|^2` has the `6`-dimensional collinear zero cone `h_mu=theta_mu n`, and the harmonic integral is `Theta(beta^{-3} log beta)` rather than `O(beta^{-2})`; multiplied by the quadratic-mode factor `beta^{-(9L^4-9)/2}`, `Z=Theta(beta^{-c_L/2} log beta)`. Therefore the companion Lemma 3 bound `Z<=C beta^{-c_L/2}` and Lemma 4 positive tube mass on `M_reg` fail as stated; mass concentrates near the central flat connections, and the repaired constants are `sigma_L^2=1` and `limsup beta*gap^{gi}_ct <= L/6` (random scan `<=1/(24L^3)`). The logarithmic asymptotic is a proof-sketch mechanism here, corroborated by the campaign's corrected adjudication and independent referee finding; only the exponent arithmetic and finite-dimensional rank/PSD facts are certified by this package.

## 6. Certificate and corruption tests

`TORON_HESSIAN_CERT.py` (pure Python 3 standard library, deterministic, exact `Fraction`; `TORON_HESSIAN_CERT.log`: **`SUMMARY PASS=33 FAIL=0`**, exit 0) generates `TORON_HESSIAN_CERT.json`, reloads it, runs a structural verifier and a deep verifier that independently rebuilds `D` from `q`, recomputes rank at an independent prime `2^31-1`, checks all exact kernel identities, recomputes both exact minors by integer Bareiss, recomputes the exact `141`-pivot `LDL^T`, checks the central rank and scaling relations. `18` deliberate corruptions (wrong rank/nullity/codim, truncated kernel list, cleared kernel vector, identity or non-unit toron, wrong schema, zeroed or perturbed exact/modular minor, negative `LDL` pivot sign, altered central/scaling/erratum records, truncated pivot list, sign-flipped `D` entry) are all rejected.

## 7. Scope

This package certifies finite-dimensional algebra of the actual 4D SU(2) Wilson action on the finite periodic `L=2` torus and audits a companion finite-torus Laplace lemma. It does not prove actual 4D SU(2) Wilson continuum existence, mass gap or uniqueness; block/coarse stochastic-localization kernels and volume-uniform bounds remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
