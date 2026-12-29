# Layered sign-character `BP_loc` bound at `15/16`: proof, sharp quotients, scope and errata

**Scope.** Exact finite/compact algebra and combinatorics in the constrained full-support latent-τ layered pure-link sign-character model on a finite 4-torus. The model has independent time slices, direction-1 line holonomies with sign-character bias `±m`, Haar temporal/spatial links, and no temporal plaquettes. **Nothing here is an actual 4D SU(2) Wilson lattice-Gibbs or continuum theorem.** Actual-Wilson β_W=0 constants and the β_W>0 strict upper deficit quoted below are pre-existing results; positive-β Wilson lower/exact `BP_loc`/`(H1)` margins remain open.

## 1. Layered sign-character theorem

Let `G` be a finite or compact group with a nontrivial homomorphism `χ : G → {+1,-1}`. Fix a legal geometry `b = 2^k ≥ 2`, `n0 ≥ 2`, even `L0 ≥ 2 n0 + 4`, `M = b L0`, `n' = b n0` (so `n' ≥ 4`), `K_s = M² − n'² ≥ 240` (minimum `240` at `(b,n0,L0) = (2,2,8)`, where `M=16`, `n'=4`), and `0 < m < 1`.

On `Λ_M^4`, on each time slice `t ∈ Z_M` independently: draw `τ_t ∈ {±1}` uniformly; conditional on `τ_t`, draw direction-1 line holonomies `σ_l` independently with density `(1 + τ_t m χ(σ_l))/|G|`; conditional on `σ_l`, draw the `M` links of line `l` uniformly subject to product `σ_l`; all other links are independent Haar; there are no temporal plaquettes.

For the cube `V_x` of side `n'` (links with base point in `x + [0,n'-1]^4`), let `P_x f = E_μ[f | links outside V_x]` and
`E_{n'}(f) = n'^{-4} Σ_x ||f − P_x f||²_{L²(μ)}`, `Var_μ(f) = ||f − E_μ f||²`.

**Theorem (layered `BP_loc`, non-sharp).** For every local real mean-zero `f` supported in a box `B` of side `≤ M/2` (gauge-invariant or not),
`E_{n'}(f) ≥ (1 − m⁴) Var_μ(f)`.
At `m = 1/2`: `E_{n'}(f) ≥ (15/16) Var_μ(f)`, i.e. `BP_loc(n', 15/16)` holds, with contraction exponent `(15/16)(n0/L0)⁴` (`15/4096` at `(b,n0,L0)=(2,2,8)`).

*Proof chain (averaged cube-overlap counting).*
1. A box of side `≤ M/2` meets every direction-1 line in a proper subset, so its `μ`-marginal is product Haar and product-Haar basis modes on `B` are orthonormal under `μ`.
2. For a basis mode `φ` and cube `V_x`, `P_x φ = φ` if `A_φ ∩ V_x = ∅`, and `P_x φ = 0` unless in every hit slice `A_φ ∩ V_x` is a union of full `n'`-link inside segments on a set `T_t` of hit direction-1 lines carrying `χ` and no other inside link. In the matched case
   `P_x φ = m^{|T|} χ(D_T) (∏_{t: |T_t| odd} δ_t) φ_out`, where `T = ⊔_t T_t`, `D_T` is the product of exterior segments of lines in `T`, and `δ_t = tanh(atanh(m) Σ_{i=1}^{K_s} χ(σ_i))` is the slice posterior mean from the `K_s` non-hit lines.
3. `||P_x φ||² = m^{2|T|} (∏_{t: |T_t| odd} e_{K_s}) ||φ||² ≤ m² ||φ||²` for `|T| = 1`, and `≤ m⁴ ||φ||²` for `|T| ≥ 2`, where `e_{K_s} = E[δ_t²] ∈ [m², 1]`. Images of distinct matched modes are orthogonal.
4. Averaging over cubes gives `E_{n'}(f) ≥ n'^{-4} Σ_φ |c_φ|² [count(A_φ) − m² match_1(A_φ) − m⁴ match_{≥2}(A_φ)]`, and the cube-overlap counting lemma `count(A) − m² match_1(A) − m⁴ match_{≥2}(A) ≥ (1 − m⁴) n'^4` for every nonempty link set `A` contained in a box of side `≤ M/2` (two-case proof with `x = m²`: `x ≤ 1 − 1/n'` uses `count ≥ (2n'−1)n'^3`; `x > 1 − 1/n'` uses `match_1 ≤ count − 2(n'−1)n'^3`, where the latter follows in-domain from the cyclic-interval lemma: a direction-1 run has at least `2n'−2` partial length-`n'` intervals, each yielding `n'^3` unmatched cubes). Hence `E_{n'}(f) ≥ (1 − m⁴) Var_μ(f)`. ∎

## 2. Sharp layered quotients and the constant hierarchy

Let `Q(f) = E_{n'}(f)/Var_μ(f)`. In the same layered sign-character model, legal `n' ≥ 4`:
- **Gauge-invariant real local `f`:** `inf Q(f) = 1 + 2/n'`, attained by the unit-plaquette sign character `χ(U_p)`; sharp contraction exponent `(1+2/n')(n0/L0)⁴`. `n'=4: 3/2`; `n'=6: 4/3`.
- **All real local mean-zero `f`:** `inf Q(f) = 1`, attained by a single-link mode `χ(U_e)`.

The anchor count of a unit plaquette is `N_min = n'^3(n'+2)` (the plaque has three link-base corners), so `N_min/n'^4 = 1+2/n'`. Therefore `BP_loc(n',15/16)` is a valid **non-sharp** corollary: `1 − m⁴ < 1 ≤ Q(f)`.

At `n'=4`, `m=1/2`, `K_s=240` (all exact):
```
Q_GI = 3/2  >  Q_all = 1  >  1 − m⁴ = 15/16  >  varpi_sup = 3/4 + 3^240/(3^240+1)^2  >  3/4 = 1 − m²,
```
with `1 − m²ρ_240 = 3/4 + (1/4)(1 − ρ_240) > 3/4`, `e_1=1/4`, `e_2=2/5`, `e_3=29/56`, `e_4=124/205`, `e_6=10942/14965`, and `varpi_sup ≈ 0.75 + 3.10×10^-115`.

## 3. Scope reconciliation of four different constants

| Object | Value / relation | Exact class scope | Status |
|---|---|---|---|
| Zero-coupling actual-Wilson β_W=0 sharp `BP`/`BP_loc` constant | `1+2/n = n^3(n+2)/n^4`; `n=2:2`, `n=4:3/2`, `n=6:4/3` | actual 4D SU(2) Wilson, β_W=0 product Haar only, finite legal tori | proved; `(1+1/n)^2` is wrong by `1/n²` (four-corner overcount `n²`) |
| Actual-Wilson β_W>0 unit-plaquette quotient | `E_n^β(f_p)/Var_β(f_p) = 1+2/n − positive deficit < 1+2/n`; `λ_*(n;β_W) < 1+2/n` | actual 4D SU(2) Wilson, every β_W>0, finite legal tori | proved strict upper deficit; `BP_loc(n,1+2/n)` FALSE at β_W>0; `1+2/n` not sharp at positive β_W; positive-β lower margin open |
| Layered sharp gauge-invariant quotient | `1+2/n'` (`n'=4: 3/2`) | layered sign-character pure-link model class, legal `n'≥4` | proved sharp, attained by unit plaquette |
| Layered all-local sharp quotient | `1` | layered model class, legal `n'≥4` | proved sharp, attained by single link |
| Averaged layered global lower bound | `1−m⁴ = 15/16` at `m=1/2` | layered model class, legal `n'≥4`, all local real mean-zero `f` | proved, non-sharp |
| Per-cube χ-sector ceiling | `κ = m²e_{K_s}`; `m²e_240 ≈ 0.249999999999999963` | one matched cube operator norm | valid ceiling; crude global rate `1−κ≈3/4+3.68×10^-17`; not the global quotient |
| Weaker crossing-mode rate | `varpi_sup = 1 − m² tanh²(K_s atanh m) = 3/4 + 3^240/(3^240+1)^2` | layered model class, all local `f` | valid weaker bound; strictly below `15/16` |
| Old per-cube `m^4` bound | `m²e_2 = 1/10 > 1/16 = m⁴` (also at `K_s≥240`) | per-cube `|T|=1` matched mode | false / withdrawn; not used by the averaged proof |
| Claimed SU(2) `Tr_fund` response norm / rate | claimed `β_{n'}²=2^{-(n'+1)}` (`1/32` at `n'=4`), rate `127/128` (the rate claim also used inadmissible `m=1/2` for `Tr_fund`); refuted by the operator identity `||R_gφ||² = 1/4 > 2^{-(n'+1)}` (`φ=χ_{1/2}(U_1···U_{n'})`, all `m`). Per-cube ceiling for claimed `m²β_{n'}²`: legal `m=1/4,n'=4,K_s≥240`: `ρ_{K_s}(1/4)/64 ≥ 407/155648 > 1/512 = m²β_4²` (`ρ_240(1/4)/64≈0.015623`); legal `m=1/4,K=1,n'=4`: `1/1024 < 1/512` (no `K=1` refutation at `n'=4`); legal `m=1/4,K=1,n'=6`: `1/1024 > 1/2048 = m²β_6²`; boundary `m=1/2` (inadmissible) `1/64 > 1/128` is boundary-limit arithmetic only | SU(2) fundamental / nonabelian classes (not the 1-dim sign character `χ`) | counterexample/erratum; never cite `127/128` or `β_{n'}` |
| Valid SU(2) `Tr_fund` rate via `Λ(g)=max_ρ|c_ρ|/d_ρ` | `Λ=1/2`, `Gmax=2` so legal `0<m<1/2`; `1−m²Λ²ρ_K ≤ 1−m²Λ²`; at legal `m=1/4`: uniform `63/64`, `K=1` value `1023/1024`; `15/16` is only the boundary limit `m→1/2^-` (not attained) | compact SU(2) fundamental trace `Tr_fund` class; `m=1/2` is inadmissible there | proved; numerically coincident `15/16` limit is a different class/domain from the sign-character `1−m⁴=15/16` at legal `m=1/2` |

## 4. Errata for consumers

1. **Multi-slice posterior product.** A displayed matched-mode formula using a single `delta_out^{|T| mod 2}` across several hit slices is imprecise: the exact factor is `∏_{t:|T_t| odd} δ_t`. The norm bound `≤m²` (`|T|=1`) and `≤m⁴` (`|T|≥2`) and the `15/16` theorem survive (two-slice `K_s=1` toy: exact `m⁴e_1²=1/256` vs displayed even-`|T|` `m⁴=1/16`; both `≤m⁴`).
2. **"`15/16` stays withdrawn" is superseded.** An earlier crossing-mode repair report proved the weaker rate just above `3/4` and stated that `15/16` stays withdrawn. That report predates the later averaged cube-overlap proof of `1−m⁴`; the correct statement is that only the per-cube `m⁴` bound is false, while the global averaged `15/16` bound is true and non-sharp.
3. **Closed form of `e_K`.** The exact formula is `e_K = 2^{-(K+1)} Σ_{r=0}^K C(K,r) (A_r−B_r)²/(A_r+B_r)` with `A_r=(1+m)^{K-r}(1-m)^r`, `B_r=(1-m)^{K-r}(1+m)^r`. A displayed version with an extra square on the denominator would give `e_1=1/8 ≠ 1/4`; the listed exact values `e_1=1/4, e_2=2/5, e_3=29/56, e_4=124/205, e_6=10942/14965` are correct.
4. **Sign/order slip.** `1 − m²ρ_240 = 3/4 + (1/4)(1−ρ_240) > 3/4` (not below `3/4`); the correct order near `3/4` is `15/16 > 1−m²ρ_240 > 1−m² = 3/4`.
5. **Anchor constant.** The zero-coupling sharp constant is `1+2/n` with anchor `n³(n+2)` (three base corners of a unit plaquette), not `(1+1/n)²` with four corners `(n+1)²n²` (overcount `n²`, quotient gap `1/n²`). Cite `1+2/n` only at β_W=0 actual Wilson and as a strictly unattained β_W>0 upper reference.
6. **`n'=2` legality.** Legal layered geometry has `b≥2, n0≥2 ⇒ n'≥4`; `n'=2` is only an algebraic/ combinatorial testbed and must not be reported as a legal layered witness.
7. **Cube-overlap counting proof gap (in-domain repair).** The printed justification of the intermediate `count(A) − match_1(A) ≥ 2(n'−1)n'^3` fails outside the intended box domain: the complete direction-1 line on `(Z_4)^4`, `n'=2` has `count=match_1=32`, `count−match_1=0<16` (although the weighted bracket `24 ≥ 15` still holds). Inside the intended domain `A ⊂ B`, side `≤ M/2`, the cyclic-interval repair above gives the intermediate bound, so the weighted lemma and `15/16` theorem survive.
8. **Compact SU(2) `Tr_fund` domain.** For `g=Tr_fund`, `Gmax=2` requires `0<m<1/2`; evaluating the valid `Λ=1/2` rate at `m=1/2` is inadmissible. At legal `m=1/4` the uniform rate is `63/64` and the `K=1` geometry rate is `1023/1024`; `15/16` is only the boundary limit `m→1/2^-`, not attained. This does not affect the refutation of the claimed `β_{n'}` norm / `127/128` rate, which is the `m`-independent operator identity `||R_gφ||²=1/4`. For the claimed per-cube ceiling `m²β_{n'}²`: at legal `m=1/4,n'=4,K_s≥240`, `ρ_{K_s}(1/4)/64 ≥ 407/155648 > 1/512 = m²β_4²` (`ρ_240(1/4)/64≈0.015623`); at legal `m=1/4,n'=4,K=1`, `1/1024 < 1/512` (no refutation at `K=1` there); at legal `m=1/4,n'=6,K=1`, `1/1024 > 1/2048 = m²β_6²`; boundary `m=1/2` (inadmissible) arithmetic `1/64 > 1/128` is boundary-limit only. Sign-character `χ` has `Gmax=1`, so `m=1/2` is legal there and `1−m⁴=15/16` is admissible.
9. **No model-class-to-Wilson promotion.** Layered-model results do not imply any actual-Wilson positive-β `BP_loc`, `(H1)`, `(H2)_diag`, Smith `E`, mass-gap, UV-OS or Clay statement. The exact failing transfer is that at β_W>0 temporal-spatial plaquette coupling makes `Var_β(P_x^β f_p) > 0` on every cube meeting a unit plaquette `p`, destroying the unit-plaquette equality and the product-Haar local marginal.

## 5. Exact checks

A pure standard-library exact rational checker (deterministic, reads no files) performs 337 checks with 0 failures: brute-force 4D anchor counts for `n'=2,4,6` (unit plaquette `n'^3(n'+2)`, four corners `(n'+1)²n'²`, single link `n'^4`); analytic Case-1/Case-2 counting-lemma inequalities on a rational grid; exact cube-overlap counting lemma on 11 structured and random supports on `Z_M^4` for `n'=2,4,6`; the outside-domain `(Z_4)^4` full-line witness `count=match_1=32`, `count−match_1=0<16` with weighted bracket `24≥15`; exact posterior moments `e_K`; `m²e_2=1/10>1/16`; exact `d_max=(3^240−1)/(3^240+1)` and `varpi_sup=3/4+3^240/(3^240+1)^2`; SU(2) `127/128` refutation inequalities and legal `Tr_fund` rates at `m=1/4` (`63/64`, `1023/1024`; `15/16` boundary limit only); exact legal per-cube comparisons (`ρ_3(1/4)/64=407/155648>1/512` hence `ρ_{K_s}(1/4)/64>1/512` for `K_s≥240`; `1/1024<1/512` at `n'=4,K=1`; `1/1024>1/2048` at `n'=6,K=1`); actual-Wilson anchor reconciliation `1+2/n` vs `(1+1/n)²`; multi-slice posterior toy; and corruption/negative controls for every cited erratum.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
