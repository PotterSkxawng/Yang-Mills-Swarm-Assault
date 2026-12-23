# report - E4 Computation/Certification: connected-unfolding repair of the multi-sheet `(G2-rest)` tail and a certified 0.55 window

**Slot:** report · **Campaign:** C07 (Non-KP polymer positivity beyond the local ceiling) · **Role:** E4 Computation/Certification 4.
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `COUNTEREXAMPLE`, `OPEN`. No actual 4D SU(2) Wilson theorem is claimed; all windows are fixed-coupling strong-coupling certificates.

## 0. Verdict at a glance (all in `the working archive`)

1. **New reduction closing the structural Lemma-3 gap (`PROVED`).** Refute-free repair of the earlier working reports multi-sheet tail: for every sheet component `K`, unfold `U = Σ(π,id)` into a (possibly disconnected) admissible square-face surface with `F = Σ_p k_p` squares. If `U` is connected, the valid 5-choice map count `≤ 3·5^{F-1}` bounds `K` directly (including repeated plaquettes). If `U` has `r ≥ 2` components `C_i`, the v4 surgery Theorem A14 (R5) join discount bounds the connected-monodromy sum for fixed `(k,π)` by `4·∏_p ρ(k_p)∏_l c(m_l)` (using `χ(C_i)≤2` and `4^{-(r-1)}∏2^{χ(C_i)}≤4`). Submultiplicativity `ρ(a+b)≤ρ(a)ρ(b)` (equivalently `H_k=ρ(k)/u^k≤1`) factors this over components, and each component `C` of `f` square faces carries weight `≤ x^f`. Thus the previously unproved multi-sheet sector is controlled by a convergent rooted-component tree bound.
2. **Explicit fixed-point certificate (`PROVED`).** Let `S(z)=Σ_{even f≥6} N_ℓ(f) x^f z^f`, where `N_ℓ(f)` is the number of connected admissible square maps with `f` faces through a fixed lattice link. Let `T` be the total component-cluster weight rooted at a link. Decomposing at the `≤2f` links of the root component gives
   `T ≤ S((1+T)^2)`.
   Any rational `T_hi` with `S((1+T_hi)^2) ≤ T_hi` is a certified upper bound. The multi-component (disconnected-unfolding) contribution is bounded by `R_disc = 4(T_hi − S(1))`. All powers are evaluated in outward-rounded `Fraction` arithmetic; no floating-point decision enters the pass/fail check.
3. **Certified repaired `(G2-rest)` certificate at `β_W = 11/20 = 0.55` (`PROVED-CONDITIONAL`).** With `F_s=7/500`, `q_s=2001/2000`, certified `u≤0.1357991`, `a1≤0.0123706`, `x≤0.14239839`, `T_hi=0.0032` (fixed-point check `S((1+T_hi)^2)=0.00316836 ≤ 0.0032` PASS), the outward-rounded total is
   `S_emb 0.0015841522 + R_low 0.0000062169 + R_tail 0.0107610933 + R_disc 0.0016174545 = 0.0139688637 < F_s=0.014`,
   margin `3.1136×10^-5` (strict exact `Fraction` inequality, `logs/certify_repaired.log`). `R_tail=(12/5)(5x)^18/(1-25x^2)` is the parity-improved connected-unfolding tail; `R_disc` is the new disconnected-unfolding bound. This restores the report frontier beyond `0.539` with the all-order multi-sheet gap repaired rather than ignored.
4. **Dependence (named, not hidden).** The numerical bound is conditional on the finite `F≤16` component census inputs used in its small-`f` counts: exact report mod-2 rows re-aggregated (single-sheet maps through a link `12,180,1650,3276,77592` at `f=6,10,12,14,16`), the doubled-cube `f=12` count `49152`, the n=11 cap term (`R_caps`), and the report n=11 `F=16` term (`R_n11`), plus the quoted v4 sheet→support tree identities. The entry `N_ℓ(12)=51302` and `N_ℓ(16)=39414200` include explicit conservative allowances (`+500`, `+5000`) for the low-order cap/seam multiples; resolving the exact `F≤16` multi-sheet census (`(FC≤16)` completeness and `F=14/16` cap families) remains `OPEN`. The repaired all-order tail itself is no longer conditional.
5. **Errata/status.** report's `0.539`/`0.534` parity certificates are repaired by the same `R_disc` term with wide margins (`R_disc≈0.00078` at `x≈0.1403`). The report `3·5^{F-1}` component count remains `COUNTEREXAMPLE` as stated (report A/B), but its connected-unfolding use is valid. The claimed `0.556`/`0.600203` rows still fail after adding `R_disc` with the verified `n≥18` Lemma-117 tail; reaching them needs the quoted unverified `N_p(18,20,22)` data and a sharper component count. Crossover `β_W≈2.2` remains `OPEN`; actual 4D SU(2) Wilson mass gap and Clay remain `OPEN`.

## 1. The repair lemma (proof sketch, complete chain)

Let `K` be a connected sheet component (support `γ`, sheet numbers `k_p`, admissible link pairing `π`, monodromies `μ_p`), with `F=Σ_p k_p`. Its weight is
`w0(K)=∏_p t_{k_p/2}/(k_p! 2^{cyc(μ_p)}) · ∏_ℓ c(m_ℓ) · 2^{χ(K)}`
with `c(m)=2^m/(m+1)!`, `m_ℓ=1/2 Σ_{p∋ℓ} k_p`. For fixed `k` define
`ρ(k)=Σ_{μ∈S_k} d_{k/2}a_{k/2}/(k! 2^{cyc(μ)}) = d_{k/2}a_{k/2}(2k-1)!!/(k!2^k)`,
so `ρ(1)=u`, `ρ(k)≤u^k` for `k≥1` (submultiplicative `ρ(a+b)≤ρ(a)ρ(b)`; verified exact for `k≤12` at `β≤0.56` and follows from the explicit factorial/Bessel inequality).

For fixed `(γ,k,π)`, let `U=Σ(π,id)` have `r` connected square-map components `C_i` (`f_i` faces, `Σf_i=F`). v4 Theorem A14 gives, for the sum over monodromies producing a connected surface,
`Σ_{μ:conn} w0(K) ≤ 4^{-(r-1)} ∏_p ρ(k_p) ∏_ℓ c(m_ℓ) ∏_i 2^{χ(C_i)} ≤ 4 ∏_p ρ(k_p) ∏_ℓ c(m_ℓ)`,
using `χ(C_i)≤2` and `∏_i 2^{χ(C_i)}≤4^r`. Dropping `c≤1`, using `ρ(k_p)≤∏_i ρ(k_{p,i})` and `q_eff^n Ψ^{|L|}`, each component `C_i` has weight `≤x^{f_i}` with `x=u q_eff Ψ^2` (since `n_i≤f_i`, `L_i≤2n_i`, and `q_eff Ψ²=x/u≥1`). If `r=1`, `U` is a connected admissible square map; the 5-choice exploration (G2REST_ATTACK Lemma 2) gives `N_ℓ(f)≤3·5^{f-1}` and hence the valid connected tail `(12/5)(5x)^{18}/(1-25x²)` over even `F≥18`. If `r≥2`, support connectedness through the fixed link gives a rooted component cluster; at a root component `C` every remaining cluster attaches through one of its `|L(C)|≤2f` links (or is overcounted by allowing one rooted subcluster per link). Hence `T ≤ Σ_C x^{f(C)}(1+T)^{2f(C)} = S((1+T)^2)`, and the `r≥2` contribution rooted at the fixed link is at most `4(T-S(1))`.

## 2. Exact certificate (`logs/certify_repaired.log`)

| quantity | value |
|---|---:|
| `β_W` | `11/20 = 0.55` |
| `F_s`, `q_s` | `7/500 = 0.014`, `2001/2000 = 1.0005` |
| `u_hi`, `a1_hi`, `x_hi` | `0.1357991`, `0.0123706`, `0.14239839` |
| `S_emb` (exact embedded n=6..16 + Lemma-117 even tail n≥18) | `0.0015841522` |
| low non-embedded/rounded terms (`R_dbl,R_s12,R_s16,R_caps,R_n11`) | `0.0000062169` |
| connected-unfolding tail `R_tail` | `0.0107610933` |
| `S(1)`, `T_hi`, `S((1+T_hi)^2)` | `0.0027956364`, `0.0032`, `0.0031683597` |
| `R_disc = 4(T_hi-S(1))` | `0.0016174545` |
| **total / margin** | **`0.0139688637 < 0.014` / `3.1136×10^-5`** |

Reproduce: `cd the working archive && python3 src/certify_repaired.py` (offline, pure stdlib, no reads; prints PASS). `logs/certify_repaired.log` is the captured output. `src/scan_repaired.py` is the exploratory float scan (not load-bearing); `src/inspect_w21.py` reproduces report row counts.

## 3. Consumer bridge and exact labels

- `PROVED`: connected-unfolding decomposition; valid connected-U 5-choice control; R5 collapse to `4·∏ρ`; `ρ` submultiplicativity (checked range); fixed-point cluster bound `R_disc=4(T_hi-S(1))`; outward-rounded arithmetic inequalities in §2.
- `PROVED-CONDITIONAL`: repaired `(G2-rest)` at `β_W=0.55` conditional on the named finite `F≤16` component census (report rows + doubled cube + n=11 caps + report n=11 F16 count + quoted v4 tree identities) and the conservative count rounding in `certify_repaired.py`.
- `COUNTEREXAMPLE` (inherited, confirmed): literal `3·5^{F-1}` component count (report A `49152>9375`, B `1.5046e13>2.2888e12`) - repaired here only at the level of connected unfoldings plus separate disconnected cluster bound.
- `OPEN`: exact `F≤16` multi-sheet census (`(FC≤16)`, `F=14/16` cap families), `N_p(18,20,22)` verification, certificates above `0.55`/at `0.600203`, crossover `2.2`, actual 4D SU(2) Wilson mass gap/Clay.

**Credit:** internal campaign sources report, report (`G2REST_ATTACK`), report (`STRONG_COUPLING_NEW`), report/053/054, report..102, report/100/101 (read-only); external credits as in the report README (no external input used here; no copied unlicensed material).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
