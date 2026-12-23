# report - Adversarial Red-Team 3: Multi-sheet tails, cap census, and a multiplicative-allocation no-go

**Slot:** report (Campaign C07, X3 Adversarial/Red-Team 3) · **Scope:** non-KP polymer positivity / multi-sheet tails.

**Labels used once:** `PROVED` = exact finite arithmetic/enumeration or complete proof here; `COUNTEREXAMPLE`/`ERRATUM` = explicit exact failure; `PROVED-CONDITIONAL` = proof conditional on named inputs; `NUMERICAL` = float root/scan; `OPEN` = unresolved. No actual 4D SU(2) Wilson/Clay claim is made.

---

## 0. Verdict at a glance

1. **`COUNTEREXAMPLE`/`ERRATUM` to the n=11 cap bound in report (and the per-support counting convention behind it).** The cap-constructed 11-plaquette closed-support census has **36 translation classes** (same 4 full-rotation orbits as the 26-class list), not 26: report's list omits **10 translation classes**. All 36 are valid caps on 10-plaquette spheres, each has 32 `(π,μ)` states and exact connected v4 weight `(260/27) a_1 u^{10}` with `a_1=I_3/I_1`; their axis-0 link total is **180** (not 144). Hence the report "upper bound" `T_11 = 576 u^{12} q_eff^{11} Ψ^{20}` is **false**: at `β_W=0.539` the exact sum is `(5200/3) a_1 u^{10} q_eff^{11} Ψ^{20}=6.2769e-8 > T_11=3.1103e-8` (ratio **2.0181**), and even on report's own 26 classes exact `5.0215e-8 > T_11` (ratio **1.6145**). The cause is structural: `4u^F` bounds one sheet structure, not the 32 `(π,μ)` states on a support. The corrected exact term still fits the 0.539/0.5398 certificates (margins `4.29e-4` / `6.16e-7` change only by `3.17e-8`).

2. **Sharp no-go theorem for multiplicative per-plaquette Catalan allocation under the 5-choice support rate (`PROVED`).** Any multiplicative majorant `M(k)` of the link Catalan product must satisfy `M(k) ≥ C_k^2` from the unit-cube support with uniform sheet number `k` (`C_k` Catalan). Define `S(β)=Σ_{k≥1}(ρ(k)/u)C_k^2`; the 5-choice weighted support route requires `5x S_M<1`, hence `5u S(β)<1`. At `β_W=0.539`, exact Bessel enclosures give `S(β) ≥ 1+4ρ_2/u+25ρ_3/u = 1.58916` (k≤3 only) while `5u·1.58916=1.05796>1`: **impossible for every `F_s,q_s`**. Even restricting to link degree ≤4, `M(1)≥2`, `M(2)≥14` give `S_M≥3.406` (`5uS_M=2.268>1`). The allocation ceiling is `<0.5` (`5uS>1.0157` exactly at `β=1/2`; numerical root `β_alloc≈0.49435`, `NUMERICAL`), far below the 0.539 target. This corrects report's `sup_k` criterion: the necessary sum is over all `k`, and even its degree-≤4 pure-`k` check fails once `k=1,2` are summed.

3. **Sharper replacement hypothesis (`PROVED-CONDITIONAL`).** If closed supports through a fixed link obey a growth bound `N_link(n)≤C μ^n`, the same multiplicative bound converges iff `μ x(β) S(β)<1`. Necessary thresholds from exact lower bounds: `μ<4.1058` at 0.539, `μ<3.8795` at 0.556, `μ<3.3766` at 0.600203. The proved embedded Lemma-117 rate `μ=4.2274` is already **insufficient** at 0.539; the unproved observed `μ≈2.43` would suffice everywhere. Thus any repaired all-order multi-sheet tail must prove a sub-4.1 support-growth bound or use a genuinely degree-aware (non-multiplicative) count.

4. **Audit flag on `N_p` translation dedup (`OPEN`, non-blocking).** report's translation-deduplicated animal audit gives `(N_p(12),N_p(16))=(80,2728)` (classes 40/1023), whereas earlier working reports/report use raw report `(90,2772)` (classes 45/1041). report's raw boundary counts match report's independent probe, and a unit 4-cell boundary flip explains same-boundary fillings; a full independent `k≥4` re-enumeration was not repeated here. Either value changes `S_emb` by `≤6.9e-9` and leaves all margins intact.

---

## 1. Exact n=11 cap census and refutation of `T_11`

The report cap construction on all 10-plaquette spheres gives 36 translation classes (4 full rotation-translation orbits). Direct set comparison shows the earlier working reports nonprime list of 26 translation classes is a strict subset; the difference has 10 translation classes (witness in `logs/main_calc.log` line 6). Every class is a 10-sphere plus a cap plaquette whose four links lie in the sphere; those four links have degree 3, the other 16 have degree 2 (`|L|=20`), and admissible sheet numbers are `k_q=2`, `k_p=1` on the other ten plaquettes (`F=12`). Exact enumeration (report, independently re-aggregated here) gives 32 `(π,μ)` states per class, connected weight `260/27 · a_1 u^{10}` (`a_1=I_3/I_1`) and total weight `12 a_1 u^{10}`. Summing distinct axis-0 links over all translation classes gives 180 (versus 144 for the 26 subset), so through a fixed link the connected contribution is `(5200/3) a_1 u^{10} q_eff^{11} Ψ^{20}`.

At `β_W=539/1000`, `F_s=61/4000`, `q_s=1001/1000`, exact Fraction Bessel enclosures (`M=28`) yield:
- `u=0.13314790085`, `a_1=0.01188941856`, `x=0.14027887447`;
- exact cap contribution `6.276934e-8`; report `T_11=576u^{12}q_eff^{11}Ψ^{20}=3.110255e-8`; ratio `2.01814`;
- on the 26-class subset only: `5.021547e-8`; ratio `1.61451`.

Thus `T_11` is disproved by explicit exact weights, and replacing it by the exact term raises the 0.5398 near-threshold total by `3.18e-8` (margin remains `≈5.84e-7`). Any all-order multi-sheet tail must sum `(π,μ)` states, not just supports; a single `4u^F` per support is not a valid component sum when `cyc(μ_p)` or pairings have multiplicity.

## 2. Multiplicative-allocation no-go theorem

Let `S` be a closed connected plaquette support in `Z^4` (`n=|S|`, every link in `≥2` support plaquettes), sheet numbers `k_p≥1` with even link sums `m_ℓ=½Σ_{p∋ℓ}k_p∈Z_{>0}`. Summing monodromies and admissible pairings (report lemma; proof: `Σ_{μ∈S_k}2^{-cyc(μ)}/k! = binom(2k,k)/4^k`, `(2m-1)!!c(m)=C_m`, `2^χ≤4`) gives
\[
\sum_{\pi,\mu}w_0(K)\le 4\prod_{p\in S}\rho(k_p)\prod_{\ell\in L(S)}C_{m_\ell},\qquad
\rho(k)=(k+1)a_{k/2}\binom{2k}{k}4^{-k},\quad C_m=\binom{2m}{m}/(m+1).
\]
Call `M(k)≥0` a multiplicative plaquette majorant if for every link of degree `d∈{2,…,6}` and admissible multiset `(k_1,…,k_d)`,
\[
C_m \le \prod_{i=1}^d M(k_i)^{1/4}.
\]
Because every support plaquette has exactly 4 links, multiplying over links gives `∏_ℓ C_{m_ℓ}≤∏_p M(k_p)`.

**Theorem (no-go).** (i) For every `k≥1`, any multiplicative majorant satisfies `M(k)≥C_k^2`. *Proof:* take the unit-cube support (6 plaquettes, 12 links, all links degree 2) with uniform `k_p=k`; each link has `m=k`, so `C_k≤(M(k)^2)^{1/4}=M(k)^{1/2}`. ∎

(ii) At `β_W=0.539`, **no** multiplicative majorant can satisfy the 5-choice weighted-support convergence test `5xΣ_k(ρ(k)/u)M(k)<1` for any `F_s∈(0,1)`, `q_s>1`. *Proof:* `x=u q_eff Ψ^2 ≥u`, and `S_M:=Σ_k(ρ(k)/u)M(k)≥1+4·(9/8)(I_3/I_2)+25·(5/4)(I_4/I_2)`. Exact Bessel enclosures give `S_M≥1.589156` and `u≥0.133147896`, so `5xS_M≥5uS_M≥1.057964>1`. ∎

(iii) Even with link degree restricted to `≤4`, purity `M(1)≥C_2=2` (four `k=1` at a degree-4 link) and `M(2)≥C_4=14` give `S_M≥2+14·(9/8)(I_3/I_2)=3.406394`, and `5uS_M≥2.268>1`. ∎

The exact allocation ceiling `5uS=1` is bracketed `(0.49,0.50)` with `β_alloc≈0.49435` (`NUMERICAL`, `logs/main_calc.log`). Thus the report proposed repair (`5x·sup_k(ρ/u)B_k^4<1`, degree ≤4) fails on two counts: the `k`-sum is missing, and the `k=1` and `k=2` constraints alone already exceed the budget.

## 3. Support-growth theorem and threshold

Suppose closed supports through a fixed link satisfy `N_link(n)≤C μ^n` (all links included; `C<∞`). With any multiplicative majorant `M`, the `|L|≤2n` bound and the lemma above give
\[
R_{\rm non}^{\rm multi}\le 4C\sum_{n\ge n_0}(\mu x S_M)^n<\infty \quad\text{if}\quad \mu x S_M<1.
\]
Since `S_M≥S(β):=Σ_k(ρ(k)/u)C_k^2`, a necessary condition is `μ<1/(x S(β))`. Exact lower bounds (k≤8, exact Bessel enclosures) at the certificate points give:
| certificate `β_W` | `x` | `S_8` lower | necessary `μ<` |
|---|---:|---:|---:|
| 0.539 (`F_s=61/4000, q_s=1001/1000`) | 0.14027887 | 1.73625 | **4.1058** |
| 0.556 (`F_s=2/125, q_s=1001/1000`) | 0.14496072 | 1.77816 | **3.8795** |
| 0.600203 (`F_s=2/125, q_s=1001/1000`) | 0.15616151 | 1.89650 | **3.3766** |

Lemma-117's proved embedded rate `μ=4.227436` exceeds 4.1058, so it cannot close even the 0.539 multi-sheet tail through this allocation; the unproved observed rate `μ≈2.43` clears all three. This isolates the exact missing asset: a proved support-growth bound below 4.1 (or degree-aware non-factorized Catalan weights), not further constant optimization of the 5-choice entropy profile.

## 4. Red-team audit of adjacent claims and consumer bridge

- **Local ceilings:** prior exact results (KP cube `β=1.4026`, Shearer `1.40435`, local-root `1.96162`, tree uniqueness `2.14494 < 2.2`) are not challenged and remain method ceilings, not lattice no-go's for overlap-aware methods.
- **Profile ceiling:** the 5-choice hybrid profile remains capped below `0.600203` (best even-tail/embedded-F22 diagnostic `≈0.5567`; parity + F24 starts `0.60021` at only `7e-6` margin). Our no-go reinforces that multiplicative repair cannot reach even 0.539 without a new support-growth theorem.
- **Parity lemma:** inherited `F` even holds and improves tails by `1/(1+5x)≈0.588`, but does not repair multi-sheet counts.
- **Consumer bridge:** report/C07 and `(G2-rest)` consumers should (a) replace report `T_11` citations with the exact cap term `(5200/3) a_1 u^{10} q_eff^{11} Ψ^{20}` (formula verified in `checks.py`); (b) not cite report's multiplicative allocation as a convergent repair; (c) treat support growth `μ<4.1` or a degree-aware allocation as the named missing lemma; (d) keep `(FC≤16)` and v4 tree identities as explicit conditions. Actual 4D SU(2) Wilson mass gap remains `OPEN`.

## 5. Reproduction

From `the working archive`:
- `python3 checks.py` → `checks.log` (26 PASS / 0 FAIL; reads read-only `../../report/tables/n11_caps.json`, `../../report/tables/n11_weights.json`, `../../report/logs/nonprime_n11.json`).
- `python3 src/main_calc.py` → `logs/main_calc.log` (auxiliary scan: class differences, witness, Bessel weights, `β_alloc≈0.49435`, μ thresholds).
All arithmetic is pure stdlib (`fractions.Fraction` positive-term Bessel series + geometric tail, `M=28`); no shared files or `the public repository` edited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
