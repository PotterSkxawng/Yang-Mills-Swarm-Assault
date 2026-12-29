# Necessity of the upper density bound in the bounded-density resampling-Poincaré barrier

**Labels (strict):** `PROVED`, `COUNTEREXAMPLE`, `OPEN`. Nothing here is a 4D SU(2) Wilson proof or a Wilson counterexample; all actual 4D SU(2) Wilson targets remain open.

## Integrator card

- **Exact claims / labels.**
  1. **Mixture/projection lemma (`PROVED`).** Let `ν` be uniform on `{±1}^M` (or `F_2^M`), `C≤F_2^M` a codimension-`s` subspace (`|C|=2^{M-s}`), `μ=aν+(1-a)Unif(C)`, `0<a<1`, and `f=1_C`. Then `ρ(U)=a+(1-a)2^s 1_C(U)` has exact floor `a>0` and ceiling `b=a+(1-a)2^s`; `p:=μ(C)=a+(1-a)2^{-s}`, `Var_μ(f)=p(1-p)≥a(1-a)(1-2^{-s})`; for a 4D torus cube of `4n^4` links and `L^4` anchors,
     `E_n(f) ≤ (L^4/n^4) a 2^{4n^4-s}`, hence
     `λ_n(μ) ≤ (L^4/n^4) 2^{4n^4-s}/[(1-a)(1-2^{-s})]`.
     For singleton blocks on `N` sites, `E_1(f)≤aN2^{1-s}`, `λ_1(μ)≤N2^{1-s}/[(1-a)(1-2^{-s})]`.
  2. **One-sided density floor fails (`PROVED` + `COUNTEREXAMPLE`, abstract product).** For every `a∈(0,1)` there are finite product spaces of arbitrarily large `N` and measures with `dμ/dν≥a` everywhere and finite ceiling `b`, yet `λ_1→0`. Taking `s=⌈2log2N⌉`, `λ_1≤2/[N(1-a)]→0`, while at `a=1/2` the ceiling ratio is `b/a=1+2^s=O(N²)` (polynomial). Thus the upper density bound `b<∞` cannot be dropped from the two-sided bounded-density barrier; even a polynomial ceiling does not yield a dimension-free bound.
  3. **Gauge-invariant 4D Z2 torus family (`PROVED` + `COUNTEREXAMPLE`, 4D Z2 lattice-gauge model, not SU(2) Wilson).** On the 4D torus `Λ_L` (`L≥2`, `V=L^4` vertices, `M=4V` links), choose `s≤3V-3` independent gauge-invariant plaquette-parity constraints (`rank ∂_2=3V-3`, verified exactly for `L=2,3,4`), let `C=ker Q`. Then `μ=aν+(1-a)Unif(C)` is gauge-invariant with strictly positive full support (`ρ≥a>0` everywhere) and finite ceiling `b/a=1+((1-a)/a)2^s`; the bounded gauge-invariant `f=1_C` satisfies `λ_n(μ)≤(L^4/n^4)2^{4n^4-s}/[(1-a)(1-2^{-s})]`. For `n=1`, `L=2^j`, `a=1/2`, `s=4+2log2V=4+8j`, this gives `λ_1→0` (`L=2: ≤512/4095`; `L=4: ≤8192/1048575`; `L=8: ≤131072/268435455`) while `b/a=1+16V²=1+M²` is polynomial in the number of links `M=4V`. Along the UV-wing sequence `β_k=k+2`, `L_k=2^{3k/2}`, `n_k=2^k n_0` (`n_0=2`, even `k≥12`), `s_k=64·2^{4k}+4k-8≤3V_k-3` gives
     `λ_{n_k}(μ_k) ≤ 4/A_k = 2^{6-2k}→0`, `A_k=L_k^4/n_k^4=2^{2k-4}`, with fixed floor `a=1/2` and ceiling `log2(b/a)≤s_k+1=64·2^{4k}+4k-7=O(V_k^{2/3})=o(V_k)` (unbounded, subexponential in volume).
  4. **Sharp two-sided necessity (`PROVED`).** The two-sided bounded-density barrier `λ_n≥a/b` for `0<a≤ρ≤b<∞` is correct and intact, but **both** uniform bounds are essential: `a=0` fails by the parity boundary, and `b=∞` (no uniform ceiling) fails by claims 2-3. Any bounded-density comparison or barrier needs a uniform two-sided ratio `a/b`, not a floor alone.
- **Scope:** exact finite product-probability theorem and abstract/product counterexamples; claim 3 is a finite 4D `Z_2` lattice-gauge model with strictly positive density floor, not a `β`-Gibbs measure, not SU(2), not actual 4D SU(2) Wilson. No toy/finite-model result is promoted to actual Wilson.
- **Constants:** `δ=2^{-s}`; `p=a+(1-a)δ`; `Var=p(1-p)≥a(1-a)(1-δ)`; `E_n(f)≤(L^4/n^4)a2^{4n^4-s}`; `λ_n≤(L^4/n^4)2^{4n^4-s}/[(1-a)(1-δ)]`; generic `s=⌈2log2N⌉`, `b/a=1+((1-a)/a)2^s`; torus `rank∂_1=V-1`, `rank∂_2=3V-3`, `dim Z_1=3V+1`; fixed `n=1`: `s=4+8j`, `λ_1≤2/[L^4(1-2^{-s})]`, `b/a=1+16L^8=1+M²` at `a=1/2`; UV wing `A_k=2^{2k-4}`, `s_k=64·2^{4k}+4k-8`, `λ_{n_k}≤2^{6-2k}`, `log2(b/a)≤64·2^{4k}+4k-7`.
- **One-line public summary:** The bounded-density resampling-Poincaré theorem needs both density bounds: a fixed positive density floor alone-even with a polynomial or subexponential-in-volume ceiling and gauge invariance on a 4D Z2 torus-admits full-support hidden-subspace measures with `λ_n→0`.
- **Opening exploited → result → change:** The two-sided bounded-density barrier (`λ_n≥a/b` under `0<a≤ρ≤b<∞`) showed `a>0` is essential via the parity boundary, but left open whether `b<∞` is essential; existing hidden-mode counterexamples had `a=0` or violated a local/joint density hypothesis. The new mixture/projection lemma and gauge-invariant subspace families show a uniform floor `a>0` alone is not a barrier (polynomial ceiling at `n=1`, subexponential-in-volume ceiling along the UV wing), while every finite member still satisfies `a/b≤λ` so the two-sided theorem is not contradicted. Scope of the bounded-density barrier and hidden-mode counterexample class is sharpened accordingly; actual 4D SU(2) Wilson remains `OPEN`.

## 1. Setting

Let `ν` be product uniform measure on `F_2^M` (identified with `{±1}^M`). For a block `V⊂{1,…,M}`, let `F_{V^c}=σ(U_i:i∉V)` and `P_x f=E_μ[f|F_{V_x^c}]`. On the 4D torus `Λ_L=(Z/LZ)^4` with `V=L^4` vertices and `M=4V` links, for cube side `1≤n≤L` and anchor `x`, `V_x` is the set of links based in `x+[0,n)^4`; it has `|V_x|=4n^4` links and every link belongs to exactly `n^4` anchored cubes. Define
```
E_n^μ(f) := n^{-4} ∑_{x∈Λ_L} E_μ Var_μ(f | F_{V_x^c}),
λ_n(μ) := inf_{f bounded nonconstant} E_n^μ(f)/Var_μ(f).
```
The two-sided bounded-density theorem states: if `ν` is product on a finite product space and `μ≪ν` has density `ρ=dμ/dν` with `0<a≤ρ≤b<∞`, then `E_n^μ(f) ≥ (a/b) Var_μ(f)`, i.e. `λ_n(μ)≥a/b`, for every block family with equal per-site multiplicity. Its standard parity example (`a=0,b=2`, even-parity measure on `{±1}^N`, `f=x_1`) has `λ_1=0`, so `a>0` is essential. The question here: is a uniform **upper** bound `b<∞` also essential, or does a uniform floor `a>0` alone imply a dimension-free positive lower bound?

## 2. Mixture/projection lemma (`PROVED`)

Let `M≥1`, `ν=Unif(F_2^M)`, `C≤F_2^M` a linear subspace of codimension `s≥1` (`|C|=2^{M-s}`), `0<a<1`, and
```
μ := a ν + (1-a) Unif(C),        ρ(U) = a + (1-a) 2^s 1_C(U).
```
Then `min ρ=a>0`, `max ρ=b:=a+(1-a)2^s`, and `b/a=1+((1-a)/a)2^s`. Put `f=1_C` and `δ:=2^{-s}`.

**(a) Density and variance.** `ν(C)=2^{-s}=δ`, so `p:=μ(C)=a+(1-a)δ` and
`Var_μ(f)=p(1-p)=(a+(1-a)δ)(1-a)(1-δ) ≥ a(1-a)(1-δ)>0`.

**(b) Conditional variance.** Fix a block `V` of size `d=|V|`; let `Y=U_{V^c}` and write `ν_Y, μ'_Y` for the laws of `Y` under `ν` and `μ':=Unif(C)`, with densities relative to counting measure. For `y∈F_2^{M-d}` let `w(y):=aν_Y(y)/(aν_Y(y)+(1-a)μ'_Y(y))` when the denominator is positive (the posterior weight of the `ν`-component given `Y=y`). Under `μ'`, `f=1_C=1` `μ'`-a.s.; under `ν`, `f` is `{0,1}`-valued. For binary `f` with `q_y:=E_{ν_Y}[f|Y=y]`, the mixture conditional mean is `p_y=w(y)q_y+(1-w(y))·1`, so `1-p_y=w(y)(1-q_y)≤w(y)` and `Var_μ(f|Y=y)=p_y(1-p_y)≤w(y)` for every `y` with `μ'_Y(y)>0`. If `y∉proj_{V^c}(C)`, then `μ'_Y(y)=0` and `f=0` `ν_Y`-a.s. (no vector of `C` has exterior `y`), so this case contributes zero. Averaging:
```
E_μ Var_μ(f|F_{V^c}) ≤ E_μ[w(Y) 1_{Y∈proj_{V^c}(C)}]
 = ∑_{y∈proj C} μ_Y(y) · aν_Y(y)/μ_Y(y)
 = a ν_Y(proj_{V^c}(C)) ≤ a · |C| / 2^{M-d} = a 2^{d-s}.
```
The last inequality holds because `proj_{V^c}(C)` is the image of `C` under a linear map, so its cardinality is at most `|C|=2^{M-s}`, while `ν_Y` is uniform on `2^{M-d}` exterior configurations.

**(c) Torus and singleton forms.** Averaging over the `L^4` anchors with normalization `n^{-4}`:
```
E_n(f) ≤ n^{-4} L^4 a 2^{4n^4-s},
λ_n(μ) ≤ (L^4/n^4) 2^{4n^4-s}/[(1-a)(1-2^{-s})].        (2.1)
```
For singleton blocks on `N` sites (`d=1`, normalization `1`, `N` anchors):
```
E_1(f) ≤ a N 2^{1-s},      λ_1(μ) ≤ N 2^{1-s}/[(1-a)(1-2^{-s})].   (2.2)
```
This proves the lemma. ∎

**Mechanism.** Under `Unif(C)`, `f=1_C` is constant; under `ν`, the exterior of a small block sees `C` only through a projection of relative size `≤2^{d-s}`. Mixing with weight `a` keeps a density floor `a`, but the posterior weight of `ν` given a typical exterior is only `O(a2^{d-s})`, which upper-bounds the conditional variance. The ceiling `b≈(1-a)2^s` grows as `log b≈s`, trading an unbounded ceiling for the floor.

## 3. One-sided density floor fails (`PROVED` + `COUNTEREXAMPLE`, abstract product)

Fix any `a∈(0,1)`. On `F_2^N` with `ν` uniform, choose `s=⌈2log2 N⌉` and any codimension-`s` subspace `C_N`. Let `μ_N=aν+(1-a)Unif(C_N)` and `f_N=1_{C_N}`. By (2.2),
```
λ_1(μ_N) ≤ N 2^{1-s}/[(1-a)(1-2^{-s})] ≤ 2/[N(1-a)] → 0.
```
The density is positive everywhere with floor `a`; its ceiling ratio is `b_N/a=1+((1-a)/a)2^s ≤ 1+2((1-a)/a)N²`, polynomial in `N` (at `a=1/2`, `b/a=1+2^s≤1+2N²`; when `N` is a power of two, `2^s=N²`, `b/a=1+N²` exactly). For every finite `N` the two-sided bounded-density theorem applies with `a/b_N≈a/N²>0`, consistent with `λ_1≥a/b_N`, but along `N→∞` no uniform positive constant survives. Hence the conclusion of the bounded-density barrier is false under the sole hypothesis `inf_N inf ρ_N=:a>0` without a uniform ceiling `sup_N sup ρ_N<∞`; even a polynomial ceiling ratio does not restore a dimension-free bound.

## 4. Gauge-invariant 4D Z2 torus family (`PROVED` + `COUNTEREXAMPLE`)

### 4.1 Gauge-invariant linear constraints

Let `L≥2`, `Λ_L=(Z/LZ)^4`, `V=L^4` vertices, `M=4V` Z2 links. Vertex gauge transformations flip all links incident to a vertex; their coboundary masks form a subspace of `F_2^M` of dimension `V-1`. A plaquette parity `q_p(U)=∏_{e∈∂p}U_e` is gauge invariant because a vertex meets a plaquette boundary in 0 or 2 links. The boundary map `∂_2:F_2^{C_2}→F_2^{C_1}` has rank `dim B_1=dim Z_1-dim H_1`, with `dim Z_1=M-(V-1)=3V+1` and `dim H_1(T^4;F_2)=4`, so
```
rank ∂_2 = 3V-3.                                                       (4.1)
```
Thus `s` linearly independent local plaquette-parity characters exist for every `1≤s≤3V-3`. Exact F2 Gaussian elimination for `L=2,3,4` verifies `rank(coboundary)=V-1`, `rank(plaquettes)=3V-3`, `dim Z_1=3V+1`, and plaquette gauge invariance.

Choose `1≤s≤3V-3` independent plaquette characters `q_1,…,q_s`, let `Q:F_2^M→F_2^s` be their bit map, and let `C:=ker Q`. Because every `q_i` is gauge invariant, `C` is invariant under every vertex gauge transformation. Define
```
μ := a ν + (1-a) Unif(C),             ρ(U)=a+(1-a)2^s 1_C(U),
```
where `ν` is product uniform on all links. Both `ν` and `Unif(C)` are gauge-invariant, so `μ` is gauge-invariant; `ρ≥a>0` everywhere, so `μ` has strictly positive full support, with finite ceiling `b=a+(1-a)2^s`. The indicator `f=1_C` is bounded and gauge-invariant.

### 4.2 Exact bounds and polynomial ceiling at `n=1`

By (2.1) with `M=4V`, `d=4n^4`,
```
E_n(f) ≤ (V/n^4) a 2^{4n^4-s},      λ_n(μ) ≤ (V/n^4) 2^{4n^4-s}/[(1-a)(1-2^{-s})].   (4.2)
```
Take `n=1`, `a=1/2`, `L=2^j` (`j≥1`), so `V=2^{4j}`, and choose `s=4+2log2V=4+8j`. The legality `s≤3V-3` holds for all `j≥1` (`j=1:12≤45`; `j=2:20≤765`; `j≥3` immediate). Then `2^{4-s}=V^{-2}`, so
```
λ_1(μ) ≤ V·V^{-2}/[(1/2)(1-2^{-s})] = 2/[V(1-2^{-s})] → 0.             (4.3)
```
Exact bounds: `L=2,V=16,s=12`: `λ_1≤512/4095≈0.12503`; `L=4,V=256,s=20`: `λ_1≤8192/1048575≈0.007813`; `L=8`: `≤131072/268435455≈0.0004883`; `L=16`: `≤2097152/68719476735≈3.05×10^{-5}`. Meanwhile at `a=1/2`,
```
b/a = 1+2^s = 1+16V² = 1+(4V)² = 1+M²,                                (4.4)
```
polynomial in the number of link variables `M=4V=4L^4`. For each finite torus this is a finite ceiling; the two-sided barrier `a/b=1/(1+M²)` is respected exactly (`a/b≤R` checked), while `λ_1→0` along increasing `L`.

### 4.3 UV-wing scaling (subexponential-in-volume ceiling)

For even `k≥12` take the UV-wing sequence with `n_0=2`:
```
β_k=k+2,  L_k=2^{3k/2},  V_k=L_k^4=2^{6k},  n_k=2^k·2,  n_k^4=2^{4k+4},  A_k:=L_k^4/n_k^4=2^{2k-4}.
```
Choose
```
s_k := 4n_k^4 + 2log2A_k = 2^{4k+6}+4k-8 = 64·2^{4k}+4k-8.
```
For every even `k≥12`, `s_k≤3V_k-3=3·2^{6k}-3` (at `k=12`, `s_k=2^{54}+40<3·2^{72}-3`; `s_k/(3V_k)∼(64/3)2^{-2k}≤(64/3)2^{-24}<1`), so the family is legal. Applying (4.2) with `a=1/2` and `2^{4n_k^4-s_k}=A_k^{-2}`:
```
λ_{n_k}(μ_k) ≤ A_k·A_k^{-2}/[(1/2)(1-2^{-s_k})] = 2/[A_k(1-2^{-s_k})] < 4/A_k = 2^{6-2k} → 0.   (4.5)
```
Bounds: `k=12: 4/A=2^{-18}≈3.81×10^{-6}`; `k=16: 2^{-26}≈1.49×10^{-8}`; `k=20: 2^{-34}≈5.82×10^{-11}`; `k=40: 2^{-74}≈5.29×10^{-23}`; `k=100: 2^{-194}≈3.98×10^{-59}`. The density ceiling satisfies
```
log2(b/a) ≤ s_k+1 = 64·2^{4k}+4k-7 = O(V_k^{2/3}) = o(V_k),            (4.6)
```
i.e. it grows subexponentially in the volume `V_k=L_k^4` (and unboundedly), while the floor is `a=1/2` on every configuration of every torus. Thus along the UV-wing cube scaling there is a gauge-invariant full-support (`ρ≥1/2`) family of bounded gauge-invariant indicators `f_k=1_{C_k}` with `λ_{n_k}(μ_k)≤2^{6-2k}→0` and ceiling `exp(O(V_k^{2/3}))`. ∎

## 5. Relation to the two-sided barrier; scope

1. **Two-sided theorem remains true.** For each finite `L`, the family in §4 satisfies `0<1/2≤ρ≤b<∞` with finite `b`, and (4.2)-(4.3) obey `λ_n≥a/b=1/(1+2^s)`. The failure is only of the uniform-in-volume conclusion when `b_N→∞`; no contradiction exists.
2. **Both sides are essential.** The parity boundary (`a=0`) shows a floor is necessary; §3-§4 show a uniform ceiling is equally necessary: fixing the floor `a>0` but letting `b_N→∞`-even polynomially in `N=M` at `n=1`, or as `exp(O(V^{2/3}))` along the UV wing-kills any dimension-free positive lower bound `λ_n≥c(a)>0`. Thus any barrier extension must use a uniform two-sided ratio `a/b` (or stronger structural hypotheses), not a lower density bound alone.
3. **Contrast with prior hidden-mode examples.** Parity and smooth hidden-mode families have `a=0` (singular or `C^∞` with vanishing lower density ratio) and covariance condition number `1`; bounded one-site conditional densities can coexist with unbounded joint density ratio. The present gauge-invariant 4D Z2 family has a strictly positive full-support density floor `a=1/2` and evades the two-sided barrier only through the ceiling `b` growing with volume. This separates "positive density floor/full support" from "uniform two-sided density control".
4. **Actual 4D SU(2) Wilson (`OPEN`).** Actual Wilson's density relative to product Haar on `Λ_L` is `Z^{-1}e^{-βS}` with `a/b=e^{-βS_max}∈[e^{-12βL^4},e^{-6βL^4}]`; both bounds degenerate with volume. The two-sided bounded-density barrier is exponentially vacuous along the UV wing (`e^{-12(k+2)2^{6k}}`) and proves no Wilson lower bound. The present result is a `Z_2` lattice-gauge/product-space theorem and counterexample, not a `β`-Gibbs or SU(2) Wilson statement. Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)_diag`, existence and mass gap remain `OPEN`.

## 6. Reproducibility

All arithmetic is exact (`Fraction`/big integers, pure Python 3 stdlib, deterministic, no file reads): finite enumeration for `N=4,6,8` subspace mixtures; exact F2 ranks for 4D tori `L=2,3,4` (`V−1`, `3V−3`, `3V+1`); exact rational bounds for `L=2,4,8,16` (`a/b≤R<1`, `b/a=1+16V²`); exact big-integer UV-wing legality and bounds for `k=12,16,20,40,100`. Total **76 PASS / 0 FAIL**. Negative/control content includes the `a=0` parity boundary (`E_1=0<Var=1`), consistency `a/b≤λ` with the two-sided theorem in every finite example, and exact existence of the `s_k` plaquette constraints via F2 ranks. The construction and bounds are elementary; no numerical or external input is used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
