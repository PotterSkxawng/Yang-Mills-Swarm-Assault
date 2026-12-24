# report - C20 X2 Independent Replication/Referee: dilation defect, log-loss norm, positive towers and bridge constants

**Slot:** report (Campaign C20, Adversarial/Red-Team 2). **Snapshot:** 2026-12-23.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every `PROVED` theorem below is exact operator algebra, finite arithmetic, or an abstract positive-partition/model-class statement unless explicitly identified otherwise. **Actual 4D SU(2) Wilson `(R_p)`, weighted defect bounds, `(T_p)`, `(UPT)`, `(CB0)/(CB1)`, `E`, and the mass gap remain `OPEN`; Clay remains `OPEN`.**

---

## 0. Verdict card

| # | Item | Verdict |
|---:|---|---|
| 1 | Weighted inverse-T criterion `K(w)<∞`; sharp `‖T‖=16+R(w)`, `‖T^{-1}‖=K(w)`; monomial `p<4` constants `16+2^p`, `1/(16−2^p)` | **PROVED**, independently replicated; agrees with report/275/278/280/281 and report/248 |
| 2 | Complete orbitwise classification: `T` bijective iff `K(w)<∞`; injective iff `inf_j w_j/16^j=0`; `p>4` surjective non-injective; `p=4` non-surjective non-injective; `w^{(b)}` injective non-surjective | **PROVED**; `p=5` explicit cancellation verified in `checks.log` A3 |
| 3 | report Theorem 2(1) exact norm `1/[16(α−1)]` and pointwise upper bound | **COUNTEREXAMPLE / ERRATUM (new): false**. At `S=1`, `G=w_2` gives `ζ(2)/16=π²/96≈0.102808>1/16`; two terms already give `5/64>1/16`. Correct exact norm is `ζ(α)/16` (attained at `j=0`, `G=w_α`); `1/[16(α−1)]` is only the `S→∞` asymptotic ratio. report/278 and report's `ζ(b)/16` are correct. |
| 4 | report §3.3 threshold-profile constants and label | **ERRATUM (new, minor):** profile `ρ(Q_K)=1/16`, `D_N−D_K=1` at `Q_K^p x_K=1` has residual constant `C_p=1/16` and defect constant `C_p^D=1`, not residual `C_p=1` with equality; the displayed transfer factor `(16+2^p)·1` mixes defect/residual conventions. Endpoint non-decay conclusion survives. |
| 5 | report §3.3 integrality quantifier | **ERRATUM (new):** for `p=a/b` in lowest terms, `Q_K=3^{K/p}` is integer iff `a|K` (numerator, not denominator; e.g. `p=4` needs `4|K`); for irrational `p∈(0,4)` no integer `Q_K` exists. Rounded integer sides preserve the constant-order endpoint non-decay. |
| 6 | report dyadic-ray critical tower repair | **QUALIFICATION/REPAIR:** the `j∈Z` ray leaves `S≥1` and integer sides. On integer sides the original report tower already has `D_N∈{0,1}` because `3^{19m}/2∉ℕ`. On real sides `S≥1`, truncate each orbit to `j∈[−⌊log_2 3^{19m}⌋,0]`; then `D_N∈{0,1}` on all `S≥1`, unit defect at `S_K=3^{19t}`, and all `p<4`/log violations persist (exact checks D2). |
| 7 | Two-parameter cross-weight log theorem (new) | **PROVED**: for `b>1`, `T^{-1}:X_{w^{(b)}}→X_{w^{(c)}}` is bounded iff `c≤b−1`, and for **all** `c≤b−1` its exact norm is `ζ(b)/16`, attained at `j=0` by `δ=w^{(b)}`; for `c>b−1` it is unbounded (`~(1/16)(j+1)^{c+1-b}/(b−1)`); for `b≤1` it is unbounded for every `c∈ℝ`. |
| 8 | Positive logarithmic tower saturation (new refinement) | **PROVED** in abstract positive-partition class: report Proposition 4 has defect ratio exactly `1` in `w^{(b)}` on its support, and at `j=0` its residual ratio to `w^{(b−1)}` equals `(1/16)Σ_{m=1}^{2K+1}m^{-b}→ζ(b)/16` as `K→∞`, asymptotically saturating the sharp cross-weight norm; `b=1` threshold sharp. |
| 9 | Coexistence dyadic tower (`Δ(1)=log cosh1−1`, `C_4=10`, sharp `16|Δ(1)|≈9.0595`, fails every `p<4`) | **PROVED** algebra/abstract positive class; replicated exactly/Decimal D3 |
| 10 | `(UPT)⇒(R_0)⇒E` constants `17`, `1/15`, round trip `17/15`; `(CB0)⇒E`; `(CB0)⇏(R_0)`; `E+(R_3)⇏(R_0)`; `(CB1)` rank-2 separation `X=1/8192` vs `ψ>1/4097` | **PROVED-CONDITIONAL** / abstract separations; actual Wilson `(UPT)`, `(CB0)`, `(CB1)` remain **OPEN** |
| 11 | Actual 4D SU(2) Wilson subquartic/log-improved defect bound, `(R_p)`, `(T_p)`, `(UPT)`, `(CB0)/(CB1)`, seed `E`, mass gap | **OPEN**; no breakthrough claim is made |

---

## 1. New Theorem: exact two-parameter cross-weight log norm (`PROVED`)

Let `T f_j=16f_j−f_{j+1}` on `j≥0`, `w^{(b)}_j=16^j/(j+1)^b` (`b∈ℝ`), and `X_{w^{(b)}}={f: sup_j |f_j|/w^{(b)}_j<∞}`. For `b>1` and `c∈ℝ`:
\[
\|T^{-1}\|_{X_{w^{(b)}}\to X_{w^{(c)}}}
=\begin{cases}\zeta(b)/16,& c\le b-1,\\ +\infty,& c>b-1,\end{cases}
\tag{1.1}
\]
with norm attained at `j=0` by `g=w^{(b)}` when `c≤b−1`. For `b≤1`, `T^{-1}` is unbounded from `X_{w^{(b)}}` to `X_{w^{(c)}}` for every `c∈ℝ`.

**Proof.** For `g∈X_{w^{(b)}}`, the canonical inverse is `(T^{-1}g)_j=Σ_{m≥0}16^{-(m+1)}g_{j+m}`, so
\[
\frac{|(T^{-1}g)_j|}{w^{(c)}_j}\le \|g\|_{w^{(b)}}\frac1{16}\sum_{m\ge0}\frac{(j+1)^c}{(j+1+m)^b}
=\|g\|_{w^{(b)}}\frac1{16}n^c S_b(n),\quad n=j+1,
\]
where `S_b(n)=Σ_{k=n}∞k^{-b}`. Put `h_b(n)=n^{b−1}S_b(n)`. For `b>1`, `h_b(1)=ζ(b)`, `h_b(n)↓1/(b−1)`, and `h_b(n)≤ζ(b)` for all `n≥1` (monotonicity via `h_b(n)=Γ(b)^{-1}∫_0∞u^{b-2}e^{-u}φ(u/n)du`, `φ(x)=x/(1−e^{-x})` increasing; or report Theorem 3). If `c≤b−1`, then `n^{c+1−b}≤1`, so `n^c S_b(n)=n^{c+1−b}h_b(n)≤ζ(b)`; equality at `n=1` for `g=w^{(b)}` gives `‖T^{-1}‖≥ζ(b)/16`. If `c>b−1`, `g=w^{(b)}` gives `ρ_j=(16^j/16)Σ_{k=j+1}∞k^{-b}` and `ρ_j/w^{(c)}_j=(1/16)n^c S_b(n)∼(1/16)n^{c+1−b}/(b−1)→∞`. If `b≤1`, at `j=0` the ratio for the compact-support truncations `g^{(M)}_j=w^{(b)}_j 1_{j≤M}`, `‖g^{(M)}‖=1`, is `(1/16)Σ_{m=1}^{M+1}m^{-b}→∞` for every `c` (at `j=0`, `w^{(c)}_0=1`). ∎

**Corollary (report erratum).** Taking `c=α−1` gives exact norm `ζ(α)/16`, not `1/[16(α−1)]`; the latter is only the `n→∞` limit of the row factor `h_α(n)/16`. At `α=2`, `S=1`, `G=w_2`: `(T^{-1}G)_0/w_1(0)=ζ(2)/16=π²/96≈0.102808>0.0625=1/16`; the first two terms give `5/64>1/16`.

**Positive-tower saturation.** In report Proposition 4 (disjoint integer-side orbits `{2^j3^k:j≥0,k≥1}`, `J_k=2k`, `ρ^{J_k}=T^{-1}δ^{J_k}`, `f_N(2^j3^k)=3^{4k}ρ^{J_k}_j 1_{k<N}`), for `b>1`, `N=K+1`:
- defect ratio on support: `3^{4K}δ^{J_K}_j/[16^j3^{4K}/(j+1)^b]=1` exactly;
- at `j=0` (`S=3^K`), residual ratio to `w^{(b−1)}` is `(1/16)Σ_{m=1}^{2K+1}m^{-b}→ζ(b)/16`, so the sharp cross-weight constant is asymptotically saturated in a positive partition tower; defect `w^{(b)}` ratio equals `1` and `b=1` has no residual bound (harmonic divergence). This closes the sharp-constant bookkeeping and confirms positivity does not improve the `ζ(b)/16` loss. `checks.log` D4.

---

## 2. Errata details

**E1 (report Thm 2(1), false bound/norm).** report claims `|(T^{-1}G)(S)|≤‖G‖_{w_α}w_{α−1}(S)/[16(α−1)]` and exact norm `1/[16(α−1)]`. The proof drops the `(1+ℓ)^{-1}` term in `(1+ℓ)^{-1}+1/(α−1)`. At `α=2,j=0`, `(T^{-1}w_2)_0=ζ(2)/16>1/16`; exact norm `ζ(2)/16≈0.102808`. The asymptotic `S→∞` statement `ρ_j/[w_{α−1}]_j→1/[16(α−1)]` and the positive pair `Z_1=e^{w_{α−1}}`, `Z_0=1` with `0≤Tρ≤16(α−1)w_α` remain correct. Correct references: report Thm B(2), report Thm 3(2), report §3.2, and (1.1) above.

**E2 (report §3.3 label/constant).** For the profile `log I_r(S)=(1/16)#\{n<r:S=Q_n\}`, `Q_K=3^{K/p}`, at `Q_K`: `ρ_{N,K}=1/16`, `D_N−D_K=1`, and `Q_K^p x_K=1`. Thus defect-level constant is `C_p^D=1` (residual-level `C_p=1/16`). Calling `(R_p)` residual-level while checking `|D|` and quoting transfer constant `(16+2^p)C_p=16+2^p` mixes conventions; direct defect transfer constant is `C_p^D=1`, while residual-to-defect gives `(16+2^p)/16` from actual residual norm `1/16`. Non-decay at endpoint (`1` and `1/16` constant) is unaffected.

**E3 (report §3.3 integrality condition).** `Q_K=3^{K/p}` is an integer iff `K b/a∈ℤ` for `p=a/b` reduced, i.e. `a|K` (not `b|K`): `p=4` needs `4|K`, `p=3` needs `3|K`, `p=3/2` needs `3|K`. For irrational `p∈(0,4)`, no `K` gives integer `Q_K`; replace `Q_K` by any integer sequence `⌈3^{K/p}⌉` with support on distinct non-doubling sides; `Q_K^p x_K→1` and the endpoint non-decay remains at constant order.

**E4 (report critical-tower domain).** report's repair on `{2^j3^{19m}:j∈ℤ,j≤0}` produces `S<1` for large negative `j` and non-integer sides in general, so it is outside the stated `𝒮⊂[1,∞)` or integer-torus class. On integer sides, the original tower `log I_N(S)=(1/16)1_{S=3^{19m}}` already has `D_N(S)∈{0,1}` (the alleged `−1/16` at `S=3^{19m}/2` is at a non-integer side). On real `S≥1`, truncating each orbit at `j_min(m)=−⌊log_2 3^{19m}⌋` gives `D_N∈{0,1}` on all `S≥1`, `D_N(3^{19t})=1` for `40t<N`, and preserves the unit defect and all `(R_p)`, `p<4`, logarithmic violations (exact checks D1-D2).

**Draft-audit notes (campaign hygiene).** In independent draft inspection: (i) a base-`q` "erratum" using `1/(q^4−q^4/e)` confuses `2^{-c}` with `e^{-c}`; for `w_{1,c}=S^{4-c}` the correct value is `1/(16−2^{4-c})` (`1/8` at `q=2,c=1`; `1/54` at `q=3,c=1`), agreeing with report; (ii) `Fraction(16**j,16)` for `j<0` raises `TypeError` in Python (use `Fraction(1,16**(-j))`); draft checks using it abort before their tower section. These are computation-hygiene notes, not model changes.

---

## 3. Independent replication and bridge audit

- `checks.py` A: finite `T_J` matrices J=0..6, inverse entries `16^{-(l-j+1)}`, weighted row sums geometric for `p=0..3`, linear `(J+1)/16` at `p=4`; power constants; `p=5` forward solution/non-injectivity; spike weight `M=32>16`, `1/4<K_0≤5/16`; `e/16` bracket.
- B: ζ(b) rational brackets `b=2..5`, `h_b(n)` monotone/upper/lower; report two-term counterexample; positive pair inequality `0≤Tw_{a-1}≤16(a−1)w_a` at `S=2^j, j≤14`.
- C: (1.1) pointwise bounds for integer/half-integer `c≤b−1`, `n=1..8`, and divergence `c>b−1`; `b≤1` harmonic block bound.
- D: critical tower `D_N∈{0,1}`, unit defect, `p<4`/log ratios; coexistence Δ tower; logarithmic tower norm identities/saturation.
- F: `(UPT)` bridge constants `17`, `1/15`, `17/15`; `s_max(p)` table; `(CB1)` rank-2 `2x−3x²>1/4097` at `x=1/8192` (margin `4093/274945015808>0`); `(CB0)`/`E+(R_3)` separations; `log2>2/137`.

**Bridge status.** `(UPT)` with uniform KP constants on all coarse tori (both `A_K^W` and `A_K^W+W_{N,K}`) gives residual `(R_0)` constant `C_poly A_0`, defect constant `17 C_poly A_0` (or direct defect `C_poly A_0`), and `E` directly; the numerical round trip is `17/15`. `(CB0)` (two fixed boxes) implies `E` but not `(R_0)`; `(UCA*)`/`(CB1)` likewise do not imply `(UPT)`. Coexistence and logarithmic positive towers show positivity + canonical thermodynamic normalization + exact-RG defect algebra do not imply any `p<4` or `b≤1` bound, so Wilson-specific uniqueness/non-coexistence or a renormalized terminal-action KP class is load-bearing. Actual Wilson remains `OPEN`.

**Credits.** Internal: report/275/276/278/280/281/282; report/246/247/248/249/250; report ledger; report external survey. External claims are cited via report only and are not used as 4D weak-coupling inputs; unlicensed external material is cite-only. No external files copied.

**Reproduce:** `python3 the working archive` → final line `SUMMARY: PASS=865 FAIL=0`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
