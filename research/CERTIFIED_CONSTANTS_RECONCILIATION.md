# Certified constants and truncation errata for toron-Ritz and ℓ²-cascade claims

**One-line summary:** Independent exact/high-precision checks confirm the shared scheme, κ, and toron-Ritz constants, correct two asymptotic/numeric tables whose n=80 truncation changes the rates, and resolve the K=210 671.58-vs-680.32 discrepancy as different Gaussian trial widths a=6/5 vs a=1. All toron constants concern the reduced constant-mode local-chart model; actual 4D SU(2) Wilson targets and the Clay problem remain **OPEN**.

## 1. Verified constants (exact or high precision)

- `c_G=11/(3π²)`, `c_*=17/(3π⁴)`: `γ₂=c_*/c_G²=51/121` exactly (π cancels); `B_L/A_L=17/(11π²)=0.156587283810886…`; `B_L(13)=17 ln13/(3π⁴)=0.149213105997897…`; `ζ(3/2)=2.612375348685488…` (independent Euler-Maclaurin).
- Laurent scheme covariance for `T(u)=u−A−B/u−C/u²−…`, `v=φ(u)=u+c₀+c₁/u+…`: exact series composition on three rational tuples confirms `A'=A`, `B'=B`, `C'=C+B c₀−A c₁`.
- The consumer kernel constant `½min(κ₀,δ₀/8)` is everywhere `≤ min(κ₀/2,3δ₀/16)` for positive κ₀,δ₀ (strict e.g. κ₀=100, δ₀=1 gives 1/16<3/16), so the weaker constant is the safe one.

## 2. Erratum: printed CE-1 growth rate

For `λ_n=1−2^{−n}`, `p_n=n^{−1−α}/ζ(1+α)` (`α=1/2`), `L(V_j)=Σ_{n≥1}2^n p_n(1−λ_n^j)` is exact, but its growth is `Θ(j (log₂j)^{-α})`, not `j/(log j)^{1+α}`. The tail `n>K=⌊log₂j⌋` contributes `Θ(j Σ_{n>K}p_n)=Θ(j K^{-α})`, dominating the `n≤K` block by a factor `K`. At `j=10⁵`, true `L(V_j)=19307.96`; truncating the sum at `n=80` gives the previously printed `10226.76`, omitting the `n>80` tail ≈8550 and producing the spurious bounded `L K^{1+α}/j` sequence 5.11→6.92. The correct scaled value `L K^α/j=0.7869` approaches `1/(αζ)=0.7656`. Divergence `L(V_j)→∞` survives; the repaired CE-1 `R_G=(I−M)V_∞` is unaffected and its deficit satisfies `δ_j K^α=0.7429,0.7500,0.7538` at `j=10³,10⁵,10⁷`.

| j | true `L(V_j)` | truncated n≤80 | true `L K^α/j` |
|---:|---:|---:|---:|
| 10 | 5.6034 | 4.5954 | 1.0213 |
| 100 | 33.8908 | 24.0841 | 0.8736 |
| 1000 | 258.3662 | 162.3750 | 0.8156 |
| 10000 | 2182.6731 | 1253.2071 | 0.7956 |
| 100000 | 19307.9579 | 10226.7642 | 0.7869 |
| 1000000 | 175182.5295 | 86004.3654 | 0.7821 |

## 3. Erratum: truncated CE-2 table

For `c₂(j)=Σ_{n≥2}λ_n^j/(n log² n)`, the tail `n>80` equals `≈1/log80=0.2282` for large j and was omitted from the printed table. Corrected values (sum to `N=2·10⁵` plus `1/log N` Euler-Maclaurin tail):

| j | printed (n≤80) | corrected `c₂(j)` | corrected `c₂ ln ln j` |
|---:|---:|---:|---:|
| 10 | 0.601111 | 0.828992 | 0.6914 |
| 100 | 0.282922 | 0.510803 | 0.7801 |
| 1000 | 0.196744 | 0.424624 | 0.8206 |
| 10000 | 0.151795 | 0.379675 | 0.8430 |
| 100000 | 0.122991 | 0.350871 | 0.8573 |
| 1000000 | 0.102471 | 0.330351 | 0.8674 |

The asymptotic class `Θ(1/log log j)` and divergence conclusion survive; the claimed `c₂ ln ln j≈0.3` does not (true values tend to 1).

## 4. K=210/238 toron-Ritz constants and apparent conflict

Exact rational comparison of stored certified Ritz brackets against `δ=e^{1/8192}−1` (bracket `122077/10⁹<δ<122078/10⁹`, width `1.223×10⁻³⁶`) gives:

| certificate | `B_lb/δ_ub` | certified `log(B/δ)` | consequence |
|---|---:|---:|---|
| K=210, a=6/5, β=1 | 671.583488 | >6.509 | added-potential allowance `Ω>6.509` |
| K=238, a=6/5, β=1 | 684.827802 | >6.528 | allowance `Ω>6.528`; odd O28 adds `13.244314δ`, ground `7.563729δ` |
| K=210, a=1, β=1 | 680.315562 | 6.522557 | allowance `Ω>6.5225`; `λ₁=4.8049669<log(1/δ)=9.0108523` |
| K=210, a=1, β=883/10000 | 1.002394 | >0 | certified (B°) failure for all β≥883/10000 in the local-chart model |
| K=210, a=1, β=11/125 | 0.989567 | <0 | no failure certificate at β=0.088 |

The apparent K=210 conflict between 671.583488 and 680.315562 is a normalization difference: different Gaussian trial widths (`a=6/5` vs `a=1`) and finite Ritz spaces. Both are valid lower bounds on the same local-model trace; certified ordering is 671.583488 < 680.315562 < 684.827802. Consumers should always record `(K,a,β)`. One artifact-path defect was noted: the K=210/238 certificate JSON listed by its source report is absent from that report's directory; an identical-content copy at the workspace root matches the printed brackets, so no numerical value changes. Full 210×210 Sylvester inertia was not re-run; the arithmetic re-certification is conditional on the stored certified brackets.

## 5. Reproducibility and scope

Pure Python 3 stdlib script `cert_constants.py` runs 46 checks with 0 failures (`cert_constants.log`), including a corruption check rejecting `γ₂=51/122`, exact rational fixed-point exponential bounds, and bracket/log consistency checks; outputs `constants_table.csv` and `conflicts.json`. All statements above are exact algebra, certified arithmetic on the reduced model, or labeled numerical correction; actual 4D SU(2) Wilson `(B_tun)/(B°)/E` and the Clay mass gap remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
