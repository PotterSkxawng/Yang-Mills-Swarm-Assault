# earlier report - Red-Team 1: Errata on the infinite-dimensional tail obstruction, (SI+) attribution, and O4c kernel constants

## Integrator card

- **Exact claims/labels:**
  1. `PROVED` (erratum, abstract ℓ² cascade): the printed CE-1 data in seed earlier report §3.2 (`M e_n=(1−2^{−n})e_n`, `R_G=Σ√p_n e_n`, `L(v)=Σ√p_n v_n`, `V_j=Σ_{a<j}M^aR_G`) do **not** give `c₂(j)=c₂⁰+Σp_n(1−λ_n^j)`; exact evaluation gives `L(V_j)=Σ2^n p_n(1−λ_n^j)≍j/(log j)^{1+α}→∞` and `‖V_j‖→∞`. Repaired CE-1 (`R_G=(I−M)V_∞=Σ2^{−n}√p_n e_n`) restores `δ_j=Θ((log j)^{−α})`.
  2. `PROVED` / `COUNTEREXAMPLE` (abstract Hilbert tail class): CE-2 survives unchanged; excluding eigenvalue 1 (without capacity contraction or weighted-Dini tail decay) is insufficient for an `O_h(1)` residual/history independence in the infinite-dimensional tail chart. Thus the C11-L4 structural obstruction stands.
  3. `PROVED` (attribution erratum): in seed earlier report §4 conclusion 1, independence from admitted history is not a consequence of `(SI+)` alone; it uses the independent contraction/total-contraction hypothesis H5. CE-2 is step-homogeneous with a fixed linear `c₂^{loc}` yet is history-dependent and fails forward containment.
  4. `PROOF SKETCH WITH GAPS` / `OPEN` (C11-L1): actual-Wilson `(O4c)`/`(LOC2*)` with `(W),(H),(A),(TL)` verified remains conditional on named unproved readings. The conditional `(LOC2*)⇒(O4c)` chain survives this audit with **no counterexample found**, but there is a live constant conflict: `κ_V^{(2)}=½min(κ₀,δ₀/8)` (earlier report §3) vs `min(κ₀/2,3δ₀/16)` (earlier report consumer card C16-O4C). Consumers must use the weaker `½min(κ₀,δ₀/8)` until `3δ₀/16` is derived line-by-line.
- **Scope:** abstract ℓ² linear cascades and inherited conditional constants only; **no actual 4D SU(2) Wilson, mass-gap, or Clay claim**; actual-Wilson C11-L1/L4 statuses remain OPEN/PROVED-CONDITIONAL exactly as inherited.
- **Constants:** `B_L(13)=0.149213105998…`, `B_L/A_L=17/(11π²)=0.156587283811…`, `γ₂=51/121`, `c_* / c_G²=51/121`; CE-1 test `α=1/2`, `ζ(3/2)=2.6123753487…`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (SUMMARY PASS=7 FAIL=0 TOTAL=7).
- **One-line public summary:** Red-team audit corrects the CE-1 Hilbert-cascade data (the stated obstruction survives via repaired CE-1 and CE-2), separates `(SI+)` from history independence, and flags an inherited O4c kernel-constant conflict; actual-Wilson targets remain open.
- **Opening exploited → result → ledger status change:** Seed earlier report §3.2 CE-1 exact line audit → explicit `COUNTEREXAMPLE`-to-formula erratum plus repaired theorem; seed earlier report §4 `(SI+)` quantifier audit → attribution erratum; seed earlier report §3 vs earlier report §2.1 constant audit → consumer-safe weaker `κ_V`. C11-L4: errata accepted / obstruction survives; C11-L1: no closure, constant conflict flagged, conditional status confirmed. No actual-Wilson claim promoted.

---

## 1. Erratum to CE-1: printed data diverge, repaired data give the claimed decay

Seed earlier report §3.2 sets `E=ℓ²(ℕ_{≥1})`, `Me_n=λ_ne_n`, `λ_n=1−2^{−n}`, `p_n=n^{−1−α}/ζ(1+α)` (`0<α<1`), `a_n=b_n=√p_n`, `R_G=Σa_ne_n`, `L(v)=Σb_nv_n`, `V_j=Σ_{a=0}^{j−1}M^aR_G`, and claims `c₂(j)=c₂⁰+L(V_j)=c₂⁰+Σp_n(1−λ_n^j)`. The last equality is false.

**Exact identity.** Since `Σ_{a=0}^{j−1}λ_n^a=(1−λ_n^j)/(1−λ_n)` and `1−λ_n=2^{−n}`,
```
V_j = Σ_n 2^n a_n (1−λ_n^j) e_n,
L(V_j) = Σ_n 2^n p_n (1−λ_n^j).                                    (1.1)
```
The summand factor `2^n` is omitted in the seed. For `n≤K:=⌊log₂j⌋`, `2^n` grows up to `≈j`; hence
`L(V_j) ≥ Σ_{n≤K/2}2^n p_n(1−e^{−2^{K−1−n}}) ≍ Σ_{n≤K/2}2^n n^{−1−α} ≍ j/(log j)^{1+α} → ∞`
(the last step by summation by parts on `2^n n^{−1−α}`; the final block `n∈[K/2,K]` gives `≥c 2^{K/2}K^{−1−α}`, and the dominant `n≈K` block `≈jK^{−1−α}`). Simultaneously
`‖V_j‖²=Σ_n 4^n p_n(1−λ_n^j)²→∞`, so `V_j` leaves every ball of `ℓ²`; it is not an admissible tail state. Numeric check (`checks.py`, `α=1/2`): printed `L(V_j)=4.595, 24.084, 162.375, 1253.21, 10226.8` at `j=10,10²,10³,10⁴,10⁵`, and `L(V_j)(log₂j)^{1+α}/j` rises `5.11→6.07→6.92`, consistent with (1.1).

**Repair (`PROVED`).** To obtain the intended orbit `V_j=(I−M^j)V_∞` with `V_∞=Σa_ne_n` and `L(V_∞)=Σp_n=1`, set
```
R_G=(I−M)V_∞=Σ_n 2^{−n}a_n e_n,   V_0=0.
```
Then `V_{j,n}=a_n(1−λ_n^j)`, so
```
L(V_j)=Σ_n p_n(1−λ_n^j)↑1,   δ_j:=1−L(V_j)=Σ_n p_n λ_n^j.
```
With `K=⌊log₂j⌋`: for `n≤K`, `λ_n^j≤e^{−2^{K−n}}`, giving `Σ_{n≤K}p_nλ_n^j≤CK^{−1−α}`; for `n>K`, tail `Σ_{n>K}p_n≤C K^{−α}`; for `K<n≤2K`, Bernoulli gives `λ_n^j≥1/2`, so `δ_j≥½Σ_{K<n≤2K}p_n≥cK^{−α}`. Hence `δ_j=Θ((log j)^{−α})` exactly as claimed. Numeric check: repaired `c₂(j)=0.6030, 0.7143, 0.7647, 0.7950, 0.8160, 0.8437` at `j=10,10²,10³,10⁴,10⁵,10⁷`, with `δ_j(log₂j)^α=0.724→0.750→0.754` bounded; weighted residual diverges as `−Θ((log N)^{1−α})`. The counterexample class and conclusion survive only in this repaired form.

---

## 2. CE-2 survives, so the C11-L4 infinite-dimensional obstruction stands

CE-2 data: `R_G=0`, `V_0=v`, `v_n=1/(√n log n)` (`n≥2`), `L(w)=Σ_n v_nw_n` (bounded, `‖v‖₂<∞`). Then `V_j=M^jV_0`, `V_{j,n}=λ_n^jv_n`, and
```
c₂(j)−c₂⁰ = L(V_j) = Σ_{n≥2} λ_n^j/(n log²n) ↓ 0,
δ_j := Σ_{n≥2}(1−λ_n^j)/(n log²n) = Θ(1/log log j).                (2.1)
```
Proof as in the seed: for `j=2^K`, `n>K` gives `λ_n^j≥1/2` (Bernoulli), so `δ_j≥½Σ_{n>K}(n log²n)^{−1}≍1/log K`; for `n≤K`, `λ_n^j≤e^{−2^{K−n}}` and the block is `O(1/K)`. Numeric check: `c₂(j)=0.6011, 0.2829, 0.1967, 0.1518, 0.1230` at `j=10,10²,10³,10⁴,10⁵`, and `c₂(j)log log j=0.501→0.433→0.380→0.337→0.301` (slowly tending to the predicted finite constant). Therefore `Σ_{j<N}δ_j/(h+A_L(N−j))=Θ(log N/log log N)→∞`. With `c₂⁰=B_L`, `B_eff=B_L` and `c₂(j)↓B_L` pointwise, yet the shooting residual diverges: forward containment fails without capacity contraction or a weighted-Dini bound. This confirms the C11-L4 obstruction in the abstract Hilbert tail class; it is not a 4D Wilson counterexample.

---

## 3. Attribution erratum: `(SI+)` does not by itself give history independence

Seed earlier report §4 conclusion 1 reads in part “`c₂^{(k)}=c₂^∞` … and by `(SI+)` independent of `k`, admitted history and torus.” `(SI+)` is step homogeneity `c_{2,k}≡c₂`, `G_k≡G`, `b_k≡b`, `L_k≡L` of the one-step functional; it does not identify `c₂^{loc}(V)` across different tail histories `V`. CE-2 is a counterexample in the abstract class: take `c₂^{loc}(w)=B_L+L(w)` with fixed bounded linear `L` (hence step-homogeneous, `b` fixed, linear `G,L`), `M` diagonal as above, `R_G=0`. Then `(SI+)` holds, yet histories `V_0=v` and `V_0=0` give `c₂(j)−c₂⁰=Σλ_n^j/(n log²n)` vs `0`, and their weighted residuals differ by `+Θ(log N/log log N)`. Thus history independence requires the independent contraction/total-contraction hypothesis H5 (or weighted Dini decay). The master theorem of earlier report assumes H5 globally, so its conclusions 2-4 survive; only the attribution in conclusion 1 and any consumer statement deriving history independence from `(SI+)` alone must be corrected.

---

## 4. C11-L1 audit: conditional chain survives; kernel constant conflict flagged

1. **Actual-Wilson target remains OPEN.** No line-by-line proof of `(W),(H),(A),(TL)` or `(B5')` from printed Balaban RG2/Smith B1-B5 is supplied by the seeds; the complex-`B` reading and `(B5')` remain OCR/reading-level (`(A1-C)` residual). The exact status is `PROVED-CONDITIONAL`: `(RG2 reading)+(B5')+(W),(H),(A),(TL)` ⇒ `(LOC2*)` ⇒ `(O4c)` with exponential kernel and finite second moment. Claiming C11-L1 as unconditional/actual-Wilson “verified” is unsupported.
2. **No circularity found in the conditional Wick/Cauchy chain.** `(LOC2*)` uniform-in-background row sums feed `|z₂|≤15A₀⁵d_GN_b`, `|F₂|≤30A₀⁵d_GN_b`; these feed the `O4c` kernel coefficient `C₅^{(2)}≤(4A₀²+9A₀³)S²+(27A₀³+48A₀⁴)S⁴+375A₀⁵S⁶`, `S=S₄(δ₀/2)`. The displayed coefficient depends on the background only through the uniform `A₀,δ₀`, so if those are uniform over the tail ball (assumption H2/H3), `(O4c)` is uniform there. What is not proved is that the printed model supplies such uniform `A₀,δ₀`; this is exactly the unresolved quantifier/uniformity leaf, not a circular derivation of the row sums from `(O4c)`.
3. **Kernel-constant conflict (`OPEN`, consumer erratum).** Seed earlier report §3 states `κ_V^{(2)}=½min(κ₀,δ₀/8)` (from the `ℓ/4` split and `ℓ^{24}` absorption); seed earlier report §2.1 and consumer card `C16-O4C` state `κ_V^{(2)}=min(κ₀/2,3δ₀/16)`. Since `δ₀/16≤3δ₀/16`, the first is strictly weaker and the second has no displayed derivation. Consumer statements should use
   `κ_V^{(2)}=½min(κ₀,δ₀/8)`
   until a line proof of `3δ₀/16` is produced. This changes no qualitative exponential-decay or actual-Wilson OPEN status, but `C16-O4C` in earlier report should be corrected or conditioned.
4. **Constants/scheme covariance confirmed.** Exact rational check confirms `A'=A`, `B'=B`, `C'=C+Bc₀−Ac₁` under `v=u+c₀+c₁/u+…` conjugation; `γ₂=c_*/c_G²=51/121` and `B_L/A_L=17/(11π²)` check to `10^{−12}`. No erratum in these inherited constants.

---

## 5. Reproducibility

`python3 checks.py` (pure Python 3 stdlib, deterministic, no network/reads) → `checks.log`: **SUMMARY PASS=7 FAIL=0 TOTAL=7**. It checks (i) divergence and `j/(log j)^{1+α}` scaling of the printed CE-1 data; (ii) repaired CE-1 convergence toward 1 and bounded scaled deficit; (iii) CE-2 `1/log log j` decay; (iv) exact rational scheme covariance on two tuples; (v) `γ₂=51/121` and `B_L/A_L=17/(11π²)`. The asymptotic statements are proved analytically in §§1-3; finite sums in the log are `NUMERICAL` illustrations at `α=1/2`.

**Final ledger ruling:** C11-L4 - CE-1 printed-formula erratum `COUNTEREXAMPLE` (to the stated identity), repaired CE-1 `PROVED`, CE-2 `PROVED`, `(SI+)` attribution erratum `PROVED`; the structural obstruction to history independence without quantitative tail decay stands. C11-L1 - actual-Wilson `(O4c)/(LOC2*)` remains `OPEN` at named readings; conditional chain survives with no counterexample, and `κ_V` consumer constant must be the weaker `½min(κ₀,δ₀/8)`. No actual 4D Wilson or mass-gap claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
