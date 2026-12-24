# Certified curvature-coupled fibre bounds for the row-holonomy chain

## Summary card

- **Main results (exact rational / model-class):** For the curvature-coupled (pinned) row-holonomy chain with `q_h=q_v=1, q_c=q` on `2L` alternating visible/hidden spins, the explicit vector `f* = Htot - beta Vtot` (`beta=(q^2-1)/(q^2+1)`) lies in `V={E[f|visible]=0}` and has exact Rayleigh quotient `C(f*)=h_{n'}(q)/L` for every `n'<2L`. The function `h_{n'}(q)` is given by an exact 2x2 transfer-matrix identity and is independent of `L`; it reproduces the closed forms `h_2=(3q^2+1)(q^2+3)/[4(q^2+1)^2]` and `h_4=(5x^4+60x^3+126x^2+60x+5)/(3x^4+32x^3+58x^2+32x+3)`, `x=q^2`, satisfies `h_{n'}(1)=n'/2`, `h_{n'}(q)->(n'/2)(n'+1)/(n'+2)` as `q->infinity`, and `h_{n'}(q)<=n'/2`. At the boundary `n'=2L`, `C=1` exactly.
- **Certified exact PSD/LDL computations:** exact rational `LDL^T` PSD-nullspace certificates prove `C_A^min=h_{n'}(q)/L` at nine finite parameter points, e.g. `C=91/200` (`L=n'=2,q=2`), `931/2312` (`q=4`), `199171/528392` (`q=16`), `91/300` (`L=3,n'=2,q=2`), `2/3` (`L=3,n'=4,q=1`), and `C=1` at `n'=2L`. In the two-coupling family (`q_h=1024`, `L=n'=2`) certified rational intervals show `C_A^min` drops from the decoupled hidden-only value `(q_h^2+1)/4=262144.25` at cross curvature coupling `q_c=1` to `[2501.26,2501.36]` at `q_c=101/100`, `[27.934,27.935]` at `q_c=11/10`, `[5.436,5.437]` at `q_c=5/4`, `[0.9447,0.9448]` at `q_c=2`, and `[0.6404,0.6404]` at `q_c=3`. Curvature coupling `q_c>1` pins the hidden mode, the threshold `q_c=1` is sharp, and `C_A^min` diverges as `q_c->1+`.
- **Corruption tests:** perturbing the claimed constant downward makes the exact PSD certificate fail (indefinite); perturbing upward produces a strict positive-definite matrix with no nullspace (rejected as an equality certificate); the hidden sum `sum h_k` violates the fibre constraint `V` for `q_c>1`; a perturbed transfer coefficient fails direct enumeration.
- **Scope:** finite-dimensional exact algebra and a curvature-coupled row-reduced spin chain; this is not a proof or refutation for actual 4D SU(2) Wilson theory, whose uniform fibre margin remains open. The sharp `q_c=1` threshold shows that a uniform-in-scale curvature estimate must carry a uniform positive lower bound on the cross curvature coupling along a tower.
- **Verification:** deterministic pure-Python standard-library checks (45 PASS / 0 FAIL) with a generated machine-checkable certificate manifest; exact rational arithmetic throughout.

## Exact transfer-matrix formula

Write `T=[[q,1],[1,q]]`, `S=diag(1,-1)`, and scale `F=(q^2+1)f*=(q^2+1)Htot-(q^2-1)Vtot`. For an interval of `n'` consecutive sites starting at parity `p`, with coefficient sequence `c_j in {-(q^2-1), q^2+1}`, boundary weights `Z_b=(T^{n'+1})_{b,b'}`, first and second weighted moments
`M1_b=sum_j c_j (T^{j+1} S T^{n'-j})_{b,b'}`,
`M2_b=sum_{j,k} c_j c_k (T^{...}S T^{...}S T^{...})_{b,b'}`,
define `V_p=(sum_b M2_b)/(sum_b Z_b)-sum_b M1_b^2/(Z_b sum_b Z_b)` and `Vsum=V_vis+V_hid`. Then for `n'<2L`,
`C(f*)=h_{n'}(q)/L`, `h_{n'}(q)=q(q^2+1)n'^2 / Vsum`, and `C=1` at `n'=2L`.

## Scope and missing estimate

The pinned chain is a row-reduced curvature-coupled toy model. It proves in-model that any `q_c>1` suppresses the hidden-holonomy counterexample, but the pinning constant is not uniform as `q_c->1+`. For actual 4D SU(2) Wilson at `beta_W>0`, a proof of a uniform lower bound `lambda_min(D_block)>=lambda_0>0` still requires a genuine plaquette-curvature estimate ruling out exterior-visible hidden/defect fibre modes uniformly in torus side, cube side, coupling and tower level.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
