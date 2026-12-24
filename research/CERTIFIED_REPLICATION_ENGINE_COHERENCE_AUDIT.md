# Certified computation, interval replication, and an exact coherence-proof erratum

**Scope:** independent certified replication engine plus targeted audit of the current/prior-wave exact-computation corpus.
**Arithmetic:** exact `fractions.Fraction`, directed-rounding `Decimal` interval endpoints at 110 digits, exact `Q(sqrt 2)`, exact rational LDL/PSD, pure Python 3 standard library, deterministic, no file reads.

## 0. Bottom line

1. **Standalone engine and replication logs:** `engine.py`, `replicate.py` -> `replication.log` (**38 PASS / 0 FAIL**) and `coherence_audit.py` -> `coherence_audit.log` (**42 PASS / 0 FAIL**); total **80 PASS / 0 FAIL**.
2. **Major erratum (product-Gaussian coherence):** the claimed `A`-seam orthogonality `⟨W_{A,σ}, W_{A',σ'}⟩ = 0 (A ≠ A')` used in the sign-Gram proof of `R_coh ≤ n'^3` is **false for nested cut sets**. For `α=(1,1)`, `A={e}`, `A'={e,f}`, same sign on the overlap:
   `⟨W_{A,+}, W_{A',++}⟩ = 1/8 ≠ 0` (exact; `λ=2^{-1/2}`, `λ^4(1-λ^2)=1/8`).
   The proof step therefore fails: **`R_coh ≤ n'^3` for all product-Gaussian `g` is at best `PROOF SKETCH WITH GAPS`**, not `PROVED` as currently inherited.
3. **What still stands:** the elementary monomial-support argument proves **`R_coh(g) ≤ 2 n'^3` unconditionally (`PROVED`)** and does not use `A`-orthogonality. Exact full-Gram evaluation over 136 `(geometry, multi-index)` cases found **no counterexample** to `R_coh ≤ n'^3`; the maximum is exactly `1` (collinear pair, `star8`). The sharp constant `C=1` remains **`OPEN`/gap** pending a repaired proof, while `C ∈ [1,2]` is the proved bracket.
4. **Corrected exact full-Gram table:** the inherited multi-edge table entries with chaos ≥ 2 were artifacts of dropping cross-`A` blocks. Full-Gram values (normalized by `n'^3`) are:
   - `n'=4`: `He1He1=1/11`, `He2He2=55/111`, `He1He2=11/35`, `He3He3=73/137`;
   - `n'=6`: `He1He1=4/21`, `He2He2=92/189`, `He1He2=8/21`, `He3He3=100/219`;
   - `n'=8`: `He1He1=9/34`, `He2He2=143/282`, `He1He2=43/98`, `He3He3=951/2170`.
   The previously quoted values `13/37, 20/63, 95/282` (`He2He2`) and `415/959, 508/1533, 663/2170` (`He3He3`) are reproduced exactly only when cross-`A` terms are deleted; they are **not** the full `R_coh`.
5. **Other independent checks:** elementary constants `c, δ, a_*, log(3/δ), log(7/δ), r_min, M_∞, Φ_*(c)`, `G(1/450)`, `G(1/69)`; exact 2D SU(2) torus derivative `Z'_{2,1}(0)=1/4` vs wrong `1/2`, and **certified threshold brackets** `D_2=2/137` at `β=1.0255995853 ± 1e-9` and `D_3` at `β=2.7251055970 ± 1e-9` (wrong-formula roots near `0.49681` and `1.12750` also bracketed); `β^16 = -3427667/11415217766400`; mixed amplitude `161/2717908992`; Borel cost-16 `8372560`, bulk-14 `666704`, area-10 `13968`; area-16 support sum `20413`; `β^18` partial difference `4701480/136982613196800`; `Ω_allow(84)=6.3541666481 < 6.354167` (confirms strict-inequality erratum); R9 `K_1^*=1/2`, boundary `K_∞=K_0+2K_1/(1-a)`, `ϖ_max(K_1^*)=e^{-1}/2`; channel power identity over 891 rational cases; seam row sums `T_full=64n'^3-216n'^2+248n'-97` and `R_w(4)=65`.

## 1. Corrected product-Gaussian Gram formula

For a multi-index `α=(α_e)` with `λ_e=2^{-α_e/2}`, `α!=∏_e α_e!`, and cut set `A⊆S={e: α_e>0}` with signs `σ` on `A`:
`W_{A,σ} = (∏_{e∈A} λ_e He_{α_e}(u_{e,σ_e})) (∏_{f∉A} He_{α_f}(c_f)) - (∏_{e∈A} λ_e^2) He_α(c)`.
Expanding the four `T/C` inner products with `⟨He_m(u_±),He_m(c)⟩=λ_e m!`, `⟨He_m(u_+),He_m(u_-)⟩=0`, and `⟨He_m(u_±),He_m(u_±)⟩=m!` gives the exact full Gram:
\[
\langle W_{A,\sigma}, W_{B,\tau}\rangle
=\alpha!\,\Big(\prod_{e\in A\cup B}\lambda_e^2\Big)
\Big(\mathbf{1}_{\sigma=\tau\ \mathrm{on}\ A\cap B}-\prod_{e\in A\cap B}\lambda_e^2\Big).
\]
Consequences:
- `A=B` reproduces the diagonal `D_T-D_C = α!(∏_A λ^2)(1-∏_A λ^2)` and off-diagonal `-D_C = -α!(∏_A λ^2)^2`;
- `A∩B=∅` is orthogonal (`1-1=0`);
- nested `A⊂B` is generally **nonzero**: `α! (∏_A λ^2)(∏_{B\A}λ^2)(1-∏_{A∩B}λ^2)`; at `α=(1,1)`, `A={e}`, `B={e,f}`, this is `(1/4)(1/2)=1/8`.

The single-edge and two-edge results that involve only one cut set, and the exact pair formula `R_coh(c_ec_f)/n'^3 = 2(1-2/n')^2/(3+10/n')` (`1/11,4/21,9/34`), agree with the full Gram. The proof's inequality step and all multi-edge `A≠A'`-orthogonal assertions fail.

## 2. Exact reproduction of transitively reported tables

- `replicate.py` recomputes the transverse pair table above from an independent base-site cut enumeration and the full Gram formula; it reproduces the clean-room full-Gram values exactly (`coherence_audit.log` §B).
- The same script isolates the erroneous table route: restricting `A=A'` exactly reproduces the old reported values `13/37,20/63,95/282`, `1/5,16/63,31/98`, `415/959,508/1533,663/2170` (`coherence_audit.log` §B). This identifies the inheritance bug rather than a different model convention.
- Star checks: `star4` values approach `1` from below (`0.9951969` at `n'=4,m=1`; `0.9997574` at `n'=4,m=2`; `0.9985730` at `n'=6,m=1`; `0.9999279` at `n'=6,m=2`); `star8` m=1 equals exactly `1` at `n'=4,6`.
- Search: 136 exact `(geometry, multi-index)` full-Gram cases across single, transverse, diagonal, longitudinal, perpendicular, triangle, star4, star8 path sets and multi-indices up to degree 5; maximum `R_coh/n'^3 = 1`; no violation found.

## 3. Certified interval and exact-arithmetic replication details

- **Constants:** `c=1/8192`; `δ=e^c-1=1.220777633837710765...e-4`; `a_*=log(1/δ)=9.010852311502157306...`; `log(3/δ)=10.109464600170...`; `log(7/δ)=10.956762460557...`; `r_min=(1-δ)/(1+δ)=0.999755874275...`; `M_∞=1-e^{-2c}=0.0002441108251027...` with `1/4097<M_∞<1/4096`; `Φ_*(c)=2.7942523523...e-5<2/137` (margin `>500`); root bracket `Φ_*(0.00271157)<2/137<Φ_*(0.00271158)`; `G(1/450)=2log(15+4√14)=6.800168828226...`; `G(1/69)=log(68+√4623)=4.9126008156...`. All enclosures are outward rational intervals.
- **2D SU(2) torus:** compact normalized coefficient `c_2=2I_2(β)/β=β/4+O(β^3)` gives `Z'_{2,1}(0)=1/4`; the retracted formula missing `(m+1)^{-n^2}` gives `β/2` and derivative `1/2`. Directed Bessel-series intervals bracket the exact `D_n=2/137` roots at `1.0255995853` (`n=2`) and `2.7251055970` (`n=3`) within `±1e-9`; the wrong formula brackets `0.49681` and `1.12750` within `±1e-4`, confirming the retraction.
- **Series/Borel:** `β^16` decomposition `-4103867/11415217766400 + 161/2717908992 = -3427667/11415217766400`; exact Bessel power-series coefficients `1/4194304` and `1/393216`; `10/81·c_A + 3/256·c_B = 161/2717908992`; Borel sums and support count reproduced exactly.
- **Ritz/R9:** `Ω_allow(84)=6.3541666481...` lies below `6.354167`, confirming the strict-inequality erratum; `B84/δ>574.883061`; `K_1^*=1/2` at `n0=2,a=0`; `K_∞=K_0+2K_1/(1-a)` strictly below the older `K_0+2K_1+8K_1/(1-a)` for `K_1>0`; `e^{-1}/2=0.183939720585...`.
- **Channel power:** `max(7-w,7-d+κ)=7-min(w,d-κ)` verified on 891 rational cases; `σ<2 ⇔ w≥6 and d-κ>5`. The set `{0,4,5}` is a separate Ward/OPE label and is **not** implied by this scalar identity; two sibling scripts apply tautological `check(..., True)` assertions to it, so that label is not certified by those tests.
- **Seam:** `T_full(n)=64n^3-216n^2+248n-97` equals `47,1535,7439,20831,44783`; raw union `(2n-1)^4-(2n-4)^4` gives `81,2145,10545,...` and is not the fixed-cube row sum; `R_w(4)=65`.

## 4. Audit notes on inherited computations

- The clean-room full-Gram certifier with base-site cut geometry is consistent with the corrected formula above for every tested multi-index; its values are independently reproduced here. One sibling script's earlier coherence log records FAILs because it compared a wrong geometry/table; those FAILs are explained by the same cross-`A`/geometry issue and should not be used as certificate failures.
- The strict Ritz inequality `Ω_allow(84)>6.354167` in one prior summary is false by `3.5e-7`; the weak inequality/lower bound `6.354166` is valid.
- All exact arithmetic checks above certify only the named finite/testbed identities. None is an actual 4D SU(2) Wilson theorem; actual-Wilson coherence, zero-free, transfer and mass-gap targets remain `OPEN`.

## 5. Reproducibility

Files in this report package:
- `engine.py` - exact rational/`Q(√2)`/interval arithmetic (directed Decimal at 110 digits, padding `1e-80`).
- `replicate.py` - 38-check constant/series/torus/R9/seam suite; output `replication.log` (`SUMMARY PASS=38 FAIL=0`).
- `coherence_audit.py` - 42-check exact full-Gram coherence audit and counterexample to nested `A`-orthogonality; output `coherence_audit.log` (`SUMMARY PASS=42 FAIL=0`).
Run from the package directory: `python3 replicate.py` and `python3 coherence_audit.py`. Pure standard library, deterministic, no network and no file reads inside the checks.

## 6. Exact labels

- Nested `A`-seam orthogonality failure and corrected Gram formula: `PROVED` / `COUNTEREXAMPLE`.
- Product-Gaussian `R_coh ≤ 2n'^3` (monomial support): `PROVED`.
- Product-Gaussian sharp `C=1` (`R_coh ≤ n'^3` for all mean-zero `g`): `PROOF SKETCH WITH GAPS` (invalid inherited `A`-orthogonality step; no counterexample found in 136 exact cases).
- Corrected multi-edge full-Gram table: `PROVED` (exact rational evaluation; finite cases).
- Constants/series/torus/R9/seam replication checks: `PROVED` (exact/interval finite checks) or `NUMERICAL` where only root brackets are asserted.
- Actual 4D SU(2) Wilson targets: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
