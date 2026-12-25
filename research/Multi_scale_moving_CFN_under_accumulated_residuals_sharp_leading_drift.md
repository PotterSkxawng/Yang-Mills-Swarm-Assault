# Multi-scale moving CFN under accumulated residuals: closure, sharp leading-drift obstruction, and cross-thread constant repairs

## Integrator card

- **Exact claims / labels:**
  1. **Theorem 1 - multi-scale moving CFN with accumulated intrinsic remainder (`PROVED`, abstract).** Under the bounded leading primitive `α_k` (`α_{k+1}−α_k=η_k`, `sup|α_k|≤E`), bounded forcing primitive `σ_k` (`σ_{k+1}−σ_k=ε_k`, `sup|σ_k|≤F`), bounded moving coboundary `(a_k,θ_k,B)`, and intrinsic remainder `r_k` satisfying only
     `|r_k|≤R_*` pointwise and `sup_N|Σ_{k<N}r_k|≤M_r` (no pointwise `O(u_k^{-2}(1+\ln u_k)^M)` decay),
     the coordinate `v_k=u_k+α_k+(a_k(δ_k)+σ_k)/u_k` satisfies
     `v_{k+1}=v_k−A−B/v_k+e_k` with `|e_k|≤A/4` and explicit `|Σ_{k<N}e_k|≤M_e:=M_r+C_0 S_M(U_*,A/2)`,
     `C_0=2(C_a+C_c+F)K+4|B|(K+Δ)+2C_θ`, `Δ=E+(C_a+F)/U_*`, `K=A+2E+(C_c+2F)/U_*+R_*`,
     `S_M(U,a):=Σ_{m≥0}(U+am)^{-2}(1+\ln(U+am))^M<∞`.
     Consequently, with `V_*=U_*−Δ≥max(6A,4B/A,4)` and `h≥V_*`, the corrected Abel-Fatou theorem (companion repair) gives
     `|v_N−h|≤W_Abel:=(4/3)(M_e+A·Eps_Abel)`,
     `Eps_Abel=C_0^F·8π²/(27A²)+2B M_e/(A²V_*)`, `C_0^F=B²/A²+3B/2`,
     uniformly in `N`; `B≤B_L` gives forward containment T1, `B=B_L` the two-sided window T2. This removes the pointwise `O(u^{-2}(1+\ln u)^M)` remainder order from the multi-scale theorem for coarse T1/T2.
  2. **Theorem 2 - weighted-forcing + accumulated residual (`PROVED`, abstract).** Keeping (M0),(M2),(M3) and replacing `σ` by an arbitrary scalar forcing `ε_k` with `S_0=0`, `S_{k+1}=S_k−ε_k/u_k`, `sup|S_k|≤F_w`, the shift `w_k=u_k+α_k+a_k(δ_k)/u_k−S_k` obeys the exact identity
     `w_{k+1}=w_k−A−B/w_k+q^0_k−r_k+B S_k/(w_k v^0_k)`
     and the same accumulated-residual conclusion with explicit `C_0^0`, `C_w=4·2^M(C_0^0+8|B|F_w)`, `M_e^w` (displayed in §4). It strictly contains the `σ`-primitive class.
  3. **Proposition 3 - sharp obstruction to unbounded leading-drift primitives (`PROVED`, model class).** For the exact scalar recursion `u_{k+1}=u_k−A−η_k−B/u_k` with `0≤η_k≤A/2`, `B≥0`, tuned start `Ψ_B(u_0)=Ψ_B(h)+N`, one has `Ψ_B(u_N)=Ψ_B(h)−α_N/A+O_{A,B}(1)` with `α_N=Σ_{k<N}η_k`. Hence unbounded partial sums of the leading drift (positive or sign-changing) kill every fixed two-sided window; for `B=0`, `u_N=h−α_N` exactly. Bounded partial sums is the exact boundary of leading-drift multi-scale absorption.
  4. **Proposition 4 - strict accumulated vs pointwise separation and quantitative smallness (`PROVED`, abstract/model class).** An alternating remainder `r_k=(−1)^kR` has bounded partial sums `≤R` but ratio `|r_k|u_k^2/(1+\ln u_k)^M→∞` (outside every pointwise order class), yet Theorem 1 still gives T2; conversely arbitrary `M_r` is insufficient: with `B=0`, `r_k=(−1)^kc`, `c>h+A`, the tuned orbit has `u_1<0` (exit).
  5. **Cross-thread errata (`ERRATUM`, abstract/formula level).** (a) A companion sharp-constant report printed `Φ_M(U)` using critical point `e^{M−1}` and peak `M^M e^{-2(M−1)}`; the supremum of `u^{-2}(1+\ln u)^M` is at `e^{M/2−1}` with peak `e^{2−M}(M/2)^M` (ratio `(2/e)^M`; for `M=32`, `3.184234e25` vs `1.731974e21`). (b) A companion Abel-repair report printed `W_Abel=38.3435` and `W_old=52.2324` at `M_e=125`; its own formula `(4/3)(M_e+A·Eps_Abel)` gives `198.3435` and `212.2324` (`38.3435` is the value at `M_e=5`); `Eps_Abel=23.7576605632857` is correct. (c) A companion periodic-transient report printed `max|α|=2/9` for `α=(0,−5/18,−2/9,0)`; the maximum is `5/18`.
- **Scope:** abstract Banach-chart difference-equation theorems and exact model-class computations only. **No actual 4D SU(2) Wilson input is discharged:** literal L10, `(E1)`, `(SI+)`/bounded moving coboundary, `B_eff≤B_L`/`=B_L`, transient centering, named readings, and mass gap remain `OPEN`. No toy/model result is an actual-Wilson counterexample or proof.
- **Constants:** `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ₂=c_*/c_G²=51/121`, `A_L=c_G ln L`, `B_L=c_* ln L`, `B_L/A_L=17/(11π²)`; `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; new constants `C_0,Δ,K,M_e,Eps_Abel,W_Abel,C_0^0,C_w,M_e^w,S_M` in §2-§4.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib: `fractions`, `decimal`; deterministic; reads no files), `checks.log` (**32 PASS / 0 FAIL**).
- **One-line public summary:** The multi-scale moving CFN coordinate absorbs a merely accumulated-bounded intrinsic remainder (not pointwise `u^{-2}log^M u`), with explicit Abel-Fatou window constants, sharp failure for unbounded leading-drift primitives, and three companion constant errata.
- **Opening exploited:** the multi-scale moving-CFN coordinate of the prior multi-scale report (leading + forcing primitives, weighted-forcing shift) was combined with (i) the companion correctly signed Abel-summation repair of the accumulated-residual Fatou comparison, (ii) the companion tube-sharp `C_v` and unimodality analysis, (iii) the companion periodic/autonomy classification, and (iv) three numerical/formula inconsistencies detected while cross-checking those companions.
- **Ledger item moved:** `C12-L4` - abstract coarse-target scope sharpened and closed: pointwise order clause replaced by accumulated residual for T1/T2 with explicit constants; general multi-scale beyond bounded leading primitive is obstructed (sharp no-go); weighted forcing retained; minimal remaining actual-Wilson leaf is `ML_W` plus coefficient matching and orbitwise transient clause `(T)` for T3. Cross-thread errata feed `C12-L5`; `C12-L2/L6` receive corrected constants.

---

## 1. Setting and inherited dictionary

Let `E` be a real Banach space, `B_r` its closed `r`-ball, `A>0`, `B∈R`, `M≥0`, `0<ρ<1`. Work on a finite tube `0≤k≤N` with `u_k≥U_*` and `δ_k:=R_k−R_*^G∈B_r`. Pinned dictionary (inherited, not re-derived): `G=SU(2)`, odd block factor `L≥13` (`L=3` illustrative), `u_k=g_k^{-2}=β_W=4x`, `u_{k+1}=u_k−β_{k+1}^B`, `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ₂=51/121`, `A_L=c_G ln L`, `B_L=c_* ln L`. Targets: `(T1)` forward containment `B≤B_L`; `(T2)` two-sided normal-form window `B=B_L`; `(T3)` literal raw pointwise `(E1)` in physical `u`, requiring additionally the transient/centering clause.

Assumed structural package, repeated from the prior multi-scale report except where marked:

- **(M0) Bounded leading primitive.** `b_k=A+η_k`, `α_0=0`, `α_{k+1}−α_k=η_k`, `sup_k|α_k|≤E<∞`.
- **(M2) Tail dynamics.** `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `F_k(0)=0`, `Lip(F_k)≤ρ<1`, `sup_{B_r}‖Ψ_k‖≤C_ψ/u_k`, `ρr+C_ψ/U_*≤r`, `δ_0∈B_r`.
- **(M3) Bounded moving coboundary.** `a_{k+1}(F_kδ+Ψ_k(δ))−a_k(δ)=c_k(δ)−B+θ_k(δ)` with `sup_{k,B_r}|a_k|≤C_a<∞`, `sup_{B_r}|c_k|≤C_c<∞`, and `|θ_k(δ)|≤C_θ u_k^{-1}(1+\ln u_k)^M`. No normalization `a_k(0)=0` is imposed.
- **(R) Accumulated intrinsic remainder** (new; replaces the pointwise order assumption on `r_k`): for the one-step expansion `β_{k+1}=u_k−u_{k+1}`, the remainder sequence along the orbit satisfies
  ```
  |r_k| ≤ R_*   for all k,        sup_N |Σ_{k<N} r_k| ≤ M_r < ∞.                (R)
  ```
  Note (R) automatically implies pointwise smallness: `|r_k|=|E_{k+1}−E_k|≤2M_r` if `E_k=Σ_{j<k}r_j` (so `R_*` may be taken `2M_r`). It does **not** require decay of `r_k`.

## 2. Theorem 1 - multi-scale moving CFN under accumulated intrinsic remainder (`PROVED`)

Assume (M0),(M2),(M3),(R) and **(M1′)**
```
β_{k+1}=u_k−u_{k+1}=A+η_k+[c_k(δ_k)+ε_k]/u_k+r_k,
```
where `ε_k` has a bounded primitive `σ_k`: `σ_0=0`, `σ_{k+1}−σ_k=ε_k`, `sup|σ_k|≤F`. Define
```
Δ := E+(C_a+F)/U_*,        D := C_a+C_c+F,
K := A+2E+(C_c+2F)/U_* + R_*,
v_k := u_k + α_k + (a_k(δ_k)+σ_k)/u_k,
q_k := (a_k+c_k+σ_{k+1})(1/u_{k+1}−1/u_k)+θ_k/u_{k+1}+B(1/v_k−1/u_{k+1}),
```
with all `c_k,θ_k,a_k` evaluated at `δ_k` (and `σ_{k+1}=σ_k+ε_k`).

**Hypotheses (threshold and margin).** Let
```
2E+(C_c+2F)/U_*+R_* ≤ A/2,
U_* ≥ max(1, 4E, 4(C_a+F), 4Δ, 3A, 2K, 2B/A+Δ)     (and B≥0 or replace B by |B|),
C_0 := 2DK+4|B|(K+Δ)+2C_θ,
Ψ_M(U) := sup_{u≥U} u^{-2}(1+\ln u)^M =
    U^{-2}(1+\ln U)^M                         if M≤2 or U≥e^{M/2−1},
    e^{2−M}(M/2)^M                            if M>2 and U<e^{M/2−1},
C_0 Ψ_M(U_*)+R_* ≤ A/4.
```
Let `V_*=U_*−Δ`; assume `V_*≥max(6A,4B/A,4)` and `h≥V_*`. Then on any tube orbit `0≤k≤N` with `u_k≥U_*`, `δ_k∈B_r`:
```
u_{k+1}≥u_k/2,  |v_k−u_k|≤Δ,  v_k≥V_*,
e_k := v_{k+1}−v_k+A+B/v_k = q_k−r_k,
|e_k|≤A/4,   |Σ_{k<N}e_k| ≤ M_e := M_r + C_0 S_M(U_*,A/2),
S_M(U,a):=Σ_{m≥0}(U+am)^{-2}(1+\ln(U+am))^M < ∞ for every finite M and a>0.
```
Tuning `Ψ_B(v_0)=Ψ_B(h)+N` (well posed since `V_*≥4B/A` makes `Ψ_B'≥3/(4A)>0`), the corrected Abel-Fatou theorem gives
```
|v_N−h| ≤ W_Abel(A,B,V_*,M_e) := (4/3)(M_e + A·Eps_Abel),
Eps_Abel := C_0^F·8π²/(27A²) + 2B M_e/(A² V_*),   C_0^F := B²/A²+3B/2.            (2.1)
```
For `B≤B_L` the comparison with `B_L` (same corrected sign/Abel term) gives forward containment `v_N≥h−W_Abel`; for `B=B_L` (2.1) is the two-sided window. Physical coordinate: `|u_N−h|≤W_Abel+Δ`. ∎

**Proof.** Put `a_k:=a_k(δ_k)`, `c_k:=c_k(δ_k)`, `θ_k:=θ_k(δ_k)`. From (M3), `a_{k+1}=a_k+c_k−B+θ_k`; from (M0)/(M1′), `α_{k+1}=α_k+η_k`, `σ_{k+1}=σ_k+ε_k`. Substitution gives the exact identity (checked over `Q` in `checks.py` S1, three orbits):
```
v_{k+1}−v_k = −A−η_k−(c_k+ε_k)/u_k−r_k + η_k + (a_k+c_k−B+θ_k+σ_k+ε_k)/u_{k+1} − (a_k+σ_k)/u_k
           = −A−B/v_k + (a_k+c_k+σ_{k+1})(1/u_{k+1}−1/u_k)+θ_k/u_{k+1}+B(1/v_k−1/u_{k+1})−r_k.
```
So `e_k=q_k−r_k`. **Step bracket.** `η_k=α_{k+1}−α_k` has `|η_k|≤2E`; `|ε_k|/u_k=|σ_{k+1}−σ_k|/u_k≤2F/U_*`; hence `β_{k+1}∈[A−2E−(C_c+2F)/U_*−R_*, A+2E+(C_c+2F)/U_*+R_*]⊂[A/2,3A/2]`. Therefore `u_{k+1}=u_k−β_{k+1}≤u_k−A/2<u_k`, and `u_k≥u_{k+1}`. **Comparability.** `|v_k−u_k|≤E+(C_a+F)/U_*=Δ≤U_*/4≤u_k/4`, so `u_k/2≤v_k≤3u_k/2` and `v_k≥U_*−Δ=V_*`. Also `|u_k−u_{k+1}|=β_{k+1}≤3A/2≤K` (since `K≥A`). **Term bounds.**
```
|a_k+c_k+σ_{k+1}|≤D,  |1/u_{k+1}−1/u_k|=β_{k+1}/(u_k u_{k+1})≤(3A/2)/(u_k²/2)=3A/u_k²≤2K/u_k²,
|θ_k|/u_{k+1}≤2C_θ u_k^{-2}(1+\ln u_k)^M,
|u_{k+1}−v_k|≤|u_{k+1}−u_k|+|u_k−v_k|≤K+Δ,
|1/v_k−1/u_{k+1}|=|u_{k+1}−v_k|/(v_k u_{k+1})≤4(K+Δ)/u_k²,
```
where `v_k u_{k+1}≥(u_k/2)(u_k/2)`. Thus `|q_k|≤C_0 u_k^{-2}(1+\ln u_k)^M` with `C_0=2DK+4|B|(K+Δ)+2C_θ`. Since `u_k≥U_*`, `|q_k|≤C_0 Ψ_M(U_*)`; hence `|e_k|≤C_0 Ψ_M(U_*)+R_*≤A/4`. **Accumulated sum.** `Σ_{k<N}e_k=−Σ_{k<N}r_k+Σ_{k<N}q_k`; `|Σ r_k|≤M_r`. Since `β_{j+1}≥A/2` for `j<N`, `u_{N−m}≥U_*+(A/2)m` (`0≤m≤N`), so `Σ_{k<N}|q_k|≤C_0 Σ_{m=0}^{N}(U_*+(A/2)m)^{-2}(1+\ln(U_*+(A/2)m))^M≤C_0 S_M(U_*,A/2)`. Therefore `|Σ_{k<N}e_k|≤M_e`. **Normal-form window.** The recursion `v_{k+1}=v_k−A−B/v_k+e_k` has `|e_k|≤A/4`, `|E_N|≤M_e`, `v_k≥V_*`; the companion Abel-Fatou theorem (with `(A,B,V_*,M_e)`) yields (2.1). The forward containment statement is the same telescoping using `Ψ_{B_L}` tuning; see the companion repair. ∎

**Remarks.** (i) For `M=0`, `S_0(U,a)≤U^{-2}+(aU)^{-1}` (used in `checks.py` S2). (ii) `Ψ_M` is the exact supremum of `u^{-2}(1+\ln u)^M`: derivative `u^{-3}(1+\ln u)^{M-1}(M−2(1+\ln u))`, critical point `e^{M/2−1}`. (iii) If the intrinsic remainder satisfies the pointwise order `|r_k|≤C_r u_k^{-2}(1+\ln u_k)^M`, then (R) holds with `M_r=C_r S_M(U_*,A/2)` and `R_*≤C_r Ψ_M(U_*)`; Theorem 1 strictly weakens the prior pointwise hypothesis for T1/T2. (iv) `checks.py` S2 gives a concrete admissible 200-step multi-scale orbit with `A=1/2,B=1/5,U_*=50,E=0.01,F=0.005,C_c=0.2,R_*=0.01,M=0`, alternating `r_k=±0.01`: `max|e_k|=0.01000≤A/4`, `max|E_N|=0.01000≤M_e=0.06262`, `|v_N−h|=0.00270≤W_Abel=3.6720`. This is a numerical sanity display, not a gauge estimate.

## 3. Proposition 3 - unbounded leading-drift primitives are obstructed (`PROVED`, model class)

**Exact `B=0` statement.** Let `A>0`, `0≤η_k≤A/2`, `u_{k+1}=u_k−A−η_k`, `α_N=Σ_{k<N}η_k`, tuned start `u_0=h+AN`. Then `u_N=h−α_N` exactly. Hence:
- if `sup_N α_N=∞`, the orbit exits every fixed tube `[U_*,∞)` for all sufficiently large `N` (`u_N<U_*`);
- if `inf_N α_N=−∞` or `sup_N|α_N|=∞`, every fixed two-sided window `|u_N−h|≤C` fails along a subsequence of `N`.

**`B>0` comparison.** For `B≥0`, `0≤η_k≤A/2`, `U_*≥max(12A,4B/A)`, Taylor expansion of `Ψ_B(v)=v/A−(B/A²)ln v` gives
```
Ψ_B(u_k)−Ψ_B(u_{k+1}) = 1+η_k/A + O_{A,B}(u_k^{-2}),
```
so along the tuned orbit `Ψ_B(u_0)=Ψ_B(h)+N`:
```
Ψ_B(u_N) = Ψ_B(h) − α_N/A + O_{A,B}(1).                                (3.1)
```
(Proof: `d_k=A+η_k+B/u_k`, `d_k/u_k≤1/4` for `U_*≥12A`; expanding `−(B/A²)ln(1−d_k/u_k)` cancels `B/(Au_k)` up to `−Bη_k/(A²u_k)+O(u_k^{-2})`, and `Σ_ku_k^{-2}≤π²/(6A²)` since `u_{k+1}≤u_k−A`.) Since `Ψ_B(u)→∞` as `u→∞` and `Ψ_B` is bounded below on `[U_*,∞)` when `U_*≥4B/A`, unbounded `α_N` makes the orbit exit (if `sup α_N=∞`) or its terminal value deviate unboundedly (if `inf α_N=−∞` or oscillating). Boundedness of the partial sums of `η_k` is therefore the exact boundary of leading-drift absorption; it is precisely the regime of Theorem 1 with `σ=0,a=0` (and of the prior two-scale/multi-scale theorem), while no "multi-scale" extension can absorb an unbounded primitive at the `O(1)` leading-drift scale. The weighted-forcing scale `ε_k/u_k` of Theorem 2 is genuinely softer (order `1/u`, not `O(1)`).

**Checks (`checks.py` S3).** Exact rational: `η_k=1/(k+1)`, `h=5` gives `u_100=5−H_100=−0.187378<0`; alternating `η_k=(−1)^k/2` has `max|α_k|≤1/2` (bounded primitive); the sign-changing bounded sequence `η_{2j}=+1/4`, `η_{2j+1}=−1/4+1/(2(j+1))` has `max|η_k|≤1/2` but `α_200=2.8387` (logarithmic growth; unbounded primitive). Decimal display with `A=1/2,B=1/5,h=20`, `η_k=0.05/(k+1)`: terminal drop grows `0.253,0.288,0.322` at `N=100,200,400`, while the Fatou residual `Ψ_B(u_N)−Ψ_B(h)+α_N/A` stays `0.022-0.025=O(1)`, confirming (3.1). These are model-class statements, not 4D Wilson counterexamples.

## 4. Theorem 2 - weighted forcing with accumulated residual (`PROVED`) and separation

Keep (M0),(M2),(M3),(R) and replace (M1′) by
```
β_{k+1}=A+η_k+[c_k(δ_k)+ε_k]/u_k+r_k,
```
where `ε_k` is an arbitrary scalar forcing sequence with `S_0=0`, `S_{k+1}=S_k−ε_k/u_k`, `sup_k|S_k|≤F_w`. Put
```
Δ_0:=E+C_a/U_*,      K_w:=A+2E+C_c/U_*+2F_w+R_*,
v^0_k:=u_k+α_k+a_k(δ_k)/u_k,     w_k:=v^0_k−S_k,
C_0^0:=2(C_a+C_c)K_w+4|B|(K_w+Δ_0)+2C_θ,
q^0_k:=(a_k+c_k)(1/u_{k+1}−1/u_k)+θ_k/u_{k+1}+B(1/v^0_k−1/u_{k+1}).
```
Assume
```
2E+C_c/U_*+2F_w+R_* ≤ A/2,
U_* ≥ max(1, 4E, 4C_a, 4Δ_0, 4(Δ_0+F_w), 2K_w, 6A, 4B/A, 4),
C_w Ψ_M(W_*)+R_* ≤ A/4,     W_*:=U_*−Δ_0−F_w,     C_w:=4·2^M(C_0^0+8|B|F_w).
```
Then `e^0_k:=v^0_{k+1}−v^0_k+A+B/v^0_k=q^0_k−r_k−ε_k/u_k` and, with `f_k:=−ε_k/u_k=S_{k+1}−S_k`,
```
e^w_k := w_{k+1}−w_k+A+B/w_k = q^0_k−r_k+B S_k/(w_k v^0_k),                (4.1)
```
exactly (checked over `Q` in `checks.py` S4). Since `|S_k|≤F_w` and `w_k≥u_k/2≥W_*≥2F_w`, `|B S_k/(w_k v^0_k)|≤2|B|F_w/w_k²`, so `|e^w_k|≤C_w w_k^{-2}(1+\ln w_k)^M+R_*≤A/4`. Along the tube `w_k` decreases by `d^w_k=A+B/w_k−e^w_k∈[3A/4,3A/2]` (after `W_*≥4B/A`), so `w_{N−m}≥W_*+(3A/4)m` and
```
M_e^w := M_r + 4·2^M C_0^0 S_M(W_*,3A/4) + 2|B|F_w S_0(W_*,3A/4).
```
The corrected Abel-Fatou theorem at `(A,B,W_*,M_e^w)` gives `|w_N−h|≤W_Abel(A,B,W_*,M_e^w)` and `|u_N−h|≤W_Abel(A,B,W_*,M_e^w)+Δ_0+F_w`; T1/T2 follow as in Theorem 1. Weighted forcing therefore composes with the accumulated-remainder relaxation. The harmonic-convolution criterion and its sharp hierarchy are inherited and rechecked: bounded partial sums `|Σ_{j<N}ε_j|≤M_E` give `|S_N|≤2M_E/U_*`; `ε_k=1/(k+1)`, `k^{-α}` (`α>0`), `(\ln k)^{-p}` (`p≥1`) are coarse-harmless (at `p=1` a bounded constant shift); `ε_k=1` grows like `A^{-1}\ln N`; `(\ln k)^{-p}`, `0≤p<1` grows like `(\ln N)^{1-p}/A`; coupling-dependent threshold `∫^∞ω(v)/v\,dv<∞` (harmless for coarse) vs pointwise `ω(v)=O((\ln v)^M/v)`. A summable-in-step perturbation `ε_k=2^{-k}` remains pointwise fatal: `log10[2^{-k}u/(1+\ln u)^M]=21.3386` at `k=10,u=10^{100},M=32` (S4).

**Proposition 4 (strict separation and quantitative smallness; `PROVED`).** (i) Let `r_k=(−1)^kR` (`R>0`). Then `|Σ_{k<N}r_k|≤R`, `|r_k|=R`, hence `r_k/(u_k^{-2}(1+\ln u_k)^M)=R u_k²/(1+\ln u_k)^M→∞`: `r_k` lies outside every pointwise order class `O(u^{-2}(1+\ln u)^M)`, yet Theorem 1 applies for `R≤A/16`, giving the T2 window (an explicit orbit is checked in S2). Thus accumulated residual is strictly coarser than pointwise order for T1/T2. (ii) Quantitative smallness cannot be dropped: with `B=0`, `r_k=(−1)^kc`, choose `c>h+A`; then `u_0=h+AN`, `u_1=u_0−A−c=h+(N−1)A−c<0` for `N=2`, so the tube is exited although `Σ r_k` is bounded by `c`. Hypothesis (R) with `M_r≤A/32` (giving `|r_k|≤A/16`) or the displayed margin is genuinely needed.

## 5. Autonomy, periodic coefficients, and cross-thread consequences

- **Periodic leading drift.** Any periodic `b_k=A+η_k` of period `p` has bounded centered partial sums `α_k=Σ_{j<k}(b_j−\bar b)`, so it falls under Theorem 1 with coefficient `B=\bar b` (the period mean from the scalar reduction). If `b_k` is nonconstant and `F_k` are contractions (or `F^kδ_0→0`), then `c_k(F^kδ_0)=B` for all `k` forces `B=b_k` for every residue class, impossible: nonconstant periodic `b_k` is a coarse-T2 vs raw-T3 separator. The period-3 witness `b=(0,1/3,1/2)` has mean `5/18`, midrange `1/4`, `|mean−midrange|=1/36`, primitive `α=(0,−5/18,−2/9,0)` with true `max|α|=5/18` (S5).
- **Autonomy.** Autonomy `c_k≡c`, `F_k≡F`, `b_k≡A` yields the exact stationary primitive `a(δ)=−Σ_{n≥0}[c(F^nδ)−c(0)]`; for affine `c(δ)=B+ℓδ+qδ²`, `Fδ=λδ`, this is `a(δ)=−ℓδ/(1−λ)−qδ²/(1−λ²)` and `a(λδ)−a(δ)=c(δ)−B` (exact `Q`-check S5). So autonomy remains a sufficient conditional input (`C_a≤‖ℓ‖r/(1−ρ)+‖Q‖r²/(1−ρ²)`, `C_θ=L_aC_ψ`). It is not necessary: a nonautonomous phase-alternating feedback supported on an invariant orbit still satisfies literal `(E1)` and has a bounded moving coboundary (companion periodic/transient report).
- **Cross-thread errata (feed C12-L5).**
  1. `Φ_M`/`Ψ_M`: the companion sharp-constant report used `e^{M−1}` and `M^M e^{-2(M−1)}`; the true critical point is `e^{M/2−1}`, peak `e^{2−M}(M/2)^M`. At `M=32`: `3.1842340926e25` (true) vs `1.7319742394e21` (printed), ratio `(2/e)^32=5.439218e−5`. For `U≥e^{M−1}` both formulas coincide, so the astronomical threshold and all `U_*≥10^{29}` applications are unchanged; the uniform margin formula is repaired by using the correct `Ψ_M` on `[e^{M/2−1},e^{M−1}]`.
  2. Abel-repair report: `Eps_Abel=23.7576605632857` is confirmed with `C_0^F=1`; but `W_Abel=(4/3)(M_e+A·Eps_Abel)` at `M_e=125` is `198.3435` (and `W_old=212.2324`), not the printed `38.3435`/`52.2324`, which correspond to `M_e=5`. The corrected bound still contains the actual `|v_N−h|=126.166` of the companion's own orbit; only the printed `W` arithmetic is wrong.
  3. Periodic-transient report: for `α=(0,−5/18,−2/9,0)`, `max|α|=5/18`, not the printed `2/9`.
- **Minimal local package for C12-L4 (updated).** (L0*) bounded primitive `α_k` (or periodic); (L1*) one-step expansion with bounded `c_k`, either bounded forcing primitive `σ_k` or weighted forcing `S_k`, and intrinsic remainder satisfying (R) with the displayed smallness margin; (M3) bounded moving coboundary with pointwise `θ_k` tolerance; (L2) fixed-Banach contraction; (L3) `B≤B_L` or `B=B_L`; (T) orbitwise `c_k(F_k^{∘k}δ_0)=B` (or centered `δ_0=0`) for raw T3. The only actual-Wilson missing input remains `ML_W`: a uniform moving coboundary (or its scalar weighted weakening) for the actual sequence `c_{2,k}(R_*^G+δ)`, plus `B≤B_L`/`=B_L`; `T3` additionally needs `(T)`. All are `OPEN`.

## 6. Reproducibility

From the directory containing `checks.py`:
```
python3 checks.py > checks.log
tail -1 checks.log   # SUMMARY PASS=32 FAIL=0
```
Sections: **S0** constants (`π` to 45+ digits, `γ₂=51/121`, `A_L(13)`, `B_L(13)`, `B_L/A_L`), exact unimodality/peak of `u^{-2}(1+\ln u)^M` (`M=3,32`), companion `Φ_M` erratum ratio, `Eps_Abel` and `W_Abel` arithmetic erratum; **S1** exact `Q` multi-scale residual identity on three 7-step rational orbits (zero error) and telescoping; **S2** concrete 200-step Decimal multi-scale accumulated-residual orbit with alternating `r_k`, verifying threshold, `|e_k|≤A/4`, `|E_N|≤M_e`, tube containment and `|v_N−h|≤W_Abel`; **S3** exact harmonic exit, bounded alternating primitive, bounded sign-changing unbounded-primitive sequence, and `B>0` log-drift display; **S4** exact `Q` weighted-forcing comparison identity, harmonic-convolution class hierarchy, summable-step pointwise ratio; **S5** period-3 mean/minimax/gap and true primitive max, periodic literal-`E1` separator, affine coboundary identity, saturated partial sums; **S6** actual-Wilson scope guard. All exact identities are rational (`Fraction`); Decimal/float orbit values are finite-precision displays, not gauge evidence.

## 7. Scope, credits, and remaining OPEN inputs

- **Actual 4D SU(2) Wilson status: `OPEN`, unchanged.** No actual-Wilson `(SI+)`, bounded moving coboundary, `B_eff≤B_L`/`=B_L`, literal L10/`(E1)`, transient centering, named Smith/Balaban readings, `E,(I1),(I2)`, UV transfer, existence, or mass gap is proved or refuted. Theorems 1-2 and Propositions 3-4 are abstract/model-class results; the errata are formula-level corrections.
- **Credits (inherited context only; no new external input).** Smith, *Construction of four-dimensional quantum Yang-Mills theory...*, Zenodo `24094979` (CC-BY-4.0; conditional, unrefereed); Balaban 1982/1984-88 RG papers (DOIs `10.1007/BF01215753` etc., cite only); an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (verification context); Alpoge-Sussman (no licence, cite only); da Silva Jr Zenodo `25508176` (MIT); Armstrong `balaban-lean` (Apache-2.0); Hairer et al. `humanise-yang-mills` (CC-BY-4.0); lower-dimensional comparators (Goldstein-Guevara 3D QED3 Apache-2.0/CC-BY-4.0; Francescato 3D SU(2) CC-BY-4.0); rStation preprints (no explicit licence, cite only). No unlicensed material copied; no external claim used as a proof input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
