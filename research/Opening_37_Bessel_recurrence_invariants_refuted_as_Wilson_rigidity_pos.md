# report - Opening 37 (R11 Bessel recurrence and intermediate-law invariants): E3 Exploit-Computation

**Slot:** report · **Role:** E3 Exploit-Computation · **Date:** 2026-12-23
**Checks:** pure Python 3 stdlib, `src/checks.py` → `logs/checks.log` (**77 PASS / 0 FAIL**), tables in `tables/`.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Wilson-curve rigidity `W_n(r)=0 ∀n ⇒ Wilson` is FALSE - `COUNTEREXAMPLE` (PROVED).** There are continuous families of **positive** non-Wilson SU(2) single-plaquette laws satisfying every `W_n=0` (`n≥1`) exactly:
   - central mixtures `p δ_I + (1−p) δ_{−I}` (`p∈[0,1]`): `r_even=1, r_odd=2p−1`, `W_n=0 ∀n` identically; `p=1/2` gives `r=(1,0,1,0,1,…)`; none is a finite-β Wilson law.
   - **`Z_3` family** (`|c|≥2`, e.g. exact rational `c=13/6`): `r_1=39/175, r_2=6/175, r_3=0, r_4=r_2, r_5=0, r_6=r_2,…`, `W_n=0 ∀n` exactly, realized by the positive probability measure
     `dμ = (2/π) sin²θ (169/175 + (156/175) cosθ) dθ + (3/175)(δ_0+δ_π)` on `θ∈[0,π]`
     (density factor `≥13/175>0`; exact moments `∫χ_n dμ = (n+1)r_n` verified for `n=0..10`).
   - **`Z_5`, `Z_7` families**: exact rational solutions with first zero at odd `k=5,7`; residual density polynomials `P(x)=(1−x²)Q(x)` have nonnegative exact Bernstein coefficients on `[-1,1]` (`Z_5 c=2`: `Q_min=256/413>0`, `t=1/2065`; `Z_7 c=1`: `Q_min=1032/6961>0`, `t=1/6961`), hence positive non-Wilson laws.
   Thus even *infinitely many* Bessel-recurrence identities do **not** single out the Wilson curve inside positive single-plaquette laws; no finite truncation can (see §4).
2. **Corrected rigidity / complete algebraic classification (`PROVED` with standard Bessel `I,K` asymptotics).** Among bounded sequences `|r_n|≤1`, `r_0=1`, `W_n=0 ∀n`, the solutions are exactly (a) Wilson `r_n=I_{n+1}(β)/I_1(β)` (`β∈R\{0}`), (b) `q=0` branch `r_even=1, r_odd=s` (`|s|≤1`, central mixtures), (c) Haar `r_n=0` (`n≥1`), and (d) odd-`k≥3` `Z_k(c)` families (first zero at odd `k`, periodic tail zeros/`t=r_{k−1}`). Even-`k` families are algebraically bounded but fail positivity by a generating-function endpoint sign. Positivity `⇒ |r_n|≤1` (since `|χ_n|≤n+1`). A restricted clean theorem: if `r_n>0 ∀n` and `q_n=c≠0` constant then `r_n` is Wilson (`PROVED`).
3. **Finite truncation (`PROVED` exact rational examples).** For every `N=1..8` the `N` equations `W_1=…=W_N=0` have the 2-parameter recurrence family `r_{n+1}=r_{n−1}−(n+1)c r_n`; for `N=1..5` explicit positive truncated single-plaquette densities `w_N=1+Σ_{n=1}^{N+2}(n+1)r_nχ_n` with `Σ(n+1)²|r_n|<0.064<1` satisfy `W_1=…=W_N=0` exactly and are non-Wilson. Infinite order is necessary even to separate Wilson from positive non-Wilson laws.
4. **Blocking action (`PROVED` exact series + `NUMERICAL`).** Under the exact 2D character-RG block (`r_n↦r_n^4`) the curve is left immediately: half-normalized `W_1(r^4)=19β^8/1769472−7β^10/1769472+373β^12/424673280−155β^14/1019215872+…` **matches report's printed series exactly**; full `W_1=2×` has leading `19β^8/884736`. General leading formula for all `n`: `W_n(r^4) ~ [(3n²+9n+7)/((n!)^8(n+1)^7(n+2)^3)] x^{8n}` (`x=β/2`), positive. **Audit note:** report's displayed `W_1` is `1/2` of the general `W_n` normalization; no numerical error in its printed series, but citations mixing `19/1769472` and `19/884736` (e.g. CROSSOVER_VORTEX uses full `19/884736`) must state normalization.
5. **U(1)/Villain/cyclic audit and report integration.** report's U(1) table reproduced (`R_1=0` for U(1) Wilson; Villain/cyclic violate). report's verified external survey (`97 PASS`) yields **no** external input closing 4D `E/H1/H2/P`; `W_n` is a single-plaquette invariant, identical in 3D/4D bare SU(2) Wilson weights and blind to dimension/volume; Francescato 3D SU(2), Misumi, Shen, Nissim are comparison only (`CLAIMED`, not 4D proofs). All 4D Wilson existence/gap questions remain `OPEN`.

---

## 1. Definitions and exact identities (`PROVED`)

For a class-function single-plaquette law on SU(2), `w(U)=Σ_{n≥0} (n+1) r_n χ_n(U)` with `r_0=1`, `χ_n(θ)=sin((n+1)θ)/sinθ=U_n(cosθ)`, `∫χ_n χ_m dμ_Haar=δ_{nm}`. For the Wilson weight `w_β(θ)∝e^{β cosθ}`, `r_n(β)=c_n/c_0=I_{n+1}(β)/I_1(β)` (the `(n+1)` dimension factors are kept in `w`, so `∫χ_n dμ=(n+1)r_n`; positivity gives `|r_n|≤1` because `|χ_n|≤n+1`).

Define the full recurrence invariant
\[
\mathcal W_n(r):=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1}),\qquad n\ge1.
\]
report's printed `W_1=r_1(r_1-r_3)−(3/2)r_2(1−r_2)` equals `\mathcal W_1/2`; both vanish on the Wilson locus. For `r_n\neq0`, put `q_n=(r_{n-1}-r_{n+1})/((n+1)r_n)`; then
\[
\mathcal W_n=(n+1)(n+2)r_n r_{n+1}(q_{n+1}-q_n).
\]
Hence `W_n=0 ∀n` with all `r_n\neq0` is equivalent to `q_n≡c` constant, i.e. the linear recurrence
\[
r_{n+1}=r_{n-1}-(n+1)c\,r_n \qquad(n\ge1),\quad r_0=1,\ r_1=s.
\]
Bessel `I` gives the minimal solution `r_n=I_{n+1}(β)/I_1(β)` with `c=2/β`; an independent solution is `v_n=(−1)^n K_{n+1}(|β|)` (or the alternating transform for `c<0`), which grows factorially in `n`. Exact Fraction checks: Bessel recurrence `x(r_{n-1}-r_{n+1})=(n+1)r_n` (`x=β/2`) and `\mathcal W_n=0` through `x^16` for `n=1..4`; leading `r_n~x^n/(n+1)!` (`r_1~β/4`, `r_2~β²/24`) (`logs/checks.log` §1).

---

## 2. Rigidity: refutation and classification (`PROVED`)

### 2.1 Bounded algebraic classification (proof)

Let `r_0=1`, `|r_n|≤1`, `W_n=0 ∀n≥1`.

- **No zero (`r_n≠0 ∀n`):** `q_n≡c`. If `c≠0`, the general solution is a linear combination of the Bessel minimal solution `u_n=I_{n+1}(β)/I_1(β)` (`β=2/c`) and the dominant `K`-type solution; boundedness forces the dominant coefficient to `0`; `r_0=1=u_0` fixes the scale, so `r_n=u_n` (Wilson, `β∈R\{0}`, with `β<0` alternating via `I_{n+1}(-β)=(-1)^{n+1}I_{n+1}(β)`). If `c=0`, `r_{n+1}=r_{n-1}` gives `r_even=1, r_odd=s` (`|s|≤1`).
- **First zero `k≥1`:** Two consecutive zeros `r_m=r_{m+1}=0` force all later zeros (from `W_{m+1}`) and, for `m≥2`, all earlier zeros (from `W_{m-1}`), reducing to `r_1=r_2=0` and inductively `r_n=0` for all `n≥1` (**Haar**). For `k=1`: `W_1` gives `r_2=0` (Haar) or `r_2=1`; then `W_2` gives `r_4=1+(4/3)r_3²≥1`, boundedness forces `r_3=0,r_4=1`, inductively `r_even=1,r_odd=0` (central `p=1/2`). For `k≥2`: `r_1,…,r_{k−1}≠0`, `W_n=0` (`n≤k−2`) makes `q_n≡c≠0` on `1..k−1` (if `c=0` then `r_even=1`, `r_odd=s`, forcing `r_1=0` contradicting `k≥2`), so `r_0..r_k` solves the recurrence with `r_k=0`, parametrized by `c` (`Z_k` prefix); `W_{k−1}` gives `r_{k+1}=r_{k−1}`. If `r_{k+2}≠0`, then `W_{k+1}` and the tail recurrence with `q=c'≠0` would make the tail proportional to `I_{n+1}(β')`, whose value at `n=k` is `I_{k+1}(β')≠0` for real `β'`, contradicting `r_k=0`; hence `r_{k+2}=0`. Inductively zeros at `k,k+2,…` and `r_{k+2m+1}=r_{k−1}=:t` for all `m≥0` (`Z_k` tail). If `k` is even, positivity is impossible (see §2.2).
- **Positivity for `q=0`:** `r_even=1` gives `∫χ_{2}dμ=3=χ_2(0)=χ_2(π)` (maximum), so `μ` is supported on `{0,π}`, i.e. `μ=pδ_I+(1−p)δ_{−I}`, `p=(1+s)/2∈[0,1]`. These are additional **non-Wilson** positive solutions for `p∈(0,1)`.
- **Odd `k≥3` `Z_k(c)` positivity:** Let `(n+1)r_n=∫χ_n dμ`. The tail gives Fourier/character moments matching an atomic mass `t/2` at each of `0,π` plus a residual measure whose cosine Fourier coefficients `b_j` vanish for `j>k+2`; hence its density is the finite trigonometric polynomial `P(cosθ)/π`, `P(x)=b_0+2Σ_{j=1}^{k+2}b_jT_j(x)`. `P(±1)=0`, so `P=(1−x²)Q(x)`; positivity iff `Q(x)≥0` on `[-1,1]` and `t≥0`. For even `k`, the generating function `G(z)=(1−z²)Σ(n+1)r_n z^n` has endpoint signs `G(1^-)=t(k+2)`, `G(-1^+)=−t(k+2)`, so `t=0`, impossible (`G=Re H>0` is necessary for any positive measure); **even `k` ruled out**. For odd `k`, `t>0` at both endpoints and explicit positive examples exist (`k=3` all `|c|≥2`; `k=5,7` certified below).

### 2.2 Exact positive counterexamples (`COUNTEREXAMPLE`, `PROVED`)

- **Central mixtures:** `r_n=p+(1−p)(−1)^n`. Checked `W_n=0` exactly for `n=1..60` at `p=0,1/4,1/2,3/4,1`. `p=1/2` has `r_2=1`, while Wilson at `β=2` has `r_2≈0.133745`; non-Wilson.
- **`Z_3` exact rational interior point** (`c=13/6`): `r=(1, 39/175, 6/175, 0, 6/175, 0, 6/175,…)`. Exact `W_n=0` for `n=1..80`; density factor `m−4r_1=13/175>0` (`m=169/175`); measure `dμ=(2/π)sin²θ(m+4r_1 cosθ)dθ+(3/175)(δ_0+δ_π)`; exact `∫χ_n dμ=(n+1)r_n` for `n=0..10` and total mass `1`. Boundary `c=2` gives `r_2=1/25,r_1=6/25`, likewise exact `W_n=0` and nonnegative density (`(24/25)(1+\cosθ)`). General `Z_3`: `r_2=1/(1+6c²)`, positive iff `|c|≥2` (`r_2≤1/25`).
- **`Z_5 c=2`:** `r_1=496/2065`, `r_2=81/2065`, `r_3=2/413`, `r_4=1/2065`, `r_5=0`, tail `t=r_4=1/2065`; residual polynomial `P` degree 5, `Q=P/(1−x²)` has all 4 Bernstein coefficients `≥256/413>0`; exact moments `n=0..8`; mass `2064/2065+1/2065=1`.
- **`Z_7 c=1`:** `r_1=3015/6961`, tail `t=r_6=1/6961`; `P` degree 7, `Q` Bernstein minimum `1032/6961>0`; exact moments `n=0..8`; mass `6960/6961+1/6961=1`.
- Haar `r=(1,0,0,…)` satisfies `W_n=0` (`PROVED`); `β→0` Wilson limit, not finite-β curve.

**Consequence:** the R11 target "prove or refute `W_n=0 ∀n ⇒ Wilson`" is settled negatively (`COUNTEREXAMPLE`); the sharp replacement is the classification of §2.1 plus the positivity characterization above. Positive `W_n=0` laws are not confined to a 1D Wilson curve: they include the central segment and infinite discrete `Z_k` families (for odd `k` where `Q≥0`; exact positivity range for `k≥5` is `OPEN`, explicit points certified).

---

## 3. Blocking action on `W_n` (`PROVED` series + `NUMERICAL`)

- 2D SU(2) exact `b=2` single-plaquette character RG: `a_n↦a_n^4/d_n^3` for `a_n=d_n c_n`; equivalently `r_n↦r_n^4` (positivity-preserving all rungs, report §3.1).
- Exact transformation: `\mathcal W_n(r^{\circ4})=(n+1)r_n^4(r_n^4-r_{n+2}^4)-(n+2)r_{n+1}^4(r_{n-1}^4-r_{n+1}^4)`. Leading small-`x` coefficient for every `n≥1` is
  `\mathcal W_n(r^{\circ4}) ∼ L_n x^{8n}`, `L_n=(3n²+9n+7)/[(n!)^8(n+1)^7(n+2)^3]>0`.
  In `β=2x`: `n=1: 19β^8/884736` (full) `=19β^8/1769472` (half); `n=2: 37β^16/2348273369088`; `n=3: 61β^24/57711166318706688000`.
- Exact Fraction `half-W_1(r^4)` series matches report to all four printed coefficients: `19/1769472 β^8 − 7/1769472 β^10 + 373/424673280 β^12 − 155/1019215872 β^14`; numeric `half-W_1(r^4)>0` for `β∈[0.05,20]` (min `4.19e-16` at `0.05`, peak `3.09e-2` at `10`; `tables/blocking_W.csv`). Wilson `max|W_n|≤2.0e-15` on grid.
- 2D vs 4D one-step matched-`r_1` laws: `β_eff` series agree through `β^6` and differ first at `β^8` (`1/3072` 2D vs `1/768` 4D, `QUOTE` earlier working reports); higher-character mismatch ratios `r_2/r_1²`: `8/27`; `r_3/r_1³`: `1/27` (`PROVED` leading arithmetic, checked). Exact 4D blocked-law single-plaquette ratios at finite β not computed here (`OPEN`); only the `β^8` leading mismatch `19/884736` (full normalization, matching CROSSOVER_VORTEX quote) is audited. Thus blocking leaves the Wilson locus at first rung in both 2D toy and 4D leading order; any control of `W_n` for intermediate laws must handle non-Wilson `Z_k`/central-type laws, not infer Wilson from `W_n≈0`.

---

## 4. Finite-truncation non-Wilson solutions (`PROVED` exact rational)

For every `N`, the equations `W_1=…=W_N=0` are `N` polynomial equations in `r_1,…,r_{N+2}`; the recurrence `r_{n+1}=r_{n-1}−(n+1)c r_n` with `r_0=1,r_1=s` satisfies all of them for every `(c,s)` (2-parameter family; e.g. `c=1,s=1/5` exact check `N=1..8`). Positive finite-character examples: for `N=1..5`, take `c=2/β=40` (`β=1/20`), `r_1` a rational approximation to Wilson `r_1(β)` perturbed off curve, generate `r_1..r_{N+2}`, and form `w_N(θ)=1+Σ_{n=1}^{N+2}(n+1)r_nχ_n(θ)`. Uniform bound `|χ_n|≤n+1` gives `w_N>0` whenever `Σ(n+1)²|r_n|<1`; exact Fractions give `5.094e-2` (`N=1,2,3`), `5.098e-2` (`N=4`), `6.311e-2` (`N=5`), and exact `W_1=…=W_N=0`. Truncated law has `r_{N+3}=0` while finite-β Wilson has `r_j>0 ∀j`, so it is non-Wilson. Combined with §2.2 (full positive non-Wilson solutions), no finite truncation can enforce rigidity.

---

## 5. U(1) analogue audit and report integration / adjacent laws

- **U(1) table reproduced** (`NUMERICAL`, compare report §2.3): `R_1=1−r_2−(2/κ)r_1` is `≤3.3e-16` for U(1) Wilson at `κ=0.5,1,2,5`, while Villain `e^{−n²/(2κ)}` gives `−0.4898,−0.3484,−0.1467,−0.0323` and cyclic `Z_3/Z_2` heat kernels violate likewise (`logs/checks.log` §5). Same qualitative separation, but U(1) has no positive Ricci curvature / different Bessel index; the SU(2) `W_n` is not a U(1) rigidity theorem either (U(1) treadmill/central-type degeneracies analogous; `OPEN` full U(1) classification).
- **Adjacent 3D / large-N (report integration).** `W_n` is defined solely from one single-plaquette class law; it has no lattice-dimension or volume argument. Hence every finite-β 3D SU(2) bare Wilson single-plaquette weight has the identical `W_n=0` identities as 4D (`PROVED` trivial). External 3D SU(2) all-coupling transfer-matrix/area-law claims (Francescato, Hexagon `2612.00919v3`/`2612.03348v2`, CC-BY-4.0, `CLAIMED`, AI-generated/unrefereed) and `R²×T²` twisted-flux claims (Misumi `2612.00849`, `CLAIMED`), anisotropic semi-strong (Shen `2611.39042`, `CLAIMED`), or `U(N)` large-`N` (Nissim `2510.22788`, `CLAIMED`) neither imply 4D `E/H1/H2/P` nor change this invariant's dimension-blindness. Large-`N`/`U(N)` single-plaquette character ratios are not governed by one scalar Bessel recurrence (`W_n` is SU(2)-specific); comparison is `OPEN`, no 4D input.
- **report verified external survey integrated:** 97 PASS/0 FAIL metadata/check audit; no external proof of 4D `E`, `(H1)`, `(H2)`, or `P`; Shoal issues #8/#11, an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpöge-Sussman (no licence, cite only, no copy), Goldstein-Guevara 3D abelian Higgs (Apache-2.0), yi Yu certificates, arhancanli conditional reduction (no licence, WIP) are statement-fidelity/context only. All 4D Wilson existence/mass-gap questions remain `OPEN`; this report claims no 4D Wilson proof.

---

## 6. Status table and open items

| Claim | Label | Location |
|---|---|---|
| Wilson Bessel identities `W_n=0`, exact series; `q`-identity | `PROVED` | §1, `checks.py` §1,§3d |
| Rigidity `W_n=0 ∀n ⇒ Wilson` for positive single-plaquette laws | **`COUNTEREXAMPLE`** | §2.2, checks (central, `Z_3`, `Z_5`, `Z_7`) |
| Bounded algebraic classification (Wilson / q=0 central / Haar / odd `Z_k`; even `k` excluded) | `PROVED` (standard Bessel `K` growth) | §2.1 |
| Positive `Z_3` law with exact measure & moments (`c=13/6`, boundary `c=2`) | `PROVED` | §2.2, checks |
| Positive `Z_5 c=2`, `Z_7 c=1` via exact Bernstein certificate | `PROVED` | §2.2, `tables/zk_examples.csv` |
| Full positivity range in `c` for odd `Z_k`, `k≥5`; U(1) complete classification | `OPEN` | §2.1, §5 |
| Finite truncation non-Wilson positive laws `N=1..5`; 2-param algebraic family all `N` | `PROVED` | §4 |
| 2D blocking `W_1(r^4)` series match report; general leading `L_n`; mismatch ratios `8/27,1/27` | `PROVED` series/leading + `NUMERICAL` positivity | §3, `tables/blocking_W.csv` |
| 4D finite-β blocked-law `W_n`; intermediate-law all-`f` `(H2)` pinning via `W_n` | `OPEN` | §3 |
| 4D SU(2) Wilson existence/uniqueness/mass gap and all external `E/H1/H2/P` inputs | `OPEN` | §5 |

**Possible bounded next steps:** (i) prove `Q≥0` for all odd `k≥3` at sufficiently large `|c|` (or characterize range of `c` per `k`); (ii) test whether `Z_k`/central-type positive laws satisfy or violate the `(H2)` trial sector (they are non-Wilson intermediate-law candidates with exact moments, useful as testbeds); (iii) clarify factorization of 4D one-step blocked law vs 2D `r^4` at leading orders.

---

## 7. Files and reproducibility (`the working archive`)

| File | Content |
|---|---|
| `REPORT.md` | this report |
| `src/checks.py` | pure-stdlib exact Fraction/float checks; deterministic; **77 PASS / 0 FAIL**; writes tables |
| `logs/checks.log` | captured output (`python3 src/checks.py > logs/checks.log`) |
| `tables/blocking_W.csv` | Wilson residual and `half-W_1(r^4)` on β grid |
| `tables/zk_examples.csv` | exact `Z_5 c=2`, `Z_7 c=1` parameters and Bernstein positivity minima |
| `src/explore*.py`, `src/debug1.py` | exploratory scripts (not part of certified checks; kept for audit trail) |

Reproduce: `python3 [redacted]/yang-mills/the working archive > [redacted]/yang-mills/the working archive`.

**Public submission:** via `the release process/submit_public.py --wave report --slot report` only; `the public repository` untouched. Status recorded in final reply.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
