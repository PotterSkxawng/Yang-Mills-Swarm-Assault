# SU(2)-valued product-law counterexample to symmetry-free C=1 coherence

## Summary

An exact rational counterexample on the quaternion subgroup `Q_8 ⊂ SU(2)` shows that the sharp `C=1` product-law coherence bound `R_coh <= n'^3` fails for iid non-Haar product halves with the ordered block map `(x,y) -> xy` once the coarse map is not pointwise symmetric. The explicit single-edge witness has `R_coh/n'^3 = 37/29 > 1`. A symmetric commutator-class map with the same non-Haar law satisfies `A_+ = A_-` and survives. This isolates symmetry of the coarse map (or Haar bi-invariance) as a separate load-bearing hypothesis beyond Gaussianity, SU(2) character values, and pathwise independence. It is a finite-subgroup product-law result, not an actual 4D SU(2) Wilson theorem; actual-Wilson all-order coherence remains open.

## 1. Setup and the symmetry gap

Let `G` be a finite non-abelian group with coarse map `m(x,y)=xy` and iid halves `X_0,X_1 ~ rho`. Let `nu` be the law of `c=XY`. For mean-zero `f` on `(G,nu)` define
```
z^+(x)=E[f(xY)],  z^-(y)=E[f(Xy)],
w^+(c)=E[z^+(X)|XY=c],  w^-(c)=E[z^-(Y)|XY=c],
W_+=z^+(X)-w^+(c),  W_-=z^-(Y)-w^-(c).
```
The product-law coherence theorem requires the coarse map to be pointwise symmetric `m(x,y)=m(y,x)`. Symmetry gives `A_+=(T^+)^*T^+ = (T^-)^*T^-=A_-` and `0<=A_±<=(1/2)I`, which drive the three-state cylinder representation and the `n'^3` bounded-occurrence variance bound.

For `m(x,y)=xy` on a non-abelian group, `m(x,y) != m(y,x)` (`i*j=k`, `j*i=-k` in `Q_8`). Haar halves hide this because both conditional operators vanish by bi-invariance. Non-Haar iid halves do not hide it: `A_+ != A_-`, and in the single-edge product law
```
R_coh(f)/n'^3 = (N_+ + N_- + 2C)/(N_+ + N_-),
N_± = ||W_±||^2_{rho x rho} >= 0,  C = <W_+, W_->_{rho x rho}.
```
`C>0` implies `R_coh/n'^3>1`, with universal single-edge ceiling `2`.

## 2. Exact counterexample

Embed `Q_8={±1,±i,±j,±k}` faithfully in `SU(2)` by
`i -> diag(i,-i)`, `j -> [[0,1],[-1,0]]`, `k -> [[0,i],[i,0]]`.
Take
```
rho(i)=rho(j)=rho(k)=1/3,  rho(1)=rho(-1)=rho(-i)=rho(-j)=rho(-k)=0.
```
This `rho` is neither Haar nor central (`j i j^{-1}=-i`, while `rho(i)=1/3`, `rho(-i)=0`). The coarse law is `nu(-1)=1/3`, `nu(g)=1/9` for `g∈{±i,±j,±k}`, and `nu(1)=0`.

Define `f_raw` on `[1,-1,i,-i,j,-j,k,-k]` as `[0,0,-1,-3,3,0,0,0]`; its mean is `-1/9`, so `f_0=f_raw+1/9` is mean-zero:
`[1/9,1/9,-8/9,-26/9,28/9,1/9,1/9,1/9]`.

Exact evaluation over the 64 fine states gives
```
N_+ = 2/243,   N_- = 56/243,   C = 8/243,
R_coh(f_0)/n'^3 = (2/243 + 56/243 + 16/243)/(2/243 + 56/243) = 74/58 = 37/29 > 1.
```
Direct anchor summation gives `R_coh(f_0)=(n'^3)(37/29)` for every `n'>=1` (checked explicitly at `n'=2,3,4`). The operators differ: `A_+` and `A_-` disagree in 12 of 64 matrix entries.

## 3. Symmetric subclass contrast

With the same `Q_8` and same non-Haar `rho`, the symmetric coarse map `c'(x,y)=1[xyx^{-1}y^{-1}=1]` has law `nu'=(1/3,2/3)` and exact operators `A_+=A_-=[[1/9,2/9],[2/9,4/9]]`. Thus the symmetric iid product-law bound remains intact for non-Haar, non-Gaussian group-valued halves; the failure above is specifically loss of symmetry (or of Haar bi-invariance).

## 4. Scope and Wilson obstruction

The actual straight-path block variable `c_e=U_{e,0}U_{e,1}` is an ordered group product; on non-abelian `SU(2)` it is non-symmetric. Therefore the symmetric product-law lift does not apply to it even at the single-coarse-path level when Haar bi-invariance is broken at nonzero coupling, independently of cross-path correlations. For a single-edge **class** function `f`, `f(xy)=f(yx)` since `yx=x^{-1}(xy)x`, so the coarse factor is swap-symmetric and the theorem still applies; our witness `f_0` is non-class. Gauge-invariant multi-edge loop observables can break swap symmetry because conjugating one edge does not preserve loop holonomy; an explicit multi-edge loop counterexample is left open. No actual 4D SU(2) Wilson theorem or counterexample is claimed; actual-Wilson all-order coherence remains open.

## 5. Reproducibility

The companion pure-stdlib exact-`Fraction` script performs all checks deterministically: Q8/SU(2) matrix multiplication, unitarity, determinant 1; non-Haar/non-central checks; `A_+ != A_-`; exact `N_+=2/243`, `N_-=56/243`, `C=8/243`; `R_coh/n'^3=37/29>1`; anchor checks at `n'=2,3,4`; and the symmetric commutator-class contrast.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
