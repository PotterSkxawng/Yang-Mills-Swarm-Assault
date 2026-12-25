# Gaussian-determinant tail on a two-plaquette SU(2) ladder: exact rational computation and cascade straddle

## Scope

This note studies a finite-dimensional gauge-fixed local SU(2) plaquette model with mass regulator `m²=1`, in the coherent multiplicative convention `U=U_A e^{iB}`. All reported values are exact rational numbers computed with pure standard-library arithmetic. The model is not the Balaban block covariance or determinant, not 4D SU(2) Wilson theory, and not a mass-gap or continuum claim. Actual-Wilson statuses remain open.

## 1. Determinant-tail definition and resolution of a single-plaquette discrepancy

The action is `S(U)=1-Re P(U)` with quaternion link variables `U_k=U_{A,k}e^{iB_k}`. For a link configuration `V`, take the right-trivialized fluctuation `V ↦ V e^{iδ}` and define the Hessian
`K^R(B;A)_{(k,a),(l,b)} = ∂²_{δ_{k,a}∂δ_{l,b}} S(... V_k e^{iδ_k} ...)|_{δ=0}`.
The background-dependent Gaussian determinant tail is
`O_G(V) = -½ log det(H₂(V)+m²I)`, `V=U_A e^{iB}`,
with `H₂(V)=K^R(0;V)`. Expanding in the background components `A₀` on link 0 and `A₁` on link 2 (in the ring with `A₀²=A₁²=0`) and performing the Wick functional gives the exact pair
`L_G = -6155/12288 = -0.500895182291666…`, `Q_G = 361/2048 = 0.17626953125`.

An independent clean-room product-rule implementation reproduces both fractions exactly, together with the exact identity `M0 M0^{-1}=I` and the multiplicative-convention diagnostics `L(S_W)=-205/384`, `Q(S_W)=1/8`, `c₂^pure=6725/18432`.

A competing single-plaquette computation gave `L_G=-4015/9216`, `Q_G=625/4608`. This is not an erratum to the stated value. It is reproduced exactly as the determinant tail of a different object, the ordinary coordinate Hessian `H_ord(B)=∂²_B S(U_A e^{iB})`, with `M0=2V₂`, `Mi` from `V₃`, `Mij` from `V₄` of the action polynomial in the same coordinates. The two Hessians agree at `B=0` and have the same Wick diagnostics, but differ in their `B`-Taylor coefficients because `U_A e^{iB}e^{iδ}` and `U_A e^{i(B+δ)}` differ at quadratic order by the quaternion commutator `(δB-Bδ)/2`. Differences: `L_G-L_G^ord=-2405/36864`, `Q_G-Q_G^ord=749/18432`.

## 2. Exact two-plaquette ladder determinant tail

Take 7 links `0..6` and plaquettes
`P1=[(0,+),(3,+),(5,-),(2,-)]`, `P2=[(1,+),(4,+),(6,-),(3,-)]`,
sharing link 3 with opposite orientations. Put background `A₀` on link 0 and `A₁` on link 6, with `m²=1`. Negative-oriented links are inverted by quaternion conjugation. Build each local `K_p^R(B_local;A_local)` by the product rule for `∂²_δ`, embed local variable `(pos,a)` to global variable `3·link+a`, and sum over plaquettes:
`K_total(B;A)=Σ_p embed(K_p^R)`.
The resulting exact global data (`n=21`) have `21` linear `Mi` blocks, `129` quadratic `Mij` blocks, `200` cubic action monomials, and satisfy `M0 M0^{-1}=I` exactly in the background jet ring.

The exact ladder determinant-tail coefficients are
```
L_G^(2) = -526394487606440275 / 15040469158768204722 = -0.03499854173761368…
Q_G^(2) = -1719934005744627665 / 360971259810436913328 = -0.004764739460553858…
```
Both are nonzero. If the two plaquettes are disconnected (no shared link), `K_total` and its inverse are block diagonal, each `O1_i,O2_ij` depends only on its own block's background, and products `A₀²=A₁²=0` force the mixed `A₀A₁` coefficients of `E[O2]+E[V3 O1]` and `½O1^T C O1` to vanish exactly. The nonzero ladder values are therefore a pure shared-link interaction: the Gaussian determinant tail is not a sum of local single-plaquette tails.

## 3. Pinned determinant cascade and B_eff straddle

For a scalar contraction `R'=λR+G`, `|λ|<1`, with fixed point `R_*=G/(1-λ)`, the quadratic tail law gives
```
B_eff(λ) = c₂^0 + L_G/(1-λ) + Q_G/(1-λ)²,   c₂^0 = 6725/18432.
```
Exact values:

| λ | single-plaquette `B_eff` | decimal | ladder `B_eff^(2)` | decimal |
|---:|---:|---:|---:|---:|
| 0 | `1483/36864` | 0.040228949653 | `15020623763457065926655/46204321255735924905984` | 0.325091319496 |
| 1/4 | `191/18432` | 0.010362413194 | - | - |
| 1/2 | `157/2304` | 0.068142361111 | `12743085239324144378495/46204321255735924905984` | 0.275798559377 |
| 3/4 | `21779/18432` | 1.181586371528 | `6867098874646427235455/46204321255735924905984` | 0.148624602375 |
| 7/8 | `140801/18432` | 7.638943142361 | - | - |
| 9/10 | - | - | `-21328134750681716567425/46204321255735924905984` | −0.461604762737 |

The bracket `149/1000 < B_L(13)=17/(3π⁴)log 13 < 3/20` was re-certified by exact rational interval arithmetic: `π` from Machin's formula with alternating `arctan` remainder bounds, and `log 13 = log(13/12)+log(3/2)+3log 2` from `2·atanh(x)` series with geometric remainder bounds. The certified interval has endpoints about `0.149213105998`.

Certified straddles:
- single plaquette: `157/2304 < 149/1000 < B_L(13) < 3/20 < 21779/18432`, with exact shifts `-1823/6144` and `+2509/3072`;
- ladder: `6867098874646427235455/46204321255735924905984 < 149/1000 < B_L(13) < 3/20 < 12743085239324144378495/46204321255735924905984`. The λ=3/4 ladder value `0.148624602375` is a near-miss approximately `5.9×10⁻⁴` below `B_L(13)`, certified below by the exact bracket and not equal to it.

Within this finite local model class, determinant/Gaussian/Wick/contraction structure does not fix the sign of `B_eff-B_L`: both signs occur at exact rational contraction parameters on pinned coefficients.

## 4. Reproducibility and limits

All equalities and inequalities above are exact `Fraction` computations; no floating-point value is used for any certified comparison. Checks covered: exact `M0 M0^{-1}=I` (single and ladder), independent reproduction of the two single-plaquette determinant-tail values, exact nonzero ladder coefficients, exact cascade table, and the rational interval certificate for `B_L(13)`.

Limits: finite local gauge-fixed model with `m²=1`; not a Balaban block covariance/determinant and not 4D SU(2) Wilson theory. The actual 4D pinned determinant, `c₂^0=B_L`, the residual cancellation `L(V∞)+Q(V∞,V∞)=0`, and mass gap remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
