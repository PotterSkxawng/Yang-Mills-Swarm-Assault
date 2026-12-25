# Boundary cases for the direct X_avg/BL architecture: collective hidden-island saturation and optimized multi-wall quotients

## Integrator card

- **Exact claims / labels:**
  1. **PROVED (exact):** multi-link hidden-island criterion. If one fair hidden bit `Z` is shared by `m` distinct coarse links (each coarse link equals `Z`, all other coarse links are independent), with common cube set `I = ∩_e T(e)`, then the sector-covering quotient is `C_sec = n'·(1/|I|)Σ_{x∈I} ρ^{D_x}` with `D_x = min_{e∈S} d_x(e)`; saturation `C_sec = n'` for all `ρ∈[0,1)` holds iff every common cube has a depth-0 cut link.
  2. **COUNTEREXAMPLE (exact enumeration, v7 coarse-law class):** saturation is not pairwise. In `d=2, n'=4, L=4` (and `L=5`), the 3-link island `e1=((0,0),0), e2=((0,0),1), e3=((0,1),0)` has `|I|=8`, depth histogram `{0:8}`, hence `C_sec=4` for all `ρ`; yet the pair `{e1,e2}` is the corner island `{0:15,1:1}` with `C_sec=(15+ρ)/4<4` (`31/8` at `ρ=1/2`).
  3. **PROVED (exact):** `n'=4` interior-capacity threshold. Every cube interior `{x+1,x+2}^d` contains at most `d` coarse paths (exactly one even-base vertex, with `d` outgoing paths). Hence every hidden-island set of `m≥d+1` distinct links with nonempty common intersection automatically saturates `C_sec=n'` for all `ρ`; `m≤d` can fail (corner pair `m=2,d=2`). Verified `d=2,3`.
  4. **PROVED algebra + NUMERICAL:** optimized multi-wall quotient. For the cyclic-Ising ladder `J_c=0`, `J_h→∞` `k`-wall sector, with `A=(1/m)Σ_j P_j` (window pair `{j,j+1}` conditioning on active groups with minimal wall count `k`, zero on inactive) and `E'_4(f)=(m²/4)⟨f,(I−A)f⟩`, the optimized constant is `C_A^{(k)}=(4/m²)/(1−λ_max(A|_{\perp 1}))`. Exact small cases: `k=2,m=4: λ=1/3, C_A=3/8`; `k=2,m=6: λ=13/18, C_A=2/5`; `k=4,m=4: λ=0, C_A=1/4`; `k=4,m=5: λ=0, C_A=4/25`; `k=4,m=6: λ=5/18, C_A=2/13`.
  5. **NUMERICAL sharpening of the multi-wall frontier:** for `k=2` the Fourier test attains the optimized `C_A` exactly (`.37500,.37606,.40000,.43388,.47295` at `M=8..16`). For `k=4,6` the Fourier test is strictly suboptimal (`M=16,k=4`: optimized `0.12562` vs Fourier `0.10099`; `k=6`: `0.07895` vs `0.06522`). Optimized `C_A^{(4)}` does not decay to 0 on `m=4..12`: `0.25, 0.16, 0.15385, 0.13287, 0.12562, 0.115, 0.11649, 0.1203, 0.1255` with `(1−λ_max)m²≈32-35`, suggesting a finite positive limit near `≈0.12`; `k=6` gives `0.111, 0.0816, 0.07895, 0.071, 0.066, 0.062, 0.059` (`m=6..12`), decreasing without linear growth. The two-wall sector remains the only tested sector with linear-in-`M` growth; exact `k≥4` asymptotic is `OPEN`.
  6. **PROVED exact Fractions (robustness):** the linear-hidden scalar identity `K=λA` on `W=span{h_k−E[h_k|v]}` extends beyond prior `L≤4` cases to `L=5, n'<2L`: `(L=5,n'=2,q=2): λ=500/91`; `(5,4,2): 19375/7381`; `(5,8,2): 124095625/96855122`; `(5,4,3): 1875/682`. Boundary `n'=2L` (`L=2,n'=4`) gives `K=A, λ=1` (`C_A=1`), outside the `h_{n'}/L` formula domain.
  7. **Actual-Wilson scope:** actual 4D SU(2) Wilson `(LD)` (`r≥1`), `(SC)`, `(X_avg)`, `(BL)`, `(H2)`, mass gap remain `OPEN`; no actual-Wilson proof or counterexample is claimed.
- **Scope:** exact finite geometry/arithmetic and constrained non-Wilson coarse/ladder model classes; power-iteration eigenvalues are floating `NUMERICAL` (small cases exact rationals).
- **Constants:** triple island `NI=8`, `C_sec=4`; corner pair `C_sec=(15+ρ)/4`; exact optimized `k=4,m=6: 2/13`; `k=4,m=4: 1/4`; `k=4,m=5: 4/25`; `k=2,m=6: 2/5`; `k=2,m=8: 0.47295`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (23 PASS / 0 FAIL, pure stdlib exact Fractions plus deterministic power iteration), `multi_spectral.py`, `multi_spectral.log`, `explore.py`, `explore_islands.py`.
- **One-line public summary:** Hidden-island saturation can be collective rather than pairwise (and is automatic for `n'=4` islands with `≥d+1` links), while optimizing the multi-wall quotient shows the `k=4,6` Fourier decay is a test-function artifact and the `k=4` optimized quotient appears bounded near `0.12`.
- **Opening exploited:** multi-link hidden-island boundary cases left by the prior corner/collinear audit; the prior multi-wall Fourier table and its explicit `OPEN` optimized `C_A^{(k)}` question; the linear-hidden trial-subspace certificate.
- **Ledger item moved:** `C08-L5` (direct `X_avg/BL` via `(LD)+(SC)`, hidden-holonomy pinning, low-D/multi-wall frontiers). Status change: hidden-island saturation characterized and shown collective with automatic `m≥d+1` threshold; multi-wall frontier sharpened/corrected (Fourier suboptimal for `k≥4`; optimized `k=4` bounded away from 0 numerically, not decaying; two-wall still unique linear-growth sector); linear-hidden robustness extended. Actual-Wilson status unchanged (`OPEN`).

---

## 1. Multi-link hidden-island theorem (claims 1-3)

Let `S` be `m` distinct coarse links with a single fair hidden bit `Z` shared by all of them: the coarse fields on `S` are all `Z` and all other coarse links are independent. Let `T(x)` be the cube-link incidence, `d_x(e)` the v7 base-in-cube depth (`0` on cut links), `I=∩_{e∈S}T(e)`, and `D_x=min_{e∈S} d_x(e)`.

**Lemma 1 (exact quotient).** If `I≠∅`, then for every `ρ∈[0,1)`,
\[
C_{\rm sec}(\rho)=\frac{n'}{|I|}\sum_{x\in I}\rho^{D_x}.
\]
*Proof.* `F=Z` has conditional variance `1` given the exterior iff all `m` links carrying `Z` lie in `T(x)`; if `T(x)` contains a proper nonempty subset of `S`, some link of `S` lies outside `T(x)` and reveals `Z`, so `g_x=0`. On `x∈I`, the nested shell projections `P_{x,r}` reveal `Z` at the first shell `r` containing any link of `S`, i.e. at `r=D_x`; hence `||Δ_{x,D_x}F||²=1`, all other increments vanish. Summing `ρ^r||Δ_{x,r}F||²` over `x,r` gives `Σ_{x∈I} ρ^{D_x}=Σ_x||g_x||²·(mean ρ^D)`, and `(SC)` at the worst component gives `C_sec = n' Σ_{x∈I}ρ^{D_x}/|I|`. ∎

**Consequences.** `C_sec=n'` for all `ρ` iff `D_x=0` for every `x∈I`. This is a collective condition on `S`; it does not require any pair to saturate. Exact enumeration at `n'=4` gives:

| configuration (d=2, n'=4, L=4 or 5) | `|I|` | depth histogram | `C_sec(ρ=1/2)` |
|---|---:|---|---:|
| pair `e1=((0,0),0), e2=((0,0),1)` (corner) | 16 | `{0:15,1:1}` | `31/8<4` |
| pair `e1, e3=((0,1),0)` | 10 | `{0:10}` | 4 |
| pair `e2, e3` | 12 | `{0:12}` | 4 |
| triple `e1,e2,e3` | 8 | `{0:8}` | **4** |

Thus the triple saturates `C_sec=4` for every `ρ∈[0,1)` even though its pair `{e1,e2}` is strictly unsaturated; pairwise-cut criteria are false.

**Theorem 2 (interior capacity, `n'=4`).** For any `d` and even torus side `M`, the interior `{x+1,x+2}^d` of a side-4 cube contains at most `d` v7 coarse paths. Indeed, in each coordinate interval of length 2 there is exactly one even residue, so exactly one fine vertex of the interior has all coordinates even; only coarse paths whose base `2u` is that vertex and direction is one of the `d` axes can have both fine bases in the interior. Consequently, if `|S|≥d+1` distinct links and `I≠∅`, no `x∈I` can have `D_x≥1` (all `m` paths would have to fit in the interior, which holds at most `d`), so `D_x=0` for all `x∈I` and `C_sec=n'` for every `ρ`. Sharpness: `|S|≤d` can fail (corner pair `m=2,d=2`; `d=4` permits 2-4-link unsaturated islands). Exact `d=2,3` capacity checks pass in `checks.py` §A.

## 2. Optimized multi-wall quotient (claims 4-5)

In the cyclic-Ising ladder (`M=2m` fine rows alternating visible `v_j` and hidden `h_j`, `n'=4`, `J_c=0`, `J_h→∞` `k`-wall sector), `f` depends on hidden spins only. Each of the `M=2m` windows contains a consecutive hidden pair `{j,j+1}` (each pair twice), and the `J_h→∞` conditional expectation projects at pair `j` onto averages over active outside keys (minimal total wall count `k`), vanishing on inactive keys. With `P_j` that self-adjoint projection on functions over the `H_s=2 C(m,k)` `k`-wall masks and `A=(1/m)Σ_j P_j`,
\[
E'_4(f)=\frac{m^2}{4}\langle f,(I-A)f\rangle,\qquad
C_A^{(k)}=\sup_{f\perp 1}\frac{\mathrm{Var}(f)}{E'_4(f)}
=\frac{4/m^2}{1-\lambda_{\max}(A|_{\perp 1})}.
\]
The identity is exact algebra; `checks.py` verifies `k=2` values match the prior Fourier table to 5 decimals and exact rational small cases (`λ=1/3,13/18,0,0,5/18`). Power iteration is deterministic (residual `<6e-8` at reported points); values are `NUMERICAL`.

| `M=2m` | `k=2` optimized (=Fourier) | `k=4` Fourier | `k=4` optimized | `k=6` optimized |
|---:|---:|---:|---:|---:|
| 8 | 0.3750 | 0.2500 | 0.2500 | - |
| 10 | 0.3761 | 0.1600 | 0.1600 | - |
| 12 | 0.4000 | 0.1250 | 0.15385 | 0.1111 |
| 14 | 0.4339 | 0.1094 | 0.13287 | 0.0816 |
| 16 | 0.4730 | 0.1010 | 0.12562 | 0.07895 |
| 18 | 0.515 (spectral) | - | 0.115 | 0.071 |
| 20 | 0.559 (spectral) | - | 0.11649 | 0.066 |
| 22 | - | - | 0.1203 | 0.062 |
| 24 | - | - | 0.1255 | 0.059 |

For `k=4`, `(1−λ_max)m²` stays in `32-35` for `m=8..12`, so `C_A^{(4)}≈4/33≈0.12` is bounded away from 0, not decaying; the prior Fourier-based statement that `k=4,6` sectors decay is a test-function artifact. For `k=2`, `C_A` grows linearly (`≈m/(2π²)` at large `m`, consistent with the two-wall lower bound), so the two-wall sector remains the unique tested linear-growth frontier. Whether optimized `C_A^{(4)}` has a positive limit and whether any higher `k` yields growth are `OPEN`/`NUMERICAL` beyond the tested range.

## 3. Boundary robustness of linear-hidden identity (claim 6)

Exact `Fraction` computations of `K` and `A` on `W=span{h_k−E[h_k|v]}` for the pinned ladder (`q_h=q_v=1,q_c=q`) now include `L=5` with `n'=2,4,6,8<2L` (`q=2`) and `(L=5,n'=4,q=3)`: all satisfy `K=λA` with `λ=L/h_{n'}(q)` values `500/91, 19375/7381, 124095625/96855122, 1875/682`. At `n'=2L` (`L=2,n'=4=2L`) the window covers the cycle, `K=A`, `λ=1`, `C_A=1`; formulas `h_{n'}/L` are outside their domain.

## 4. Reproduce

From the working lane run `python3 checks.py > checks.log 2>&1` (23 PASS / 0 FAIL, ~10 s, pure stdlib) and `python3 multi_spectral.py > multi_spectral.log 2>&1`. `explore.py` and `explore_islands.py` are exploratory drivers for the `L=5` and triple-island tables. External credits: none; internal predecessor inputs only (all-d product `(SC)` theorem, corner/collinear hidden-island enumeration, row-holonomy ladder two-wall/linear-hidden certificates). No unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
