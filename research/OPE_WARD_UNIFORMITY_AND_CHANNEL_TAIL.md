# Uniformity obstruction, complete Taylor-order channel margin, and tail summability in the residual-OPE to Ward/F3 chain

**Campaign C19 / Proof-Breach P1 (this report) · 2026-12-23**
**Deliverables:** `REPORT.md`; `checks.py` (pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic, read-only outside this slot); `checks.log` (**9320 PASS / 0 FAIL**).

**Labels (strict):** `PROVED` = complete elementary/elementary-algebra argument or exact finite identity checked here; `PROVED-CONDITIONAL` = proved from explicitly named unproved hypotheses; `COUNTEREXAMPLE` = explicit kinematic/abstract model refuting a proposed implication (never a refutation of the actual Wilson measure); `QUOTE`; `OPEN`. Actual 4D SU(2) Wilson `(I1)`, `(H-I1-ext)`, `(H-OPE-ext)`, `(I2)`, `E`, scalar `E1`, Wightman reconstruction and the mass gap remain `OPEN`.

---

## 0. Bottom line

1. **Actual Wilson status unchanged: `OPEN`.** No breakthrough actual-Wilson result and no Clay claim. Everything below is exact algebra/kinematics or an abstract/kinematic obstruction plus a repaired conditional chain.

2. **New quantifier obstruction (`PROVED` kinematic `COUNTEREXAMPLE`).** The fixed-truncation hypotheses `(H-I1-ext)+(H-OPE-ext)` of prior reports have constants `C_D`, `C_{n,D}` depending on the truncation dimension `D`. They do **not** imply a `D`-independent residual pairing bound `C a^{-σ}(log(1/a))^Q` with `σ<2`, hence do **not** imply `(IB_η)`. Explicit kinematic channel family: coefficients `c_d=L^d` for `d_C=d≥8` satisfy every finite-`D` small-distance OPE bound on `r<r_0` (`Lr_0<1`) with finite `C_D,C_{n,D}<∞`, but the raw lattice pairing on the top cell is `≥ L^7(D-7)`. At `D=a^{-3}+7` the raw pairing is `≥ L^7 a^{-3}` (`σ=3>2`) and the lattice contribution is `≥ L^7 β_N a^{-1}`. The fixed-`D` implication to `(IB)` is therefore invalid as stated; it needs a **single constant/log power uniform in truncation** (`(H-OPE-unif)`), equivalently a uniform channel-singularity bound over all `d_C≥6` and all weighted orders `w≥7` (`(H-OPE-tail)` + `(H-I1-unif)`).

3. **Repaired closure with explicit constants (`PROVED-CONDITIONAL`).** Under `(H-I1-unif)+(H-OPE-tail)` (single `C,P` for all channels `d_C≥6` and all weights `w≥7`), the post-subtraction channel sum is absolutely summable at every scale because `s_j≤1/L`:
   - `d_C=6`: raw exact factor `a^{-1} L(1-a)/(L-1) (1+N\log L)^P ≤ a^{-1} L/(L-1)(1+\log(1/a))^P`;
   - `d_C=7`: raw `≤ N(1+N\log L)^P ≤ (1+\log(1/a))^{P+1}`;
   - `d_C≥8`: `Σ_{d≥8} s_j^{d-7}=s_j/(1-s_j) ≤ [L/(L-1)]s_j`, so summed over `j` the raw factor is `≤ C [L(1-a)/(L-1)^2](1+N\log L)^P ≤ C [L/(L-1)^2](1+\log(1/a))^P`, with `L/(L-1)^2 ≤2` (values `2, 3/4, 5/16, 7/36, 16/225` for `L=2,3,5,7,16`).
   Combined lattice contribution is `O(β_N a (1+\log(1/a))^{P+1})`, uniformly in truncation; raw pairing is `O(a^{-1}(1+\log(1/a))^{P+1})` (`σ=1<2`), giving `(IB_η)` for every strict `η∈(0,1)` (endpoint `η=1` only if `P=0`), then `(FT1)`, `thm:ward` on scalar probes, `F3`, and conditional scalar `E1`/Wightman reconstruction under `E`.

4. **Complete Taylor-order channel theorem (`PROVED` algebra/exact).** Smith's FT1 representation uses Taylor orders `m=0,1,2` of `χ` with weights `s_{j+1}^m=(Ls_j)^m` and parity `w≡m+1 (mod 2)`. For weighted order `w`, channel dimension `d_C`, define `p=m+d_C-w`. The exact raw factor is
   `R_m(w,d_C)=a^{w-7}L^m Σ_{j=0}^{N-1}s_j^{p}`, with `Σ s_j^p=N` if `p=0`, `(1-a^p)/(L^p-1)` if `p≠0`, and growth exponent
   `σ_m(w,d_C)=max(7-w, 7-m-d_C)`, critical log exactly when `d_C+m=w`.
   Exact table at minimal parity-allowed `w`:

   | `m` | `w_min` | `d=4` | `d=5` | `d=6` | `d=7` | `d≥8` |
   |---:|---:|---:|---:|---:|---:|---:|
   | 0 | 7 | `σ=3` | `σ=2` | `σ=1` | `σ=0` (log) | `σ=0` |
   | 1 | 6 | `σ=2` | `σ=1` (+log) | `σ=1` | `σ=1` | `σ=1` |
   | 2 | 7 | `σ=1` | `σ=0` (log) | `σ=0` | `σ=0` | `σ=0` |

   Consequently: after exact removal of `{4,5}`, the worst remaining exponent is `σ=1`, attained by `(m=0,w=7,d_C=6)` and `(m=1,w=6,d_C=6)` (their raw factors are exactly equal); the `m=2` order is strictly subdominant (`σ≤0`). The load-bearing subtraction of `d_C=4,5` comes from `m=0` (`σ=3,2`); if `m=0` were absent, `m=1,d_C=4` would still be critical (`σ=2`, no margin). Infinite resummation of the Taylor series is **not** legitimate: every odd `m` with `w=6,d_C=6` contributes raw `~a^{-1}L^m/(L^m-1)~a^{-1}`; Smith's degree-2 Taylor truncation plus the `R^Tay` bound is essential.

5. **Audit of inherited statements.** A prior report's `σ(w,d_C;κ)=max(7-w,7-d_C+κ)` at `m=0`, the `m=1` table, the `σ=1` margin, the `w=6` critical-log correction, and the `7A_0/4` `varpi` obstruction of a prior report are all confirmed. Corrections/refinements: (a) a prior report's fixed-truncation `(H-OPE-ext)` does not by itself imply a `D`-independent `(IB)`; the uniform hypothesis must be stated explicitly. (b) The `m=2` order was not included in the earlier channel tables; it is harmless (`σ≤0` after `{4,5}` removal). (c) `d_C=0`: for single-field probes `μ_a(A_0^χ)=0` removes it exactly; for multi-field probes an identity-channel coefficient can multiply the connected correlator of the remaining probe fields, so a prior report's caution is retained: `d_C=0` must be explicitly removed or killed by a multi-field connectedness lemma (formal minimal set `{0,4,5}`; reduced `{4,5}` only after this input). (d) `w=6⇒σ=2` and `w≥7` as the source of the power margin remain retracted; the power margin is from `{4,5}` subtraction plus `σ=1<2`.

---

## 1. Setting, hypotheses and notation

Let `a=L^{-N}` (`L≥2`, `N≥1`), `s_j=aL^j=L^{j-N}` for `j=0,...,N-1`, so `s_0=a`, `s_{N-1}=1/L`, `s_{j+1}=Ls_j`, and `s_j≤1/L` for every `j`.

Smith's Ward source (`s07:lem:parity-ward`, `s07:rem:IB`) is a `B_4`-covariant source whose high part `R_ν` in `ker P_{≤5}` has, at Taylor order `m` in the test field `χ^{(ν)}`, weighted order `w` satisfying `w≡m+1 (mod 2)` and `w>5`; its coefficient carries the Taylor factor `L^{m(j+1-N)}=s_{j+1}^m=(Ls_j)^m`. In the FT1 representation Smith keeps `m=0,1,2` and bounds `m≥3` by the Taylor remainder `R^Tay_j` with norm `≤C‖χ‖_{C^3}L^{3(j+1-N)}‖K_j‖_{j+1}/‖χ‖_∞`. The prefactor at weighted order `w` is `β_N a^{w-5}/(2\mathrm D)` where `\mathrm D` is Smith's fixed Ward constant (we write `\mathrm D` to avoid conflict with truncation `D`). The allowed gauge-invariant channel dimensions are `{0,4,5,6,...}` (`s05:lem:low`, `s07:rem:IB`; `sFiveV_1=sFiveV_2=sFiveV_3=0`).

Let `B_j^{(m)}(w,d_C)` be the step-`j` lattice contribution from Taylor order `m`, weighted order `w`, channel dimension `d_C`, after smearing the coefficient distribution over a scale-`s_j` shell (4-volume `s_j^4`). The OPE singularity of a dimension-`w` word with a dimension-`d_B=4` frame field into a dimension-`d_C` channel is `s_j^{d_C-w-4}` (Smith `thm:short-distance(iii)` with `d_A+d_B=w+4`, so `d_C-d_A-d_B=d_C-w-4`). Including `s_j^4`, the Taylor factor `(Ls_j)^m`, and the prefactor:

```
B_j^(m)(w,d_C) ≤ C β_N a^{w-5} L^m s_j^{m+d_C-w} (1+log(1/s_j))^P .          (1.1)
```

Dividing by the Ward prefactor `β_N a^2/(2\mathrm D)` gives the raw pairing contribution
`R_m(w,d_C):=a^{w-7}L^m Σ_{j=0}^{N-1}s_j^{m+d_C-w}(logs)`. This matches the `m=0` convention of prior reports and adds the exact `m=1,2` Taylor factors.

**Fixed-truncation hypotheses (as in a prior report).**
- `(H-I1-ext(D))`: Smith's pointwise joining-scale history-weighted local insertion norm for the finite extended dictionary containing `W_7=a^{-7}R_nu`, its renormalized representative, lower-mixing partners and frame fields up to weighted order `≤D`.
- `(H-OPE-ext(D))`: for a fixed truncation `D`: coefficients `C^C_{W_7,B}(r)` for `d_C≤D` obeying (i) remainder `≤C_{n,Ψ,D}g(r)^n r^{-11}` for every `n≥1`, (ii) `|C^C_{W_7,B}(r)|≤C_D r^{d_C-11}(1+|\log μr|)^{P_D}` on scaled cluster tests, (iii) exact identification/subtraction of `d_C≤5` channels `{0,4,5}` (or `{4,5}` if `d_C=0` is killed) with the low parts `K_j`.

**Uniform hypotheses (new repair).**
- `(H-I1-unif)`: `(H-I1-ext)` with a single constant and single log power for the full extended dictionary, uniform over weighted orders `w≥7` and lower-mixing partners.
- `(H-OPE-tail)`: a single constant `C`, integer `P≥0`, and small-distance domain `0<r≤r_0`, independent of `D` and `d_C`, such that for all channels `d_C≥6` the coefficient distributions obey `|C^C_{W_7,B}(r)|≤C r^{d_C-11}(1+|\log μr|)^P` on scaled cluster tests, and the remainder after subtracting all channels `d_C≤D` is `≤C_{n,Ψ}g(r)^n r^{-11}` with `C_{n,Ψ}` independent of `D`.
- `(H-OPE-unif)`: the weaker conclusion: the full connected pairing of `a^4Σ_xχ(ax)a^{-7}R_ν(x)` with the probe after exact subtraction of its `d_C≤5` channels is `≤C a^{-σ}(1+\log(1/a))^Q` with one constant `C`, one `Q`, and some `σ<2`, uniform in any truncation.

`(H-OPE-tail)+(H-I1-unif)` ⇒ `(H-OPE-unif)` with `σ=1` by Theorem 2 below.

---

## 2. Exact Taylor-order channel theorem (`PROVED`)

**Lemma 2.1 (channel sum).** For `L≥2`, `N≥1`, `a=L^{-N}`, `p∈Z`, `s_j=aL^j`,
```
Σ_{j=0}^{N-1} s_j^p = N,                         p=0,
                    = (1-a^p)/(L^p-1),           p≠0.
```
*Proof.* For `p=0` there are `N` terms. For `p≠0`, `a^p Σ_{j=0}^{N-1}L^{pj} = a^p(L^{pN}-1)/(L^p-1)`; since `L^N=a^{-1}`, `a^pL^{pN}=1`, giving `(1-a^p)/(L^p-1)`. `q.e.d.`

**Theorem 2.2 (order-`m` growth exponent).** Let `p=m+d_C-w` and `m∈{0,1,2}`. The raw factor in (1.1) is
```
R_m(w,d_C)= a^{w-7}L^m * (1-a^p)/(L^p-1)    (p≠0),      R_m(w,d_C)=a^{w-7}L^m N   (p=0).     (2.1)
```
Its `a→0` growth exponent is
```
σ_m(w,d_C) = max(7-w, 7-m-d_C),                                                       (2.2)
```
with a critical `N`-factor (beyond the coefficient log power `(1+log(1/s_j))^P`) exactly when `d_C+m=w`. More precisely:
- `p<0` (`d_C+m<w`): `σ_m=7-m-d_C`; with `r:=w-m-d_C>0`, `R_m a^{σ_m}=L^{m+r}(1-a^r)/(L^r-1) ∈ (0,L^{m+1}/(L-1)]`.
- `p=0`: `σ_m=7-w=7-m-d_C`; `R_m a^{σ_m}=L^m N=L^m\log(1/a)/\log L`.
- `p>0`: `σ_m=7-w`; `R_m a^{σ_m}=L^m(1-a^p)/(L^p-1)≤L^m/(L-1)`.

*Proof.* Direct from Lemma 2.1 and `a=L^{-N}`, `a^p=L^{-pN}`. `q.e.d.`

**Table 2.3 (minimal parity-allowed order `w`; exact checked identities).** Since `w≡m+1 (mod 2)`, the minimal weights above 5 are `w=7` for `m=0,2` and `w=6` for `m=1`.

| `m,w_min` | `d=4` | `d=5` | `d=6` | `d=7` | `d≥8` |
|---|---:|---:|---:|---:|---:|
| `m=0, w=7` | `a^{-3}L^3(1-a^3)/(L^3-1)` (`σ=3`) | `a^{-2}L^2(1-a^2)/(L^2-1)` (`σ=2`) | `a^{-1}L(1-a)/(L-1)` (`σ=1`) | `N` (`σ=0`, log) | `≤L/(L-1)` (`σ=0`) |
| `m=1, w=6` | `a^{-2}L^2(1-a)/(L-1)` (`σ=2`) | `a^{-1}LN` (`σ=1`, log) | `a^{-1}L(1-a)/(L-1)` (`σ=1`) | `a^{-1}L(1-a^2)/(L^2-1)` (`σ=1`) | `≤a^{-1}L/(L-1)` (`σ=1`) |
| `m=2, w=7` | `a^{-1}L^3(1-a)/(L-1)` (`σ=1`) | `L^2N` (`σ=0`, log) | `L^2(1-a)/(L-1)` (`σ=0`) | `L^2(1-a^2)/(L^2-1)` (`σ=0`) | `≤L^2/(L-1)` (`σ=0`) |

The `m=0,d=6` and `m=1,d=6` raw factors are **identical**. `checks.py` §B verifies (2.1), the `σ_m` classification, and every displayed closed form for `L∈{2,3,5,7,16}`, `N∈{1,2,3,5,8}`, `m=0,1,2`, `w∈{4,...,10}`, `d_C∈{0,4,...,10}` (4200 exact identities; 9320 PASS total).

**Corollary 2.4 (what is load-bearing, and why `m≥3` is a Taylor remainder).**
1. After exact subtraction of `{4,5}` (and `d_C=0` if retained), all `m∈{0,1,2}` parity-allowed contributions have `σ_m≤1`; the unique leading exponent is `σ=1` from `(m=0,w=7,d_C=6)` and `(m=1,w=6,d_C=6)`. The `m=2` order is `≤0` (`O(1)` raw; `O(β_N a^2)` lattice).
2. Without `{4,5}` subtraction, `m=0,d_C=4` gives `σ=3` and `m=0,d_C=5` gives `σ=2` for every `w`; even if `m=0` were absent, `m=1,d_C=4` gives `σ=2` (critical, no margin) and `m=1,d_C=5` gives `σ=1` with a critical `N`-log. Thus exact removal of `d_C=4,5` is load-bearing at order `m=0` (and `m=1,d=4` is an independent critical term).
3. The parity lemma cannot be applied to an infinite Taylor series in `m`. For every odd `m` with `w=6,d_C=6`, `p=m>0` gives `R_m=a^{-1}L^m(1-a^m)/(L^m-1)→a^{-1}L^m/(L^m-1)~a^{-1}`; infinitely many such terms with non-decaying coefficients would not sum. Smith truncates at `m=2` and puts `m≥3` in `R^Tay`, whose norm carries `L^{3(j+1-N)}=L^3s_j^3` and is summed separately in `(FT1)`. Any Lean or paper statement must keep this truncation explicit.

---

## 3. Uniformity obstruction: fixed-`D` OPE does not imply `(IB)` (`PROVED` kinematic `COUNTEREXAMPLE`)

**Theorem 3.1.** There is no derivation of a `D`-independent residual bound `C a^{-σ}(log(1/a))^Q`, `σ<2`, from the hypotheses `(H-I1-ext(D))+(H-OPE-ext(D))` for each finite `D` alone. In particular the fixed-truncation formulation of a prior report §5.2 does not discharge `(I2)`/`(IB)`.

*Counterexample (kinematic channel data).* Fix `L≥2`, choose `r_0>0` with `Lr_0<1`, and define formal coefficient distributions for channels `d≥8`:
```
C_d(r) := c_d r^{d-11},   c_d := L^d,   0<r≤r_0,     C_d=0 for d∈{0,4,5,6,7}.
```
This is a kinematic model of channel coefficients (not asserted to be the Wilson OPE). For each fixed truncation `D≥8`:
1. For `d≤D`, `|C_d(r)|=L^d r^{d-11}≤C_D r^{d-11}` with `C_D:=Σ_{d=8}^{D}L^d<∞`; `(H-OPE-ext)(ii)` holds with `P_D=0`.
2. The tail `Σ_{d>D}C_d(r)=r^{-11}Σ_{d>D}(Lr)^d = r^{-11}(Lr)^{D+1}/(1-Lr)`. For every `n≥1`, `sup_{0<r≤r_0}(Lr)^{D+1}(1-Lr)^{-1}(1+|\log r|)^{n/2}<∞`, so the tail is `≤C_{n,D}g(r)^n r^{-11}` and `(H-OPE-ext)(i)` holds with finite `C_{n,D}`. `(iii)` is vacuous (no low channels).
3. On the top scale `s_{N-1}=1/L`, each channel contributes exactly `c_d s_{N-1}^{d-7}=L^d L^{-(d-7)}=L^7` to the raw pairing in the `m=0,w=7` channel count. Hence for every `N` and `D≥8`,
```
P_D(a) := Σ_{d=8}^{D} c_d Σ_{j=0}^{N-1} s_j^{d-7}  ≥  L^7(D-7).            (3.1)
```
(Indeed each `s_j^{d-7}≥0` and the `j=N-1` term alone gives `L^7` per channel.) At `D=a^{-3}+7=L^{3N}+7`, `P_D(a)≥L^7a^{-3}`, so the raw pairing has `σ=3>2`; the lattice contribution is `β_N a^2 P_D(a)≥L^7 β_N a^{-1}→∞` as `a→0`. For every fixed `D`, however, `P_D(a)` is uniformly bounded in `a`:
```
P_D(a) ≤ C_D := Σ_{d=8}^{D} L^d/(L^{d-7}-1) < ∞,        (3.2)
```
and `C_D` grows at least linearly in `D` (`C_D≈L^7D`). Therefore the fixed-`D` bounds hold for every finite `D`, with constants `C_D,C_{n,D}` that necessarily grow with `D`; no `D`-independent `σ<2` bound follows. `q.e.d.`

**Remark 3.2 (why the growth threshold is exactly `L^d`).** With unit coefficients `c_d=1`, the full tail `d≥8` is harmless:
```
Σ_{j=0}^{N-1}Σ_{d=8}^{∞} s_j^{d-7} = Σ_j s_j/(1-s_j) ≤ [L/(L-1)]Σ_j s_j = L(1-a)/(L-1)^2 ≤ L/(L-1)^2 ≤2.
```
More generally, coefficients satisfying a **single** uniform bound `c_d≤C L^{εd}` with `ε<1` give geometric convergence with constant `C L/(L-1)^2·(1/(1-L^{ε-1}))`; coefficients at the critical rate `c_d≈L^d` produce the linear-in-`D` divergence of (3.1). The fixed-`D` hypothesis `(H-OPE-ext)(D)` permits exactly this critical growth because `C_D` may depend on `D`; only a uniform bound `(H-OPE-tail)` rules it out. `checks.py` §D verifies (3.1), (3.2), the explicit case `L=2,N=2,D=71`, and the exact identities `a^2·L^7a^{-3}=L^7a^{-1}`, `L^7a^{-3}·a^3=L^7`.

---

## 4. Repaired conditional closure and exact tail summability (`PROVED-CONDITIONAL`)

Assume `(H-I1-unif)` and `(H-OPE-tail)` with a single `C,P` (and `r_0`); the precise `d_C≤5` subtraction is part of `(H-OPE-tail)` and `(H-I1-unif)` includes `d_C=0` unless single-field connectedness is invoked.

**Theorem 4.1 (post-subtraction channel sum, uniform in truncation).** Under `(H-I1-unif)+(H-OPE-tail)`, after exact coincident subtraction of `d_C≤5` channels, the sum of all remaining `d_C≥6` channel contributions at orders `m=0,1,2` satisfies, for all `L≥2`, `N≥1`, `a=L^{-N}`,
```
Σ_{m=0}^{2} Σ_{d_C≥6} B_j^(m)(w,d_C)
  ≤ C' β_N a (1+log(1/a))^{P+1}                                                (4.1)
```
with `C'` independent of `a,N` and of any truncation `D`; explicitly `C'` may be taken as `C·[L/(L-1)+L/(L-1)^2+1]` times the finite sum over the finitely many `(m,w)` pairs with `w≤7` in the `m=0,1,2` truncation (all higher `w` give smaller powers). Equivalently the raw pairing (divided by `β_N a^2/(2\mathrm D)`) obeys
```
|raw pairing| ≤ C'' a^{-1}(1+log(1/a))^{Q},     Q=P+1,                           (4.2)
```
with `C''=2\mathrm D\,C'`, i.e. `σ=1<2`, uniformly in truncation.

*Proof.* By (1.1) and `(H-OPE-tail)`, for every channel `d_C≥6` and Taylor order `m=0,1,2`, the step-`j` lattice contribution obeys (1.1) with one `C,P` (and finite sum over the finite `w≤7` parity-eligible orders; higher `w` reduce `a^{w-5}`). Summing over `j`:
- `d_C=6`, `m=0,w=7` and `m=1,w=6`: exact raw factors at `P=0` are `a^{-1}L(1-a)/(L-1)≤a^{-1}L/(L-1)`; with `(1+log(1/s_j))^P≤(1+N\log L)^P≤(1+\log(1/a))^P` (since `\log L≥\log 2>0` and `N\log L=\log(1/a)`), the lattice sum is `≤C L/(L-1)β_N a(1+\log(1/a))^P`.
- `d_C=7`: `Σ_j 1=N≤\log(1/a)`; lattice `≤C β_N a^2 N(1+\log(1/a))^P≤C β_N a(1+\log(1/a))^{P+1}` for `a≤1`.
- `d_C≥8`: at each `j`, `Σ_{d≥8}s_j^{d-7}=s_j/(1-s_j)≤[L/(L-1)]s_j` because `s_j≤1/L`; summing `j` gives `Σ_j s_j=(1-a)/(L-1)` and hence total `≤C[L/(L-1)^2]β_N a^2(1+\log(1/a))^P≤C[L/(L-1)^2]β_N a(1+\log(1/a))^{P+1}`.
- The `m=1,w=6,d_C=6` extra term has the same exact factor as `m=0,d=6` and is absorbed in `C'`; `m=2` is `≤C L^2/(L-1)β_N a^2(1+\log)^P` by Theorem 2.2/Table 2.3, absorbed in the same bound.
Adding gives (4.1); multiplying by `2\mathrm D/(β_N a^2)` gives (4.2) with `σ=1`. `q.e.d.`

**Corollary 4.2 (consumer step to `(IB_η)`).** Under `(H-I1-unif)+(H-OPE-tail)`, (4.2) with `σ=1` gives `(IB_η)` of Smith Proposition `s07:prop:FT` for every `η∈(0,1)` (choose e.g. `η=1/2`): lattice residual `O(β_N a^{2-σ})=O(β_N a)`, and `a s_j^{-η}` is maximized at `j=0`, giving `a^{1-η}` for every `η<1`. If `P>0`, the endpoint `η=1` fails by the factor `(1+N\log L)^P` (a prior report); if `P=0`, the endpoint is valid. Consequently `(FT1)`, `thm:ward` (scalar-sector probes), `F3`, and with `E` scalar `E1` and Wightman reconstruction on `(H_0,\mathfrak D_0)` follow exactly as in a prior report §5.1, with constants now uniform in truncation. `E` remains independent and `OPEN`; frame/nonscalar `E1` still needs its extra hypotheses.

**Numerical remark (not needed for proof).** For `L=2,3,5,7,16`, `L/(L-1)^2=2, 3/4, 5/16, 7/36, 16/225`; the exact tail sum `Σ_j s_j/(1-s_j)` is checked in `checks.py` §C against this bound for `N=1,2,3,5,8,12` and truncated `D=8,12,20`, all exact `Fraction` inequalities passing.

---

## 5. Red-team audit of the inherited constants and claims

| Item | Verdict | Evidence / correction |
|---|---|---|
| a prior report `σ=max(7-w,7-d_C+κ)` at `m=0` | `PROVED` confirmed | Theorem 2.2 reduces to it at `m=0`, `κ=0`; `checks.py` §B; a prior report table matches. |
| a prior report `m=1,w=6` table (`d=4,5,6,7`) | `PROVED` confirmed | Exact Fraction identities in `checks.py` §B; `m=1,d=6` equals `m=0,d=6`. |
| Fixed-`D` `(H-OPE-ext) ⇒ (IB)` at `σ<2` | **Gap / `COUNTEREXAMPLE` kinematic** | Theorem 3.1; constants must be uniform in `D`; repair `(H-OPE-unif)`/`(H-OPE-tail)`. |
| `m=2` parity-allowed `w=7` order | `PROVED` harmless | `σ≤0` after `{4,5}` removal; unremoved `d=4,5` only `σ=1,0`; `checks.py` §B/§E. |
| Infinite Taylor resummation | invalid | Each odd `m,w=6,d=6` gives `~a^{-1}` raw; use Smith's `m≤2` truncation + `R^Tay`, not term-by-term series. |
| `d_C=0` killed? | single-field `PROVED`; multi-field `OPEN` input | `μ_a(A_0^χ)=0` gives `W_a=Cov(F_π,A_0^χ)`; multi-field probe can leave a connected correlator of remaining fields; keep `{0,4,5}` unless killed, `{4,5}` only after this. |
| `varpi` lower floor | `PROVED` failure of literal `w_geo=∏varpi(g_k)` | a prior report `7A0/4` gap; not contradicted by uniform-tail repair (log losses `κ=0` harmless). |
| `w=6` gives `σ=2`; parity `w≥7` supplies power margin | retracted (confirmed) | `w=6` after `{4,5}` gives `σ=1` with critical log at `d_C=6`; power margin is `σ=1` from `d_C=6` independent of parity. |
| Actual Wilson `(I1),(H-I1-ext),(H-OPE-ext),(I2),E,E1,Wightman,gap` | `OPEN` | No new actual-Wilson estimate claimed. |

---

## 6. Lean-ready statement blocks (informal, exact)

The following are the exact finite/algebraic statements from §§2-4 suitable for direct formalization (no analytic Smith hypothesis is hidden inside the finite blocks):

1. **Channel sum (`PROVED`):** for `L≥2, N≥1, p∈ℤ`, with `a=L^{-N}` and `S(L,N,p):=Σ_{j<N}(aL^j)^p`, `S=N` if `p=0` and `S=(1-a^p)/(L^p-1)` if `p≠0`.
2. **Order-`m` raw factor (`PROVED`):** for `m∈{0,1,2}`, `w,d_C∈ℤ`, `p=m+d_C-w`, `R_m(L,N,w,d_C):=a^{w-7}L^mS(L,N,p)`; `σ_m(w,d_C):=max(7-w,7-m-d_C)`, with critical log iff `p=0`.
3. **Parity-allowed minima (`PROVED`):** if `w≡m+1 (mod 2)` and `w>5`, then `m=0⇒w≥7`, `m=1⇒w≥6`, `m=2⇒w≥7`; if also `d_C≥6` then `σ_m≤1` for all `m∈{0,1,2}`, and `σ_2≤0`.
4. **Tail bound (`PROVED`):** for all `L≥2, N≥1`, `Σ_{j<N}Σ_{d≥8}s_j^{d-7}≤L/(L-1)^2`; exact tail identity `Σ_{j<N}s_j/(1-s_j)≤L(1-a)/(L-1)^2`.
5. **Uniformity counterexample (`COUNTEREXAMPLE`, kinematic):** with `c_d=L^d`, `P_D(a):=Σ_{d=8}^{D}c_dR_0(L,N,7,d)` satisfies `P_D(a)≥L^7(D-7)` and `P_D(a)≤Σ_{d=8}^{D}L^d/(L^{d-7}-1)`; at `D=L^{3N}+7`, `P_D(a)≥L^7a^{-3}`.
6. **Conditional analytic theorem (`PROVED-CONDITIONAL`):** `(H-I1-unif)+(H-OPE-tail) ⇒ ∃C'',Q,σ=1: |residual pairing|≤C''a^{-1}(1+\log(1/a))^Q ⇒ (IB_η) ∀η∈(0,1)`; with `E` this gives scalar `E1` and Wightman reconstruction, not the actual Wilson law.

---

## 7. Reproducibility

Pure Python 3 stdlib, exact `Fraction` arithmetic; run `python3 checks.py` from repo root (writes `checks.log` next to the script). Result: **9320 PASS / 0 FAIL**. Groups: §A source locators; §B 4200 exact channel identities across `L∈{2,3,5,7,16}`, `N∈{1,2,3,5,8}`, `m=0,1,2`, `w=4..10`, `d∈{0,4..10}` plus key closed forms; §C exact tail-summability inequalities and truncation identities; §D exact kinematic counterexample and fixed-`D` bounds (including explicit `L=2,N=2,D=71`); §E order/parity/subtraction table; §F consumer-window arithmetic. No external code or repository state is modified.

---

## 8. Status table

| Statement | Result | Label |
|---|---|---|
| Order-`m` channel sum closed form and `σ_m=max(7-w,7-m-d_C)` (`m=0,1,2`) | Exact Fraction identities and proof | `PROVED` |
| `m=2` harmless after `{4,5}`; `m=0` `d=4,5` gives `σ=3,2`; `m=1,d=4` critical `σ=2` | Exact table + checks | `PROVED` |
| Tail `d_C≥8` sum `≤L/(L-1)^2` per raw unit coefficient; explicit constants | Exact geometric bound | `PROVED` |
| Fixed-`D` `(H-OPE-ext)` alone implies uniform `σ<2` / `(IB)` | Explicit kinematic family `c_d=L^d`; fixed-`D` constants grow with `D` | `COUNTEREXAMPLE` (kinematic) / gap isolated |
| Repaired chain under `(H-I1-unif)+(H-OPE-tail)` | Explicit uniform `O(β_N a(log)^{P+1})`, raw `σ=1<2`, `(IB_η)` for all `η∈(0,1)` | `PROVED-CONDITIONAL` on named open uniform hypotheses |
| Ward/F3/E1/reconstruction conditional chain | Unchanged structurally; constants uniform in truncation | `PROVED-CONDITIONAL` on `(H-I1-unif),(H-OPE-tail),E` |
| Actual 4D SU(2) Wilson `(I1)`, `(H-I1-ext)`, `(H-OPE-ext)`, `(I2)`, `E`, `E1`, Wightman, mass gap | Not proved/refuted | `OPEN` |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
