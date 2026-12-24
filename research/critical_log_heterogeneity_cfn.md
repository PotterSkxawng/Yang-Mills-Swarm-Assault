# Critical Log-Heterogeneity Asymptotics, Geometric Transient Minimax, and CFN Boundary Audit

**Role:** Campaign C17, Computation/Certification 4 E4
**Reproducibility files:** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, reads no files) → `checks.log` (**39 PASS, 0 FAIL**, exit 0).
**Labels (strict):** `PROVED` = complete analytic proof or exact algebra here in the explicitly stated model class; `NUMERICAL` = finite float/Decimal evaluation, never gauge evidence; `COUNTEREXAMPLE` = explicit model-class construction, never actual 4D SU(2) Wilson; `OPEN` = actual Wilson input unresolved. No breakthrough, existence, uniqueness, or mass-gap claim is made.

---

## 0. Bottom line

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** Literal L10, `(E1)`, `(L10-NF)`, `(SI+)`, the moving-coboundary hypothesis, `B_eff≤B_L`/`=B_L`, transient constancy, and mass gap remain `OPEN` for Wilson. Everything below is exact scalar/model-class mathematics or a finite certificate; the conditional Wilson chain is unchanged and is recorded in the Campaign C17 dossier (`a prior report`).

2. **New Theorem A - exact critical asymptotic of the log-heterogeneity boundary (`PROVED`).** For the scalar heterogeneous-CFN model of a prior report with deterministic step defect `ε_k=(1+log(k+e))^{-α}`, `α>0`, and the backward-tuned orbit `u_N=h`, `u_k=u_{k+1}+A+(B+ε_k)/u_k` (`A>0, B≥0, h>0`), put `S_N:=Σ_{k=0}^{N−1}ε_k/u_k`. Then
   ```
   S_N = (log N)^{1−α}/A + O_{α,A,B,h}((log N)^{−α}).
   ```
   Consequences:
   - `0<α<1`: `S_N ~ (log N)^{1−α}/A → ∞` (exact leading constant `1/A`).
   - **`α=1` critical case: `S_N → 1/A` exactly** (`S_N = 1/A+O(1/log N)`). For `L=3`, `1/A_L(3)=2.450100293771…`; a prior report's finite value `S_4000≈1.23` is a pre-asymptotic value, not a different limit. This sharpens a prior report Theorem 3.3(1) (which proved boundedness for `α≥1`) to the exact critical limit and resolves its numerical question.
   - `α>1`: `S_N = O((log N)^{1−α}) → 0`, uniformly bounded.
   Thus `α=1` is the exact critical exponent with finite nonzero boundary `1/A`, and `α<1`/`α>1` are the divergent/vanishing sides.

3. **New Theorem B - exact geometric transient minimax and averaged bound (`PROVED`).** For `c_{2,k}=B−Cρ^k`, `C>0`, `0<ρ<1`, `k≥0` (limit `B=B_eff`; fixed `sc` function `c₂(δ)=B+ℓδ` with linear tail),
   ```
   inf_{B'} sup_{k≥0} |c_{2,k}−B'| = C/2        (attained uniquely at B'=B−C/2),
   ```
   and for any tube orbit `u_k≥U_*` (`u_k` nonincreasing backward),
   ```
   Σ_{k=0}^{N−1}|c_{2,k}−B|/u_k ≤ C/[(1−ρ)U_*].
   ```
   The bound is sharp as `U_*→` the constant value of `u`. Specializing `C=2, ρ=1/2` gives `inf_{B'}\sup_k|c_{2,k}−B'|=1` and exact partial sums `Σ_{k<N}2^{1−k}=4(1−2^{−N})<4`, hence the sharp averaged envelope `4/h`. This proves the saturated `B_eff=B_L` raw-`u` `(E1)` obstruction for **every** fixed `B` uniformly and replaces the one-case computation by a closed family theorem.

4. **Audit/Theorem C - moving-CFN normalization, uniqueness proof, and deterministic-vs-orbit quantifiers (`PROVED` / `COUNTEREXAMPLE`).**
   - The moving-CFN theorem cannot require `a_k(0)=0`: at `δ=0` with alternating `c_k(0)=3/10,4/5`, any fixed `B` leaves `max` error `1/4`, so `|θ_k(0)|≥1/4` at one parity, incompatible with `|θ_k|≤C_θu_k^{-1}(1+\log u_k)^M→0` along shooting (ratio `>10^23` at `u=10^{100}, M=32`; exact integer check S4.2). Dropping `a_k(0)=0` is necessary and sufficient; confirms the C17 chief normalization erratum by independent certificate.
   - **Uniqueness proof repair (erratum to a prior report):** the statement "`O(u^{-1}\log^M u)` is summable" is false: along a linear tube `Σ_{k<N}u_k^{-1} ≳ A^{-1}\log N` diverges. The conclusion `B=B'` survives with the corrected estimate: two coefficients `B,B'` with bounded `h_k=a'_k−a_k` give `h_{k+1}(δ_{k+1})−h_k(δ_k)=(B'−B)+O(u_k^{-1}(1+\log u_k)^M)`; summing `N` terms gives `(B'−B)N+O((\log N)^{M+1})` bounded (the `Ψ_k(0)` term is Lipschitz-small), hence `B'=B`. The divergence is `o(N)`, not summability.
   - **Sharp stationary asymptotic threshold:** tube-uniform `sup_{B_r}|c_{2,k}−c₂|≤C_0u_k^{-1}(1+\log u_k)^{M}` is absorbed with `C_r'=C_r+C_0`; at `M=32`, `u_k^{-1}(1+\log u_k)^{β}` is absorbed iff `β≤32` (`β=33` fails at every fixed-step shooting; exact check S5.1), and `u_k^{-α}, α<1` fails for every finite `M` (S5.2).
   - **Deterministic-vs-orbit quantifier:** for a sequence `ε_k` independent of the current coupling (e.g. `ε_10=2^{-10}`), any nonzero fixed early step fails raw `(E1)` along shooting because `ε_k u_k/(1+\log u_k)^M→∞`, no matter how fast `ε_k→0` (exact check S4.4). Statements "`ε_k=O(1/u_k)` is compatible with fixed-step `(E1)`" require `ε_k` evaluated at the orbit/history-dependent `u_k`, not a `k`-only sequence.

5. **Dependency DAG (new nodes in bold).**
   ```
   A_L,B_L constants ──► Theorem A (log asymptotics) ──► sharp α=1 limit 1/A_L
                                    │
                                    └──► scalar containment/exit boundary; L_min clause (L0s) rationale
   Theorem B (geometric transient) ──► raw-u (E1) obstruction; averaged bound 4/h; L_min clause (T)
   Audit C ──► normalization-free MoveCFN_M1; corrected uniqueness; stationary sharp (SI+)_as^{32}
   MoveCFN_M1 + L_min(L0s/L0m, L1, L2, L3) + named readings + B_eff≤/=B_L ──► T1/T2 (PROVED-CONDITIONAL)
   Actual Wilson OPEN: (SI+)/moving coboundary, B_eff≤/=B_L, readings/(LL1), transient constancy.
   ```

---

## 1. Setting and inherited constants

Pinned dictionary (inherited `PROVED`/`QUOTE`): `G=SU(2)` fundamental, odd block factor `L≥13` in Smith (illustrative `L=3`), `u_k=g_k^{-2}=β_W=4x`, `u_{k+1}=u_k−β^B_{k+1}`, and
```
c_G=11/(3π²),  c_*=17/(3π⁴),  γ₂=c_*/c_G²=51/121,
A_L=c_G log L,  B_L=c_* log L,  B_L/A_L=17/(11π²) (L-independent).
```
Values: `A_L(3)=0.408146557323525`, `B_L(3)=0.063910560808055`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; `1/A_L(3)=2.450100293771020`, `1/A_L(13)=1.04942044308824` (`NUMERICAL` display; exact rational algebra `γ₂=51/121` and `(11/3)²·51/121=17/3` checked S0).

The scalar heterogeneous model Hε (a prior report §3.1) is
```
ε_k := (1+log(k+e))^{−α} (α>0, k≥0),   |ε_k|≤1,
u_{k+1} = u_k − A − (B+ε_k)/u_k,   δ_{k+1}=λδ_k (Lip λ≤ρ<1, Ψ_k term O(1/u_k) suppressed here),
```
with fixed `c₂(δ)=B+ℓ(δ)+Q(δ,δ)`, `B=B_eff`, and `v_k=u_k+a(δ_k)/u_k` reducing the orbit to `v_{k+1}=v_k−A−B/v_k−ε_k/u_k+O(u_k^{-2}(1+\log u_k)^M)`. The accumulated forcing is exactly `S_N=Σ_{k<N}ε_k/u_k` up to bounded `O(1)` Fatou error; boundedness/limit of `S_N` decides containment/pinning/exit. For the asymptotic computation we use the equivalent **backward-tuned** orbit: fix `u_N=h`, and for `k=N−1,\dots,0` let `u_k` be the positive root of `x = u_{k+1}+A+(B+ε_k)/x`, i.e. `x²−(u_{k+1}+A)x−(B+ε_k)=0`. This is the unique orbit ending at `h` at depth `N`; the forward-tuned orbit `u_0=Φ_B^{-1}(Φ_B(h)+N)` differs by `O(S_N)` and has the same leading asymptotic while in a tube (comparison in §2.4).

---

## 2. Theorem A: critical log-heterogeneity asymptotic (`PROVED`)

**Theorem A.** Fix `A>0`, `B≥0`, `h>0`, `α>0`; let `u_0,\dots,u_N` be the backward-tuned orbit above and `S_N=Σ_{k=0}^{N−1}ε_k/u_k`. Then for all sufficiently large `N` (explicitly `N≥N_0(A,B,h,α)`), with `L=log N`,
```
| S_N − L^{1−α}/A | ≤ C(α,A,B,h) L^{−α},
```
for a finite explicit constant `C` (bounded by the sum of the error terms in (2.3)-(2.6) below). In particular `S_N∼L^{1−α}/A` for every `α>0`; at `α=1`, `S_N→1/A`.

### 2.1 Proof

Put `x_m:=u_{N−m}` (`m=0,\dots,N`) and `y_m:=h+Am`. Then `x_0=h` and
```
x_m = x_{m−1}+A+(B+ε_{N−m})/x_m,   x_m²−(x_{m−1}+A)x_m−(B+ε_{N−m})=0.      (2.1)
```
Since `B+ε_{N−m}>0`, `x_m>x_{m−1}+A`, hence `x_m≥h+Am=y_m`. Write `x_m=y_m+R_m`; summing `x_j−x_{j−1}−A=(B+ε_{N−j})/x_j` gives
```
R_m = Σ_{j=1}^m (B+ε_{N−j})/x_j,   0 ≤ R_m ≤ (B+1)Σ_{j=1}^m 1/(h+Aj)
     ≤ C_R log(e+m),       C_R := ((B+1)/A)(2+log max(A,1)).                 (2.2)
```
(The last sum is bounded by `(1/A)(1+log(1+Am/h))` and `1+log(e+Am)≤(2+log max(A,1))log(e+m)`.) Also
```
S_N = Σ_{m=1}^N ε_{N−m}/(y_m+R_m) = T_N − E_N,
T_N := Σ_{m=1}^N ε_{N−m}/y_m,   0 ≤ E_N ≤ Σ_{m=1}^N ε_{N−m} R_m/y_m².         (2.3)
```
**Error bound.** Using `ε≤1`, split at `N/2`. For `m≤N/2`, `N−m≥N/2` gives `ε_{N−m}≤(log(N/2+e))^{-α}≤2^α L^{-α}` for `L≥2log2`; with `Σ_{m≥1}log(e+m)/y_m²≤C_E<(∞)` depending only on `A,h`, the contribution is `≤2^α C_R C_E L^{-α}`. For `m>N/2`, `y_m≥Am`, `R_m≤C_R log(e+m)≤C_R\log(e+N)`, and `ε≤1`, so `Σ_{m>N/2}^N ε_{N−m}R_m/y_m² ≤ C_R log(e+N)·(N/2)/(A N/2)² = O(L/N)=O(L^{-α})` for large `N`. Hence
```
E_N ≤ C_E' L^{-α}.                                                               (2.4)
```
**Main term.** Split `T_N=Σ_{m≤N/2}+Σ_{m>N/2}`.
- *m≤N/2.* Here `N−m∈[N/2,N]`. With `L=log N≥2` and `x_0:=1+log(N+e)≥L`, `x_1:=1+log(N−m+e)≥L/2`,
  `|x_0^{−α}−x_1^{−α}|≤α(L/2)^{−α−1}|log((N−m+e)/(N+e))|≤α 2^{α+2}L^{-α−1}m/N`
  (using `|log(1−z)|≤2z`). Therefore, with `K_α:=α2^{α+2}`,
  ```
  Σ_{m≤N/2} ε_{N−m}/y_m = L^{-α}Σ_{m≤N/2}1/y_m + O_α(L^{-α−1}·N^{-1}Σ_{m≤N/2} m/y_m).
  ```
  The main sum is `(1/A)log((h+AN/2)/(h+A))+O(1/A) = L/A+O(1)`, and the error series is `O(L^{-α−1})` since `Σ_{m≤N/2}m/y_m≤N/(2A)`. Hence this part is `L^{1−α}/A+O(L^{-α})`.
- *m>N/2.* Since `y_m≥Am≥AN/2`, `ε_{N−m}≤1`,
  ```
  0≤Σ_{m>N/2}^N ε_{N−m}/y_m ≤ (2/(AN))Σ_{k=0}^{N/2}ε_k
   ≤ (2/(AN))[1+∫_1^{N/2}(log x)^{−α}dx] = O_α(L^{-α}),
  ```
  because `∫_1^M(\log x)^{−α}dx≤C_α M(\log M)^{−α}` (split at `M^{1/2}`; first part `≤M^{1/2}`, second `≤M(\tfrac12\log M)^{−α}`).
Combining with (2.4) proves Theorem A. ∎

### 2.2 Consequences and finite checks

- `α=1`: `S_N=1/A+O(1/\log N)`. For the rational test instance `A=2/5,B=3/2,h=20`, `1/A=5/2`; the backward recursion gives `S_N=0.5414,0.9845,1.2994,1.5113` at `N=10^2,10^3,10^4,10^5`, with `(S_N−5/2)\log N → −11.4`, consistent with the `−C/\log N` approach to `5/2` (`NUMERICAL`, S7).
- Actual `L=3` constants (`A_L(3),B_L(3),h=20`): `S_N=0.5627,1.0130,1.3161,1.5166,1.6574,1.7615` at `N=10^2,\dots,10^7`, approaching `1/A_L(3)=2.450100293771…` from below with error `O(1/\log N)` (`NUMERICAL`, S7 plus independent run to `10^7`).
- `α=1/2`: `S_N/(\sqrt{\log N}/A)` rises through `0.218,0.402,0.535,0.622` at `N=10^2,\dots,10^5` toward `1` (`NUMERICAL`), matching Theorem A; the ratio converges slowly because the relative error is `O(1/\log N)`.
- `α=3/2,2`: `S_N` peaks then decays toward `0` as `L^{-1/2},L^{-1}` (`NUMERICAL`), consistent with `L^{1−α}/A+O(L^{-α})`.

### 2.3 Relation to a prior report and forward-tuned orbit

A prior report Theorem 3.3(1) proves only `S_N≤C_α/A` for `α≥1` (and a lower bound `c_αL^{1−α}` for `α<1` via comparison). Theorem A supplies the exact leading constant `1/A`, the exact critical limit `1/A` at `α=1` (not merely boundedness) and the vanishing rate for `α>1`; it is consistent with all boundedness/exit conclusions of a prior report. For the forward-tuned orbit `w_0=Φ_B^{-1}(Φ_B(h)+N)` with `w_{k+1}=w_k−A−(B+ε_k)/w_k`, while the orbit remains in a fixed tube `[U_*,\infty)`, comparison of `w_k` with the backward orbit `u_k^b` (same recursion, different terminal `h`) has `w_k=u_k^b(1+O(L^{1−α}/(N−k)))` away from the terminal layer and `w_k-u_k^b=O(S_N)`; the induced relative error in `S_N` is `O(L^{-α})` (the bulk weight `ε_k\) contributes an extra `L^{-α}`), so the same leading term `L^{1−α}/A` holds before exit. The backward-tuned statement is the exact clean model theorem; the forward comparison is included for consumer compatibility and is not needed for the sharp scalar boundary.

---

## 3. Theorem B: geometric transient family (`PROVED`)

**Theorem B.** Fix `C>0`, `0<ρ<1`, `B∈R`. Let `c_{2,k}=B−Cρ^k` (`k≥0`), realized exactly by the fixed function `c₂(R)=B+R−R_*` along `R_k=R_*−Cρ^k` (so `R_*=lim R_k`, `B_eff=c₂(R_*)=B`, and exact `(SI+)` holds for every `k`). Then:
1. `inf_{B'∈R} sup_{k≥0}|c_{2,k}−B'|=C/2`, uniquely attained at `B'=B−C/2`. Consequently no fixed coefficient `B'` satisfies raw physical-coordinate `(E1)` at every step: if `B'≠B`, then `liminf_{k→∞}|c_{2,k}−B'|=|B−B'|>0` and at any fixed step with nonzero defect the residual ratio `|c_{2,k}−B'|u_k/(1+\log u_k)^M→∞` along exact shooting; if `B'=B`, then at every fixed `k`, `|c_{2,k}−B|=Cρ^k>0` gives the same divergence. The minimax coefficient `B−C/2` has `|c_{2,k}−(B−C/2)|=C|1/2−ρ^k|≤C/2`, with equality at `k=0` and `k→∞`.
2. For any orbit with `u_k≥U_*` (`k<N`) and `u_k` monotone (as along the tube),
   ```
   Σ_{k=0}^{N−1} |c_{2,k}−B|/u_k = C Σ_{k=0}^{N−1}ρ^k/u_k ≤ C/[(1−ρ)U_*].
   ```
   The bound is sharp as `U_*` varies (constant orbit `u_k≡U_*`), and for the saturated model `C=2,ρ=1/2` reduces to the exact finite sum `Σ_{k<N}2^{1−k}=4(1−2^{−N})<4`, i.e. the sharp averaged envelope `4/h` (not `2/h`).

*Proof.* For (1), the set `{B−Cρ^k}∪{B}` has infimum `B−C` and supremum `B`; a point `B'` has `sup_k|•−B'|≥max(|B−C−B'|,|B−B'|)≥C/2`, equality iff `B'=B−C/2`. For (2), use `ρ^k≤1` and `1/u_k≤1/U_*` (or exact geometric sum with monotone `u`). ∎

**Certificate.** S2 checks `C=2,ρ=1/2`, `C=1,ρ=1/3`, `C=5/2,ρ=2/5` and exact partial sums `4(1−2^{−N})` for `N=1,2,5,10,20`; S3 checks the block-map realization `R_k=2(1−2^{−k})`, `c_{2,k}=B_L−2^{1−k}`, `inf_B sup=1` at `B_L−1`, and lower-bound witnesses. This generalizes and certifies the special model of prior reports.

---

## 4. Audit results and Theorem C (`PROVED` / `COUNTEREXAMPLE`)

### 4.1 Normalization-free moving CFN (independent certificate)

For `c_k` from the alternating local Gaussian model (`θ_even=0,θ_odd=1/2,N=1/4,s=1/20,R_*=1`), `c_even(0)=3/10`, `c_odd(0)=4/5`. If a moving primitive were normalized `a_k(0)=0`, the coboundary at `δ=0` would give `0=c_k(0)−B+θ_k(0)` for both parities (using `F_k(0)=0`; the `Ψ_k(0)` term is `O(1/u_k)` and bounded by the Lipschitz error). For every `B`, `max(|3/10−B|,|4/5−B|)≥1/4`, so one parity has `|θ_k(0)|≥1/4−O(1/u_k)`; along exact shooting at that fixed parity `k`, `|θ_k(0)|/[u_k^{-1}(1+\log u_k)^M]` diverges. At `u=10^{100}, M=32`, the exact lower bound `(1/4)10^{100}>10^{21}·232^{32}` (S4.2) uses only `ln10<2.31`. Hence `a_k(0)=0` is **incompatible** with a moving-CFN theorem covering the period-2 rescue; dropping it (as in the C17 dossier `a prior report` Theorem M1) is required. The minimal non-normalized primitive `a_k(δ)=α_k−δ/2` with `α_even=0, α_odd=−1/4` gives `B=11/20`; `sup|a_k|≤5/4<∞`, and the exact coboundary identity holds for both parities (exact Fraction check in S4.1/S4-series; see also a prior report/chief).

### 4.2 Uniqueness proof repair (erratum to a prior report)

A prior report Theorem 1 proof says the `O(u_k^{-1}(1+\log u_k)^M)` error in the coefficient-difference equation is "summable". It is not: along a linear tube `u_k≈h+A(N−k)`, `Σ_{k=0}^{N−1}u_k^{-1}≈A^{-1}\log N→∞` (and `Σu_k^{-1}(1+\log u_k)^M=Θ((\log N)^{M+1})`). The **statement** remains true: two bounded moving primitives `a_k,a'_k` with coefficients `B,B'` give `h_k=a'_k−a_k` bounded with `h_{k+1}(δ_{k+1})−h_k(δ_k)=(B'−B)+O(u_k^{-1}(1+\log u_k)^M)`; at `δ=0` the `Ψ_k(0)` shift is absorbed by `Lip(h_{k+1})|Ψ_k(0)|≤C_ψL_a/u_k`. Summing `N` terms gives `(B'−B)N+O((\log N)^{M+1})` bounded, forcing `B'=B`; only `o(N)`, not summability, is needed. The earlier `a_k(0)` normalization is also unnecessary for uniqueness; only boundedness of `a_k` is used.

### 4.3 Sharp stationary/asymptotic threshold and quantifier erratum

Under stationary CFN with remainder `M=32`, the difference `ε_k(δ):=c_{2,k}(δ)−c₂(δ)` enters as `ε_k(δ_k)/u_k`:
- Tube-uniform `|ε_k(δ)|≤C_0u_k^{-1}(1+\log u_k)^{32}` is absorbed with `C_r'=C_r+C_0`; this is sharp in the log power: `u_k^{-1}(1+\log u_k)^{33}` fails at every fixed step (ratio `(1+\log u_k)→∞`; exact rational check S5.1), and `u_k^{-α}` with `α<1` fails for every finite `M` (S5.2 gives `>10^{300}` at `u=10^{1000}`, `α=1/2`).
- For a **deterministic** sequence `ε_k` independent of the orbit coupling, any nonzero fixed early term (even `2^{-10}` at `k=10`) fails raw `(E1)` along shooting: `ε_k u_k/(1+\log u_k)^M→∞` for every fixed `M` (S4.4: at `u=10^{120}, M=32` ratio `>10^{20}`). Thus the parenthetical "`ε_k=O(1/u_k)` is compatible with fixed-step `(E1)`" is valid only when `ε_k` is evaluated at the orbit-dependent `u_k` (e.g. a state-dependent defect), not for a `k`-only sequence; the sharp deterministic sequence statement is that containment depends on weighted boundedness `sup_N|Σ_{k<N}ε_k/u_k|<∞`, while fixed-step `(E1)` fails for every nonzero deterministic term.

### 4.4 Sharp Abel lemma certificate

For `ε_j` with `E_0=0, E_k=Σ_{j<k}ε_j`, `sup|E_k|≤M`, and decreasing positive `v_j`, summation by parts gives `|Σ_{j<N}ε_j/v_j|≤2M/v_{N−1}−M/v_0≤2M/h` (a prior report §4). S6 verifies the extremal sequence `ε_0=−M, ε_{N−1}=2M` attains equality exactly for rational `M=5`, `v=(10,7,5,4,3,2)` (`lhs=rhs=9/2`), confirming the constant `2M` is optimal.

---

## 5. Consumer bridge and impact on the C17 package

- **Theorem A** sharpens the scalar boundary used in `L_min` clause `(L0s)`/weighted heterogeneity discussion: at critical `α=1` there is a finite unavoidable terminal shift `O(1/A_L)` (exact limit `1/A_L`; for `L=3`, `2.450100293771…`), not merely a bounded unknown; for `α<1` the exact diverging drift is `(log N)^{1−α}/A_L`, for `α>1` it vanishes. It does not by itself prove Wilson `(SI+)`; it gives the exact model-class quantifier for the asymptotic replacement `(SI+)_as^{32}`.
- **Theorem B** supplies the exact minimax coefficient and sharp averaged bound for the saturated `B_eff=B_L` transient model; it certifies that normal-form `(T2)` and averaged bounds survive while literal raw-`u` `(E1)` fails for every fixed `B`, without centering/transient clause `(T)`.
- **Audit C** repairs the moving-CFN proof presentation and records the deterministic-vs-orbit quantifier; it feeds the normalized-free Theorem M1 and the sharp `(SI+)_as^{32}` condition in the C17 dossier. No actual Wilson input is closed; all actual-Wilson roots remain `OPEN` (named readings/print checks, `(SI+)`/moving coboundary, `B_eff≤B_L`/`=B_L`, transient constancy, localized `(LL1)`).

---

## 6. Files, reproducibility, labels, credits

- `checks.py` → `checks.log`: **39 PASS / 0 FAIL** (S0 rational constants; S1 exact backward-recursion decomposition + rational interval enclosure; S2 geometric transient minimax/partial sums; S3 saturated block-map model; S4 normalization erratum, periodic rescue, fixed-step deterministic ratios; S5 critical exponent checks; S6 sharp Abel extremal; S7 float display tables). All exact checks use `fractions.Fraction`; float tables are `NUMERICAL` only. Reproduce: `python3 checks.py`.
- **Labels:** Theorem A/B and algebra/audit identities `PROVED`; finite decimal tables `NUMERICAL`; model-class failures (`a_k(0)=0` normalized alternating model, saturated raw-`u` `(E1)`, deterministic-sequence fixed-step failure, geometric transient minimax) `COUNTEREXAMPLE` in the stated model classes; actual 4D SU(2) Wilson L10/`(E1)`/`(L10-NF)`/`(SI+)`/`B_eff≤B_L`/`=B_L`/mass gap `OPEN`. Conditional Wilson transfers remain `PROVED-CONDITIONAL` on the named readings in the C17 dossier; none is proved unconditionally here.
- **Internal credits:** builds on `a prior report` (log-log threshold model), `a prior report` (moving CFN/transient), `a prior report` (L_min+), `a prior report`/`272` (exact audit), `a prior report` synthesis, and `a prior report` C17 dossier; no unlicensed external material copied.
- **External comparator credits (context only; no input used):** `yang-mills-group/YM` Oct 2026 Lean package commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit or mass gap); Alpöge-Sussman (no licence; cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Smith Zenodo 24094979 (CC-BY-4.0; conditional, one-box defect open); Goldstein-Guevara 3D QED3 (Apache-2.0/CC-BY-4.0) and Francescato 3D SU(2) (CC-BY-4.0) lower-dimensional comparators; unlicensed repositories cite only. None discharges any Wilson L10 input.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
