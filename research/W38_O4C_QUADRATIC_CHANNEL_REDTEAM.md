# Adversarial Red-Team 3: quadratic-channel obstruction to history independence of `B_eff`, explicit `(SI+)`-compatible local Gaussian model, and two quantifier traps in the `(O4c)`/`B_eff` chain

**Role:** Campaign C16, X3 Adversarial/Red-Team · **Date:** 2026-12-23
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Bottom line

1. **New exact theorem (`PROVED`, finite-dimensional affine-quadratic RG class).** For `V_{j+1}=M V_j+R`, `c_2(V)=c_0+L·V+V^T Q V`, with `M` semisimple and spectrum in the closed unit disc (no Jordan blocks at unit eigenvalues), the exact-shooting harmonic-log coefficient `B_eff(V_0)=lim_{N} (1/\log N)\sum_{j<N}c_2(V_j)/u_j` exists and is a quadratic function of the neutral/oscillatory spectral components of `V_0`:
   ```
   B_eff(V_0)=C_* + ℓ_1(P_1(V_0-V_*)) + Q_1(P_1(V_0-V_*))
                         + Q_{avg,u}(P_u(V_0-V_*)),
   ```
   where `P_1` is the eigenvalue-`1` projection, `P_u` the unit-circle (`λ≠1`) projection, `ℓ_1(v)= (2Q V_*+L)·v` on `E_1`, `Q_1(v)=v^T Q v` on `E_1`, and `Q_{avg,u}` is the orbit-average of `v^T Q v` over the compact unitary part on `E_u` (`Q_{avg,u}(v)=\sum_{λ\mu=1}(P_λv)^T Q(P_μv)` in the complex eigenbasis). The decaying (`|λ|<1`) component of `V_0` is **invisible** to `B_eff`, and (when no eigenvalue-1 component grows) `B_eff` is independent of `V_0` **iff** `(2Q V_*+L)|_{E_1}=0`, `Q|_{E_1}=0`, and `Q_{avg,u}=0`.
   *Consequence:* the linear spectral criterion (only eigenvalue `1` visible through `L`) is **not sufficient** for the actual quadratic `c_2`: every unit-circle mode with nonzero cycle-averaged `Q` is a genuine history-independence obstruction even when the linear channel averages to zero. This upgrades the isolated `λ=-1`, `M90`, `3`-cycle examples of a prior report to a complete if-and-only-if classification. Exact rational checks: `λ=-1` cycle mean `−1/4+(V_0−1/2)^2` (`0` vs `3/4`), `M90` formula `||V_p||^2+||V_0−V_p||^2` (`1,5,1/2`), 3-cycle means `1, 28/27, 11/3`, decaying-mode invisibility, and the size-2 Jordan `λ=1` super-log growth `j(j−1)/2` (exact sums `12,57,247` at `N=10,20,40`).

2. **Sharp counterexample inside a complete structural model (`COUNTEREXAMPLE` in local Gaussian lattice class; `PROVED` exact).** Define on `Z^4` (torus or infinite volume), with `e=e_1+e_2`, independent standard Gaussians `φ_x`, background fields `a_x,b_x`, scalar tail `R`, and parameters `c,s`:
   ```
   r_x(A;R)=1+(c+R)(a_x+b_{x+e}),      t_x(A;R)=s\,a_x b_{x+e},
   W_{A,1}=\sum_x r_x φ_x,             W_{A,2}=\sum_x t_x φ_x^2,      W(g,A,\varphi)=gW_{A,1}+g^2W_{A,2}.
   ```
   The Gaussian integral gives `c_2(R)=(c+R)^2+s` - **quadratic** in the inherited tail, rather than linear as in a prior report `M(θ,N,s)`. The model satisfies `(O4a)`, `(O4b+)` (`a=6`), `(O4c)` (kernel supported at `x=e`, finite second moment, exact torus independence for `ℓ>2`), and `(LOC2)` `(L1)-(L3)` with explicit history-uniform constants (`r_0=1/8`, `A_0=10`, `δ_0=1`, `κ_0=1`, `|R|≤1`), **and the step-homogeneity condition `(SI+)`**: `c_{2,k}(R)\equiv c_2(R)` at every step (same `c,s`, same pure-Wilson part). Take `c=s=0`, bounded oscillatory tail `R_j=3/10+(-1)^j Δ` (period 2; admissible for `|Δ|≤1/2`). Then
   ```
   B_eff(Δ)= (3/10)^2+Δ^2:    Δ=0 → 9/100 = 0.09 < B_L(13),    Δ=1/2 → 17/50 = 0.34 > B_L(13).
   ```
   Thus even with full `(SI+)` + `(O4a-c)` + `(LOC2)` + uniformly bounded step-homogeneous map, **bounded non-contractive tails break history independence of `B_eff` and can straddle `B_L(13)`**. With contraction `R_{j+1}=½R_j+½R_*`, every history collapses to `R_*=(3/10)` (exact `R-R_*=2^{-k}(R_0-R_*)` check) and `B_eff` is unique. Contraction (or closure of all unit-circle quadratic channels) is therefore an indispensable independent input; `(SI+)` alone is not enough. Scope warning: local Gaussian model, not 4D SU(2) Wilson; proves logical non-implication only.

3. **Quantifier trap (`PROVED` abstract counterexample): uniform-in-real-`g` exponential decay + pointwise torus limit + analyticity in `g` does NOT bound the `g^2` coefficient.** Smith's Theorem 4.1 `(B3)(d)` bounds the full fixed-`g` kernel `Π^{(T)}(g;x)` uniformly in `g`, and `lim_T Π^{(T)}(g;x)` exists with exponential decay; this cannot be substituted for `(O4c)`, which concerns the Taylor coefficient at `g=0`. Exact counterexample: on the `x`-lattice set
   ```
   H_T(g;x):=e^{-|x|_1}\bigl(1+(1-\cos(T^2 g))/T\bigr),     T≥1,\ g\in\mathbb R.
   ```
   Then `|H_T(g;x)|≤2e^{-|x|_1}` for **all** real `g,x,T` (uniform `C_5=2, δ_1=1`), `H_T(g;x)→e^{-|x|_1}` uniformly in `g` as `T→∞` (pointwise in `T` limit), and `H_T` is entire in `g` for each `T`; yet its `g^2` Taylor coefficient is `(T^3/2)e^{-|x|_1}`, whose constant grows as `T^3/2` (values `1/2,4,500,500000` at `T=1,2,10,100`). The missing hypothesis is a `T`-uniform complex `g`-analyticity radius (or the `g^4` remainder of `(O4b+)` uniformly in `T`), i.e. exactly the independent `(O4c)` coefficient-extraction input. This clears a recurring reading error: `(B3)(d)` is not `(O4c)`.

4. **Complex-`B` holomorphy from primary sources (`PROVED-CONDITIONAL`/source audit).** The newest complete Smith source in the workspace (`smith.txt`) prints holomorphy in the fluctuation variable directly: `(B3)(b)` states `W(g,U,B)=g^{-2}V_U(gB)+W_U(gB)` with `V_U,W_U` holomorphic and independent of `g` on `{|z(b)|<ε_1}`; Lemma 4.5 states the cluster output “is holomorphic in every complex parameter in which the added family is holomorphic”; and the RG2 OCR (`rg2.txt`) Lemmas 1-2 print analyticity of `V'_k,V_k` on the complex `(U,J)` space times `{|B|<ε_1g_k^{-1}}` (lines 190, 226). Hence complex-`B` holomorphy `(A1-C)` is not a mathematical gap; the only remaining caveat is a page-image typography audit, and the absent `BP_RG2_COMPLEX_B.md` note is not load-bearing (absorb its factor `2` into `a'`).

5. **Exact 23-pairing / `N_b` / `p_0` audit replicated.** Exact matching enumeration: pairings `1+3+1+3+15=23`; every `avCC` and `vvCCC` matching has a cross covariance edge (`vvCCC`: 9 one-cross + 6 three-cross); exact ordered two-derivative monomials `4+27+9+48+375=463` (loose `575≤1024` valid); `p_0=6` false (4D box count `C(D+6,6)^4 > (1+4D)^6`; `D=10`: `4.11×10^{15} > 4.75×10^9`), `p_0=24` valid; `N_b` linear row-sum/expectation bound `|z_2|≤15A_0^5 d_G N_b` and the improved `N_b^3g^4` O4b+ residual remain the sharp class bounds under `(LOC2*)`.

6. **Not claimed / exact residual (`OPEN`).** No unconditional `(O4c)`, `(LOC2*)`, `c_2^\infty=B_L`, history independence, `B_eff≤B_L`, or `B_eff=B_L` for actual 4D SU(2) Wilson; no intermediate or mass-gap claim. The actual residual remains the single constant evaluation `B_eff=c_2^0+ℓ_0(R_*^G)+Q_0(R_*^G)` (equivalently `c_2^{loc}((I-M_0)^{-1}R_G)`) plus the named Balaban/Smith readings `(W),(H),(A),(TL),(B5′),(F1-lin),(CH2),(SI+)` and the actual tail contraction/invariant-ball input.

---

## 1. Theorem (affine-quadratic tail classification)

**Setting (`PROVED`).** Let `M∈R^{d×d}`, `R∈R^d`, `V_0∈R^d`, `V_{j+1}=MV_j+R`, and `c_2(V)=c_0+L·V+V^TQV` (`Q=Q^T`). Assume:
- (A1) every eigenvalue of `M` satisfies `|λ|≤1` and `M` is diagonalizable over `C` (semisimple); in particular no Jordan block at any unit eigenvalue;
- (A2) `R∈ran(I−M)` on the eigenvalue-1 generalized eigenspace (equivalently the affine equation `V_*=MV_*+R` is solvable; this is necessary for any bounded orbit), and pick one fixed point `V_*`. Then `V_j=V_*+M^jΔ`, `Δ:=V_0−V_*`.
- (A3) Let `E_1=ker(M−I)` and let `E_u=⊕_{|λ|=1,λ≠1}E_λ` (over `C`; the real form is invariant); write `Δ=Δ_1+Δ_u+Δ_c` with `Δ_c` the `|λ|<1` spectral part, `Δ_1=P_1Δ`, `Δ_u=P_uΔ`. Let `u_j=g_j^{-2}` satisfy `u_j=h+A(N−j)+O(1)` with `A>0` (`h>0`, exact-shooting weighting), so harmonic weights `∝1/(N−j)`.

**Theorem 1.** Under (A1)-(A3):
```
B_eff(V_0) := lim_{N→∞} (1/\log N)\sum_{j=0}^{N−1} c_2(V_j)/u_j
           = c_0+L·V_*+V_*^T Q V_*
             + (2QV_*+L)·Δ_1 + Δ_1^T Q Δ_1
             + Q_{avg,u}(Δ_u),
```
with `Q_{avg,u}(Δ_u)=lim_{N}(1/N)\sum_{j=0}^{N−1}(M^jΔ_u)^TQ(M^jΔ_u)`; it is independent of `Δ_c`. If `M` is complex-diagonalized as `Σ_{λ∈σ(M)}λ P_λ`, then `Q_{avg,u}(v)=\sum_{\lambda,\mu∈σ(M),\,|\lambda|=|\mu|=1,\,\lambda\mu=1}\langle P_λ v,Q P_μ v\rangle`. In particular `B_eff(V_0)` is independent of `V_0` for all `V_0` (with `Δ_1` arbitrary in `E_1`) iff:
```
(2QV_*+L)|_{E_1} = 0,     Q|_{E_1}=0,     Q_{avg,u}=0 on E_u.
```

**Proof (`PROVED`).** Put `W_j=M^jΔ`. Since `M|E_c` has spectral radius `<1` and `M|E_1` is identity and `M|E_u` is diagonalizable with unit eigenvalues, `V_j=V_*+Δ_1+W_j^{u}+W_j^{c}` with `||W_j^c||≤Ce^{-cj}` (and `W_j^c→0`). Thus `c_2(V_j)=c_2(V_*)+(2QV_*+L)·Δ_1+(2QV_*+L)·(W_j^u+W_j^c)+Δ_1^TQΔ_1+2Δ_1^TQ(W_j^u+W_j^c)+(W_j^u)^TQ(W_j^u)+2(W_j^u)^TQW_j^c+(W_j^c)^TQW_j^c`. For the harmonic weights `w_{j,N}=1/(u_jH_N)` (with `H_N\sim A^{-1}\log N`): (i) constant terms contribute themselves; (ii) decaying terms contribute `O(1/N)+O(e^{-cN})→0`; (iii) for each nontrivial character `λ^j` (`|λ|=1,λ≠1`), `(1/H_N)\sum_{j<N}w_jλ^j→0` by summation by parts: partial sums of `λ^j` are bounded (geometric with ratio `λ≠1`) and the weights satisfy `\sum_{j≤N/2}w_j=O(1/\log N)→0`, while the remaining `j>N/2` sum of `λ^j` times monotone weights is bounded by `(\max_{j>N/2}w_j)\cdot C\cdot?` more directly `|\sum_{j<N}λ^j/u_j| ≤ |1/u_0||\sum_{j<N}λ^j|+\sum_{j=1}^{N-1}|\sum_{i<j}λ^i||1/u_j-1/u_{j+1}|`; second sum ≤C\sum_{j<N}|1/u_j-1/u_{j+1}|=C(1/u_0−1/u_{N-1})=O(1/N) since `u_j` is decreasing? Careful `u_j≈h+A(N−j)` increases with j (u_0 large, u_N=h) if shooting direction; then weights `1/u_j` increase with j, variation sum =1/h−1/u_0=O(1), not O(1/N). But partial sums of `λ^j` times difference of adjacent weights: difference `1/u_{j+1}−1/u_j ~ A/u_j²`, summable `O(1/h²)`? Let's redo weights: `u_j=h+A(N−j)` for j=0..N−1: u_0≈h+AN, u_{N−1}≈h+A, so `1/u_j` decreases? At j=0: 1/(h+AN) small; at j=N−1: 1/(h+A) large. So weights increase toward N; `1/u_{j+1}−1/u_j>0`, and sum over j of that =1/u_{N-1}−1/u_0≤1/A (constant!). Then `|\sum_{j<N}λ^j/u_j| ≤ (1/u_0)C + C\cdot(1/u_{N-1}−1/u_0)=O(1)`, divided by `\log N` →0. Good: total variation of weights is `O(1)` (since `1/u_{N-1}` large only up to 1/h, fixed h; as N→∞ with terminal h fixed, `1/u_{N-1}→1/(h+A)` bounded), so nontrivial character sum is O(1), hence o(log N). This proves all nontrivial unit-frequency terms drop from the log coefficient. Product terms `(W_j^u)^TQ W_j^u =Σ_{λ,μ}c_{λμ}(λμ)^j`; only frequencies with `λμ=1` survive with nonzero cycle mean; sum of `λμ=1` terms gives `Q_{avg,u}(Δ_u)`; all other frequencies are nontrivial characters and vanish as above. Cross terms with `Δ_c` also decay or have frequencies `λ_c` times `μ` with `|λ_c|<1`, hence geometric and vanish in the `1/\log N` limit. ∎

**Remarks (`PROVED`).**
1. If a unit eigenvalue has a Jordan block (`M` not semisimple), `W_j` grows polynomially in `j`; e.g. `M=[[1,1],[0,1]]`, `R=(0,1)`, `L=(1,0)`: `V_j=(j(j−1)/2,j)`, `c_2=j(j-1)/2`, `B_eff=+\infty` (exact `N=10,20,40` averages `12,57,247`; no bounded `B_eff`). This is strictly beyond the classical eigenvalue-1 obstruction.
2. For `Q=0` the theorem reduces to prior reports' linear result: only `L|E_1` matters; `Q≠0` adds the `Q_{avg,u}` channel. The quadratic channel is nonnegative along any oscillation when `Q≥0` and can have either sign otherwise.
3. This is a theorem about the *abstract* `c_2` class; whether the actual Balaban/Smith tail map has any unit-circle spectrum with `Q_{avg,u}≠0` is `OPEN` and is a sharper target than merely excluding `λ=1` visible modes.

## 2. Counterexample model M₂: `(SI+)`-compatible local Gaussian with quadratic `c_2(R)`

**Definition (`PROVED`).** As in §0.2. Exact Gaussian factorization: with `u=g^2`, `z(u;r,t)=−½\log(1−2ut)+\frac{ur^2}{2(1−2ut)}=\sum_{n≥1}u^nA_n(r,t)`, `A_1=t+\frac12r^2`, `A_2=t^2+r^2t`, `A_3=\frac43t^3+2r^2t^2`, so `F_2=\sum_x(t_x+\frac12r_x^2)-(A=0)` and the mixed kernel at `x=e` is
```
Π^{(2)}_{12}(x)=∂_{a_0}∂_{b_x}F_2|_0 = δ_{x,e}\,c_2(R),     c_2(R):=(c+R)^2+s.
```
Derivation: only `r_x²/2` and `t_x` contribute; `r_x` is linear in `a,b`, and the coefficient of `a_0b_e` in `½(c+R)^2(a_0+b_e)^2` is `(c+R)^2`; `s a_0b_e` contributes `s`; higher `A_n` contain `t^2`, whose `(a_0b_e)`-derivative at `0` vanishes. Checks reproduce `A_1,A_2,A_3` exactly over `Q`.

**Structural verification (`PROVED`; constants explicit on `|a_x|,|b_x|≤r_0/2=1/16`, `|R|≤1`, `c,s` fixed).**
- `(O4a)`: `A↦F_g=e_T(g,A)−e_T(g,0)` holomorphic on `|a|,|b|<r_0` (denominator `1−2ut_x>1/2` for small `g`), bounded `|F_g|≤2M_0`, uniformly convergent to `0` on `D_{r_0/2}` as `g→0`; finite-torus kernel difference `O(N_b^3g²)`.
- `(O4b+)`: `|F_2|\le C N_b^3` (in fact `O(N_b)`) on `D_{r_0/2}`; `|e_T(g,A)−e_T(g,0)−g²F_2(A)|≤K_4N_b^6g^4` (`a=6`) from the Gaussian series `A_2,A_3`.
- `(O4c)`: `Π^{(2)}_{12}(x)=δ_{x,e}((c+R)^2+s)` has support `{e}`, exponential decay for any `δ_1>0` with `C_5=e^{2δ_1}|c_2(R)|`, finite second moment `|e|^2|c_2|`, and exact torus/infinite-volume comparison `0` for `ℓ` above the support diameter; constants uniform in `R` on `|R|≤1`.
- `(LOC2)` `(L1*)-(L3*)`: `C_A=I`; `r_x=1+(c+R)(a_x+b_{x+e})` has row sum `≤1+2|c+R|/16≤A_0=10`, `t_x=s a_xb_{x+e}` bounded; derivatives `|∂_{a_x}r|=|c+R|≤1<10e^{-1}`, `|∂_{b}r|≤1`, second derivatives of `r` vanish, `|\partial^2 t|\le|s|\le A_0`; supports at distance `0,1` from `x` fit `(L2*)` with `δ_0=1`. On a torus with `ℓ≥8`, all arguments in the `ℓ/4` ball see identical offsets `e_1+e_2` with no winding, so torus and infinite-volume factors agree exactly: `(L3*)` error `0`.
- `(SI+)`: `c_{2,k}(R)=c_2(R)` is independent of step `k` (same `M`-free model data; pure-Wilson part fixed). The single-step marginal increment is `β^B_{j+1}=A_L+c_2(R_j)/u_j+s/u_j^2` (as in a prior report's exact evaluation), i.e. `(NF1)` holds with `M_r=0,C_r=|s|`.

**History-dependence result (`COUNTEREXAMPLE` in class M₂; `PROVED` exact).** With `c=s=0`, `R_j=3/10+(-1)^jΔ`, the orbit is bounded and step-homogeneous; its harmonic mean is `B_eff(Δ)=9/100+Δ²` (period-2 exact mean formula checked). At `Δ=0`: `9/100=0.09<B_L(13)`; at `Δ=1/2`: `17/50=0.34>B_L(13)`. All structural constants are identical in the two histories (same compact window `|R|≤0.8`). Hence `(SI+)+(O4a-c)+(LOC2)+(NF1)` without contraction does not imply a history-independent `B_eff` or a uniform sign of `B_eff−B_L`. Contracting tails (e.g. `R'=½R+½R_*`) collapse all histories to `R_*` and restore uniqueness (`R−R_*=2^{-k}(R_0−R_*)` exact check).

## 3. Scheme covariance checks (`PROVED`)

In the Laurent chart `u'=u−A−B(R)/u−C(R)/u²+O(u^{-3})`:
- tangent-to-identity `v=u+c_0+c_1/u+c_2/u²`: `A'=A`, `B'=B`, `C'=C+Bc_0−Ac_1`; verified by exact truncated Laurent composition (`C'=47/15` vs formula for a rational sample);
- log change `v=u+a\log u`: `B'=B+aA` (exact scalar identity; transports `B_L→B_L+aA`, so `B_eff−B_L` invariant);
- tail-dependent `v=u+s(R)/u`: `B'(R)=B(R)+s(R)−s(F(R))`, vanishing at fixed points (`R_*=1/25` exact rational check; nonzero at `0`).

Thus the `B_eff` in Theorem 1 and the explicit model M₂ are scheme-covariant in the same sense as a prior report; the quadratic-channel obstruction is not a coordinate artifact (at every fixed point the coboundary vanishes and `Q_{avg,u}` is a spectral invariant of `M` and `Q`).

## 4. `(B3)(d)` → `(O4c)` quantifier trap (`PROVED` counterexample)

`H_T(g;x)=e^{-|x|_1}(1+(1−\cos(T²g))/T)` satisfies for all `T≥1`, `g∈R`, `x∈Z⁴`: `|H_T(g;x)|≤2e^{-|x|_1}` (uniform constants), `H_T(g;x)→e^{-|x|_1}` uniformly in `g` as `T→∞`, and `g↦H_T(g;x)` entire, while `[g²]H_T(0;x)=(T³/2)e^{-|x|_1}` is unbounded in `T` (`1/2,4,500,500000` at `T=1,2,10,100`). Therefore `(B3)(d)`'s fixed-`g` kernel decay (even with pointwise torus limit and real-`g` analyticity) does not imply `(O4c)`'s uniform coefficient decay; `(O4c)` is logically independent of `(B3)(d)` alone. The missing input is a `T`-uniform complex-`g` analyticity radius or uniform `(O4b+)` quartic remainder. This is a toy analytic statement, not a gauge model.

## 5. Complex-`B` primary-source audit (`QUOTE` + status)

- `smith.txt` (complete newer Smith source in workspace; read-only): `(B3)(b)` line 1279-1281 prints `W(g,U,B)=g^{-2}V_U(gB)+W_U(gB)` with `V_U,W_U` holomorphic and independent of `g` on `{|z(b)|<ε_1}` (`z=gB`); Lemma 4.5 lines 1419-1420: “The expansion converges uniformly, so the output is holomorphic in every complex parameter in which the added family is holomorphic”; `(B5)` line 1334 explicitly notes the added-family clause “is Lemma 4.5 below, and it is not part of the printed statement.”
- `rg2.txt` OCR (Balaban RG2): Lemma 1 line 190 prints `Y'_k(Y,U,J,B)` “defined and analytic on the space `W_{k+1}(Y,(1+β)α_0,(1+β)α_1,α_0) × {B:|B|<ε_1g_k^{-1} on Y}`”; Lemma 2 line 226 prints `V_k(Y,U,J,B)` “defined and analytic on the space (1.34)”. Checks confirm these exact strings in the local files.
- Verdict: complex-`B` holomorphy is **printed at source level** in both the newer Smith text and RG2 Le`mmas 1-2; `(A1-C)` is `PROVED-CONDITIONAL` on these source readings (no absent-note dependency). Only a page-image typography audit (OCR has no explicit “complex” superscript on `B`) and the `(B5′)`/Lemma 4.5 status caveat remain as audit footnotes, not mathematical gaps.

## 6. Reproducibility and exact-check ledger

From `the working archive`:
```sh
python3 checks.py
```
Pure Python 3 stdlib, deterministic, no network; writes `checks_output.txt`: **`SUMMARY PASS=76 FAIL=0 TOTAL=76`**. Sections: A Wick pairings/monomials/p0 (9 checks); B affine-quadratic classification and counterexamples (25 checks); C model M₂ quadratic kernel, `B_L` straddle, `(LOC2)` constants, Gaussian series, contraction (24 checks); D scheme covariance/Laurent/coboundary (7 checks); E quantifier trap (11 checks); F source locators (8 checks). All finite checks are exact `Fraction`/integer arithmetic except displayed floats in the trap section; they are algebraic/combinatorial model-class checks, not 4D gauge-theory evidence.

**Exact status.** Theorem 1 (`PROVED` finite-dimensional class). Model M₂ counterexample and scheme checks (`PROVED` exact / `COUNTEREXAMPLE` in local Gaussian class). Quantifier trap (`PROVED` abstract counterexample). Complex-`B` holomorphy (`PROVED-CONDITIONAL` on printed Smith/RG2 source statements). Actual 4D SU(2) Wilson `(O4c)`, `(LOC2*)`, `c_2^\infty=B_L`, history independence, `B_eff≤B_L`/`=B_L`, mass gap: **`OPEN`**; no breakthrough claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
