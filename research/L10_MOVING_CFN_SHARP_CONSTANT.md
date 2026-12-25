# Moving-CFN Sharp Constant, Quantitative B-Uniqueness, and the Lambda-Affine Saturated Transient Family

## Integrator card

- **Exact claims and labels:**
  1. **PROVED (abstract moving-CFN theorem, corrected threshold and sharpened constant).** Under the uniform step margin `C_c/U_* + C_r Φ_M(U_*) <= A/2` (with `Φ_M(U):=sup_{u>=U}u^{-2}(1+ln u)^M` explicit), `U_*>=max(3A,4C_a,1)`, and the normalization-free bounded moving coboundary, `v_k=u_k+a_k(δ_k)/u_k` satisfies `v_{k+1}=v_k-A-B/v_k+e_k` with
     ```
     |e_k| <= C_v^new v_k^{-2}(1+ln v_k)^M,
     C_v^new = (1+eps)^2 [ kappa^M (C_r+2C_theta) + 3A(|B|+C_c+C_a) + (4/3)|B|C_a ],
     eps=C_a/U_*^2,  v_-=(1-eps)U_*,  delta=-ln(1-eps),  kappa=1+delta/(1+ln v_-)<2.
     ```
     This is strictly smaller than the inherited `C_v=(16/9)[2^M(C_r+2C_theta)+3A(|B|+C_c+C_a)+(4/3)|B|C_a]` (and the older `4[...]` constant). At the rational test point `A=2/5, B=1/16, C_c=13/80, C_a=1/10, C_r=C_theta=0, M=0, U_*=6/5`, `C_v=478/675` sharpens exactly to `1417031/3110400=0.455578...` (ratio `0.64334`); at `U_*=2` it is `401759/960000=0.418499...`.
  2. **ERRATUM / THRESHOLD GAP (corrected).** The printed derivation `u_k <= (4/3)v_k => u_k^{-2} <= (16/9)v_k^{-2}` is the wrong inequality direction (`u=1/2,v=1` is an exact rational counterexample to that implication); the old final constant remains valid because the true bound is `u_k^{-2} <= (25/16)v_k^{-2}`, and `25/16 < 16/9`. The old log factor `2^M` is likewise far from sharp: `u_k/v_k in [1-eps,1+eps]` gives `kappa^M` with `kappa<1.41`. Separately, the inherited pointwise margin at `U_*` alone (with only `U_*>=max(3A,4C_a,1)`) is insufficient for `M>1` when `U_*<e^{M-1}` because `u^{-2}(1+\ln u)^M` is increasing up to `e^{M-1}`. An exact-rational/Decimal counterexample (`A=1/10,C_r=1/20,M=32,U_*=1,u_0=2^45`) satisfies the old hypotheses yet gives `u_1=1<u_0/2`, refuting the displayed comparability `u_{k+1}>=u_k/2`. The uniform margin with `Φ_M` repairs this; for `U_*>=e^{M-1}` it reduces to the inherited margin.
  3. **PROVED (explicit quantitative uniqueness of `B`).** For two bounded moving primitives `(a_k,B,theta_k)`, `(a'_k,B',theta'_k)` on a band `u_k >= h+(A/2)(N-k)`, `0<=k<N`,
     ```
     |B-B'| <= 2C_a/N + (2E_0/A) H_N (1+ln(h+2AN))^M / N,   E_0:=2C_theta+2L_a C_psi,
     ```
     where `H_N=sum_{k=1}^N 1/k <= 1+ln N`. Hence `B=B'` and `B` equals the Cesaro mean of `c_k(0)`. The error is not called summable; it is `O((log N)^{M+1}/N)` in the uniqueness bound.
  4. **PROVED (exact lambda-affine transient/saturated family; model class).** Let `lambda in (0,1)`, `R_{k+1}=lambda R_k+(1-lambda)R_*`, `c_2(R_*+δ)=B_eff+ell δ+q δ^2` stationary. Along the pure-Wilson orbit `δ_k=lambda^k δ_0`, put `d=ell δ_0`. Then: exact moving primitive `a(δ)=-ell δ/(1-lambda)-q δ^2/(1-lambda^2)`; exact minimax `inf_B sup_k |c_{2,k}-B|=|d|/2` attained at `B=B_eff+d/2`; exact averaged constant `sup_N sum_{k<N}|c_{2,k}-B_eff|=|d|/(1-lambda)` (sharp envelope, `=>|d|/((1-lambda)h)` weighted); literal physical-coordinate pointwise `(E1)` holds for a fixed `B` iff `d=0` (for affine `q=0`); and the transient absorption layer is sharpened from `C_{a,1}` to `D_0=|ell δ_0|+|q δ_0^2|<C_{a,1}`, with exact criterion `D_0 lambda^{k_*}u_{k_*} <= C_r(1+\ln U_*)^M`. The block saturated model (`lambda=1/2, delta_0=-2, d=-2`) gives minimax `1` and averaged `4/h`; the exact fixed-`theta` Gaussian realization (`lambda=1/2, d=-1/4`) gives `c_{2,k}=B_L-2^{-(k+2)}`, minimax `1/8`, averaged `1/(2h)`, and fails literal `(E1)` for every fixed `B`. Both are instances of one theorem; there is no contradiction between their different minimax constants.
  5. **NUMERICAL (threshold consequence, not a Wilson estimate).** For test data `A=A_L(13), B=B_L(13), C_c=1/4, C_a=1/10, C_r=1, C_theta=1/10, M=32`, the old `C_v` requires `log10 U_* >= 35.90` to satisfy `C_v U_*^{-2}(1+ln U_*)^M<=A/2`, whereas the sharpened constant requires only `log10 U_* >= 29.87` (old `C_v=9.16e9`, new `C_v=2.647` at `U_*=10^30`; `kappa^32=1+O(10^{-60})` versus `2^32=4.29e9`). The new moving-CFN bootstrapping threshold is below the inherited T1/T2 envelope `~29.79`, so the old `2^M` loss was a genuine extra obstruction.
  6. **OPEN (actual 4D SU(2) Wilson).** Literal L10, `(E1)`, `(SI+)`/bounded moving coboundary, `B_eff<=B_L`/`=B_L`, actual Gaussian-orbit centering, named Smith/Balaban readings, `E,(I1),(I2)`, UV transfer, and mass gap remain unproved. Everything in items 1-4 about `c_k,F_k,a_k` is an abstract difference-equation theorem; item 4 is an exact scalar/model-class family, not a 4D Wilson counterexample or proof.
- **Scope:** exact abstract moving-CFN/cohomology inequalities and exact scalar model-class transient theorem; finite rational/Decimal checks are `PROVED` algebra or `NUMERICAL` displays, never gauge or 4D Wilson evidence.
- **Constants:** `A_L=c_G ln L`, `B_L=c_* ln L`, `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`; `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; `M=32` in the Smith route; new constant formula above.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY PASS=43 FAIL=0`, pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary:** The moving-coboundary CFN constant is strictly sharpened and its threshold gap repaired, uniqueness of `B` is made quantitative, and saturated transients are classified exactly by a lambda-affine theorem; actual 4D Wilson inputs remain open.
- **Opening exploited:** inherited "sharpest" `C_v` and threshold package of the prior synthesis, whose `u^{-2}`-to-`v^{-2}` conversion inverted an inequality and whose `2^M` log conversion was extremely loose; plus the unquantified `B`-uniqueness proof and the single-model saturated transient audit.
- **Ledger item moved:** moving-CFN exact constant, `B` uniqueness, and transient/saturated `B_eff` theorem: constant sharpened (`478/675 -> 1417031/3110400` at the rational test; `9.16e9 -> 2.647` at `M=32` test), threshold erratum with explicit counterexample, quantitative uniqueness bound, and a general exact saturated-transient classification. Actual-Wilson labels are unchanged (`OPEN`).

---

## 1. Corrected moving-CFN theorem and sharpened `C_v`

### 1.1 Data and corrected uniform margin

Let `E` be a real Banach space, `B_r` its closed `r`-ball, `A>0`, `B in R`, `M>=0`, `U_*>=1`. Along an orbit in the tube `u_k>=U_*`, `δ_k in B_r`, assume the normalization-free moving-coboundary data:
```
β_{k+1} := u_k-u_{k+1} = A + c_k(δ_k)/u_k + r_k,
|r_k| <= C_r u_k^{-2}(1+ln u_k)^M,   |c_k(δ_k)| <= C_c,
a_{k+1}(δ_{k+1}) - a_k(δ_k) = c_k(δ_k) - B + θ_k(δ_k),
sup_k |a_k| <= C_a,   |θ_k(δ_k)| <= C_theta u_k^{-1}(1+ln u_k)^M.
```
No `a_k(0)=0` normalization is used. Define
```
Φ_M(U) := sup_{u>=U} u^{-2}(1+ln u)^M
  = U^{-2}(1+ln U)^M                    if M<=1 or U>=e^{M-1},
  = M^M e^{-2(M-1)}                     if M>1 and U<e^{M-1}.
```
(The second line is the value at the unique critical point `u=e^{M-1}` of `u^{-2}(1+ln u)^M`; derivative sign is `M-1-ln u`.) Assume
```
(UM)  U_* >= max(3A, 4C_a, 1),       C_c/U_* + C_r Φ_M(U_*) <= A/2.
```
When `U_*>=e^{M-1}` (in particular in the actual astronomical regime `U_*~10^{29.8}>>e^{31}` for `M=32`), `Φ_M(U_*)=U_*^{-2}(1+ln U_*)^M`, so `(UM)` is exactly the inherited margin. When `U_*<e^{M-1}`, `(UM)` is genuinely stronger; see section 1.4.

**Lemma 1.1 (uniform step bounds).** Under `(UM)`, for every `u>=U_*`,
`C_c/u + C_r u^{-2}(1+ln u)^M <= C_c/U_* + C_r Φ_M(U_*) <= A/2`. Hence `β_{k+1} in [A/2,3A/2]`, `u_{k+1}=u_k-β_{k+1} >= u_k-3A/2 >= u_k/2`, and `|u_k-u_{k+1}|<=3A/2` along the tube. ∎

### 1.2 Exact residual identity

Put `v_k := u_k + a_k/u_k` and `a_k:=a_k(δ_k)`, `c_k:=c_k(δ_k)`, `θ_k:=θ_k(δ_k)`. Define
`e_k := v_{k+1}-v_k+A+B/v_k`. Substitution gives the exact identity
```
e_k = -r_k + θ_k/u_{k+1} + (c_k+a_k-B)(1/u_{k+1}-1/u_k) + B(1/v_k-1/u_k)
    = -r_k + θ_k/u_{k+1} + (c_k+a_k-B) β_{k+1}/(u_k u_{k+1}) - B a_k/(u_k^2 v_k).   (1.1)
```
Both forms are verified over `Q` on four signed rational tuples in `checks.py` S1. The second uses `1/u_{k+1}-1/u_k=-β_{k+1}/(u_k u_{k+1})` and `1/v_k-1/u_k=-a_k/(u_k^2 v_k)`. ∎

### 1.3 Theorem 1 (sharpened moving-CFN constant; `PROVED`)

Assume `(UM)` and the data of §1.1. Put
```
eps := C_a/U_*^2,   v_- := (1-eps)U_*,   delta := -ln(1-eps),   kappa := 1 + delta/(1+ln v_-).
```
Then `0<=eps<=1/(4U_*)<=1/4`, `v_- >= 3U_*/4 >= 3/4`, `kappa < 1.41 < 2`, and
```
|e_k| <= C_v^new v_k^{-2}(1+ln v_k)^M,
C_v^new := (1+eps)^2 [ kappa^M (C_r+2C_theta) + 3A(|B|+C_c+C_a) + (4/3)|B|C_a ].    (1.2)
```

**Proof.** Since `v_k/u_k = 1+a_k/u_k^2` and `|a_k|/u_k^2 <= C_a/U_*^2 = eps`, we have
```
1-eps <= v_k/u_k <= 1+eps,    v_k/(1+eps) <= u_k <= v_k/(1-eps).             (1.3)
```
The right inequality gives `ln u_k <= ln v_k - ln(1-eps) = ln v_k + delta`. For `v_k>=v_->e^{-1}`, `1+ln v_k>=1+ln v_->0` and
```
1+ln u_k <= 1+ln v_k + delta <= kappa (1+ln v_k).                            (1.4)
```
The left inequality gives `u_k^{-1} <= (1+eps)/v_k` and `u_k^{-2} <= (1+eps)^2/v_k^2`. Now bound the three non-`r` terms of (1.1):
- `|θ_k|/u_{k+1} <= 2|θ_k|/u_k <= 2 C_theta u_k^{-2}(1+ln u_k)^M <= 2 C_theta (1+eps)^2 v_k^{-2} kappa^M(1+ln v_k)^M` by Lemma 1.1 and (1.4).
- `|c_k+a_k-B| |1/u_{k+1}-1/u_k| = |c_k+a_k-B| β_{k+1}/(u_k u_{k+1}) <= (C_c+C_a+|B|)(3A/u_k^2) <= 3A(C_c+C_a+|B|)(1+eps)^2/v_k^2`, using `β<=3A/2, u_{k+1}>=u_k/2`.
- `|B a_k|/(u_k^2 v_k) <= |B|C_a (1+eps)^2/v_k^3 <= (4/3)|B|C_a(1+eps)^2/v_k^2`, since `v_k>=3/4`.
- `|r_k| <= C_r u_k^{-2}(1+ln u_k)^M <= C_r(1+eps)^2 v_k^{-2} kappa^M(1+ln v_k)^M`.
Combining gives (1.2). ∎

**Strict dominance and exact test values.**
- Since `(1+eps)^2 <= (5/4)^2 = 25/16 < 16/9` and `kappa^M <= 2^M` (strict for `M>0`), `C_v^new <= C_v` term-by-term, strictly whenever `C_v>0`. The inherited `4[...]` constant is larger still.
- At `A=2/5, B=1/16, C_c=13/80, C_a=1/10, C_r=C_theta=0, M=0, U_*=6/5`, we have `eps=5/72`, `(1+eps)^2=5929/5184`, `3A(|B|+C_c+C_a)+(4/3)|B|C_a=39/100+1/120=239/600`, hence `C_v^new=1417031/3110400=0.455578382...`, versus inherited `C_v=(16/9)(239/600)=478/675=0.708148...` (ratio `0.643338`). The conditions `U_*>=max(3A,4C_a,1)=6/5` and `A-C_c/U_*=127/480>=A/2` hold exactly.
- At `U_*=2` the same test gives `eps=1/40`, `C_v^new=401759/960000=0.418498958...`.
- At `M=32, A=A_L(13), B=B_L(13), C_c=1/4, C_a=1/10, C_r=1, C_theta=1/10, U_*=10^30`: `C_r Φ_M(U_*)=0.114426...`, `C_c/U_*+C_rΦ_M(U_*)<=A/2=0.476453...`; `C_v^old=9.1625969007e9`, while `C_v^new=2.6470059474` because `eps=10^{-61}` and `kappa^32=1+O(10^{-62})`.

**On "sharpest".** `C_v^new` is proved valid under the same hypotheses (or weaker: `(UM)` holds whenever the inherited margin holds with `U_*>=e^{M-1}`), and strictly dominates the cited constants. No claim of optimality over all proof methods is made; the exact worst-case ratio `v_k/u_k=1+eps` is tight, and for `M=32, U_*` moderate the `2^M` factor was the dominant loss.

### 1.4 Errata and threshold counterexample (`PROVED`/`ERRATUM`)

1. **Wrong-direction inequality in the inherited derivation.** The printed step `u_k <= (4/3)v_k => u_k^{-2} <= (16/9)v_k^{-2}` is false as an implication (`u=1/2,v=1`: hypothesis `1/2<=4/3` holds, conclusion `4<=16/9` fails). The old final constant remains valid because under `U_*>=4C_a` one actually has `v_k/u_k<=1+eps<=5/4`, hence `u_k^{-2} <= (1+eps)^2v_k^{-2} <= (25/16)v_k^{-2} < (16/9)v_k^{-2}`. The old derivation should replace `16/9` by `(1+eps)^2` and `2^M` by `kappa^M`.
2. **Pointwise margin is insufficient for `U_*<e^{M-1}`.** `u^{-2}(1+\ln u)^M` has derivative sign `M-1-\ln u`, so for `M>1` it increases on `[U_*,e^{M-1}]`. The inherited threshold `U_*>=max(3A,4C_a,1)` with margin only at `U_*` does not bound `|r_k|` or `β_{k+1}` uniformly. Explicit counterexample: `A=1/10, C_c=C_a=C_theta=0, C_r=1/20, M=32, U_*=1`. Then `U_*>=max(3A,0,1)=1` and the inherited margin is `A-C_r U_*^{-2}(1+\ln U_*)^M=1/10-1/20=1/20>=A/2`. Choose `c_k=a_k=θ_k=0, B=0`, `u_0=2^45` and `r_0=u_0-1-A=2^45-11/10`. By `u_0^{-2}(1+\ln u_0)^{32} >> 2^{40}` (verified to 70 digits), `|r_0|<=C_r u_0^{-2}(1+\ln u_0)^{32}` holds, and `β_1=A+r_0=u_0-1`; thus `u_1=1>=U_*` but `u_1<u_0/2`, contradicting the displayed comparability `u_{k+1}>=u_k/2`. The exact coboundary holds trivially. The uniform margin `(UM)` repairs this (`Φ_{32}(1)=32^{32}e^{-62}>10^{21}`, so `C_r Φ_M(1)>>A/2`). In the Smith route `U_*~10^{29.8}>>e^{31}=2.9e13`, so `(UM)` reduces to the inherited pointwise margin and no numerical threshold worsens.

---

## 2. Quantitative uniqueness of `B` (`PROVED`)

**Theorem 2.** Suppose two bounded moving-coboundary data `(a_k,B,θ_k)` and `(a'_k,B',θ'_k)` hold for the same `c_k,F_k,Ψ_k` on `B_r`, with `|a_k|,|a'_k|<=C_a`, `Lip(a_k),Lip(a'_k)<=L_a`, `|θ_k|,|θ'_k|<=C_theta u_k^{-1}(1+\ln u_k)^M`, `sup_{B_r}||Ψ_k||<=C_psi/u_k`, and `F_k(0)=0`. Put `d_k:=a'_k-a_k`, `E_0:=2C_theta+2L_a C_psi`. Along a tube band `u_k>=h+(A/2)(N-k)` (`0<=k<N`) with `(UM)`,
```
|B-B'| <= 2C_a/N + (2E_0/A) H_N (1+ln(h+2AN))^M / N,   H_N=sum_{k=1}^N 1/k <= 1+ln N.     (2.1)
```
Consequently `B=B'`. Moreover for any single moving coboundary,
```
| (1/N) sum_{k<N} c_k(0) - B | <= 2C_a/N + ((L_a C_psi+C_theta)/N) sum_{k<N} u_k^{-1}(1+ln u_k)^M
 <= 2C_a/N + (2(L_a C_psi+C_theta)/A) H_N (1+ln(h+2AN))^M/N,
```
so `B` is the Cesaro mean of the scalar sequence `c_k(0)`. ∎

**Proof.** Subtracting the two coboundaries gives
`d_{k+1}(F_kδ+Ψ_kδ)-d_k(δ)=(B-B')+(θ'_k-θ_k)(δ)`. At `δ=0`, `F_k(0)=0`, and by Lipschitz `|d_{k+1}(Ψ_k(0))-d_{k+1}(0)|<=2L_a||Ψ_k(0)||<=2L_a C_psi/u_k`:
```
d_{k+1}(0)-d_k(0)=(B-B')+ε_k,   |ε_k| <= E_0 u_k^{-1}(1+\ln u_k)^M.       (2.2)
```
Summing `k=0..N-1` and using `|d_N(0)-d_0(0)|<=2C_a`:
`N|B-B'| <= 2C_a + E_0 sum_{k<N} u_k^{-1}(1+\ln u_k)^M`. On the band, `u_k >= (A/2)(N-k)`; writing `j=N-k in {1,...,N}`, `sum_{k<N}1/u_k <= (2/A)H_N`, and `u_k <= h+(3A/2)N <= h+2AN`, so `(1+\ln u_k)^M <= (1+\ln(h+2AN))^M` (nonnegative exponent monotone in `u`). This yields (2.1). For the Cesaro statement, evaluate the single coboundary at `δ=0`: `a_{k+1}(Ψ_k(0))-a_k(0)=c_k(0)-B+θ_k(0)`; split `a_{k+1}(Ψ_k(0))-a_{k+1}(0)` plus the telescoping `a_{k+1}(0)-a_k(0)`. Summing and dividing by `N` gives the displayed bound. ∎

**Notes.** (i) The error in (2.2) is not summable along depth (`sum u_k^{-1}(1+\ln u_k)^M ~ (log N)^{M+1}`), so any "summable" wording must remain corrected; the explicit `o(N)` bound above is what proves uniqueness. (ii) The bound is testable: with `C_a=1/10,L_a=1,C_psi=1/2,C_theta=1/10,A=1/2,h=2,M=0`, the right side of (2.1) is `5.0` at `N=1`, `1.6557` at `N=8`, `9.416e-3` at `N=1e4`, `3.594e-14` at `N=1e16`; for `M=32` the log power dominates until `ln N>~163`, and the log10 bound is `-4.19` at `N=1e80` and `-21.00` at `N=1e100`.

---

## 3. Exact lambda-affine transient/saturated theorem (`PROVED`, model class)

Let `lambda in (0,1)`, `R_* in R`, and consider the exact scalar contractive model
```
R_{k+1} = lambda R_k + (1-lambda) R_*,       δ_k := R_k-R_* = lambda^k δ_0,
c_2(R_*+δ) = B_eff + ell δ + q δ^2  (stationary c_k≡c_2).
```
Then exact `(SI+)` holds and the stationary primitive is
```
a(δ) = -ell δ/(1-lambda) - q δ^2/(1-lambda^2),
a(lambda δ)-a(δ) = ell δ+q δ^2 = c_2(R_*+δ)-B_eff,
```
so `v_k=u_k+a(δ_k)/u_k` gives fixed-`B_eff` moving CFN with `θ≡0` (verified exactly over `Q` in checks S3). Along the pure-Wilson orbit `R_0=0` (`δ_0=-R_*`) or arbitrary `δ_0`:
```
c_{2,k}-B_eff = ell δ_0 lambda^k + q δ_0^2 lambda^{2k}.                       (3.1)
```

**Theorem 3 (affine `q=0`; put `d:=ell δ_0`).**
1. **Exact minimax:** `inf_{B in R} sup_{k>=0}|c_{2,k}-B| = |d|/2`, uniquely attained at `B=B_eff+d/2`. (The set of values plus the limit `B_eff` is the interval between `B_eff` and `B_eff+d`; its Chebyshev radius is half its diameter.)
2. **Exact averaged envelope:** `sum_{k<N}|c_{2,k}-B_eff| = |d|(1-lambda^N)/(1-lambda) < |d|/(1-lambda)`. If `u_k>=h`, the weighted sum satisfies `sum_{k<N}|c_{2,k}-B_eff|/u_k <= |d|/((1-lambda)h)`; the constant is sharp as `N->infinity`, `u_k↓h`.
3. **Literal `(E1)` criterion:** `d=0` gives `c_{2,k}≡B_eff` and literal physical-coordinate pointwise `(E1)` with `B=B_eff, M=0` (including centered `δ_0=0` when `d=0`). If `d!=0`, for every fixed `B` there is a fixed `k` with `c_{2,k}!=B` (at `k=0` unless `B=B_eff+d`, then at `k=1` etc.), so along exact-shooting histories (`u_k->infinity` at fixed `k`) the scaled residual `|c_{2,k}-B|u_k/(1+\ln u_k)^M -> infinity`; literal pointwise `(E1)` fails for every fixed `B`.
4. **Transient absorption layer:** to absorb the transient mismatch `(c_{2,k}-B_eff)/u_k` into `C_r u_k^{-2}(1+\ln u_k)^M`, the exact condition at step `k` is `|d|lambda^k u_k <= C_r(1+\ln u_k)^M`. Since `lambda^k u_k` strictly decreases as long as `β_{k+1}>0`, the exact tail threshold is
   ```
   k_*^{aff} := min{ k>=0 : |d| lambda^k u_k <= C_r(1+\ln U_*)^M }.
   ```
   Using `u_k<=u_0` gives the closed sufficient bound
   `k_*^{aff} <= max(0, ceil(log(|d|u_0/[C_r(1+\ln U_*)^M]) / |ln lambda|))`. For `q!=0`, replace `|d|` by `D_0:=|ell δ_0|+|q|δ_0^2` and use `lambda^{2k}<=lambda^k`; `D_0<C_{a,1}:=|ell|r/(1-lambda)+|q|r^2/(1-lambda^2)` whenever `|δ_0|<=r`, strictly sharpening the inherited `C_{a,1}` layer.

**Instances.**
- **Block saturated model** `R_{k+1}=R_k/2+1` (`lambda=1/2,R_*=2,R_0=0,δ_0=-2`), `c_2(R)=B_L-2+R`, so `B_eff=c_2(2)=B_L`, `ell=1,q=0,d=-2`: `c_{2,k}=B_L-2^{1-k}`; minimax `|d|/2=1` at `B=B_L-1`; `sum_{k<N}|c_{2,k}-B_L|=4(1-2^{-N})<4`, averaged constant `4/h`; literal `(E1)` fails for every fixed `B`; centered `R_0=2` gives `d=0` and restores it.
- **Exact fixed-`θ` Gaussian realization** `θ=B_L-3/10,N=1/4,s=1/20,R_*=1`: `c_2(R)=θ+NR+s=B_L+R/4-1/4=B_L+(R-1)/4`; `B_eff=c_2(1)=B_L`, `ell=1/4,q=0`, `lambda=1/2`, `δ_0=-1`, hence `d=-1/4`, `c_{2,k}=B_L-2^{-(k+2)}`; minimax `1/8`, averaged envelope `|d|/(1-lambda)=1/2` (`1/(2h)` weighted). Literal `(E1)` fails at every fixed `B` (`log10` residual ratio `23.7468` at `k=0,u=10^{100},M=32`). This is the same theorem with `|d|=1/4`, not a competing "minimax 1" model; the block model has `|d|=2`.
- **Transient-layer numeric comparison:** `lambda=1/2, ell=q=1, r=1, δ_0=-1` gives `D_0=2` versus inherited `C_{a,1}=10/3`. With `M=0,C_r=1,U_*=10,u_0=3e9`, the closed bound is `33` steps using `D_0` versus `34` using `C_{a,1}` (checks S3).

---

## 4. Threshold arithmetic (`NUMERICAL`, not Wilson evidence)

For `A=A_L(13), B=B_L(13), C_c=1/4, C_a=1/10, C_r=1, C_theta=1/10, M=32`:
- At `U_*=10^30`: `Φ_{32}(10^30)=10^{-60}(1+30\ln10)^{32}=0.114426...`; `C_c/U_*+C_rΦ=0.114426...<=A/2=0.476453...`; `C_v^old=9162596900.7058`, `C_v^new=2.6470059474`. `kappa^32=1.0000000000...`, ratio `2^32/kappa^32>4.29e9`.
- Bisection of `C_v U_*^{-2}(1+\ln U_*)^{32}=A/2` (using 70-digit Decimal; `C_v^new(U_*)` recomputed at each `U_*`) gives `log10 U_*(old C_v)=35.90` and `log10 U_*(new C_v)=29.87`. Since the inherited T1 envelope is `log10 U_*≈29.79` (`L=13,M=32`), the old constant created an extra factor `~10^6` threshold obstruction that the sharpened constant removes. This is a proof-envelope/root calculation, not a dynamical Wilson bound.

---

## 5. Verification (`checks.py`, 43 PASS / 0 FAIL)

Pure Python 3 stdlib (`fractions`, `decimal`, `math`); deterministic; reads no files. Run from the directory containing the files:
```
python3 checks.py > checks.log
tail -1 checks.log   # SUMMARY PASS=43 FAIL=0
```
Sections:
- **S0 constants/constant hierarchy:** exact `478/675`, `1417031/3110400`, `401759/960000`; exact ratio comparison; wrong-direction rational counterexample; `kappa<2`; `M=32` old/new `C_v`; uniform margin; `Phi_M(1)`; threshold bisection; exact-rational `M=32,U_*=1,u_0=2^45` pointwise-margin counterexample.
- **S1 exact identity:** four signed rational tuples, exact `(1.1)` both forms; local sharpened `M=0` bound check.
- **S2 uniqueness:** exact two-coboundary difference identity; explicit quantitative bound monotonicity; harmonic bound; `M=0` decay and `M=32` eventual decay in log10.
- **S3 transient/saturated:** exact partial sums `4(1-2^{-N})` and limit `4`; affine minimax for three `(lambda,d)` pairs; Gaussian offsets and exact orbit `B_L-2^{-(k+2)}`; Gaussian/block exact primitives; minimax `1/8` vs `1`, averages `1/2` vs `4`; `D_0<C_{a,1}` and improved layer `33` vs `34`.

All exact rational identities are `PROVED` algebra; Decimal/float roots are `NUMERICAL`.

---

## 6. Scope, credits, and remaining open inputs

- **Actual 4D SU(2) Wilson status:** unchanged `OPEN`. Nothing here constructs or refutes actual-Wilson `(SI+)`, a bounded moving coboundary, `B_eff<=B_L`/`=B_L`, literal L10/`(E1)`, named Smith/Balaban readings `(B1)-(B3)(d),(B5'),(F1-lin),(CH2),(O4a),(O4b+),(O4c)/(LOC2*)`, `(O1)/(O2)`, `E`, UV transfer, or mass gap. Item 4 is an exact scalar/model-class theorem only.
- **Relation to inherited synthesis:** confirms the normalization-free moving-CFN theorem, uniqueness of `B`, and saturated-transient mechanism while correcting the `C_v` derivation/threshold and sharpening both the constant and the transient-layer numerator. The old constant `C_v` is valid (not refuted); the old *sharpness* claim and pointwise-margin sufficiency are corrected. The `B`-uniqueness argument is valid after avoiding the non-summability wording.
- **External credits:** inherited comparator list only; no external source is used as a proof input here (Smith Zenodo 24094979, CC-BY-4.0, conditional hypothesis open; Balaban 1982/1984-88; an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, existence only; Shoal issues #8/#11; Alpoge-Sussman cite-only/no licence; da Silva Jr Zenodo 25508176 MIT; Goldstein-Guevara 3D QED3 Apache-2.0; Francescato 3D SU(2) CC-BY-4.0; rStation and unlicensed repositories cite-only). No unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
