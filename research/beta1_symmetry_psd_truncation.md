# Beta=1 finite-box truncation certificate and exact symmetry-block reduction for the 4D SU(2) Wilson `1^3` slice

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (exact finite group algebra): centre × axis-permutation symmetry reduction of the character-truncated gauge-invariant state space at cutoff `N=4`: sectors `285, 3×192, 3×134, 96`; neutral `S_3` multiplicities `(triv,sign,std)=(64,37,92)`; triple `(21,15,30)`; single-wrap `S_2` splitting `(even,odd)=(100,92)`; pair `S_2` splitting `(76,58)`; distinct real-symmetric block parameters `21,842` versus `924,120` full (`42.31×` reduction, largest block `100`). Independently recomputed from character projectors.
  2. `PROVED` (exact rational enclosures): at `beta=1`, `nmax=4`, outward-rounded `Fraction` Bessel/exponential enclosures of the sectorwise trace/tail constants `mu_e=e^3 max_{Q_e}D` and `delta_e=e^3 Tr(Q_e D)`, plus symmetry-block-resolved tail bounds: `mu_000=8.20772e-5`, `mu_single=1.15419e-3`, `mu_pair=2.77230e-4`, `mu_111=6.65889e-5`; `delta_000=3.14000e-4`, `delta_single=1.57235e-3`, `delta_pair=1.42634e-3`, `delta_111=1.32146e-3`. Block refinement gives e.g. single-wrap odd `delta_odd=2.03841e-4`, `mu_odd=4.52733e-5` (25.5× below the even/sector `mu`).
  3. `PROVED-CONDITIONAL` (on the stored double-precision `beta=1`, `q8`, `nmax=4` raw spectrum, padded `±1e-10` relative): sectorwise PSD-index all-time bound gives `theta_10 <= 6.350934e-5 < delta=1.220778e-4` (margin `47.98%`) and `theta_9 <= 1.863281e-4 > delta`; hence `T_cert(1)=10`, equal to the numerical `T_min(1)=10`. Stable at padding `1e-8` and `1e-12`. Independent reimplementation also reproduces the prior `beta=3/2` `T_cert=16` and `beta=2` `T_cert=27` certificates to all printed digits.
  4. `OPEN` (minimal missing lemma): outward-rounded interval enclosures of the 10 symmetry-reduced blocks of `P_4 T P_4` at `beta≈1` (equivalently interval-certified quadrature/recoupling entries or block eigenvalues). This would upgrade claim 3 from `PROVED-CONDITIONAL` to unconditional finite-slice certified. Actual 4D SU(2) Wilson principal moving-box/continuum targets `X_N(s)<=1/8192`, `(B_tun)`, `(B°)`, `(P)`, Smith `E`, and mass gap remain `OPEN`.
- **Scope:** finite spatial `1^3` Wilson slice, character cutoff `nmax=4`, couplings `beta=1` (new certificate) and `beta=1.5, 2` (independent re-check); exact state-space/group algebra and exact rational bounds apply at `beta~1`. No actual-Wilson continuum/principal-box proof or counterexample.
- **Constants:** `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.2207776338377108e-4`; `N_abs(1)=9`, `N_min(1;1e-6)=10`; `T_cert(1)=10=T_min(1)`; `T_cert(3/2)=16`; `T_cert(2)=27`; `lambda_0^P(1,q8) in [5.245677894331, 5.245677895380]`.
- **Files:** `CLAIM.md`, `cert.py` (pure Python 3 stdlib, deterministic, read-only inputs, no third-party packages), `cert.log` (captured run, `6 PASS / 0 FAIL`, exit 0), this `REPORT.md`.
- **One-line public summary:** Exact symmetry-block reduction and rational tail bounds at the beta=1 4D SU(2) Wilson `1^3` slice, plus a conditional PSD-index all-time truncation certificate `T_cert(1)=10` matching the numerical threshold and independent confirmation of the `beta=3/2,2` certificates.
- **Opening exploited:** prior sectorwise PSD-index theorem and `beta=3/2,2` `T_cert=16,27`; prior exact symmetry-block decomposition and character-truncation tail architecture; the stored `beta=1` `q8` `nmax=4` raw spectrum and `beta=1.5,2` `q6` raw spectrum.
- **Ledger item moved:** `C01-L4` - moves the certified finite-slice truncation frontier to `beta=1` with `T_cert(1)=10=T_min(1)` (conditional on stored `q8` eigenvalues), supplies exact symmetry-block tail constants `delta_b, mu_b` at `beta=1`, and isolates exact interval-certified symmetry-block entries as the single missing lemma.

---

## 1. Opening exploited → result → status change

The prior fixed-slice chain had two complementary pieces. First, the character-truncated transfer operator `T=D^{1/2} K D^{1/2}` on the spatial `1^3` SU(2) Wilson slice commutes with the centre `Z_2^3` and axis permutations `S_3`, giving exact state-space blocks. Second, a sectorwise PSD-index compression lemma, applied to stored `q6` spectra at `beta=3/2,2`, gave all-time trace certificates `T_cert(3/2)=16` and `T_cert(2)=27`. The target regime `beta~1` had exact rational sharp-tail tables but no all-time PSD-index certificate at `beta=1`.

This report exploits the stored `beta=1`, `nmax=4`, `q8` raw spectrum and recomputes the exact rational tail constants at `beta=1`, then adds a symmetry-block-resolved version of the tail constants. Result: an independent pure-stdlib certificate at `beta=1` gives `T_cert(1)=10`, exactly matching the numerical `T_min(1)=10`; the first uncertified value `T=9` has upper bound `1.863281e-4>delta` and `T=10` has upper bound `6.350934e-5<delta` (48% margin). The independent reimplementation also reproduces the two inherited `beta=3/2,2` thresholds and their endpoint `theta_T^up` values.

**Status change.** `C01-L4` gains: (i) an exact symmetry-block tail table at `beta=1`; (ii) a conditional finite-slice certified threshold `T_cert(1)=10=T_min(1)`; (iii) a sharp isolation of the remaining exact-arithmetic gap (interval certification of the symmetry-block entries/eigenvalues). Actual 4D SU(2) Wilson targets are unchanged and remain `OPEN`.

---

## 2. Exact symmetry reduction (`PROVED`)

Gauge-invariant electric states for link labels `n=(n_1,n_2,n_3)`, `0<=n_i<=N`, have multiplicity
\[
\dim_3(n_1,n_2,n_3)=\#\{(j_1,j_2,j_3): 0\le j_i\le n_i,\ |j_1-j_2|\le j_3\le j_1+j_2\},
\]
with centre sector `e=(n_1\bmod 2,n_2\bmod 2,n_3\bmod 2)`. Axis permutations `S_3` act on `n` and on the intermediate `j` labels; a transposition swapping axes `a,b` and fixing `c` has phase `(-1)^{j_c}` on a fixed state (using `j_a=j_b`); a 3-cycle has phase `+1`. The diagonal weight `D_n=prod_i c_{n_i}` depends only on `n` and is `S_3`-invariant; `K` is also `S_3`-invariant. Hence `T` splits into independent blocks: `S_3` irreps `(triv,sign,std)` on fixed sectors `e=000,111`, and `S_2` `(even,odd)` stabilizers on the flux orbits `{100,010,001}` and `{110,101,011}`.

Using the character projector weights `w_\lambda(s) = (d_\lambda/|G|)\sum_{g:\,gs=s}\chi_\lambda(g)\,\mathrm{phase}_s(g)` exactly (no floating point), we independently enumerate:

| `N` | total | sectors `(000; single; pair; 111)` | neutral `(triv,sign,std)` | triple `(triv,sign,std)` | single `(even,odd)` | pair `(even,odd)` | distinct params |
|---:|---:|---|---|---|---|---|---:|
| 1 | 15 | `1, 1, 2, 5` | `(1,0,0)` | `(2,1,1)` | `(1,0)` | `(2,0)` | 10 |
| 2 | 99 | `28, 14, 8, 5` | `(10,2,8)` | `(2,1,1)` | `(8,6)` | `(6,2)` | 180 |
| 3 | 421 | `28, 39, 60, 96` | `(10,2,8)` | `(21,15,30)` | `(22,17)` | `(36,24)` | 2,282 |
| 4 | 1359 | `285, 192, 134, 96` | `(64,37,92)` | `(21,15,30)` | `(100,92)` | `(76,58)` | 21,842 |
| 5 | 3633 | `285, 375, 508, 699` | `(64,37,92)` | `(129,112,229)` | `(195,180)` | `(272,236)` | 148,603 |

At `N=4` the full real-symmetric parameter count is `1359·1360/2=924,120`; the distinct symmetry-reduced blocks (using one representative of each `S_3`-permuted flux sector copy) require `21,842`, ratio `42.31×`, largest block multiplicity `100`. These values independently reproduce the earlier table.

---

## 3. Exact rational tail constants at `beta=1` (`PROVED`)

Pure-`Fraction` positive Bessel series for `c_n(1)=2I_{n+1}(1)` and exponential series for `e^3` (tail `<1e-55` relative; series truncated at `NTOP=56`; explicit enumeration of tail states to `NM=24` plus the rigorous union bound for `max n_i>24` using `c_{n+1}/c_n <= beta/(2(n+2))`). Values are outward-rounded upper bounds scaled by `10^{60}`:

| sector class | `a_e^2` (retained max `D`) | `b_e^2` (omitted max `D`) | `mu_e^hi=e^3 b_e^2` | `delta_e^hi=e^3 Tr(Q_e D)` |
|---|---:|---:|---:|---:|
| `(0,0,0)` | 1.444116303 | 4.086383998e-6 | 8.207721668e-5 | 3.139998437e-4 |
| `(1,0,0)` ×3 | 0.3468676724 | 5.746389368e-5 | 1.154193158e-3 | 1.572353425e-3 |
| `(1,1,0)` ×3 | 0.08331543793 | 1.380246661e-5 | 2.772299527e-4 | 1.426337740e-3 |
| `(1,1,1)` | 0.02001184529 | 3.315265854e-6 | 6.658889472e-5 | 1.321461616e-3 |

These reproduce the earlier printed `beta=1` sector table within its digits.

**Symmetry-block refinement.** Summing the exact projector weights over omitted states (explicit `n_i<=12`, plus the remaining sector union bound) gives certified upper bounds per irreducible block:

| sector | block | `delta_block^hi` | `mu_block^hi` |
|---|---|---:|---:|
| `(0,0,0)` | triv | 9.370482e-5 | 8.207722e-5 |
| `(0,0,0)` | sign | 1.096179e-5 | 3.219487e-6 |
| `(0,0,0)` | std | 2.093332e-4 | 8.207722e-5 |
| `(1,0,0)` | even | 1.368512e-3 | 1.154193e-3 |
| `(1,0,0)` | odd | 2.038410e-4 | 4.527335e-5 |
| `(1,1,0)` | even | 7.180677e-4 | 2.772300e-4 |
| `(1,1,0)` | odd | 7.082701e-4 | 2.772300e-4 |
| `(1,1,1)` | triv | 2.871748e-4 | 6.658889e-5 |
| `(1,1,1)` | sign | 1.533124e-4 | 6.658889e-5 |
| `(1,1,1)` | std | 8.809744e-4 | 6.658889e-5 |

The block tail bounds sum to the sector tail bounds (trace of the full isotypic projectors), and all `mu_block^hi <= mu_sector^hi`. The odd single-wrap block has `mu` 25.5× below the sector/even value; the neutral block sign has `mu` 25.5× below its sector value. These constants are ready inputs for a blockwise PSD-index certificate once block-resolved eigenvalues exist.

---

## 4. Sectorwise PSD-index all-time certificate at `beta=1` (`PROVED-CONDITIONAL`)

Let `T_e` be the sector-`e` part of the full transfer operator, `P_e` the `nmax=4` projection, `Q_e=1-P_e`, `B_e=P_e T_e P_e`. The proven index-wise PSD compression lemma gives
\[
\lambda_k(T_e)\le \lambda_k(B_e)+\|Q_e T_e Q_e\|\le \lambda_k^{P,hi}+\mu_e,
\]
with `lambda_0(T_e)>=lambda_0^P` and omitted tail `sum_{k>=dim P_e}lambda_k(T_e)<=Tr(Q_e T_e)<=e^3 Tr(Q_e D)=delta_e`. Therefore for every integer `T>=1`,
\[
\theta_T:=\sum_{j\ge1}(\lambda_j(T_{\rm full})/\lambda_0(T_{\rm full}))^T
\le (\lambda_0^{P,lo})^{-T}\left[\sum_e\sum_{k=j_e}^{d_e-1}(\lambda_k^{P,hi}+\mu_e^hi)^T+\sum_e \delta_e^hi(\mu_e^hi)^{T-1}\right],
\]
with `j_e=1` for `e=000` and `j_e=0` otherwise. The only non-exact inputs are the stored `beta=1,q8,nmax=4` `eig_raw` values, each padded by `±1e-10` relative (covering diagonalizer rounding, not quadrature error). Exact rational Bessel/exp intervals supply `mu_e^hi`, `delta_e^hi`, `delta`; outward fixed-point power sums at scale `10^{60}` supply the right-hand side.

Using the stored `q8` raw spectrum (1359 eigenvalues, sector dimensions `285,3×192,3×134,96`; `lambda_0^P in [5.245677894331,5.245677895380]`):

| `T` | `theta_T^up` (PSD-index) | `<=delta`? | margin / excess |
|---:|---:|---|---:|
| 7 | 1.604304e-3 | no | +12.14× |
| 8 | 5.466934e-4 | no | +3.478× |
| 9 | 1.863281e-4 | no | +0.526× |
| **10** | **6.350934e-5** | **YES** | **47.98% below** |
| 11 | 2.164735e-5 | YES | 82.27% below |
| 12 | 7.378611e-6 | YES | 93.96% below |

Hence `T_cert(1,q8)=10`, matching the numerical `T_min(1)=10`. At `T=9` the bound is **not certified** (upper bound exceeds `delta`); at `T=10` it is certified. Sensitivity: changing the eigenvalue padding from `1e-10` to `1e-8` or `1e-12` leaves `T=9` uncertified and `T=10` certified.

**Independent re-check of inherited `beta=3/2,2` certificates.** The same implementation on the stored `q6` raw spectrum gives `beta=3/2`: `theta_15^up=1.9629484746e-4>delta`, `theta_16^up=1.0326517175e-4<delta`, so `T_cert=16`; `beta=2`: `theta_26^up=1.7140946734e-4>delta`, `theta_27^up=1.1771642753e-4<delta`, so `T_cert=27`. Both reproduce the inherited endpoints to printed precision.

---

## 5. Minimal missing lemma and scope

**Minimal missing lemma (exact symmetry-reduced entry certification).** For each of the 10 representative symmetry blocks at `N=4` (sizes `64,37,92,100,92,76,58,21,15,30`) and `beta=1`, produce outward-rounded interval enclosures of the block matrix elements of `P_4 T P_4` (or at least of its block eigenvalues with a lower bound on the vacuum top eigenvalue), to a relative width small against the 48% `T=10` margin. Because `T` commutes with the centre and `S_3`, this requires only the two fixed blocks (`S_3` irreps) and one representative per flux orbit (`S_2` even/odd), not the full `1359×1359` matrix. The existing symmetric state-space and block-tail constants are already exact; what is missing is interval certification of the block entries/spectra. The current `T_cert(1)=10` statement is therefore `PROVED-CONDITIONAL` on stored double-precision quadrature eigenvalues.

**Why exact floating quadrature is not enough.** The stored `q8` spectrum has finite quadrature error (`X_1` shifts `-0.27%` `q5→q6` and `-0.043%` `q6→q8` at `beta=1`); padding covers diagonalizer rounding only. The `48%` margin and the `q5/q6/q8` stability of `T_min=10` make the result numerically robust, but a formal interval certificate must bound the quadrature error itself.

**Scope guard.** All statements above are for the fixed spatial `1^3` Wilson slice, character cutoff `nmax=4`, at `beta=1, 3/2, 2`. They do not establish actual 4D SU(2) Wilson `X_N(s)<=1/8192` on a moving principal/post-asymptotic-freedom box, `(B_tun)`, `(B°)`, `(P)`, Smith `E`, or a continuum mass gap; those remain `OPEN`.

---

## 6. Reproducibility and checks

Run `python3 cert.py` from this directory. It uses only Python 3 stdlib (`csv, math, os, sys, fractions, collections`), reads two stored spectrum CSV files read-only, and writes `cert.log`. Output ends with `6 PASS / 0 FAIL` and exit code 0:

- `CHECK PASS beta=1 T_cert equals T_min 10`
- `CHECK PASS beta=1 T=9 not certified by bound`
- `CHECK PASS symmetric N=4 dims/params`
- `CHECK PASS corruption: delta->0 rejects T=10`
- `CHECK PASS corruption: scaling P eigenvectors by 1.1 rejects T=10`
- `CHECK PASS block mu <= sector mu and block delta_hi positive`

The two corruption controls confirm the certificate is non-vacuous (forcing `delta` to zero or scaling retained eigenvalues by `1.1` flips `T=10` to rejected). The symmetry counts, Bessel/exp enclosures, block tail bounds, `beta=1` certificate, and `beta=3/2,2` re-check all run in one deterministic pass.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
