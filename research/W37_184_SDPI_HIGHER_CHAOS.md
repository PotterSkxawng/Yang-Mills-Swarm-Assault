# Higher-chaos SDPI exact blocks in product Gibbs/Hermite sectors

**Status:** COMPLETE (finite exact + analytic results; actual 4D SU(2) Wilson target remains OPEN).
**Scope:** mode-resolved Gram blocks, product Hermite exact SDPI, chaos 2+ defect, non-Gaussian RP leakage, compressed SDPI/κ bounds.

Labels: `PROVED` = exact finite-dimensional/analytic statement proved here; `PROVED-CONDITIONAL`; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE`; `OPEN`. Nothing here is an actual 4D SU(2) Wilson proof.

---

## 0. Verdict at a glance

1. **Mode-resolved product-Hermite block theorem (`PROVED`, all block dimensions; exact arithmetic verified in 1D).** For the product Gaussian fine measure (`C=I`), each block-degree sector `β=(β_y)` on the m-th Wiener chaos has a **rank-one coarse space**. With `v(k)^2=∏_y C(β_y,k_y)/2^{β_y}` (block side 2), the SDPI Riesz forms are
   `T_0=diag(F(k))`, `F(k)=C(k)/M`, `T_A=I-vv^T`, `T_B=λ_β vv^T`, `λ_β=B(β)/L`,
   where `C(k)`/`B(β)` count fine/coarse cube anchors meeting the occupied support. Consequently all SDPI constants and the compressed `κ` have exact scalar sector formulas:
   `β_SDPI,β=λ_β v^TF^{-1}v`, `δ²_β=(λ_β/a)[v^TF^{-2}v−(v^TF^{-1}v)²]`, `ε_D,β=1−v^TFv/λ_β`,
   `ℓ_β=a[v^TF^2v−(v^TFv)²]/λ_β`, `κ_β=1−1/[(v^TFv)(v^TF^{-1}v)]` (with `a=L/n`). The same structure holds in any `d` with `2^d`-site blocks and `(n')^d` cubes. (`src/rational_blocks.py`, `logs/rational_blocks.log`, `logs/legal_table.log`).
2. **All-chaos `α=1` theorem for product Gaussian (`PROVED`).** Since every nonempty support meets at least `(n')^d` cubes, `aT_0 = diag(C(k)/(n')^d) ⪰ I` on every sector, while `T_A=I−vv^T ≼ I`; hence `α≤1`. A difference of two single-site Hermite states in one block attains ratio 1, so `α=1` for every chaos degree, torus, block size, and dimension. Exact check `min aT0=1` on all enumerated sectors.
3. **Chaos 1 is trivial; chaos 2+ carries the defect (`PROVED` exact formulas, 1D legal torus `L=2n+4`, `n'=2n`).**
   - `m=1`: `(α,β,δ²,ε_D,ℓ,κ)=(1,1,0,0,0,0)`.
   - `m=2`: exact maxima over all sectors:
     `β=(16n−3)/(16n−4)`, `ε_D=1/(16n)`, `ℓ=1/[8n(n+1)]`,
     `δ²=max{1/[4(2n+1)^2], δ²_adj}` with `δ²_adj=(P=(1/4,1/2,1/4))` formula below,
     `κ=1/(8n²+16n+7)`. Values: `n=2: β=29/28, ε_D=1/32, ℓ=1/48, δ²=1/100, κ=1/71`; `n=4: 61/60, 1/64, 1/160, 67/16335, 1/199`; `n=6: 93/92, 1/96, 1/336, 131/59150, 1/391`.
   - `m=3`: max `κ` is the adjacent-block `(1,2)` sector: `κ=1/85` (`n=2`), `17/3977` (`n=4`), `1/456` (`n=6`). `m=4` (`n=2,4`): max `κ=11/1131`, `19/5299` (adjacent `(2,2)`).
   Thus first-chaos truncation misses **all** higher-chaos defects: chaos-2 `β−1,δ²,ε_D,ℓ,κ` are strictly positive and vary by sector; the worst sectors are opposite/near-apposed blocks for `β,ε_D` (`r=n` blocks), adjacent blocks for `ℓ,κ`, and one-block or adjacent for `δ²`. (Exact Fraction enumeration; report/116 anchors reproduced: `L=4,n=2,m=2` gives `15/14,1/100,1/16,1/48`.)
4. **General adjacent-sector formulas and compressed-`κ` scaling (`PROVED`).** For two adjacent blocks with Hermite degrees `(p,q)`, let `P_r` (`r=1,2,3`) be the exact span distribution (`(1,1):(1/4,1/2,1/4)`, `(1,2):(1/8,1/2,3/8)`, `(2,2):(1/16,3/8,9/16)`). Then with `μ=ΣrP_r`, `Var(r)=Σr²P_r−μ²`, `S1=ΣP_r/(2n+r)`, `S2=ΣP_r/(2n+r)²`:
   `β=2(n+1)S1`, `δ²=4n(n+1)(S2−S1²)`, `ε_D=1−(2n+μ)/[2(n+1)]`, `ℓ=Var(r)/[4n(n+1)]`, `κ=1−1/[(2n+μ)S1]`.
   Asymptotically `n'^2κ→Var(r)`: `→1/2` for `(1,1)`, `→7/16` for `(1,2)`, `→3/8` for `(2,2)`. Hence product-Gaussian `m=2,3,4` compressed `κ` satisfies `κ≤(1/2)/n'^2` exactly (explicit finite rationals; e.g. `n'^2κ=0.225`,`0.188`,`0.156` at `n=2,m=2,3,4`). **All-`m` proof of `κ≤K/n'^2` for every product-Gaussian sector is `OPEN`** (finite checks through `m≤6` at `L=8` give max `κ=1/127`, all below `1/2n'^2`).
5. **Compressed SDPI bounds (`PROVED` exact).** Per sector `β_0=λ_β/A_cc=λ_β/v^TFv`, and the compressed bound `β≤β_0/(1−κ)` is an **equality** `β=β_0/(1−κ)` in every rank-one product-Hermite sector (verified over all sectors `L=8,m≤3` and `L=12,m=2`); the second compressed bound `δ²≤αβκ/(1−κ)` (with `α=1`) holds in every checked sector. So compressed SDPI bounds are sharp at the block level for product Gaussian, while the `1/n'^2` decay must still be proved uniformly in chaos and for actual Wilson.
6. **Non-Gaussian RP persistent leakage (`PROVED` counterexample in a non-Wilson class).** The report reflection-positive block/fibre Gaussian has exact `κ=675/3619` constant on legal tori `L=2n+4` (quoted/rechecked; `ρ_n=(n/(2n+4))^4↓1/16`). Take any nondegenerate scale mixture `μ=∫N(0,sC_0)dπ(s)` (`C_0=I+(1/N)J_{2N}`). Each component is RP (`sC_0` cross-block `s/N·J⪰0`), hence `μ` is RP; `μ` is non-Gaussian (e.g. `s∈{1,2}`: fourth moment `15/2≠27/4`). Linear conditional expectations are `s`-independent, linear forms scale by `s`, so the linear invariant subspace is identical up to scale and `κ(μ)≥C^2/(AD)=675/3619` for every `n→∞`. Thus **even non-Gaussian reflection-positive block laws persistently violate `κ≤K/n'^2`**; positivity/RP alone cannot prove compressed SDPI/M2. (`src/compressed_check.py`, `logs/compressed_check.log`). This is NOT 4D SU(2) Wilson.
7. **Finite non-Gaussian RP testbed (`NUMERICAL`, exact operators, float arithmetic).** 1D ferromagnetic Ising ring `N=8` (block product `c_y=σ_{2y}σ_{2y+1}`, `L=4,n=2,n'=4`, RP): compressed `κ=0.0017673` at `e^{2β}=2` and `0.0714833` at `e^{2β}=e^2`; `n=1` gives `0.02494`, `0.35881`; `L=2,n=1` (dim 16) gives `0.0162162` (matching `3/185` to printed digits) at `e^{2β}=2` and `0.0480203` at `e^{2β}=e^2`. This confirms non-Gaussian RP leakage is nonzero in finite Ising testbeds; persistence in `n` for local Ising is not claimed (`OPEN` finite-size). (`src/ising_kappa.py`, `logs/ising_kappa.log`).
8. **External/statement comparison (Cohen one-phase hierarchy).** Cohen, *One phase or many?* (2026-11-27, othermindset.com/papers/one-phase-or-many-v1.pdf; cite only, no files copied) proves Lean-checked equivalences inside OpenAI hierarchy: one phase ↔ clustering of the lattice limit ↔ unique heat-invariant vector ↔ character space at most one point; it does not settle uniqueness or the gap. SDPI/H2 is a **quadratic-form/observable** inequality on finite-volume measures (`E'(f)≥A(f)/C_A+B(f)/C_B`), logically distinct from state-level one-phase uniqueness. Our exact blocks are observable-level, finite-torus, and neither imply nor assume Cohen's state equivalences. report survey (`[internal archive]`) found no verified external 4D input closing `(H2)`/compressed SDPI; all actual-Wilson targets remain `OPEN`.

---

## 1. Definitions and exact reduction

Fine 1D torus `M=2L` sites `φ_x` iid `N(0,1)`; blocks `{2y,2y+1}`, `c_y=(φ_{2y}+φ_{2y+1})/2`; fine cube side `n'=2n`, coarse cube side `n`, legal `L≥2n+4`, `a=L/n`. Forms (common factor `a` implicit): `E'_{n'}(f)=n'^{-1}Σ_x E[(f−P'_x f)^2]`, `E_n^c(F)=n^{-1}Σ_y E[(F−Q_yF)^2]`, `A(f)=Var(f|c)`. Wiener chaos `⊕ Sym^m(H_1)`; conditional expectations are `Γ(P)=P^{⊗m}`. For product Gaussian, on a block-degree sector `β` with `sum β_y=m`, fine occupation basis `|k>`, `k_y=0..β_y`:
- `T_0=diag(C(k)/M)` (derivation: `C(k)=#\{x:V_x∩supp(k)≠∅\}`; each `I−Γ(P'_x)` is diagonal in site occupation basis).
- `Γ(Π)` maps sector to the **one-dimensional** vector `v=|⊗_y u_y^{⊙β_y}>`, `u_y=(e_{2y}+e_{2y+1})/√2`; squared coefficient `v(k)^2=∏_y C(β_y,k_y)/2^{β_y}`.
- `T_A=I−vv^T`; `T_B=λ_β vv^T`, `λ_β=B(β)/L`, `B(β)=#\{y:U_y∩supp β≠∅\}`.
- Sector constants as in §0(1); `α` is defined with factor `1/a`: `α=(1/a)sup λmax(T_A,T_0)`.

All statements follow by finite-dimensional algebra; `rational_blocks.py` computes exactly with `Fraction`, enumerating all compositions of `m` into `L`. report/116 exact anchors reproduced; no external code copied.

---

## 2. Chaos 2+ defect and exact tables

Legal-window exact maxima (`logs/legal_table.log`):

| `L,n,m` | `β` max | `δ²` max | `ε_D` max | `ℓ` max | `κ` max | witness sectors |
|---|---:|---:|---:|---:|---:|---|
| 8,2,1 | 1 | 0 | 0 | 0 | 0 | all |
| 8,2,2 | 29/28 | 1/100 | 1/32 | 1/48 | 1/71 | blocks dist `n=2` (`β,ε_D`); one block (`δ²`); adjacent (`ℓ,κ`) |
| 8,2,3 | 23/22 | 29/3675 | 1/24 | 7/384 | 1/85 | three blocks spaced 2 (`β,ε_D`); adjacent `(1,2)` (`κ`) |
| 8,2,4 | 299/280 | 1/160 | 1/16 | 1/48 | 11/1131 | spaced blocks; adjacent `(2,2)` (`κ`) |
| 12,4,2 | 61/60 | 67/16335 | 1/64 | 1/160 | 1/199 | dist `n=4`; adjacent (`δ²,ℓ,κ`) |
| 12,4,3 | 95/92 | 166/49005 | 1/32 | 7/1280 | 17/3977 | adjacent `(1,2)` (`κ`) |
| 12,4,4 | 4137/4048 | 145/52272 | 1/48 | 1/160 | 19/5299 | adjacent `(2,2)` (`κ`) |
| 16,6,2 | 93/92 | 131/59150 | 1/96 | 1/336 | 1/391 | exact `m=2` formulas |
| 16,6,3 | 63/62 | 11/5915 | 1/64 | 1/384 | 1/456 | adjacent `(1,2)` (`κ`) |

At `L=4,n=2,m=2` exact output `(β,δ²,ε_D,ℓ)=(15/14,1/100,1/16,1/48)`, matching report/116; `m=3` gives `(29/28,29/3675,1/32,7/384)`, `m=4` `(29/28,1/160,1/32,1/64)`. Note chaos-1 has zero defect in every channel; chaos-2 already activates all five channels (`β−1>0, δ²>0, ε_D>0, ℓ>0, κ>0`) and the worst sectors differ by channel (opposite/gap-`n` blocks vs adjacent vs one-block). L=8 (`m≤6`) checks: max `κ` `1/71,1/85,11/1131,1/127,1/127` for `m=2..6`, all `n'^2κ≤0.225`.

---

## 3. Compressed SDPI bounds and κ

The compressed bounds of `SDPI_GRAM_CLOSE` are `β≤β_0/(1−κ)` and `δ²≤αβκ/(1−κ)` with `κ=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `β_0=||A^{-1/2}B_cA^{-1/2}||`. In every product-Hermite sector (`dim H_c,sector=1`):
`β_0=λ_β/A_cc`, `κ=1−1/(A_ccG)`, `β=λ_βG`, so **`β=β_0/(1−κ)` identically** (equality; verified exactly over 234 sectors in `logs/compressed_check.log`). The `δ²` bound holds in all checked sectors; in the sector coordinates the exact `δ²` is a variance of `1/F` under the binomial weights `v²`, while `βκ/(1−κ)` is the corresponding compressed quantity. Global product-Gaussian `κ` values `1/71,1/199,1/391,1/647` for `m=2,n=2,4,6,8` obey `n'^2κ=0.225,0.322,0.368,0.396→1/2`; local-sector limits `Var(r)∈{1/2,7/16,3/8}≤1/2`. **OPEN:** all-`m` proof `κ≤1/(2n'^2)` for product Gaussian; actual-Wilson `κ≤K/n^2`; nonlocal/RP classes fail persistently (§4).

---

## 4. Non-Gaussian RP leakage

- **Scale-mixture theorem (`PROVED`).** `C_0=I_{2N}+N^{-1}J_{2N}` (report model: coarse `c_y`, fibre `d_y`; cube fraction `ρ`; `γ=ρ²/(3−2ρ)`; `A=(ρ+γ)/2`, `C²=(γ−ρ)²/12`, `D=(5ρ+γ)/6`, `κ=C²/(AD)=(1−r)²/((1+r)(5+r))`, `r=ρ/(3−2ρ)`). At `ρ=1/16`: `A=47/1472, C²=675/1472², D=77/1472, κ=675/3619`. Any nondegenerate scale mixture `∫N(0,sC_0)dπ(s)`: non-Gaussian (moment check), RP (convex combination of RP Gaussians, each with PSD reflection cross-block `(s/N)J`). For linear test functions all conditional expectations are `s`-independent and forms scale by `E[s]`, so `A` on coarse linear functions and the variational upper constraint in `G=U^*T^{-1}U` reduce to the Gaussian linear blocks; the variational formula `⟨g,T^{-1}g⟩=sup_f(2⟨g,f⟩−E'(f))≥sup_{f linear}` gives `G≥G_linear`, hence `κ≥κ_linear=675/3619` along legal tori `n→∞`. This refutes compressed SDPI/M2 for the entire non-Gaussian RP block class (not actual Wilson; global coherent mode, not local gauge).
- **Finite Ising RP testbed (`NUMERICAL`).** Ferromagnetic 1D Ising ring `N=8`, `L=4,n=2`: `κ=0.0017673` (`w_same/w_diff=2`) and `0.0714833` (`e^2`); `n=1`: `0.0249394`, `0.358808`; `L=2,n=1`: `κ=3/185=0.0162162` (weight ratio 2), `0.0480203` (`e^2`). Confirms nonzero leakage in a genuine non-Gaussian RP local model; no `n`-persistence claim.

---

## 5. Cohen hierarchy / credits / open items

- Cohen "One phase or many?" (Nov 27, 2026; othermindset.com/papers/one-phase-or-many-v1.pdf): Lean-checked one-phase equivalences inside OpenAI hierarchy; not a mass-gap input; observed-level SDPI does not equate to state-level one-phase uniqueness. Cite only.
- External credits: Shoal issues #8/#11; OpenAI `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpoge-Sussman (cite only, no licence); report survey; report/116/128/130/131/132/136 and report internal results quoted as data/anchors; report report contains full external credit ledger.
- **OPEN:** all-`m` product-Gaussian `κ≤K/n'^2`; exact max-sector classification for all `m,L`; local non-Gaussian RP Ising `n`-scaling; actual 4D SU(2) Wilson (H2), compressed SDPI, and mass gap.

**Public submission:** pending (via `the release release-process/submit_public.py --wave report --slot report`; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
