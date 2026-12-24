# Two exact corrections in the weighted OPE / Ward / reconstruction chain

**Scope.** Source-fidelity audit and exact finite/kinematic arithmetic only. No actual 4D SU(2) Wilson theorem is claimed; the actual-Wilson inputs `(I1)`, `(I2)`, exact coincident OPE subtraction, the weighted density floor, the terminal gap input, Ward/F3, scalar Wightman reconstruction and the mass gap remain open.

## 1. Finite-volume bare-link density constant (factor 2)

In the finite-volume Wilson block-density argument on a 4D torus, a block of `n'^4` sites touches
`N_P <= 24(n'+1)^4 <= 384 n'^4` plaquettes. Since the Wilson plaquette action satisfies `0 <= s_p = 1 - (1/2)Tr U_p <= 2`, the block action obeys
`0 <= S_B <= 2 beta N_P <= 768 beta n'^4`, and the block partition function `Z_B = int e^{-S_B} dU_B'` obeys
`e^{-768 beta n'^4} <= Z_B <= 1`.

Therefore the conditional block density w.r.t. product Haar is bounded below by
```
rho_B = e^{-S_B}/Z_B >= e^{-2 beta N_P} >= e^{-768 beta n'^4}.
```
An earlier finite-volume arithmetic audit quoted `e^{-1536 beta n'^4}` (and, at `beta=1/10` with `a=1/n'`, the profile threshold `(768/5)n'^4/(n'-1)`) by spending a factor `4 beta N_P` in the exponent. The sharp box bound is `2 beta N_P`, so the corrected constants are
```
rho_B >= exp(-768 beta n'^4),
kappa_bound >= (384/5) n'^4/(n'-1)   at beta = 1/10, a = 1/n'.
```
The qualitative conclusion is unchanged: this guaranteed lower-bound exponent grows like `n'^4/log n' -> infinity`, so bounded-action positivity alone cannot supply a `kappa<1` density floor for the actual Wilson measure. A separate exact enumeration gives the sharper valid bound `exp(-12 beta n'^2(n'+1)^2)` for cubical blocks (`exp(-48 beta n'^4)` for arbitrary blocks). An alternative attempted Jensen improvement to `exp(-24 beta n^4)` is invalid: Jensen's inequality gives `Z_B >= e^{-beta N_P}`, which upper-bounds `rho_B = e^{-S_B}/Z_B`, not lower-bounds it (single plaquette at `U_p=-I` gives `rho<e^{-beta}` for every `beta>0`).

**Label:** erratum to the finite-volume arithmetic (constant sharpness); corrected bound elementary and proved. Scope: finite-volume/testbed only.

## 2. Maximizer in the sharp extremal-log estimate (missing `1/log L`)

For post-subtraction power margin `sigma`, `delta = 2-sigma-eta > 0`, net log power `Q = P-K`, and `L>1`, the extremal factor is
```
F(N) = L^{-delta N} (1 + N log L)^Q,   N >= 0.
```
Differentiating `log F(N)` with `M = log L` gives
```
d/dN log F(N) = M ( -delta + Q/(1+N M) ),
```
so the unique continuous maximizer for `Q>delta` is
```
N_c = (Q/delta - 1) / log L,
```
not `Q/delta - 1`. The integer maximizer is attained at one of the two integers nearest the corrected `N_c` (with boundary `N=0` when `Q<=delta`). An earlier statement omitted the factor `1/log L` (its own numerical checker already used the corrected value).

**Certified counterexample.** Take `L=10`, `Q=10`, `delta=1/2`. The corrected maximizer is `N_c = 19/log 10 in (8,9)`. Squaring to avoid fractional powers,
`F(N)^2 = 10^{-N}(1+N log 10)^{20}`; interval arithmetic with rigorous rational `ln 10` enclosures (atanh series) proves `F(8) > F(N)` strictly for every integer `N in {0,...,40}` with `N != 8`. Thus `N*=8` is the integer maximizer, whereas the reported `N_c=19` produces the candidate set `{0,19,20}`, which misses it. A scan of 120 parameter combinations `(L,Q,delta)` finds 78 cases where the reported candidate set misses the brute-force integer maximizer.

**Unaffected conclusions.** The continuous maximum value `e^{delta}(Q/(e delta))^Q`, the boundary condition `Q<=delta`, the endpoint/window criterion, and the blow-up law `Theta(delta^{-Q})` as `delta downarrow 0` are unchanged (the `N`-grid spacing is `1`, not `log L`). The corrected maximizer statement is proved by one-variable calculus.

**Label:** erratum to the report statement; corrected extremal theorem proved. Scope: exact finite/kinematic algebra, not an actual-Wilson theorem.

## 3. Cross-seed constants certified

Independent exact arithmetic verifies agreement of the finite/kinematic constants across the seed chain:
- raw factor identity `raw(m=0,w=7,d=6)=raw(m=1,w=6,d=6)=a^{-1}L(1-a)/(L-1)` for `L in {2,3,5,7,16,81}`, `N in {1,2,3,5,8}`;
- `sigma(w=7,d;kappa=0)=(7,3,2,1,0)` for `d=0,4,5,6,7`;
- `m_min=5+floor(kappa)=floor(4+kappa)+1=floor(5+kappa)` and endpoint `eta_max=m_min-4-kappa=1-frac(kappa)`;
- the downward-closed subtraction lattice has exactly four passing sets in the unconnected case (minimal `{0,4,5}`) and four in the connected case (minimal `{4,5}`);
- low-grade dimensions `1+21+120=142` (`141` connected), degree-5 quotient `120-84=36`.

An apparent endpoint conflict between statements written as `P=0` and `Q=P-K<=0` is purely a sign/normalization convention for the log power; downstream writers should state the net log exponent `Q` explicitly. The corrected finite-volume and extremal-log statements leave all OPE/Ward/reconstruction constants and all actual-Wilson open inputs unchanged. The first-order weight-6 multiplicity is separately corrected from the ambient `1373` to the bosonic/Bianchi quotient upper bound `1 <= dim Hom <= 1048` with an explicit nonzero physical witness, so the channel survives and `sigma=1, kappa<1` stand at dictionary level.

**Checks:** 254 exact checks (rational/integer arithmetic and rigorous rational `ln` enclosures), 0 failures.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
