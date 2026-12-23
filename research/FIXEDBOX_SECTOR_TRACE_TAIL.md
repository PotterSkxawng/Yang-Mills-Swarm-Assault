# report - X1 Red-Team 1: Fixed-box 1^3 trace certificate, sector trace-tail audit, and truncation ceilings

**Slot:** report (X1 Adversarial/Red-Team 1, Campaign C02) · **Wave:** report · **Date:** 2026-12-23
**Labels (strict):** `PROVED` algebra/finite-dimensional inequalities; `PROVED-CONDITIONAL` on exact truncated matrix entries with outward-rounded rational tail intervals; `NUMERICAL` displayed decimals; `OPEN` actual 4D SU(2) Wilson principal-box trace. No actual-Wilson or top-tier/a breakthrough claim is made.

## 0. Verdict card

1. **New certified finite-toy improvement (`PROVED-CONDITIONAL`).** On the 4D SU(2) transfer slice with spatial torus `1^3`, `nmax=4`, `β=2`, q5 grid, the report bottleneck `Δ_flux^lo=0.134315` is improved to **`Δ_flux^lo=0.343361`** by using the sector trace-tail form `λ_e^F ≤ λ_e^P+δ_e` for **all** flux sectors (not only the vacuum). The all-`T` corollary then lowers `T_cert(2)` from **78 to 32**. Using the full q5 truncated spectrum and an exact convex power-sum allocation lowers it further to **`T_cert(2)=30`**, with
   `θ_30 ≤ 9.915391325e-5 < δ=1.2207776338e-4` (margin `18.8%`), while `θ_29 ≤ 1.398531471e-4 > δ`.
   This meets the report Attack-A milestone `T_cert(2)≤30`. At `β=1.5` the sector trace-tail alone raises `Δ_flux^lo` from `0.515173` to `0.640619` and lowers `T_cert` from `20` to `17`.
2. **Audit confirmations / inherited corrections.** (i) report's `ρ_N→4` is false; the exact identity `ρ_N=2√r_N+r_N`, `r_N=I_{N+2}/I_1∈(0,1)`, gives `ρ_N≤3` and `ρ_N→3` as `β→∞` for fixed `N` (report E4). (ii) report's corrected upper intervals omit `−t log(1−δ_N/L_B)` (report E5; missing `0.047401` at `β=0.5,N=4`; report's formula is the valid `L_B` version). (iii) report's Jensen cos-average `1/2` is wrong; correct `∫cosθ([U,V])=1/4`, giving the valid vacuum bound `λ_B≥c_0^3e^{3β/4}>1` (report R3 repair). (iv) q5/q6 quadrature grids must not be mixed (report E9); our certificate uses only q5-consistent data and explicitly compares the two.
3. **No hidden uniformity or actual-Wilson upgrade.** Everything proved/certified here is a fixed `1^3` finite-slice truncated-toy statement conditional on exact `P_4TP_4` entries (quadrature error remains `OPEN`). It does not bound the moving principal box or prove `X_cont≤1/8192` for actual 4D SU(2) Wilson, which remains **`OPEN`**.

## 1. Exact inequality used for the gap improvement (`PROVED` algebra)

Let `T` be a positive self-adjoint operator on `H=P⊕Q` (or blockwise in centre sector `e`), `B=PTP`, and `T=D^{1/2}KD^{1/2}` with `K≥0`, `D` diagonal and `0≤K_{aa}≤κ` (`κ=e^{3β}` on the `1^3` slice). Let `τ_e≥Tr(Q_e D)` and `δ_e:=κτ_e`.

**Lemma 1 (sector trace-tail top bound).** In every sector `e`:
`Tr(T_e−B_e)=Tr(Q_eT_eQ_e)=Σ_j(λ_j^F−μ_j^P)≤δ_e`, where `μ_j^P` are padded by zero for `j≥dim P_e`. Since `T_e≥B_e` in min-max compression sense, `μ_j^P≤λ_j^F` for all `j`; hence every difference is nonnegative, so
`λ_{e,max}^F−μ_{e,max}^P ≤ Σ_j(λ_j^F−μ_j^P) ≤ δ_e`,
and therefore
`λ_{e,max}^F ≤ min((√μ_{e,max}^P+√μ_e)^2, μ_{e,max}^P+δ_e)`, `μ_e=||Q_eT_eQ_e||`.
The first form is report's operator-norm bound; the second is report's trace-tail lemma applied to each flux sector. Both are valid; report used the second form only for the vacuum. This proves the proposed report Attack-A inequality `λ_e^F≤λ_e^P+δ_e` for flux sectors and is the source of the new `Δ_flux^lo`.

**Lemma 2 (convex power-sum allocation).** Suppose the full eigenvalues in a sector satisfy `λ_j=μ_j+d_j`, `d_j≥0`, `λ_j≤Λ`, and `Σ_j d_j≤Δ` (including new eigenvalues with `μ_j=0`). For integer `T≥1`, the convex function `h(x)=x^T` is maximized over this polytope by greedily filling the largest `μ_j` first up to `Λ`, then creating/ filling new eigenvalues at `Λ`; this is the exchange/majorization argument for convex functions. Hence
`Σ_j λ_j^T ≤ max_greedy Σ_j x_j^T`.
Together with `λ_0≥λ_0^P` this gives a certified upper bound on `θ_T=Σ_{j≥1}(λ_j/λ_0)^T`; the bound `X_T≤c ⇔ θ_T≤δ` closes the test.

## 2. Certified numbers and code (`PROVED-CONDITIONAL`; tail intervals exact)

`certify.py` (pure stdlib; exact `Fraction` outward intervals at grid `1e-30` for Bessel series with geometric tail, `τ_e`, `δ_e`, `μ_e`, `exp`, `sqrt`) verifies:
- q5 normalized trace from report (`9.445069544396819`) equals report raw `t1/λ0` (`9.445069544396715`); max normalized sector-top deviation `7.716e-15`; 1e-12 printed-rounding pad applied.
- `δ=e^{1/8192}−1=1.220777633837711e-4`; sector `δ_e` upper bounds at `β=2`: neutral `1.58314`, single-wrap `4.58780` (each of 3), double-wrap `6.21087` (each of 3), triple-wrap `7.81594`; caps normalized by `λ0_lo`: single-wrap `0.708790/0.709382`, double-wrap `0.488645`, triple `0.328803`.
- `Δ_flux^lo`: old operator-norm `0.134315194` → new sector trace-tail `0.343360750` (`β=2`); at `β=1.5` old `0.515172695` → new `0.640618688`.
- All-`T` tuple bound at `β=2`: old `T_cert=78`; new sectorwise `k=1` bound `T_cert=32`; full-spectrum convex bound `T_cert=30`, with breakdown at `T=30`: single-wrap sectors `3.2774e-5,3.2774e-5,3.3605e-5`, double/triple contributions `≤5e-10`, neutral `0.0` (neutral excited trace negligible), total `9.915391325e-5<δ`; at `T=29`: `1.398531471e-4>δ`.
- `ρ_N` sanity: `β=2,N=1: ρ_N=0.8651688`; `N=4: 0.0644409`; `β=10,N=1: 2.2810715`; `N=4: 0.9884980`; all `≤3`.

**Reproduce:** `python3 the working archive > the working archive` (log included). Inputs: report `data/eig_n4_N5_C.txt` (β=2,1.5 raw tops/traces) and report `data/n4_q55105_scan_spec.csv` (full q5 spectrum); read-only, attributed.

## 3. Red-team audit findings and scope

1. **Quantifiers/circularity:** Lemma 1 uses only compression min-max + trace decomposition; no circular use of the desired trace bound. The sectorwise `k=1` bound (`32`) uses only stored report summaries; the full-spectrum bound (`30`) additionally uses the q5 eigenvalue list and is conditional on those truncated entries. Both use exact tail intervals; neither bounds quadrature error or the full operator beyond `nmax=4` except through the certified tail caps.
2. **Grid consistency:** q5 and q6 at `β=2` differ (`X_1` q5 `2.24549` vs q6 `2.25834`); the certificate is asserted **only** for q5. The report E9 warning remains: do not mix q5/q6 brackets in public claims.
3. **Truncation ceiling:** `ρ_N=2√r_N+r_N≤3` is exact for all `β>0,N`; as `β→∞` fixed `N` gives `r_N→1`, `ρ_N→3` (not 4), so no fixed `N` is uniform along weak-coupling tuning; the finite ceiling `N_min(β,ε)` is finite for every fixed `β`. This confirms report's ceiling conclusion after correcting the limit.
4. **Scope:** `1^3` is a fixed toy slice, not the principal box; `X_cont≤1/8192` for actual 4D SU(2) Wilson remains `OPEN` (no counterexample either). report's original conditional brackets vs report's wider `L_B` brackets are reconciled by the valid vacuum bound `λ_B≥c_0³e^{3β/4}>1`; report's invalid upper endpoints must not be exported (report E5). No external work is copied; internal citations only.

## 4. Consumer bridge

- **C02/C06:** reusable `(sector trace-tail cap) + (convex power-sum allocation)` engine; exact tail intervals and reproducible script; target `T_cert(2)≤30` met at nmax=4.
- **C03/C04:** `Δ_flux^lo` and sector-cap table feed fixed-box/flux-sector bounds; `ρ_N` correction affects truncation-ceiling statements.
- **Existence/actual Wilson:** unchanged `OPEN`; this is a finite truncated-toy certificate, not a 4D Wilson proof.

**Structured labels:** `PROVED` Lemmas 1-2 (finite-dimensional algebra); `PROVED-CONDITIONAL` `Δ_flux^lo=0.343360750`, `T_cert(2)=30` on exact q5 truncated entries with outward-rounded tail intervals; `NUMERICAL` displayed decimals; `OPEN` actual 4D SU(2) Wilson `X_cont≤1/8192` and quadrature certification of truncated entries.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
