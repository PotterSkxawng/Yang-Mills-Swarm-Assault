# report - E4 certified computation: exact N=1 (1,1,1)-slice spin-network engine and failure of naive character closure

**Slot:** report (Campaign C02, E4) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `EXACT/CERTIFIED`, `NUMERICAL`, `ERRATUM`, `OPEN`.

## 0. Bottom line

1. **`PROVED`/`EXACT/CERTIFIED` - exact N=1 4D `(1,1,1)`-slice spin-network engine.** We built the 15 gauge-invariant states on the smallest 4D SU(2) Wilson slice (`nmax=1`, link reps `n_i≤1`, auxiliary labels `x_i∈{0,2}`) as exact polynomials in the quaternion components of `U,V,W` over the radical ring `Q(i,√2,√3)`, with exact Haar S³ moments. Exact state orthonormality is machine-certified: all 15×15 inner products equal `δ_ab` exactly (`maxoff=0`, `logs/exact_engine_proto.log`). The single-link T-map basis is `{(0,0,0),(1,0,0),(1,2,-2),(1,2,0),(1,2,2)}` (5 maps, exact norms 1).

2. **`PROVED` - corrected exact commutator polynomial.** For unit quaternions `U=(u0,u1,u2,u3)`, `V=(v0,v1,v2,v3)`, the scalar part of `UVU^{-1}V^{-1}` is
   \[
   w_0=1-2(1-u_0^2)(1-v_0^2)+2\Bigl(\sum_{i=1}^3u_iv_i\Bigr)^2,
   \]
   **not** `2(u·v)^2−1` with the 4-dimensional dot product (the latter omits the scalar-component correction). Verified to 3.3e-16 against explicit quaternion multiplication (`logs/test_w0.log`). Consequently `χ_k([U,V])=U_k(w_0)` has exact bidegree support: `k=0` 1 term, `k=1` 10 terms, `k=2` 48 terms (`src/edge_w0.py`). This corrects the edge-polynomial construction used in our first prototype (which gave `K_vac=0.86409` instead of the converged value).

3. **`EXACT/CERTIFIED` rational pair-operator matrices.** For single-plaquette characters `χ_k([U,V])` we evaluated the exact pair matrices `M_k` on the 5×5 single-link product basis by exact polynomial moments:
   \[
   M_k[(a_1,a_2),(b_1,b_2)]=\sum_{(\alpha,\beta)}E_k[(\alpha,\beta)]\,\langle T_{a_1},T_{b_1}\,u^\alpha\rangle\,\langle T_{a_2},T_{b_2}\,u^\beta\rangle .
   \]
   All nonzero entries are **exact rationals** (no radicals survive): `M_0=I` (25 diagonal entries), `M_1` has 31 Hermitian product-pair entries, `M_2` has 35; exact vacuum entries are `M_0[00,00]=1`, `M_1[00,00]=1/2`, `M_2[00,00]=1/3`, matching the character-orthogonality theorem `∫_{U,V}χ_k([U,V])=1/(k+1)` (`logs/exact_n1_factor.log`).

4. **`ERRATUM` / exact obstruction to finite character closure.** `P_1 T P_1` on the 4D `(1,1,1)` slice is **not** a polynomial in `c_0,c_1,c_2` (and the analogous `k≤2N` closure claim is false):
   - `χ_k([U,V])` as a function of `U` contains adjoint representations `V_{2j}`, `j=0..k`, for every `k`; low conjugation sectors (`x≤2N`) do not truncate the character sum at `k≤2N`.
   - Moreover multiplying three plaquette pair operators and projecting only the external states (`P_1 K P_1`) cannot be evaluated by composing pair matrices restricted to `n_i≤1`: the intermediate single-link representations leave the cutoff. Our exact compressed composition gives vacuum `K_{00}(β=0.1)=1.082220667069878`, whereas converged direct quadrature (`su2_transfer_n4`, `(12,12,24,12)` and `(8,8,16,8)` agreeing to 1.5e-12) gives `1.084239521118430`; discrepancy `2.018854e-3` (`0.186%`). This is a certified obstruction to the naive "finite degree / compressed pair-operator" evaluation; an exact N=1 matrix requires either full-polynomial triple integration with character tail control or enlarged intermediate spaces. (`NUMERICAL` discrepancy; `PROVED` structural obstruction.)

5. **Attempted certified N=1 intervals: not completed.** The exact orthonormal basis, T-maps, moments, `w0`, and pair matrices `M_0,M_1,M_2` are completed and reproducible; assembling the full `P_1 T P_1` with the triple integral and rigorous Bessel tail was not finished in this slot. Therefore the first unconditional certified 4D `(1,1,1)`-slice intervals remain `OPEN` (report's conditional brackets stand; our obstruction shows their quadrature certification cannot be replaced by a finite `c_k` polynomial evaluation at `N=1`).

6. **Actual 4D SU(2) Wilson target remains `OPEN`.** No claim about `X_cont≤1/8192`, `(B_tun)`, or a mass gap is made. The Z2/3D testbeds and exact N=1 algebra are finite-box calibration only.

## 1. Files and reproduction

- `src/exact_engine_proto.py` - radical atoms, exact CG atoms, exact S³ monomial moments `(2b-1)!!/(2^B(B+1)!)`, exact quaternion polynomials for `D^n`, T-maps, singlets, exact state inner products;
- `src/edge_w0.py` - corrected exact biquadratic commutator polynomial `w0` and `χ_k=U_k(w0)` supports;
- `src/exact_n1_factor2.py` - exact pair-operator engine (`L`,`M_k`), state vectors;
- `src/validate_n1.py`, `src/test_w0.py`, `src/compare_C_K.py` - exact orthonormality, `w0` check, exact vs C quadrature diagnostics;
- logs `logs/exact_engine_proto.log`, `logs/validate_n1.log`, `logs/exact_n1_factor.log`, `logs/test_w0.log`, `logs/c_*.txt`.

Reproduce: `python3 src/validate_n1.py` (~1.5 s); `python3 src/test_w0.py` (~0.3 s).

## 2. OPEN

- Full exact `P_1 T P_1` with triple polynomial integral and rigorous Bessel tail (closes N=1 unconditional intervals); extension to `N=2` (14 single-link maps, 99 states); matching report's converged `K_vac=1.084239521118` from the exact engine; actual 4D principal-box `X_cont≤1/8192`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
