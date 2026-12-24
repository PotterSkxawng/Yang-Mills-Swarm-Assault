# earlier report - Exact K=210/K=238 toron Ritz clusters via SO(2) weight blocks and certified Ω_allow > 6.528

**Slot:** earlier report (exploitation reserve, C01-C04) · **Workdir:** `the working archive report/`
**Labels:** `PROVED` (reduced constant-mode toron model, exact rational certificates); `ERRATUM`; `NUMERICAL`; `OPEN` (actual 4D SU(2) Wilson).

## 0. Result

1. **`PROVED` (reduced model, certified computation) - full exact cluster brackets for K=210 even and K=238 full invariant Ritz spectra at a=6/5, β=1.** Splitting the 210-dimensional degree-≤4 monomial space in G entries by the SO(2)⊂SO(3) weight gives invariant blocks of dimensions `(36,50,50,28,24,10,8,2,2)` (sum 210; exact rank selection over Q). Block union matches the direct full 210 build (`maxdiff 5.22e-12`). Exact integer symmetric inertia brackets all 36 distinct even clusters (`certify_k210.log`, lines 14-49) and all 8 odd O28 clusters, covering 0..210 and 0..28.
2. **Certified trace lower bounds (`PROVED`, exact Fractions, δ bracket width 1.22e-36):**
   \[
   B_{210}^{\rm lb}/\delta_{\rm ub}=671.583488,\qquad B_{238}^{\rm lb}/\delta_{\rm ub}=684.827802.
   \]
   Exact rational verification against `δ_ub e^T`: **`Ω_allow(210,1)>6.509`** and **`Ω_allow(238,1)>6.528`** (`certify_k210.log` lines 56-58). This upgrades earlier report's certified band bound (302.9δ / 316.2δ, Ω>5.756) and certified K=112 (Ω>6.3814) to full-cluster Ω>6.528 at K=238, within 0.0012 of the float value.
3. **`ERRATUM` to earlier report §0.2/§3 float reference.** earlier report prints K=238 float reference `B238/δ=677.3`, `Ωallow=6.518`. That value omits the odd O28 ground state, whose contribution is `e^{-6.987485897}/δ=7.5637δ`. The correct float reference is `B238/δ=684.83`, `Ωallow=6.52917` (matches our certified ratio 684.828). earlier report's exact band bound `B238_lb/δ=316.159` already includes it (`316.159−302.915=13.244`, the full odd contribution), so only the printed float reference/Ω is wrong.
4. **Consumer bridge.** In the constant-mode min-max theorem, any bounded SO(3)-invariant added potential with oscillation `Ω<6.528` still violates (B°) at β=1 at K=238; this exceeds the earlier report envelope 6.3116 and Ω_nz=3.3749. Exact scaling `H_cl(β)=β^{-1/3}H_cl(1)` transfers this to all β once a rational `X_β≥β^{-1/3}` is re-evaluated (not recomputed here). Actual 4D SU(2) Wilson (B°)/(B_tun)/E remains `OPEN`.
5. **Reproducibility.** Pure Python 3 stdlib, 0 third-party; `python3 certify_k210.py` (9.5 s) → `certify_k210.log`, `k210_cert.json`; `python3 checks.py` → `checks.log` (**10 PASS / 0 FAIL**, 15.4 s, includes direct full-210 cross-check). Internal reuse credited: earlier report `engine.py`, `inertia_fast.py`, `certlib.py` copied read-only into `lib/` (earlier report/earlier report lineage).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
