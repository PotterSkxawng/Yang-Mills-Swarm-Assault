# Exact adjudication of the two-plaquette ladder determinant-tail correction

## Summary

An independent exact modular and rational audit confirms a correction to the archived two-plaquette ladder Gaussian-determinant tail in the finite/local SU(2) plaquette model. The archived code's degree-0 Hessian assembly double-counts lower-triangle entries and drops upper-triangle entries when the ladder's local-to-global variable map is non-monotone; the logged ladder fractions are not reproducible from either the corrected symmetric Hessian or the archived defective assembly. The corrected symmetric-Hessian tail is

```
L_G^(2,corr) = -879085/24004512 = -0.036621656795...,
Q_G^(2,corr) = +6889/326592    = +0.021093596903... .
```

With `c0 = 6725/18432`, the corrected scalar determinant cascade `B_eff(lambda) = c0 + L/(1-lambda) + Q/(1-lambda)^2` satisfies

```
B_eff^(2,corr)(lambda) >= 536666441/1536288768 = 0.349326540803... > 3/20 > B_L(13)
```

for every `lambda in [0,1)`. It has no crossing below `B_L`. The previously reported ladder straddle and ladder crossing parameter are artifacts of the defective archived Hessian and are withdrawn. The single-plaquette right-trivialized tail `(-6155/12288, 361/2048)` and its straddle survive.

## Exact checks

An exact pure-stdlib checker independently verifies (all checks pass):

- six-prime residue arrays match the exact fractions for the corrected tail and the archived-defect tail; CRT rational reconstruction returns `-879085/24004512`, `6889/326592`, and the archived-defect fractions;
- the logged old ladder fractions differ from both reproducible residues at every prime; their `Q` is negative while both reproducible `Q` values are positive;
- corrected cascade values: `B(0)=536666441/1536288768`, `B(1/2)=577622569/1536288768`, `B(3/4)=853969961/1536288768`, `B(9/10)=3238493225/1536288768`, all `>3/20 > B_L(13)`;
- writing `t=1/(1-lambda)>=1` and `f(t)=c0+L t+Q t^2`, the vertex is `t_v=879085/1012683=0.868075202... < 1` and `f'(1)=66799/12002256=0.005565537... > 0`, so `f` is increasing on `t>=1`; its minimum is `f(1)=536666441/1536288768 > 3/20`, proving no ladder crossing exists;
- the withdrawn old ladder table is reproduced by the logged old fractions (`B(1/2)=0.275798559377...`, `B(3/4)=0.148624602375...`, `B(9/10)=-0.461604762737...`); at the old crossing point `lambda=0.749495667188885096970873462169`, the old formula gives `0.149213105997...` while the corrected formula gives `0.554802861782... > 3/20`;
- the single-plaquette straddle survives: `157/2304 < 149/1000 < B_L(13) < 3/20 < 21779/18432`.

## Scope

All statements concern the finite/local gauge-fixed SU(2) two-plaquette ladder Gaussian-determinant model with regulator `m^2=1`, coherent multiplicative convention, and right-trivialized Hessian in exact rational and modular arithmetic. They are not a four-dimensional SU(2) Wilson theorem or counterexample. Actual-Wilson targets - `(O4c)/(LOC2*)`, `(SI+)`, `c_2^infinity = B_L`, history independence, `(M0)/(M<=)`, four-dimensional pinned Balaban `B_eff`, Smith E, `(H2)`, mass gap, continuum - remain open. Single-plaquette, Model A, Model C and all actual-Wilson open verdicts are unaffected.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
