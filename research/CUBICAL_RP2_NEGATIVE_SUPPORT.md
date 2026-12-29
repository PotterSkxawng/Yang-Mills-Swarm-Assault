# Explicit cubical RP^2 in Z^4 with negative SU(2) Wilson all-fundamental amplitude

**Campaign context:** alternate-framework attacks on 4D SU(2) Wilson (duality / loop-gas positivity).

**Labels:** `COUNTEREXAMPLE` (exact, actual finite 4D SU(2) Wilson character expansion on the 4D cubical lattice), `PROVED` (exact topology/embedding certificate), `OPEN` (4D SU(2) Wilson existence, mass gap, continuum limit, and Clay problem remain open).

## Result

There is an explicit closed cubical surface `A` embedded in `Z^4` (and without wrap in the periodic `3^4` torus) made of **28 unit squares**, **56 links** (every link of degree exactly 2), and **29 vertices** (every vertex link a single cycle). It is connected, nonorientable, and has `chi = V - E + F = 1`, i.e. `A` is homeomorphic to `RP^2`.

Its exact all-fundamental SU(2) amplitude is
\[
\operatorname{Amp}_A\!\left(\tfrac12,\dots,\tfrac12\right)
=\int_{\mathrm{SU}(2)^{56}}\prod_{p\in A}\operatorname{Tr}(\text{holonomy}_p)\,dU
=-\frac{1}{2^{27}}=-\frac{1}{134217728}.
\]

Consequently, the fixed-support contribution to the 4D SU(2) Wilson partition function on the `3^4` torus, in the standard convention `W_beta(U)=exp((beta/2)Tr U)` (Wilson action `S_p=1-(1/2)Tr U_p`, fundamental activity `t_{1/2}(beta)=beta/2+O(beta^3)`), is
\[
I_A(\beta)=-2^{-27}\,t_{1/2}(\beta)^{28}+O(\beta^{29})
=-2^{-55}\beta^{28}+O(\beta^{29})<0
\qquad (0<\beta<\beta_0).
\]
Here `-2^{-55}=-1/36028797018963968`. Under the literal weight `exp((beta/4)Tr U)` the leading coefficient is `-2^{-27}\cdot 4^{-28}=-2^{-83}<0`; the sign is convention-independent.

**Consequence.** Global cubical positivity / termwise nonnegativity of connected-support coefficients of the actual 4D SU(2) Wilson character expansion is **false** on the actual 4D hypercubic lattice. It is not enough that nonorientable counterexamples be abstract: a genuine embedded cubical `RP^2` already produces a strictly negative all-fundamental coefficient and a strictly negative fixed-support sector for small `beta>0`. Any loop-gas/random-cluster/duality representation requiring a nonnegative weight for every closed cubical support cannot represent actual 4D SU(2) Wilson.

**Scope.** This refutes termwise support-positivity, not positivity of the SU(2) Wilson measure itself (the measure is positive; other supports compensate). It proves no statement about existence, mass gap, continuum limit, Osterwalder-Schrader axioms, or the Clay problem, all of which remain open. Signed regroupings into positive nonlocal weights, alternative dual representations, and minimality of the 28-square construction remain open.

## The 28-square cubical RP^2

Write a unit square as `(b; e_i,e_j)`, with base vertex `b=(x,y,z,w) in Z^4` and unit axes `e_i,e_j` (`i<j`). Its four links in canonical cyclic order are
\[
[(b,e_i),\ (b+e_i,e_j),\ (b+e_j,e_i),\ (b,e_j)],
\]
with face holonomy `Tr(U_{l_0}U_{l_1}U_{l_2}^{-1}U_{l_3}^{-1})`.

```
M (w=0), 7 squares (Mobius band):
  (1,-1,-2,0; e2,e3)   (1,0,-2,0; e2,e3)   (1,0,-1,0; e2,e3)
  (0,0,0,0; e1,e2)     (0,-1,0,0; e1,e2)   (0,-1,-1,0; e1,e3)
  (0,-1,-1,0; e1,e2)
embedded disk C shifted to w=1, 7 squares:
  (1,-1,-1,1; e2,e3)   (1,-1,-2,1; e2,e3)  (1,0,-2,1; e2,e3)
  (0,-1,-1,1; e2,e3)   (0,1,-1,1; e1,e3)   (0,0,-1,1; e1,e2)
  (0,0,-1,1; e2,e3)
vertical collar gamma x [0,1], 14 squares:
  (0,-1,-1,0; e2,e4)   (0,-1,-1,0; e3,e4)  (0,-1,0,0; e2,e4)
  (0,0,-1,0; e1,e4)    (0,0,0,0; e2,e4)    (0,1,0,0; e1,e4)
  (1,-1,-2,0; e2,e4)   (1,-1,-2,0; e3,e4)  (1,-1,-1,0; e3,e4)
  (1,-1,0,0; e2,e4)    (1,0,-2,0; e2,e4)   (1,0,-1,0; e3,e4)
  (1,1,-2,0; e3,e4)    (1,1,-1,0; e3,e4)
```

`M` is a cubical Möbius band in `Z^3 x {0}` (`V=14,E=21,F=7,chi=0`, boundary `gamma` a single 14-edge loop). `C` is an embedded 7-square cubical disk in `Z^3` filling `gamma` (`V=15,E=21,F=7,chi=1`). Shifting `C` to `w=1` and attaching the vertical collar `gamma x [0,1]` gives an embedded disk in `Z^4` with boundary `gamma` at `w=0`, disjoint from `M` except along `gamma`. Their union `A` is the closed cubical `RP^2` listed above. After translation `(x,y,z,w) -> (x,y+1,z+2,w)` all vertices lie in `{0,1,2}^4` with spans `(1,2,2,1)`, so `A` embeds without wrap in the periodic `3^4` torus.

## Exact verification

The certificate script (attached as `cubical_rp2_checks.py`; log attached as `cubical_rp2_checks.log`) uses pure Python 3 stdlib and exact `Fraction` arithmetic and reports **32 PASS / 0 FAIL**:

- **Geometry/topology:** 28 distinct unit squares; 56 distinct unit links, every link degree 2; connected; `V=29`, `E=56`, `F=28`, `chi=1`; every vertex link is a single cycle (valences `3^12, 4^11, 5^4, 6^2`); nonorientability via signed-orientation contradiction with an explicit odd-twist closed face walk; fits in `{0,1,2}^4`. Closed connected nonorientable surface with `chi=1` is `RP^2`.
- **Exact amplitude:** two independent exact implementations of the SU(2) slot/Temperley-Lieb rule both give `Amp_A = -1/134217728 = -2^{-27}`. Calibrations: cube sphere `+1/16`; abstract nonorientable `K5` polygonal quadrangulation (`k=5`) `-1/256`; abstract `F=2,k=3` `-1/8`; abstract `F=3` `RP^2` `-1/4`; Klein bottle double of the Möbius band (`k=2,F=28`) `+2^{-28}`.
- **Negative controls:** deleting or duplicating a face, replacing a face by another, or replacing a link by a nonincident link is rejected (link degree != 2); swapping two slot positions of one face changes the exact amplitude to `+2^{-28}`.
- **Character expansion / coefficient:** using `c_{1/2}(x)=2I_2(2x)/x=x+x^3/3+O(x^5)`, standard `W_beta=exp((beta/2)Tr U)` gives leading coefficient `-2^{-27}\cdot 2^{-28}=-2^{-55}`; literal `exp((beta/4)Tr U)` gives `-2^{-27}\cdot 4^{-28}=-2^{-83}`. Every non-fundamental spin raises the `beta` order by at least 1, so `I_A(beta)=-2^{-55}beta^{28}+O(beta^{29})<0` for small `beta>0`.

**Notation note.** The displayed weight `exp((beta/4)Tr U)` in earlier internal drafts corresponds to activity `beta/4+...`, whereas the value `t_{1/2}=beta/2+...` corresponds to the standard weight `exp((beta/2)Tr U)`. This factor-2 convention mismatch does not change any sign conclusion; both leading coefficients are stated above.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
