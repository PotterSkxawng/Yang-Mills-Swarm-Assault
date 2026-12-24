# earlier report - Exact two-plaquette determinant-tail feedback and coordinate-dependence of the local SU(2) `B_eff` residual

**Integrator card**

- **Claims/labels:** (i) `PROVED` (exact finite-model computation): the determinant-tail functionals `(L_G,Q_G)` used for the pinned Gaussian-determinant `B_eff` residual are **not invariant** under changing the fluctuation coordinate from the right-multiplicative tangent `U_A e^{iB} e^{iδ}` to the additive exponent shift `U_A e^{i(B+δ)}`; non-Abelian commutators first enter at `O(Bδ)`. In the single-plaquette `m^2=1` multiplicative model the right-tangent seed values are `(L_G,Q_G)=(-6155/12288, 361/2048)`, while the additive-coordinate exact computation gives `(-4015/9216, 625/4608)` (difference `(-593/9216, -128/4608)`). (ii) `PROVED` (exact finite-model computation): for the coupled two-plaquette SU(2) Wilson ladder (7 links, shared vertical, additive exponent coordinate, `m^2=1`, background links 0 and 6) the exact determinant tail is `L_G=-2445385/72013536`, `Q_G=2449225/144027072`. (iii) `COUNTEREXAMPLE` (finite local model only): the determinant feedback is not additive/local per plaquette (`L_G,ladder != 2 L_G,1plaq`) and its contraction-cascade shift `L_G/(1-λ)+Q_G/(1-λ)^2` changes sign between `λ=0` (negative) and `λ=3/4` (positive), so no structural sign or single-plaquette universality for `B_eff-B_L` follows from Gaussian-determinant structure. **Actual 4D SU(2) Wilson `B_eff=B_L`/`≤B_L` and C11-L6 remain `OPEN`; no toy-to-Wilson claim.**
- **Scope:** finite gauge-fixed local regulator models (`m^2=1`), exact `Fraction` arithmetic; not Balaban's 4D block covariance and not comparable to `B_L`.
- **Files:** `the working archive report/CLAIM.md`, `REPORT.md`, `w39_204_checks.py`, `run.log`, `check_extract.py`, `check_extract.log`.
- **Public summary:** Exact rational computation shows the local SU(2) Gaussian-determinant feedback constants depend on the non-Abelian fluctuation coordinate and are non-additive on a two-plaquette ladder; the determinant cascade realizes both signs of the `B_eff-B_L` shift, so Gaussian-determinant structure alone does not fix the pinned `B_eff` sign.
- **Opening exploited:** report C16 exact determinant-tail opening (earlier report §3.2 single plaquette; earlier report §9 / earlier report §2.3 next-wave pinned `B_eff` computation).
- **Ledger item moved:** C11-L6 (pinned Gaussian-determinant `B_eff` exact computation), with direct bearing on C11-L4 (`B_eff=B_L` residual).

## 1. Exact finite-model results (`PROVED`)

We implemented an independent pure-stdlib exact-rational SU(2) Wilson model: links `U_k = U_A(k) e^{iB_k}` in the multiplicative convention, mass regulator `m^2 I` on all `3·n_links` fluctuation coordinates, and the gauge-fixed background-dependent Gaussian determinant `O_G(B) = -½ log det K(B)`, `K(B)` the fluctuation Hessian. The two background jet variables `A_0,A_1` are carried in an exact dual ring (`1,d0,d1,d01`); all computations use `fractions.Fraction`.

For a homogeneous quartic action `S = 1 - scalar(P)`, the right-tangent Hessian used by earlier report is `K_rt(B)_{uv}=∂²_{δ_uδ_v} S[U_A e^{iB}e^{iδ}]|_{δ=0}`, while the additive-coordinate Hessian is `K_add(B)_{uv}=∂²_{δ_uδ_v} S[U_A e^{i(B+δ)}]|_{δ=0}`. Since `e^{iB}e^{iδ} != e^{i(B+δ)}` for `su(2)` elements, `K_rt != K_add` at order `Bδ`. Both have the same `M0=K(0)` (hence the same covariance `C(A)` and pure-Wilson one-loop observables), but different `M_i=∂_{B_i}K(0)` and `M_{ij}=∂²_{B_iB_j}K(0)`.

**Single plaquette (verification of implementation).** In the additive-coordinate calculation the pure/static checks reproduce the known exact values: `c_2^pure=6725/18432`, `L(S_W)=-205/384`, `Q(S_W)=1/8`, and the full Hessian `K(B)` extracted from homogeneous pieces `V_2,V_3,V_4` agrees entry-by-entry (all four J components) with direct differentiation of `S(B+δ)` at rational test `B` (`check_extract.py`: `mismatch count 0`). The resulting determinant-tail feedback is exactly
```
L_G^add = -4015/9216 = -0.435655381944...,   Q_G^add = 625/4608 = 0.135633680556...,
```
whereas the right-tangent published seed values are `(-6155/12288, 361/2048) = (-0.500895182292..., 0.176269531250...)`. Thus the difference `(-593/9216, -128/4608)` is a genuine non-Abelian coordinate artifact of the local determinant-tail definition, not rounding.

**Coupled two-plaquette ladder (new exact computation).** Seven links `h0,h1,v0,v1,v2,t0,t1`; plaquettes `[h0,v1,t0^{-1},v0^{-1}]` and `[h1,v2,t1^{-1},v1^{-1}]` sharing `v1`; backgrounds on `h0` (`A_0`) and `t1` (`A_1`); `m^2=1`; additive exponent coordinate. Exact checks: `C(A)M_0=I` and `M_0M_0^{-1}=I` in the J ring; `V_d` sizes `4,42,100,479` per plaquette; the computation yields
```
L_G^lad = -2445385/72013536 = -0.033957296584...,
Q_G^lad =  2449225/144027072 =  0.017005309946...
```
The ladder is not `2×` the single-plaquette additive value (`2L_G^add=-8030/9216`), demonstrating non-additivity of determinant-generated feedback under one shared link.

**Contraction cascade (`PROVED` exact rational).** For a scalar cascade `R'=λR+G`, the exact quadratic tail law gives `B_eff(λ)-c_2^0=L_G/(1-λ)+Q_G/(1-λ)^2`. For the ladder:
- `λ=0`: `-2441545/144027072 < 0`;
- `λ=3/4`: `4L_G+16Q_G = 19624520/144027072 > 0`.
Hence the Gaussian-determinant cascade changes sign of the `B_eff-c_2^0` shift as a function of the tail contraction. The single-plaquette additive cascade likewise straddles (`λ=0`: `-2765/9216<0`; `λ=3/4`: `3940/9216>0`). This confirms and sharpens the finite-model obstruction: determinant/Gaussian/Wick structure does not determine the sign of `B_eff-B_L`; the actual 4D Balaban covariance and `R_*^G` remain required and `OPEN`.

## 2. Reproduction and limits

From `the working archive report/`: `python3 -u w39_204_checks.py` (`run.log`): single-plaquette additive recomputation `L_G=-4015/9216`, `Q_G=625/4608`; ladder `L_G=-2445385/72013536`, `Q_G=2449225/144027072`; exact J-inverse and covariance checks PASS; expected seed-value check is intentionally FAIL and records the coordinate discrepancy. `check_extract.py` validates `K(B)` extraction against direct Hessian differentiation at rational `B` (mismatch 0, all J components). Deterministic, pure stdlib, no network or external reads beyond seed definitions.

**Credits/inputs:** earlier report `REPORT.md`/`w36_218_checks.py` (single-plaquette right-tangent values and link convention), earlier report §9 and earlier report §2.3 (pinned `B_eff` residual opening). No files copied; all code written here.

**Exact labels:** finite-model exact rational identities, coordinate-difference witness, ladder determinant-tail fractions, and cascade sign straddle: `PROVED`/`COUNTEREXAMPLE` in the stated finite local model classes only. Actual 4D SU(2) Wilson `c_2^∞=B_L`, `B_eff=B_L`, `B_eff≤B_L`, C11-L6 closure, mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
