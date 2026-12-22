# Extremal, positivity, and counterexample boundaries for coarse-action membership at the crossover

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Nothing below proves or disproves actual 4D SU(2) coarse-action membership; no breakthrough claim is made.

---

## 0. Verdict at a glance

1. **Target isolated (QUOTE earlier working report).** Exact isotropic blocking maps the tuned principal box `(2Np)^3×Np` onto the fixed coarse box `(2p)^3×p` with exact pushforward `A_p^{(N)}` and `X_{(2Np)^3}(Np;β_N)=X_{(2p)^3}(p;A_p^{(N)})`. Proving `(B°)`/`(B_tun)` through this route requires one **uniform coarse-action class** containing `A_p^{(N)}` for all large `N` plus `X_coarse(p)≤1/8192`. The class must be stated; a single-Wilson class, a fixed-degree character closure and a gap/RP-only class are three different claims with different fates.

2. **Single-Wilson membership is killed at `β^8` (`PROVED`, exact fractions).** In `t:=2r_1(β)=2I_2/I_1`, the exact one-step marginal has `E[χ_2]=t^8/432+…`; a single-Wilson/one-coupling single-plaquette density matched to `E[χ_1]` predicts `t^8/128`. Ratio `exact/Wilson=8/27`, mismatch `(19/3456)t^8` (= `19β^8/884736` at leading `β=2t`). Rechecked independently from the `t`-series.

3. **The natural two-coupling single-plaquette closure is also killed (`PROVED`, exact formal series, new).** Solving `exp(λ_1χ_1+λ_2χ_2)/Z` to match the exact `E[χ_1],E[χ_2]` through `t^12` forces `λ_1=t^4/8+(15/128)t^8+(3/16)t^10+(943/6912)t^12`, `λ_2=-(19/3456)t^8+(1/1296)t^10-(4483/311040)t^12` and **predicts `E[χ_3]=-(5/13824)t^12`**, while the exact marginal is **`E[χ_3]=+(1/82944)t^12`** (predicted/exact `=-30`, mismatch `-31/82944 t^12`). Through `t^12` this equals the product-over-plaquettes marginal (clusters attached to one coarse plaquette either vanish by free-link integration or close as a cube surface of ≥5 extra faces, order ≥`t^20`).

4. **Density-degree truncation is killed for every finite N (`PROVED`).** A nonnegative character-polynomial density of degree ≤N has `E[χ_{N+1}]=0` by orthogonality, whereas the exact one-step moments have positive leading disk coefficients (`E[χ_2]~(1/432)t^8`, `E[χ_3]~(1/82944)t^12`, generally `~c_n t^{4n}`). Truncating the *action/log-density* instead is not killed algebraically, but hits positivity/tail non-uniformity below.

5. **Positivity/UV truncation boundary is finite and non-monotone in N (`PROVED` + `NUMERICAL`).** For the truncated Wilson single-plaquette density `q_N(x)=1+Σ_{n=1}^N(n+1)r_n(β)U_n(x)` we compute exact thresholds `β_fail(N)`: `N=1:1.04446`, `2:2.43318`, `3:1.87901`, `4:3.03813`, `5:2.73235`, `6:3.80867`, `7:3.59546`, `8:4.62844`, `9:4.46461`, `10:5.47075`, `11:5.33788`, `12:6.32570` (N=4,8,12 match the earlier series report's 3.038/4.629/6.326). Every fixed N loses positivity at finite β: as β→∞, `r_n(β)→1` and `Q_N(θ)=Σ_{n=0}^N(n+1)U_n(cosθ)` is negative at `θ=π` (N=1) and at `θ=2π/(N+1)` (N≥2, exact trig identity). Along principal tuning the fine coupling `β_N→∞`, so no fixed-N fine truncation is uniform (single-link fixed-cutoff mass `~(11.17)β^{-3/2}`, `n_99~√β`).

6. **Honest boundary at the crossover (`NUMERICAL`).** UV positivity alone does **not** kill all fixed low-degree actions at `β_eff≈2.2`: `q_1` and `q_3` are already negative there, but `q_2` survives with `min q_2=0.07103` and dies only at `β_fail(2)=2.4332`; all `N=4..12` survive to `β_fail(N)≥2.73`. Thus positivity kills a fixed degree `N≤3` across the window `[2.2,2.44]`, and kills any fixed N as `β_eff→∞`, but cannot by itself exclude a fixed-degree `N≥4` closure at `β_eff=2.2`.

7. **Structural (RP/gauge/gap/local-only) classes are killed by abstract extremal counterexamples (`COUNTEREXAMPLE`, not actual SU(2); PROVED finite/spectral algebra).** One-box bound is exactly `θ≤δ=e^{1/8192}-1=1.2207776338×10^{-4}`. At fixed gap `b` and box time `s`, `M` degenerate atoms fail once `M>M_*(b,s)=δe^{sb}` (e.g. `(M,b,s)=(3,1,10)` gives `X=1.3619×10^{-4}>c`; `M_*=2.689`), so no gap-only class with unbounded multiplicity implies the bound at any `b>0`; FVC bracket `M=1600,E=3,t=5` gives `D=0.0146797>2/137` (`M_*=1591.15`); seven degenerate flux vacua give `X=log8`. Tensoring a strong-coupling coarse box with one extra degenerate global vacuum adds `log2>c` while invisible to all local single-plaquette marginals. These show why class membership must be tied to the exact pushforward and must control global thermal/multiplicity data plus tail positivity.

8. **Actual 4D SU(2) remains OPEN.** The exact trajectory class contains `A_p^{(N)}` tautologically; membership in an effective norm/polymer class is terminal landing (`OPEN`). There is no actual-SU(2) counterexample. In solvable 2D testbeds, non-Wilson-ness does not obstruct controlled terminal landing: 2D Z_2 closes exactly on one coupling for all β, and 2D SU(2) has exact flow `r_n→r_n^4` (leaving the Wilson family: at `β=1`, matching `r_1^4` gives `r_2(β_eff)/r_2^4=3.12`) yet has verified terminal bound `X<c` at `β=0.3626,1,2.2` (`T_0=3`).

---

## 1. Precise target and class taxonomy

With `β_N` tuned along asymptotic freedom, `a_N=1/N`, and fixed integer `p`, the earlier transfer-renormalization report, Theorem 2.3 (`QUOTE`/`PROVED`) gives exact equality
`X_{(2Np)^3}(Np;A_W(β_N)) = X_{(2p)^3}(p;A_p^{(N)})`, where `A_p^{(N)}=B_N A_W(β_N)` is the exact `N`-fold straight-path pushforward. Hence a proof through boundary-Hamiltonian renormalization needs:

> **(UCM) Uniform coarse-action membership:** an explicit class `K` of positive gauge-invariant reflection-positive actions on the fixed coarse torus `(2p)^3×p` such that (i) `A_p^{(N)}∈K` for all large `N`, and (ii) every action in `K` has `X_{(2p)^3}(p;A)≤1/8192` (or the FVC datum). Then `(B°)`/`(B_tun)` and `E` follow by report Thm 3.1.

Candidate interpretations of `K` tested here:

| Class | Definition | Status after this note |
|---|---|---|
| `C_W` | single-Wilson action at some `β_eff(N)` | **KILLED** at order `β^8` (`PROVED` exact 8/27) |
| `C_W2` | single-plaquette product density `exp(λ_1χ_1+λ_2χ_2)` | **KILLED** at order `t^12` (`PROVED` exact: predicted χ_3 `-5/13824` vs exact `+1/82944`) |
| `C_N^dens` | positive density with character degree ≤N | **KILLED** for every finite N (`PROVED` orthogonality) |
| `C_N^exp` | log-density/action of character degree ≤N, positivity imposed | **KILLED as uniform-in-β class** (positivity `β_fail(N)`; fine cutoff nonuniform); at fixed `β_eff≈2.2` only `N=1,3` positivity-dead among `N≤3`, `N=2` marginal, `N≥4` open |
| `C_gap/RP` | gap + reflection positivity + gauge invariance only | **KILLED** by abstract extremal/gluing counterexamples (not actual SU(2)) |
| `C_exact` | exact trajectory `{A_p^{(N)}}` (or an explicit infinite exact character/block family) | contains `A_p^{(N)}` trivially; **effective membership OPEN** (terminal landing). 2D testbeds show solvable non-Wilson exact classes exist |

---

## 2. Exact non-Wilson kills (`PROVED` formal series / finite algebra)

All numbers below are recomputed in `src/kill_checks.py` with exact `Fraction` arithmetic and printed in `logs/kill_checks.log` §2.

### 2.1 One-step marginal in the `t` variable

Write `m_n(t):=E_{A'_β}[χ_n(W_P)]` as a formal series in `t=2r_1(β)=2I_2(β)/I_1(β)`. From the earlier β-series, exact composition with `β(t)=2t+(1/3)t^3+(1/12)t^5+(1/45)t^7+(77/12960)t^9+(283/181440)t^11+…` gives
\[
m_1(t)=\tfrac18 t^4+\tfrac18 t^8+\tfrac{3}{16}t^{10}+\tfrac{77}{512}t^{12}+O(t^{14}),
\]
\[
m_2(t)=\tfrac{1}{432}t^8+\tfrac{1}{1296}t^{10}+\tfrac{31}{155520}t^{12}+O(t^{14}),\qquad
m_3(t)=\tfrac{1}{82944}t^{12}+O(t^{14}).
\]
(The `t`-series of `m_1` matches the earlier report; `m_2`'s `t^10` coefficient is recomputed here and must not be read off termwise from the β series without composing `β(t)`.)

### 2.2 Single-Wilson closure (`C_W`)

Take an isolated single-plaquette density `q∝exp(λ_1χ_1)`. Matching `m_1` forces `λ_1=t^4/8+…`, so the leading `χ_2` moment is `λ_1²/2=t^8/128`. Exact `m_2=t^8/432`. Hence
\[
\frac{m_2^{\rm exact}}{m_2^{\rm Wilson}}=\frac{8}{27},\qquad
m_2^{\rm Wilson}-m_2^{\rm exact}=\frac{19}{3456}t^8
\]
in exact agreement with earlier working reports's `19β^8/884736` at `β=2t`. A single-coupling Wilson class cannot contain the exact blocked trajectory even formally to leading non-planar order.

### 2.3 Two-coupling single-plaquette closure (`C_W2`, new)

For `q∝exp(λ_1χ_1+λ_2χ_2)` we solved the character-algebra equations exactly through `t^12` (character multiplication `χ_aχ_b=Σ_{c=|a-b|}^{a+b}χ_c`). Matching `m_1,m_2` through `t^12` yields
\[
\lambda_1=\tfrac18 t^4+\tfrac{15}{128}t^8+\tfrac{3}{16}t^{10}+\tfrac{943}{6912}t^{12}+O(t^{14}),\qquad
\lambda_2=-\tfrac{19}{3456}t^8+\tfrac{1}{1296}t^{10}-\tfrac{4483}{311040}t^{12}+O(t^{14}),
\]
and then predicts
\[
m_3^{\rm pred}(t)=-\tfrac{5}{13824}t^{12}+O(t^{14})
\quad\text{versus}\quad
m_3^{\rm exact}(t)=+\tfrac{1}{82944}t^{12}+O(t^{14}),
\qquad \frac{m_3^{\rm pred}}{m_3^{\rm exact}}=-30.
\]
The mismatch is `-31/82944 t^12` (`PROVED` exact rational formal series). This kills the natural two-coupling single-plaquette exponential closure. For a product over coarse plaquettes the single-plaquette marginal agrees with the isolated formula through `t^12`: a connected neighbor cluster attached to the observed plaquette either has a free link (character integral zero) or is a closed surface; the smallest is a cube surface (5 extra faces, order `λ_1^5~t^20`), consistent with the earlier report's pair-covariance vanishing through `β^12`.

### 2.4 Finite density-degree truncation (`C_N^dens`)

If `q=Σ_{n=0}^N d_n A_n χ_n` is nonnegative, then `∫qχ_m=0` for `m>N` by orthogonality, so `E_q[χ_m]=0` for all `m>N`. Exact `m_2` has leading `t^8/432≠0` (kills `N=1`), `m_3` has leading `t^12/82944≠0` (kills `N=2`); the planar `2×2` block gives a strictly positive leading coefficient `a_n~c_n t^{4n}` for every `n`, so no finite density-degree truncation can reproduce all single-plaquette marginals. (`PROVED`.)

---

## 3. Positivity / UV truncation boundary (`PROVED` + `NUMERICAL`)

Consider the truncated Wilson single-plaquette density
\[
q_N(x;\beta)=\sum_{n=0}^N (n+1)r_n(\beta)U_n(x),\qquad x=\cos\theta,\quad r_n=\frac{I_{n+1}(\beta)}{I_1(\beta)}.
\]
`q_N≥0` on `[-1,1]` is the positivity certificate for the character closure.

### 3.1 Exact finite-N thresholds

Bisection on the global minimum (4001-point scan + golden refinement; `NUMERICAL`, 1e-9-level Bessel series) gives (`logs/kill_checks.log` §3):

| N | β_fail(N) | argmin x | N | β_fail(N) |
|---:|---:|---:|---:|---:|
| 1 | 1.044457 | -1 | 7 | 3.595462 |
| 2 | 2.433181 | -0.45833 | 8 | 4.628435 |
| 3 | 1.879012 | -1 | 9 | 4.464612 |
| 4 | 3.038131 | -0.74557 | 10 | 5.470745 |
| 5 | 2.732352 | -1 | 11 | 5.337880 |
| 6 | 3.808667 | -0.85311 | 12 | 6.325701 |

N=4,8,12 reproduce the earlier report's quoted `3.038, 4.629, 6.326`. `N=1` is exactly `4r_1(β)=1` i.e. `I_2/I_1=1/4`; `N=2` is exactly the discriminant condition `3r_2-9r_2^2=r_1^2` with vertex inside `[-1,1]` (`PROVED` algebra + scalar root). Thresholds are **non-monotone** (odd/even subsequences differ).

### 3.2 Every fixed N fails at finite β (`PROVED`)

For fixed n, `r_n(β)→1` as `β→∞` (Bessel ratio asymptotics). Thus `q_N(x;β)→Q_N(x)=Σ_{n=0}^N(n+1)U_n(x)`. At `θ=π` (`x=-1`), `Q_1=-3<0`. For `N≥2`, take `θ=2π/(N+1)`: `sin((N+1)θ)=0` while `sin((N+2)θ)>0`, and the exact sine-sum identity
`Σ_{m=1}^{M} m sin(mθ)=((M+1)sin(Mθ)-M sin((M+1)θ))/(4sin²(θ/2))` gives `Q_N(cosθ)<0` (checked numerically for N=1,2,3,4,5,8,12,20: `-3,-1,-2,-3.618,-6,-19.23,-56.75,-236.34`). Hence `β_fail(N)<∞` for every fixed N; no fixed-degree truncated character density is positive for all β.

### 3.3 Crossover profile and the honest boundary

At `β=1`: all `N=1..12` positive. At `β=2.2` (the indicative crossover value): `q_1,q_3` are negative; `q_2` has `min=0.071033`; all `N=4..12` positive. At `β=2.4332`: `N=1,2,3` negative, `N=4..12` positive. At `β=3`: `N=1,2,3,5` negative, `N=4,6..12` positive. Consequences:
- positivity kills a fixed degree `N≤3` across `[2.2,2.44]`;
- it does **not** kill fixed `N≥4` at `β_eff=2.2` (N=4 dies at 3.038, N=8 at 4.628, N=12 at 6.326);
- so the "UV positivity kill" is a kill of **uniform-in-coupling fixed-N truncations**, not a standalone kill of all low-degree closures at `β_eff=O(1)`.

### 3.4 Fine-side UV non-uniformity (`PROVED` + `NUMERICAL`)

For the one-link SU(2) convolution, weights `w_n(β)=n²(2/β)I_n(β)e^{-β}` sum to 1. At `β=0.3626,1,2.2,5,10,50`: retained mass for `n≤3` is `0.997053, 0.962127, 0.820847, 0.504911, 0.250812, 0.029524`; `n_99=3,4,6,8,11,24`. Fixed-cutoff mass decays like `β^{-3/2}` (`β^{3/2}mass(n≤3)=11.095` at `β=500`, matching ~11.17) and `n_99~√β`. Along principal tuning `β_N→∞`, so no fixed fine spin cutoff is uniform (reconfirms earlier working reports on the exact cutoff constants). The fine truncation obstruction is strictly stronger than the coarse positivity table.

---

## 4. Solvable testbeds and abstract extremal counterexamples

### 4.1 2D Z_2 (`PROVED` exact toy)

`tanh β_c=(tanh β_f)^{L²}` closes the one-coupling Wilson family exactly at every `β>0`; transfer kernel `((1±r)/2)` is strictly positive for every finite β; `X_n(T)=log(1+tanh(β)^{nT})`; terminal landing holds at every coupling. Thus a finite-dimensional positivity-closed uniform class *does* exist in 2D Z_2 - 4D failure is not a positivity/RP no-go.

### 4.2 2D SU(2) (`PROVED` exact RG toy; `NUMERICAL` table)

Exact side-2 block flow is `r_n→r_n^4` for all n. Matching `r_1(β_eff)=r_1(β)^4` leaves `r_2` mismatched:
`β_f=1`: `β_eff=0.01331`, `r_2(β_eff)/r_2^4=3.120`; `β_f=2`: `0.1409`, ratio `2.582`; `β_f=2.2`: `0.1864`, ratio `2.472`. So the exact blocked action is non-Wilson even in solvable 2D, yet `X` at `β=0.3626,1,2.2` and `T_0=2,3` is `<c` (`T_0=3`: `0`, `0`, `2.9×10^{-15}`). Lesson: **non-Wilson-ness alone does not obstruct terminal landing**; it only kills Wilson-only membership.

### 4.3 Abstract RP / gap / gluing counterexamples (`COUNTEREXAMPLE`, not actual SU(2))

- One-box extremal set: `X=log(1+θ)≤c ⇔ θ=Σa_j≤δ=1.2207776338×10^{-4}`. Single atoms at `a=δ` saturate (gap `T^{-1}log(1/δ)`); `r` equal atoms need gap `T^{-1}log(r/δ)`.
- Fixed-gap multiplicity boundary `M_*(b,s)=δe^{sb}`: `M=3,b=1,s=10` fails (`X=1.3619×10^{-4}>c`, `M_*=2.6889`, gap `1.11×` above naive threshold); `M=1` passes. FVC bracket `(M,E,t)=(1600,3,5)` gives `D=0.0146797>D_*=2/137=0.0145985` (`M_*=1591.15`), while gap/twist pass. Seven degenerate flux vacua give `X=log8=2.07944`.
- Unbounded-multiplicity gap-only class: for any `b>0`, `M=⌊δe^{sb}⌋+1` atoms at gap `b` violate the one-box bound (checked at `b=0.5,1,3,10`), so no uniform gap-only class implies `(B°)`.
- Gluing/hidden sector: tensoring a passing coarse box (`θ=δ/2`) with `k` independent degenerate vacua gives `X=log k+log(1+θ)`, which exceeds `c` already at `k=2` (`0.6932`), while all local single-plaquette marginals are unchanged (checked `k=1,2,3,7,8`). This is the earlier report §4.4 completion obstruction in extremal form.
- Exact block power-trace identity `Tr(T_f^L)^M=Tr(T_c)^M` rechecked on positive spectra.

---

## 5. Status ledger and what survives for Opening 3

| Claim | Label | Evidence |
|---|---|---|
| Single-Wilson class `C_W` fails at `β^8`; ratio 8/27, mismatch `19/3456 t^8` | `PROVED` | §2.2; earlier working reports rederived |
| Two-coupling single-plaquette exponential class `C_W2` fails at `t^12`: predicted `Eχ_3=-5/13824`, exact `+1/82944` | `PROVED` (formal series; isolated=product marginal through `t^12`) | §2.3, `kill_checks.log` §2 |
| Positive density-degree truncation `C_N^dens` fails for every finite N | `PROVED` | §2.4 orthogonality + positive disk coefficients |
| `β_fail(N)` table; `N=1` (`I_2/I_1=1/4`), `N=2` discriminant exact; N=4,8,12 match the earlier report | `PROVED` algebra + `NUMERICAL` roots | §3.1 |
| Every fixed-N truncated character density loses positivity at finite β (`Q_N` at `2π/(N+1)`) | `PROVED` | §3.2 |
| Crossover positivity boundary: N=1,3 dead at 2.2; N=2 dies 2.433; N≥4 survives to ≥2.73 | `NUMERICAL` | §3.3 |
| Fine single-link fixed-cutoff mass `~β^{-3/2}`, `n_99~√β`; no uniform fixed fine cutoff | `PROVED`/`NUMERICAL` | §3.4 |
| 2D Z_2 exact one-coupling closure; 2D SU(2) exact `r_n→r_n^4`, non-Wilson but terminal-good | `PROVED` toy + `NUMERICAL` table | §4.1-4.2 |
| Gap-only / RP-only / local-only coarse classes fail abstract extremal/gluing checks | `COUNTEREXAMPLE` (abstract RP class only) | §4.3 |
| **Actual 4D SU(2) coarse-action membership / terminal landing `(UCM)`** | **`OPEN`** | no actual-SU(2) counterexample; exact pushforward contains trajectory tautologically |

**What a surviving class must contain.** At minimum: (i) the non-Wilson `χ_2` channel (and higher `χ_n`) at the crossover, not a single `β_eff`; (ii) coupled/multi-plaquette terms (first adjacent connected contribution at cost ≥14 per the earlier report) or a theorem bounding their effect; (iii) an all-spin/tail positivity certificate whose cutoff grows with the running coupling (fixed-N positivity is non-uniform and non-monotone); (iv) global thermal/multiplicity/flux data, not gap alone (earlier report §4.2 + §4.3 here); (v) exact pushforward matching (no free boundary/reference gluing without a residual telescope bound).

**Cheap next checks.** Compute the 3-coupling single-plaquette exponential prediction for `m_4` (needs exact `a_4` at order `β^16` or `t^16`) to see if the pattern "N couplings fail at next character" continues; test positivity of the exact blocked marginal density reconstructed from `m_1,m_2,m_3` at resummed crossover coupling; extend `β_fail(N)` to N≥16 to locate the full `β_eff` positivity window; run the same `C_W2` calculation in the 2D SU(2) solvable flow where all moments are known to calibrate the closure deficit.

---

## 6. Reproducibility

From `the working archive`:
```bash
python3 src/kill_checks.py        # writes logs/kill_checks.log; ends ALL CHECKS PASSED
```

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
