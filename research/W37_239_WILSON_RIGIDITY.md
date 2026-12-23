# report - Opening 27: Intermediate-law classification and Wilson rigidity (B2 Breach-Independent)

**Slot:** report · **Role:** B2 Breach-Independent (independent second method) · **Wave:** report
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Bessel-recurrence rigidity is TRUE on the bounded/positive class, but only up to an explicit atomic exception; unconditionally it is FALSE.** Independent method: linearize the order recurrence. With `q_n := (r_{n-1}-r_{n+1})/((n+1)r_n)`, `W_n=0` for all `n>=1` is exactly `q_n = c` constant. For `r_n>0` bounded:
   - `c>0`: `β:=2/c>0`; the order recurrence has basis `I_{n+1}(β)` (decaying) and `(-1)^n K_{n+1}(β)` (growing); boundedness kills the `K`-mode, normalization `r_0=1` leaves the unique **Wilson** sequence `r_n=I_{n+1}(β)/I_1(β)`.
   - `c=0`: `r_{2k}=1`, `r_{2k+1}=a∈(0,1]`, i.e. the **central two-point law** `p δ_I+(1-p)δ_{-I}`, `p=(1+a)/2`. This is a positive non-Wilson law satisfying `W_n=0` for ALL `n>=1` (`COUNTEREXAMPLE` to any unqualified rigidity claim).
   - `c<0`: bounded solutions are `A(-1)^n I_{n+1}(|2/c|)`, alternating in sign; excluded by `r_n>0`.
   Hence **`W_n=0 ∀n>=1` + `r_n>0` bounded + `r_n→0` ⇔ Wilson `r_n=I_{n+1}(β)/I_1(β)`** (`PROVED`). Equivalently the only non-Wilson positive bounded solutions are the central two-point laws (non-decaying tail `r_{2k}=1`). The even/odd tail invariant `T:=lim_k r_{2k}r_{2k+2}/r_{2k+1}²` is `1` for Wilson and `1/a²` for central (`PROVED`).
2. **All-orders is essential: finite truncations admit smooth positive non-Wilson solutions.** Explicit exact rational law on `N=3` characters: `r_1=1/20`, `r_2=1/500`, `r_3=-247/25000`, `r_n=0 (n>=4)`; density `q=1+Σ_{n=1}^3 (n+1)r_n χ_n > 1-4701/12500 = 7799/12500 > 0`; `W_1=0` exactly, `W_2=185817/78125000 != 0` (`PROVED` finite algebra; `COUNTEREXAMPLE` to finite-order rigidity). General `M`-order construction given in §3.
3. **2D character-RG rung `r_n^q` violates Wilson at first order `β^{2q}` for every `q≠1`.** In report normalization, `W_1(r^q)=4^{-2q}[1-(3/2)(2/3)^q] β^{2q}+O(β^{2q+2})`, nonzero iff `q=1`; `q=4` reproduces `19/1769472 β^8 - 7/1769472 β^{10} + 373/424673280 β^{12} - 155/1019215872 β^{14}` exactly (`PROVED` exact `Fraction` series; independently confirms report).
4. **U(1)/cyclic separation:** U(1) Wilson satisfies the U(1) analogue to machine precision; U(1) Villain and cyclic `Z_2`/`Z_3` heat laws violate it (`NUMERICAL` table at `κ=1/2,1,2,5`; `Z_2` exact `R_1=-(2/κ)tanh κ ≠0` for every `κ>0`, `PROVED`). By the classification, the positive decaying Villain law cannot satisfy all `W_n^U1=0` at any `κ>0` (`PROVED` via classification; no explicit failing `n` given).
5. **UV positivity boundary checks:** `N=1` threshold `I_2/I_1=1/4` gives `β_fail(1)=1.044457`; `α_*=2.233423063746...` solves `g(α)=√(1+α²)-α asinh α=-1`; independent grid checks give `N_pos(5)=10` and `N_pos(10)=22`, matching report/039 corrected values (`NUMERICAL`; derivation credited to report, not reproved here).
6. **Actual 4D SU(2) Wilson `(H2)` / mass gap remains `OPEN`.** These results are one-plaquette character-law classification and rigidity; they neither prove nor refute any 4D Wilson inequality.

Checks: `checks.py` → `checks.log`, **40 PASS / 0 FAIL** (pure Python stdlib, exact `Fraction` FPS where stated).

---

## 1. Setup and the independent linearization

SU(2) characters `χ_n(θ)=sin((n+1)θ)/sinθ`, dimension `d_n=n+1`, orthonormal for Haar. A central single-plaquette law with positive density/measure gives `r_n=E[χ_n]/d_n`, `r_0=1`, `|r_n|≤1` (since `|χ_n|≤d_n`); its character series is `q(U)=Σ_{n≥0} d_n r_n χ_n(U)`, with `E[χ_m]=d_m r_m`.

Wilson law: `w_β(U)∝e^{β cosθ}`, normalized coefficients
`r_n^W(β)=I_{n+1}(β)/I_1(β)` (`n≥1`, `r_0=1`), satisfying (`PROVED` from `I_{ν-1}-I_{ν+1}=(2ν/β)I_ν`, `ν=n+1`)
`r_{n-1}-r_{n+1} = (2(n+1)/β) r_n`.   (1)

For `r_n>0` put `q_n := (r_{n-1}-r_{n+1})/((n+1)r_n)`. Direct algebra gives
`W_n := (n+1)r_n(r_n-r_{n+2}) - (n+2)r_{n+1}(r_{n-1}-r_{n+1}) = (n+1)(n+2) r_n r_{n+1}(q_{n+1}-q_n)`.   (2)
Thus `W_n=0` for all `n≥1` iff `q_n=c` is constant. (Note `W_1=3r_2(1-r_2)-2r_1(r_1-r_3) = -2·[r_1(r_1-r_3)-(3/2)r_2(1-r_2)]`; our `checks.py` uses this `W_1`, and §2 quotes report's `W_1` in its own normalization.)

This is the independent route: instead of expanding `W_n` in `β`-series, solve the second-order order-recurrence.

---

## 2. Classification and rigidity theorems

### Theorem 2.1 (bounded positive `W_n=0` classification) - `PROVED`
Let `(r_n)_{n≥0}` be real with `r_0=1`, `r_n>0` for all `n≥1`, `sup_n r_n<∞`, and `W_n(r)=0` for all `n≥1`. Then exactly one of:
- **(W)** `r_n=I_{n+1}(β)/I_1(β)` for a unique `β>0` (Wilson single-plaquette law);
- **(C)** `r_{2k}=1` for all `k≥0` and `r_{2k+1}=a` for all `k≥0`, with `0<a≤1` (central two-point law `pδ_I+(1-p)δ_{-I}`, `p=(1+a)/2`).

*Proof.* By (2), `q_n=c∈R` is constant. (The finite values `q_n` exist since `r_n>0`.)
- `c>0`: `β=2/c>0`. The recurrence `r_{n-1}-r_{n+1}=c(n+1)r_n` is second order. `y_n=I_{n+1}(β)` solves it by (1). `z_n=(-1)^n K_{n+1}(β)` solves it because `K_{ν-1}-K_{ν+1}=-(2ν/β)K_ν` and `(-1)^{n+1}=(-1)^{n-1}` give `z_{n-1}-z_{n+1}=(2(n+1)/β)z_n`. `y,z` are independent (decaying vs growing). Standard order asymptotics `I_{n+1}(β)~(β/2)^{n+1}/(n+1)! →0`, `|K_{n+1}(β)|~(1/2)Γ(n+2)(β/2)^{-(n+2)}→∞` show every bounded solution has zero `z`-coefficient: `r_n=A I_{n+1}(β)`. `r_0=1` fixes `A=1/I_1(β)`, giving (W). Uniqueness of `β` follows since `r_1(β)=I_2/I_1` is strictly increasing from 0 to 1 on `(0,∞)`.
- `c=0`: `r_{n+1}=r_{n-1}` for all `n≥1`, so `r_{2k}=r_0=1`, `r_{2k+1}=r_1=a>0`. Since |Eχ_1|=2a≤2, `a≤1`. The measure `pδ_I+(1-p)δ_{-I}` has `χ_n(I)=n+1=(-1)^n χ_n(-I)`, hence `r_{2k}=1`, `r_{2k+1}=2p-1=a`, so it realizes the sequence; it is positive and non-Wilson for `a<1` (`a=1` is `δ_I`, the `β→∞` Wilson limit).
- `c<0`: set `x=2/|c|>0`. `y_n=(-1)^n I_{n+1}(x)` satisfies `y_{n-1}-y_{n+1}=-(2(n+1)/x)y_n` (checked in `checks.py` D2 for `x=1`, `W_n=0`; sign from `(-1)^{2n-1}=-1`). The second independent solution grows like `Γ(n)`. Every bounded solution is `A y_n` (up to the growing mode), which alternates in sign for all sufficiently large `n`, contradicting `r_n>0`. ∎

### Corollary 2.2 (tail-decay rigidity) - `PROVED`
Within bounded positive laws, `W_n=0 ∀n≥1` and `r_n→0` iff the law is Wilson with finite `β>0`. In particular, any positive single-plaquette law with a density (so `r_n→0` by Riemann-Lebesgue) satisfying all Wilson identities is Wilson.

### Corollary 2.3 (tail invariant) - `PROVED`
For Wilson, `r_n ~ (β/2)^{n+1}/((n+1)! I_1(β))`, so
`T := lim_{k→∞} r_{2k} r_{2k+2}/r_{2k+1}² = 1`.
For central (C), `T = 1/a² ≥ 1`, equal to `1` only at `a=1` (`δ_I`). Thus among bounded positive `W_n=0` laws, `T=1` selects Wilson (finite `β>0`, or `β=∞` atom `δ_I`); `T>1` is the non-Wilson central tail. Numerically at `β=1`: Wilson `T_k=0.803, 0.858, ...→1`; central `a=1/2`: `T_k=4` (`checks.py` E3, `NUMERICAL` for the finite-`k` sample).

### Remark 2.4 (why unqualified rigidity is false) - `COUNTEREXAMPLE`
The central laws (C) with `0<a<1` are **positive probability measures with strictly positive moments `r_n>0`**, satisfy `W_n=0` for every `n≥1`, and are not Wilson. The only failure is tail decay (`r_{2k}=1`). Thus a rigidity statement must include a nondegeneracy/tail condition (`c=q_1>0`, or `r_n→0`, or non-atomicity). `checks.py` B verifies `W_n=0` for `n=1..29` at `a=1/2` exactly (`Fraction`).

### Remark 2.5 (unbounded/real solutions) - `PROVED`
Without boundedness, for each `c≠0` the general solution is `A I_{n+1}(β)+B(-1)^n K_{n+1}(β)` with `β=2/c`; for `c>0` the `K`-mode grows super-exponentially (`checks.py` D3 shows a generic recurrence sequence `r_1=0.3, c=2` grows: `0.3,-0.2,1.5,-12.2,123.5,-1494.2`). For `c<0` bounded solutions are multiples of `(-1)^n I_{n+1}(|2/c|)` (alternating). This explains exactly why `W_n=0` alone is a 2-parameter condition (`c` and one initial datum) unless boundedness/positivity select the `I` mode.

---

## 3. Finite truncation non-Wilson solutions

### Proposition 3.1 (exact rational `N=3` smooth law with `W_1=0`, `W_2≠0`) - `PROVED` (`COUNTEREXAMPLE` to finite-order rigidity)
Take `N=3` and the density
`q(θ)=1+2r_1χ_1(θ)+3r_2χ_2(θ)+4r_3χ_3(θ)`
with
`r_1=1/20`, `r_2=1/500`, `r_3 = r_1 - (3/2) r_2(1-r_2)/r_1 = -247/25000`,
and `r_n=0` for `n≥4`. Then:
- `Σ_{n=1}^3 (n+1)²|r_n| = 4/20+9/500+16·247/25000 = 4701/12500 < 1`; since `|χ_n|≤n+1`, `q(θ)≥1-4701/12500=7799/12500>0`. So `q` is a genuine positive probability density on SU(2), non-Wilson (finite character support).
- `W_1=3r_2(1-r_2)-2r_1(r_1-r_3)=0` exactly by construction of `r_3`.
- `W_2=3r_2(r_2-r_4)-4r_3(r_1-r_3)=185817/78125000 ≠0` (since `r_4=0`, `r_3≠0`, `r_3≠r_1`).

### Proposition 3.2 (general finite-order construction) - `PROVED`
For any `M≥1` choose rational `r_1>0`, `c>0` such that the recurrence `r_{n-1}-r_{n+1}=c(n+1)r_n` (`n=1..M+1`) starting from `r_0=1,r_1` gives `r_2..r_{M+2}` small enough that `Σ_{n=1}^{M+2}(n+1)²|r_n|<1`; set `r_n=0` for `n>M+2`. Then `q=Σ_{n=0}^{M+2}(n+1)r_n χ_n>0` is a positive finite-character law with `W_1=...=W_M=0`, while `W_{M+1}≠0` generically (because `r_{M+3}=0` breaks the recurrence). Hence **no finite initial segment `{W_1,...,W_M}` forces Wilson**; all orders (or the tail condition) are required. (`checks.py` C certifies `M=1` exactly; `M≥2` follows by continuity for small rational data; we did not run an `M=2` exact certificate here.)

---

## 4. 2D character-RG power laws, U(1), and cyclic laws

### 4.1 Power laws `r_n^q` - `PROVED`
For the 2D character-RG rung `r_n↦r_n^q` with `q>0` (exact 2D single-plaquette blocking gives `q=4`, see report §3.1 and report), exact `Fraction` FPS computation through `β^20` gives in report's normalization `W_1=r_1(r_1-r_3)-(3/2)r_2(1-r_2)`:
`W_1(r^q) = 4^{-2q}[1-(3/2)(2/3)^q] β^{2q} + O(β^{2q+2})`.
Since `(3/2)(2/3)^q=1` iff `q=1` (for `q>0`; `<1` for `q>1`, `>1` for `0<q<1`), every power `q≠1` leaves the Wilson curve as a formal germ. For `q=4` (`checks.py` A2, quoting report):
`W_1(r^{(1)}) = 19/1769472 β^8 - 7/1769472 β^{10} + 373/424673280 β^{12} - 155/1019215872 β^{14} + ...`
(our `checks.py` stores `-2×` these numbers because its `W_1=3r_2(1-r_2)-2r_1(r_1-r_3)`; it verifies all four coefficients exactly). Also `W_1(r^1)=0` through `β^20` (`checks.py` A1), independently reproducing report.

### 4.2 U(1) and cyclic heat-kernel laws - `NUMERICAL` + `PROVED` instances
For U(1), `r_n=I_n(κ)/I_0(κ)` obeys `r_{n-1}-r_{n+1}=(2n/κ)r_n`; the analogue `W_1^{U1}=2r_2(1-r_2)-r_1(r_1-r_3)` vanishes at `κ=1/2,1,2,5` to `≤3.3e-16` (`checks.py` E1). For U(1) Villain `r_n=e^{-n²/(2κ)}`, `R_1:=1-r_2-(2/κ)r_1` equals `-0.489833, -0.348397, -0.146680, -0.032255` at `κ=0.5,1,2,5` (`checks.py` E1), nonzero. Because the Villain law is positive, bounded, decays (`r_n→0`) and is not Wilson (factorial vs Gaussian tail), Theorem 2.1 implies `W_n^{U1}` cannot vanish for all `n` at any `κ>0` (`PROVED` conditional only on Theorem 2.1 + non-Wilson check; no explicit failing `n`).
Cyclic `Z_2` heat kernel: `r_{even}=1`, `r_{odd}=tanh κ`; hence `R_1=1-r_2-(2/κ)r_1=-(2/κ)tanh κ≠0` for every `κ>0` (`PROVED` exact). `Z_3` at `κ=1`: direct finite sum gives `R_1=-0.6115` (reproduces report `-0.611473` within `5e-4`, `checks.py` E2). External context (no bearing): Francescato 3D SU(2) transfer gap (`hexagon:2612.00919v3`, `2612.03348v2`), Misumi `R²×T²` 't Hooft flux (`arXiv:2612.00849`), Shen anisotropic semi-strong (`arXiv:2611.39042`), Nissim U(N) large-N (`arXiv:2510.22788`) are different regimes/lower-dimensional; none supplies a 4D single-plaquette rigidity or `(H2)` input (see report survey).

---

## 5. UV positivity boundaries

Fixed character cutoff `N`: `q_N(θ;β)=Σ_{k=0}^N (k+1)r_k(β)χ_k(θ)`. As `β→∞`, `r_k(β)→1`, so `q_N→D_N(θ)=Σ_{k=0}^N(k+1)χ_k(θ)`.
- `N=1` exact: `q_1(θ)=1+4r_1(β)cosθ`, minimum `1-4r_1` at `θ=π`; positivity iff `I_2(β)/I_1(β)<1/4`. Root `β_fail(1)=1.044457` (`checks.py` F1, `NUMERICAL`; matches report 1.0445). Monotonicity of `I_2/I_1` gives a unique threshold.
- Fixed `N` fails at large `β`: report Theorem 4.1 proves `D_N(π)=-(m)(2m+1)<0` for odd `N=2m-1` and gives negative witnesses for even `N`; quoted here as verified input (`PROVED` for odd `N` in report; we did not reprove even `N` here). Hence `N_pos(β)→∞`.
- Independent checks of the corrected linear law `N_pos(β)/β→α_*=2.233423063746...` (report/039; derivation credited there): solving `g(α)=√(1+α²)-α asinh α=-1` gives `α_*=2.233423063746` (`checks.py` F2, bisection, `NUMERICAL` for root); grid scans (`4000` points, `NUMERICAL`) give `N_pos(5)=10` (`min q_9=-3.3e-3`, `min q_10=+7.3e-4`) and `N_pos(10)=22` (`min q_21=-1.23e-7`, `min q_22=+8.9e-8`), matching report's corrected table (and NOT the stale `N_pos(20)=36` / `N_pos(10)=32` values flagged in report §4). We label the asymptotic law itself as external `PROVED` in report, not independently reproved here.

---

## 6. What this changes / does not change for report

- **Does:** closes Opening 27's classification question at the one-plaquette character-law level: `W_n=0` is a 2-parameter recurrence condition whose bounded positive solutions are exactly Wilson (`c>0`) or central two-point (`c=0`); tail decay (`r_n→0`) or non-atomicity restores Wilson rigidity; finite-order truncations and `r_n^q` powers are separated exactly; U(1)/cyclic and UV positivity checks are independently reproduced.
- **Does not:** prove or refute any 4D SU(2) Wilson `(H2)`, `BL`, `X_avg`, `M1/M2`, or mass-gap statement. All such targets remain `OPEN`. No external unverified claim (rStation, arhancanli, etc.) is used as an input; credit for all external material is to report's verified survey.

---

## 7. Reproducibility and files

All in `[redacted]/yang-mills/the working archive`:
- `REPORT.md` - this report.
- `checks.py` - pure Python stdlib checks (`Fraction` exact FPS + float certificates); run `python3 checks.py`.
- `checks.log` - output of last run (**40 PASS / 0 FAIL**; see log for exact values).
- `probe.py`, `probe2.py`, `probe3.py` - exploratory probes (non-authoritative; the `probe3.py` attempt at a `J`/mixture solution was refuted by `W_n≠0` and is retained only as a cautionary negative test; the final conclusions use the corrected `K`-basis and are certified in `checks.py`).

**Open / blockers:** none for the one-plaquette classification results above. For the actual 4D Wilson programme, Opening 27 supplies no new estimate; `W_n` rigidity distinguishes single-plaquette laws, not multi-plaquette blocked 4D laws beyond what report already recorded (4D blocked law has the same leading `8/27` mismatch). Connecting `W_n` to a 4D pinning/classification theorem (R11(b)) remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
