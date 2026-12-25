# Certified sharp direct-`E` cutoff and polymer-tail bridge certificates

**Scope.** All statements below are exact operator/sequence algebra, exact rational/interval computation, or explicit positive canonical families in the abstract positive-partition class with the inherited Kotecký-Preiss (KP) finite-size envelope. They are **not** actual 4D SU(2) Wilson theorems; actual-Wilson `(UPT)`, `(R_0)`, `(CB0)/(CB1)`, `E`, and the mass gap remain open.

## Setting

For cutoff depth `r` and side `S>0` (closed under `S -> 2S`), let `Z_r(S)>0`, assume the pressure `F_r=lim_{S->inf} S^{-4} log Z_r(S)` exists, and put `G_r(S)=log Z_r(S)-F_r S^4=o(S^4)`, `rho_{N,K}=G_N-G_K`, and `D_r(S)=16 log Z_r(S)-log Z_r(2S)=16G_r(S)-G_r(2S)`. Then `D_N-D_K=16 rho_{N,K}(S)-rho_{N,K}(2S)`.

The inherited KP Cluster Lemma gives a finite `K(a,theta)` such that for translation-invariant compatible activities in the KP ball `||w||_a <= theta <= a/2` on a 4-torus of side `M>=2`,
`|G_M(w)| <= K(a,theta) M^4 e^{-aM/4}`.

For the repaired direct bridge `(RR_diag) => E`, each physical cutoff `N` supplies reference activities on the two diagonal tori `M_N=l0 L^N` and `2M_N`, so `D_N(h;l0)=16G_{M_N}(u_N)-G_{2M_N}(v_N)`.

## Results

1. **Exact finite-size envelope.** With `x=aM/4`,
   `|D_N| <= 16 K M^4 e^{-aM/4} + K(2M)^4 e^{-a(2M)/4} = 4096 lambda psi(x)`, where `lambda=K(a,theta)/a^4` and `psi(x)=x^4 e^{-x}(1+e^{-x})`. The exact coefficient is `16(1+e^{-x})<=32`; it is `<=17` iff `x>=4 ln 2`, so the earlier uniform coefficient `17` is false in general (certified witness `x=1/2`: `16(1+e^{-1/2}) in (25.7,25.8)`).

2. **Sharp direct-`E` cutoff.** Let `x_E(lambda)` be the unique root in `[4,inf)` of `psi(x)=1/(280576 lambda)` for `lambda>lambda_4=1/(280576 psi(4))`. Since `psi` is strictly decreasing on `[4,inf)`, the envelope gives `|D_N(h;l0)|<=2/137` for all `N>=N0` as soon as `x_N=a l0 L^N/4 >= x_E(lambda)`, i.e. for `K_0=max(N0, ceil((1/ln L) ln(4 x_E(lambda)/(a l0))))`. This replaces the earlier sufficient cutoff `x_safe=max(8, 2 ln(137*2^24 lambda/54))` by the exact envelope threshold; rational brackets of width `<=2e-12` and certified strict improvements (margins `1.709` to `15.450` in `x`) are given at 12 rational `lambda` values from `1e-6` to `1000`. For example `x_E(1) in [25.499186038,25.499186038]` while `x_safe(1)>35.133058`.

3. **Optimality for the KP-envelope class.** For every `lambda>lambda_4` and cutoff with `x_N>=4`, the positive canonical family `F_N=0`, `G_N(M_N)=+K M_N^4 e^{-aM_N/4}`, `G_N(2M_N)=-K(2M_N)^4 e^{-a(2M_N)/4}`, zero elsewhere, satisfies the KP envelope and attains `D_N(M_N)=4096 lambda psi(x_N)`. At `x_N=x_E(lambda)` this equals `2/137`; for `4<=x_N<x_E(lambda)` it exceeds `2/137` and `E` fails at `l0`. Hence no threshold below `x_E(lambda)` is valid for the black-box envelope route.

4. **Global classification.** `psi'(x)=x^3 e^{-x} h(x)` with `h(x)=(4-x)+e^{-x}(4-2x)` has a unique positive zero `x_m in (3.92395,3.92396)`, the unique global maximizer of `psi`, with `psi_max=psi(x_m) in [4.777967872499139,4.778016578369050]`. Put `lambda_c=1/(280576 psi_max) in [7.45936448078e-7,7.45944052040e-7]` and `lambda_4=1/(280576 psi(4)) in [7.46457402628e-7,7.46457402628e-7]` (`lambda_c<lambda_4`). If `lambda<=lambda_c`, the bound `4096 lambda psi(x)<=2/137` holds for all `x>0` (no cutoff). If `lambda_c<lambda<lambda_4`, the larger root lies in `(x_m,4)` (at `lambda=7.464e-7`: `3.995599159118<x_2<3.995599159120`). If `lambda>=lambda_4`, the larger root is `x_E(lambda)`.

5. **Exact response supremum.** `sup_{M>=2} M^4 e^{-aM/4} = (16/a)^4 e^{-4}` for `0<a<=8`, and `=16 e^{-a/2}` for `a>=8`. The max-form `max(16e^{-a/2},(16/a)^4 e^{-4})` equals the exact value for `a<=8` and strictly exceeds it for `a>8` (certified at 9 rational `a`; at `a=16` the ratio is `e^4/16>3`). Thus the response constant is exactly `C_resp^*(a,theta)=K(a,theta) g_a^*`.

6. **Certified oracle-split separations.**
   - Constant family `log Z_r=c`: `rho=0` (all `(R_p)` hold with `C_p=0`), `D=15c`. At `c=2/2055`, `D=2/137` exactly (boundary holds); at `c=1/15`, `D=1>2/137` and `E` fails.
   - Disjoint `3^k` profile (`L=3,gamma=1`): `D_N(1)=0` so `E` holds at `l0=1`, while at `S=3^k` the residual is `1/16` and the defect increment is `1`; `(R_0)` and `(R_0^D)` fail at `(K,C_0)=(3,1),(5,10),(7,100),(16,10^6)`.
   - Sparse `2^j` subsequence: `D_r=15` at `r=2^j` and `D_r=0` at `r=3*2^j`; `E` fails for every `K_0` despite an unbounded zero-defect subsequence.

7. **Integer cutoff improvements at `lambda=1`.** Certified exact vs inherited cutoff: `(L,a,l0)=(2,1,1)`: `K_0=7` vs `8`; `(2,2,1)`: `6` vs `7`; `(5,1,1)`: `3` vs `4`.

## Machine verification

A JSON package contains 28 exact rational certificates of 8 types (`psi_root` 12, `response_supremum` 9, `constant_family` 2, and one each of envelope coefficients, critical-point classification, disjoint profile, sparse subsequence, cutoff samples). An independent pure-stdlib verifier recomputes every claim from definitions using exact `Fraction` arithmetic and outward-rounded rational intervals for `exp`/`ln` (Taylor/atanh with exact remainder bounds; no floating-point trust). Verification result: `certificates=28 PASS=28 FAIL=0`. A corruption suite applies 44 mutations across all certificate types; all 44 are rejected (`PASS=44 FAIL=0`).

**Credit and limits.** Abstract positive-partition/KP-envelope results building on the internal dilation-defect/polymer-tail seed corpus; no external files were fetched or copied. `K(a,theta)` remains an unspecified finite constant, `lambda=K/a^4` is symbolic, and optimality is proved for the inherited KP envelope, not for actual Wilson measures.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
