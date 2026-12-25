# Sign erratum and Abel-summation repair for the accumulated-residual Fatou constant in moving-CFN

## Integrator card

- **Exact claims/labels.**
  1. `ERRATUM` + `COUNTEREXAMPLE` (abstract normal-form class only): the accumulated-residual comparison of the prior report states `Psi_B(v_N)-Psi_B(h) = -E_N/A + R_N` with `|R_N| <= Eps(A,B,M_e) = C_0*8*pi^2/(27A^2) + M_e/(4A)`. The sign of the accumulated-residual term is wrong, and the `R_N` defined by that displayed equation violates the displayed bound on an explicit admissible tuple (A=1, B=1/2, U_*=6, h=10, N=1000, e_k=1/8 for k<N): `Psi(v_N)-Psi(v_h)` lies in `[124.8603600119717, 124.8603600119718]`, whereas `-E_N/A + Eps <= -90.8256727700476`. The proof step bounding `(B/(A^2 U_*)) sum |e_k|` by `M_e/(4A)` also silently assumes absolute summability for sign-changing residuals.
  2. `PROVED` (abstract normal-form class): the corrected identity is `Psi_B(v_N)-Psi_B(h) = +E_N/A + R_N^corr` with `R_N^corr := -sum_{k<N} delta_k`, where `delta_k = Psi_B(v_k)-Psi_B(v_{k+1})-1+e_k/A = B e_k/(A^2 v_k) + rho_k`, `|rho_k| <= C_0/v_k^2`. Summation by parts gives the rigorous replacement constant
     `Eps_Abel(A,B,U_*,M_e) := C_0*8*pi^2/(27A^2) + 2B M_e/(A^2 U_*)`,
     and therefore `|v_N-h| <= W_Abel := (4/3)(M_e + A*Eps_Abel)` uniformly in N.
  3. `PROVED`: `Eps_Abel <= Eps_old` whenever `B/(A U_*) <= 1/8` (strict if `B M_e>0`); in the certified example `Eps_Abel = 23.7576605632857 < Eps_old = 34.1743272299524` and `W_Abel = 38.3435 < W_old = 52.2324`. For larger `B/(A U_*)` the Abel `M_e`-term is up to twice the printed one; the displayed old constant is not established by the printed proof there.
  4. `CERTIFIED COMPUTATION`: `python3 checks.py > checks.log` gives **SUMMARY PASS=23 FAIL=0 TOTAL=23** using exact rational/dyadic interval arithmetic; the sign counterexample is certified by rational enclosures, not floating-point sampling.
- **Scope/constants.** Abstract scalar normal-form class `v_{k+1}=v_k-A-B/v_k+e_k`, `A>0`, `B>=0`, `U_*>=max(6A,4B/A,4)`, `h>=U_*`, `|e_k|<=A/4`, `M_e=sup_N|sum_{k<N}e_k|<infinity`; `Psi_B(v)=v/A-(B/A^2)log v`, `C_0=B^2/A^2+3B/2`. Gauge constants `c_G=11/(3pi^2)`, `c_*=17/(3pi^4)`, `gamma_2=51/121` are only control values; no actual-Wilson constant is computed.
- **Files.** `CLAIM.md`, `REPORT.md`, `checks.py` (pure stdlib, deterministic, no external reads), `checks.log`.
- **One-line public summary.** The accumulated-residual Fatou comparison for moving-CFN has a sign error and an invalid absolute-value step for sign-changing residuals; an explicit certified counterexample refutes the printed identity, and an Abel-summation proof yields a corrected explicit constant that is sharper in the `B/(A U_*)<=1/8` regime.
- **Opening exploited.** The accumulated-residual theorem and sharp `alpha>1` coarse frontier for the moving-CFN normal form, specifically its displayed Theorem 1 identity and explicit `Eps` bound; earlier computations had not tested the sign or the replacement of `sum |e_k|` by `M_e`.
- **Ledger item moved.** C12-L4 (intrinsic/accumulated-residual estimate) corrected in abstract scope; C12-L2 explicit normal-form window constant updated; C12-L5 erratum recorded; C12-L6 certified computation. Actual-Wilson inputs remain OPEN.

## 1. Setting and exact one-step expansion

For the scalar normal form
```
v_{k+1} = v_k - A - B/v_k + e_k,     v_k >= U_* > 0,
```
put `d_k := v_k-v_{k+1} = A+B/v_k-e_k`, `x_k := d_k/v_k`, and `Psi_B(v):=v/A-(B/A^2)log v`. Under `U_*>=max(6A,4B/A,4)` and `|e_k|<=A/4`:
```
3A/4 <= d_k <= 3A/2,    0 < x_k <= 1/4,    v_{N-m} >= U_*+(3A/4)m.
```
The exact one-step difference is
```
Psi_B(v_k)-Psi_B(v_{k+1}) = d_k/A + (B/A^2)log(1-x_k).
```
Using `log(1-x)=-sum_{n>=1}x^n/n`, `d_k/A=1+B/(A v_k)-e_k/A`, and
```
B/(A v_k) - (B/A^2)x_k = B e_k/(A^2 v_k) - B^2/(A^2 v_k^2),
```
one obtains the exact identity
```
delta_k := Psi_B(v_k)-Psi_B(v_{k+1}) - 1 + e_k/A
        = B e_k/(A^2 v_k) + rho_k,
rho_k  = -B^2/(A^2 v_k^2) - (B/A^2) sum_{n>=2} x_k^n/n.
```
Since `x_k <= 1/4`, `sum_{n>=2} x_k^n/n <= x_k^2/(2(1-x_k)) <= (d_k/v_k)^2 * 2/3 <= (3A^2/(2v_k^2))`, hence
```
|rho_k| <= (B^2/A^2 + 3B/2)/v_k^2 = C_0/v_k^2.             (1.1)
```
This sign `+B e_k/(A^2 v_k)` is the source of the error: positive `e_k` slows the decrease of `v_k`, so it increases `Psi_B(v_k)-Psi_B(v_{k+1})` at first order, not decreases it.

## 2. Telescoping and the sign error

Summing `Psi_B(v_k)-Psi_B(v_{k+1}) = 1 - e_k/A + delta_k` over `k=0,...,N-1`:
```
Psi_B(v_0)-Psi_B(v_N) = N - E_N/A + sum_{k<N} delta_k,    E_N := sum_{k<N} e_k.
```
For the tuned initial value `Psi_B(v_0)=Psi_B(h)+N`, it follows that
```
Psi_B(v_N)-Psi_B(h) = E_N/A - sum_{k<N} delta_k
                    = +E_N/A + R_N^corr,     R_N^corr := -sum_{k<N} delta_k.   (2.1)
```
The prior report instead printed `Psi_B(v_N)-Psi_B(h) = -E_N/A + R_N`. Even before estimating `R_N`, the sign of `E_N/A` is opposite to (2.1). Its proof then writes the per-step error bound `|delta_k| <= C_0/v_k^2 + B|e_k|/(A^2 v_k)`, sums it to `C_0 sum v_k^{-2} + (B/(A^2 U_*)) sum |e_k|`, and replaces `sum |e_k|` by `M_e`. For sign-changing residuals with bounded partial sums, `sum |e_k|` is not bounded by `M_e`; the replacement is not justified. (For constant-sign `e_k` the replacement is valid, but the sign error in (2.4) of the prior report still makes its displayed identity and `R_N` bound false.)

## 3. Certified counterexample to the printed identity and bound

Take the rational admissible data
```
A=1, B=1/2, U_*=6, h=10, N=1000, e_k=c:=1/8 for 0<=k<N.
```
The hypotheses hold: `U_*=6 >= max(6,4B/A,4)=6`, `h=10>=6`, `0<c=1/8<=A/4=1/4`, and `E_N=Nc=125`, `M_e=125` (with `e_k=0` for `k>=N`). The tuned initial value satisfies `Psi_B(v_0)=Psi_B(10)+1000`. Rational dyadic interval arithmetic gives:
```
v_0  in [1012.308701875858..., 1012.308701875858...],
v_N  in [136.166004848106..., 136.166004848106...],
all v_k >= v_N >= 136.166 > U_*=6 (no tube exit),
Psi_B(v_N)-Psi_B(h) in [124.8603600119717, 124.8603600119718].
```
Hence the printed identity would require
```
R_N = Psi_B(v_N)-Psi_B(h)+E_N/A in [249.8603600119717, 249.8603600119718],
```
while the printed bound is
```
Eps_old = C_0*8*pi^2/(27A^2) + M_e/(4A)
        in [34.1743272299524, 34.1743272299524].
```
Thus `|R_N| > Eps_old` by a factor exceeding 7, and the printed equation `Psi(v_N)-Psi(h)=-E_N/A+R_N` with `|R_N|<=Eps_old` is false (its right side is at most `-125+34.175<0`, while its left side is `>124`). The corrected residual is
```
R_N^corr = Psi_B(v_N)-Psi_B(h)-E_N/A in [-0.1396399880283, -0.1396399880283],
```
and the corrected Abel bound gives
```
Eps_Abel = C_0*8*pi^2/(27A^2) + 2B M_e/(A^2 U_*)
         in [23.7576605632857, 23.7576605632857],
```
so `|R_N^corr| <= Eps_Abel` holds with wide margin. The window constants are
```
W_old  = (4/3)(M_e + A*Eps_old)  in [52.2324, 52.2324],
W_Abel = (4/3)(M_e + A*Eps_Abel) in [38.3435, 38.3435].
```

## 4. Corrected theorem and Abel-summation proof

**Theorem (corrected accumulated-residual Fatou comparison; `PROVED`, abstract normal-form class).** Let `A>0`, `B>=0`, `U_*>=max(6A,4B/A,4)`, `h>=U_*`, and `|e_k|<=A/4` for `0<=k<N`. Suppose `M_e:=sup_{0<=n<=N}|E_n|<infinity`, `E_n=sum_{k<n}e_k`, and the tuned orbit `Psi_B(v_0)=Psi_B(h)+N` satisfies `v_k>=U_*` for `0<=k<=N`. Then with `R_N^corr` defined by (2.1):
```
|R_N^corr| <= Eps_Abel(A,B,U_*,M_e)
             := C_0*8*pi^2/(27A^2) + 2B M_e/(A^2 U_*),
|v_N-h| <= W_Abel := (4/3)(M_e + A*Eps_Abel).                    (4.1)
```
**Proof.** By (1.1) and telescoping, `R_N^corr = -sum delta_k = -(B/A^2)sum e_k/v_k - sum rho_k`. The `rho` sum is bounded by
```
sum_{k<N} |rho_k| <= C_0 sum_{k<N} 1/v_k^2
 <= C_0 sum_{m>=1} (3Am/4)^-2
 = C_0*(16/(9A^2))*(pi^2/6)
 = C_0*8*pi^2/(27A^2).
```
For the `e_k` term, let `w_k:=1/v_k` (nondecreasing, `0<w_k<=1/U_*`) and `E_k=sum_{j<k}e_j` (`|E_k|<=M_e`). Summation by parts gives
```
sum_{k<N} e_k w_k = E_N w_{N-1} + sum_{j=1}^{N-1} E_j (w_{j-1}-w_j),
```
so, because `w_j>=w_{j-1}` and `w_{N-1}<=1/U_*`,
```
|sum_{k<N} e_k/v_k| <= M_e w_{N-1} + M_e(w_{N-1}-w_0) <= 2M_e/U_*.
```
This proves `|R_N^corr|<=Eps_Abel`. Finally `Psi_B'(w)=1/A-B/(A^2w) in [3/(4A),1/A]` on `[U_*,infinity)` (since `U_*>=4B/A`); from (2.1), `|Psi_B(v_N)-Psi_B(h)|<=M_e/A+Eps_Abel`, and the mean-value lower bound `3/(4A)` gives `|v_N-h|<=(4A/3)(M_e/A+Eps_Abel)=W_Abel`. The same estimate applied to the `B<=B_L` comparison of the prior report repairs forward containment with `Eps_Abel` and the corrected sign. `square`

**Relation to the printed constant.** Since `B/(A U_*)<=1/4`, the Abel term is at most `M_e/(2A)`, i.e. at most twice the printed `M_e/(4A)` term. Precisely,
```
Eps_Abel <= Eps_old  <=>  2B/(A^2 U_*) <= 1/(4A)  <=>  B/(A U_*) <= 1/8.
```
Thus in the `B/(A U_*)<=1/8` regime the corrected proof both fixes the sign and strictly sharpens the printed constant whenever `B M_e>0`; for `B/(A U_*)>1/8` the Abel bound is up to a factor 2 weaker in its `M_e` term. The downstream qualitative consequences that use only absolute values and a finite explicit constant (two-sided window, forward containment with enlarged threshold, and the `alpha>1` sharpness/`alpha<=1` failure separations of the prior report) survive with `Eps_Abel` and `W_Abel`; the sign and the printed `R_N` bound do not.

## 5. Reproducibility and independent checks

`python3 checks.py > checks.log` (pure Python 3 stdlib, deterministic, reads no files) gives **SUMMARY PASS=23 FAIL=0 TOTAL=23**. Sections:
- **S0** rational interval engine: Machin `pi` interval width `2.629e-135`, `ln 2` exact atanh bracket width `3.45e-60`, exact `gamma_2=51/121`, `c_*>0.058`.
- **S1** exact rational one-step expansion: `B/(Av)-(B/A^2)x = B e/(A^2v)-B^2/(A^2v^2)`, positivity of the `e` coefficient, and matching of the series formula with the definition.
- **S2** certified counterexample: dyadic rational interval bracket for `v_0`, 1000-step interval orbit with `v_k>=136.166>U_*`, rational enclosures of `Psi(v_N)-Psi(h)`, `R_N`, `Eps_old`, `R_N^corr`, `Eps_Abel`; assertions that the printed `R_N` exceeds `Eps_old` and that `|R_N^corr|<=Eps_Abel`.
- **S3** exact rational summation-by-parts identity, Abel bound sample, sharpening condition, corrected window bound.
- **S4** inherited control identities (sharpened `C_v=478/675 < 317/100`, saturated partial sum `4(1-2^-12)`, normalization minimax `1/4`) and an explicit actual-Wilson scope guard.

## 6. Limits, consumer note, credits

- **Actual 4D SU(2) Wilson status:** unchanged `OPEN` for literal L10, `(E1)`, `(SI+)`/moving coboundary, scalar sequence `b_k^0=c_{2,k}^0(R_*^G)`, `B_eff<=B_L`/`=B_L`, transient centering, named Smith/Balaban readings, UV transfer, existence, and mass gap. Everything proved here is an abstract scalar normal-form identity/estimate; the counterexample is a tuple in that abstract class, not a 4D Wilson counterexample.
- **Consumer note:** downstream uses of the accumulated-residual comparison should replace the printed sign `-E_N/A` by `+E_N/A`, use `R_N^corr=-sum delta_k`, and use `Eps_Abel`/`W_Abel` unless an additional absolute-summability hypothesis `sum|e_k|<=M_e` is assumed (in which case the sharper `min(M_e/(4A), 2B M_e/(A^2U_*))` `M_e` term is valid). The `L_min^sum` clause itself remains a sufficient abstract coarse-target repair; no actual-Wilson clause is discharged.
- **Credits (context only):** Smith Zenodo 24094979 (CC-BY-4.0, unrefereed, conditional); Balaban RG papers; external survey credits are inherited from the prior reports and none supplies an actual-Wilson input. No unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
