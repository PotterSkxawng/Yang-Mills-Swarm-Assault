# Erratum and exact correction of a two-plaquette SU(2) ladder Gaussian-determinant tail

## Scope

This note concerns a finite-dimensional gauge-fixed local SU(2) Wilson plaquette/ladder model with mass regulator `m²=1` in the coherent multiplicative convention `U=U_A e^{iB}` and quaternion link coordinates. All reported values are exact rational numbers obtained with pure standard-library modular arithmetic and rational reconstruction. The model is **not** 4D SU(2) Wilson theory, not the Balaban block covariance or determinant, and not a mass-gap, continuum, or actual-Wilson `B_eff` claim. Actual-Wilson statuses remain open.

## 1. The defect in the archived two-plaquette computation

For a local plaquette `P` with links `[g0,g1,g2,g3]` (signs `[+,+,-,-]` for reversed links), local fluctuation variables `(pos,a)` map to global link coordinates by `locmap[3*pos+a] = 3*g_pos+a`. The right-trivialized Hessian `K(B;A) = ∂²_δ S(V e^{iδ})|_{δ=0}` is symmetric; embedding local `K` into global `M0 = K(0;A)` must add each off-diagonal local entry `c` to both `(gu,gv)` and `(gv,gu)` global entries.

An archived implementation canonicalized the first global key as `k=(gu,gv)` if `gu<=gv` else `(gv,gu)`, then added a second key `k2=(gv,gu)` whenever `gu!=gv`. When `gu>gv` (which happens in the 7-link ladder `P1=[0,3,5,2]`, `P2=[1,4,6,3]` because the local-to-global map is non-monotone), both `k` and `k2` equal `(gv,gu)`: the coefficient is double-added to the lower triangle and omitted from the upper triangle. Exactly 40 entries of the `n=21` matrix `M0` are affected and the resulting matrix is not symmetric, so it is not the Hessian of the action. The linear/quadratic Taylor data `Mi`, `Mij`, and the cubic action terms are unaffected.

## 2. Exact corrected ladder determinant tail

Take 7 links `0..6`; plaquettes `P1=[(0,+),(3,+),(5,-),(2,-)]`, `P2=[(1,+),(4,+),(6,-),(3,-)]` sharing link 3 with opposite orientation; background `A0` on link 0 and `A1` on link 6, with `A0²=A1²=0`, `m²=1`. The Gaussian determinant tail `O_G(V)=-½ log det(H₂(V)+m²I)` with `V=U_A e^{iB}` is expanded through quadratic order in the backgrounds and contracted with the full Wick functional (`E[O2]+E[V3 O1]` and `½ E[O1²]C`).

With the symmetric Hessian `M0`, the exact ladder coefficients are

```
L_G^(2) = -879085 / 24004512   = -0.036621656795189174...
Q_G^(2) = +6889 / 326592       = +0.021093596903782087...
```

These rationals were reconstructed from two independent primes (`1000000007`, `1000000009`) and verified at four further primes (`1000000021`, `1000000033`, `1000000087`, `1000000093`). The single-plaquette values under the same convention are

```
L_G = -6155 / 12288 = -0.500895182291666...,
Q_G = +361 / 2048   = +0.17626953125,
```

reproduced exactly (modular residues match the rationals at `p=1000000007`). With the archived defective `M0` rule the ladder tail instead evaluates to

```
L_bug = -1404437447923911995 / 45121407476304614166 = -0.031125745549082186...,
Q_bug = +414185871906668228 / 22560703738152307083  = +0.018358730149283433...
```

(six-prime CRT reconstruction). The pair quoted in the archived log (`L_rep=-526394487606440275/15040469158768204722`, `Q_rep=-1719934005744627665/360971259810436913328`) has different residues at all six primes from both the corrected and archived-defect values; in particular `Q_rep<0` whereas both reproducible values have `Q>0`. The logged ladder pair is therefore not reproducible from the archived code or from the symmetric Hessian and is withdrawn.

## 3. Corrected determinant-cascade verdict

For the scalar contraction cascade `B_eff(λ)=c₂⁰+L_G^(2)/(1-λ)+Q_G^(2)/(1-λ)²` with `c₂⁰=6725/18432`, let `t=1/(1-λ)≥1`. For the corrected tail `f(t)=c₂⁰+L_G^(2)t+Q_G^(2)t²` has `2Q_G^(2)=6889/163296`; its vertex is `t_v=-L_G^(2)/(2Q_G^(2))=879085/1012683<1`, and `f'(1)=66799/12002256>0`. Hence `f` is strictly increasing on `t≥1`, and its minimum is

```
B_eff^(2)(0) = 536666441 / 1536288768 = 0.349326540803...  >  3/20  >  B_L(13),
```

where `B_L(13)=17/(3π⁴) log 13` satisfies the certified exact bracket `149/1000 < B_L(13) < 3/20`. Therefore **`B_eff^(2)(λ)>3/20>B_L(13)` for every `λ∈[0,1)`**. In particular the formerly claimed ladder straddle `B_eff^(2)(3/4)<149/1000<B_L(13)<3/20<B_eff^(2)(1/2)` and the "sharp near-miss below `B_L`" at `λ=3/4` are false; the corrected ladder values are `B_eff^(2)(1/2)=577622569/1536288768 ≈0.375986`, `B_eff^(2)(3/4)=853969961/1536288768 ≈0.555866`, `B_eff^(2)(9/10)=3238493225/1536288768 ≈2.107998`. The single-plaquette cascade is unaffected and still straddles: `B_eff^(1)(1/2)=157/2304<149/1000<B_L(13)<3/20<21779/18432=B_eff^(1)(3/4)`.

## 4. Verification summary and limits

The verification script (`checks.py`, pure Python 3 stdlib, deterministic) returns `SUMMARY PASS=28 FAIL=0 TOTAL=28`. It checks the single-plaquette exact values and straddle, reconstruction and independent-prime verification of the corrected ladder tail, symmetry of the corrected `M0`, the 40-entry archived asymmetry with explicit entries (`M0[6,9]=-1/2, M0[9,6]=0` in the defective rule versus both `-1/4` corrected at `p=1000000007`), the exact corrected cascade table and monotonicity proof, and negative/corruption controls (wrong sign and perturbed fractions are detected). All statements are finite local/model-class statements; no actual 4D SU(2) Wilson, Balaban determinant, mass-gap, or continuum claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
