# Refutation of the Schur-Complement / Dirichlet-to-Neumann Gap-Persistence Lemma

**Scope and labels.** This note is a finite-dimensional linear-algebra result about a proposed transfer-operator renormalization step. It is not a theorem about actual 4D SU(2) Wilson lattice gauge theory, and it neither proves nor disproves the Yang-Mills mass gap. Actual 4D SU(2) Wilson / Clay remains OPEN. Main labels: COUNTEREXAMPLE (to the stated finite-dimensional lemma), PROVED (the universal obstruction and the sharp scalar 2x2 bound).

## Summary

A blue-sky proof strategy proposes a Dirichlet-to-Neumann (DtN) / Schur-complement renormalization of the transfer operator. Its first claimed finite-dimensional lemma ("Lemma B1") says: if

```
T = [[ A , B^T ],
     [ B , D   ]]  >= 0,        D > 0,
S = A - B^T D^{-1} B,           C = B^T D^{-1} B,
```

with `S` having simple top eigenvalue and relative gap `delta_S = 1 - lambda_2(S)/lambda_1(S) > 0`, and if `0 <= C <= (1-epsilon) S` in Loewner order, then `T` has simple top eigenvalue and relative gap at least `epsilon*delta_S`.

This lemma is false as stated, in the strongest possible sense:

1. **COUNTEREXAMPLE.** The rational positive definite 2x2 matrix
   `T = [[101/100, 1/10],[1/10, 1]]` has `S=[1]`, `D=[1]`, `C=[1/100]=(1-99/100)S`, simple top eigenvalue, `delta_S=1`, and relative gap about `0.181201093`, which is less than `1/5` and far below `epsilon*delta_S = 99/100`. An exact rational certificate is `p(111/100)=1/1000>0` for `p(lambda)=lambda^2-(201/100)lambda+1` together with `(111/100)^2=12321/10000 < 5/4`.
2. **PROVED obstruction.** For every `epsilon in (0,1)` and every `delta_S in (0,1]`, the infimum of the relative gap of `T` over the entire admissible class is exactly `0`. A rational 2x2 family is `T_m=[[1+1/m^2,1/m],[1/m,1]]` with `gap(T_m)<5/m`, and a 3x3 family `S=diag(1,1-delta)`, `D=[1]`, `B=[1/m,0]`, `C=diag(1/m^2,0)` realizes any prescribed `delta_S=delta` with `gap(T_3)<epsilon*delta` for large `m`. Even the simplicity clause fails: `S=[1]`, `D=[1]`, `B=0` gives `T=I_2` with top eigenvalue multiplicity 2 and gap 0.
3. **PROVED sharp scalar repair.** In the minimal 2x2 class `S=[s]`, `D=[d]`, `C=[cs]`, `B=sqrt(c s d)`, the exact sharp lower bound for fixed normalized coupling `c` is
   `rho_min(c) = 2*sqrt(c(1+c)) - 2c`,
   attained if and only if `d=s(1+c)`. The proposed `(1-c)` bound holds in this class if and only if `c >= 1/3`; at `c=1/3` equality is attained by `T=[[4/3,2/3],[2/3,4/3]]`, which has eigenvalues `2` and `2/3`, gap `2/3`. At `c=9/16`, the extremal rational matrix `T=[[25/16,15/16],[15/16,25/16]]` has eigenvalues `5/2` and `5/8`, gap `3/4=rho_min(9/16)`.

## 1. Setting

Let `T` be a real symmetric positive semidefinite block matrix on `H_A oplus H_B`:

```
T = [[ A , B^T ],
     [ B , D   ]],        D > 0,
```

with `A` of size `m x m`, `D` of size `n x n`, `B` of size `n x m`. Define

```
C := B^T D^{-1} B >= 0,        S := A - C.
```

If `D > 0` and `S >= 0`, then `T >= 0` by the Schur criterion. For a symmetric PSD matrix `M` with `lambda_1(M)>0`, define the relative spectral gap

```
Delta(M) := 1 - lambda_2(M)/lambda_1(M),
```

with `lambda_2=0` when `rank(M)<=1`; if `lambda_1` is not simple, `Delta(M)=0`. For 1x1 `S=[s]`, `s>0`, we use `Delta(S)=1` (`lambda_2=0`).

**Quoted lemma (to be refuted).** If `S` has simple top eigenvalue `lambda_1(S)>0`, relative gap `delta_S>0`, and `0 <= C <= (1-epsilon)S`, then `T` has simple top eigenvalue and `Delta(T) >= epsilon*delta_S` (or a two-sided bound depending only on `epsilon, delta_S`).

The lemma has no hypothesis tying the scale or position of `D` to `S`, no lower bound on the coupling `C`, and no multiplicity or spectral-gap control on `D`.

## 2. Exact refutation

### 2.1 2x2 rational counterexample

Take `S=[1]`, `D=[1]`, `B=[1/10]`, `c=1/100`, `C=[1/100]=(1-epsilon)S` with `epsilon=99/100`, `delta_S=1`. Then `A=[101/100]` and

```
T = [[ 101/100 , 1/10 ],
     [ 1/10    , 1    ]].
```

Exact checks:

- Symmetric; `T_11=101/100>0`; `det(T)=101/100-1/100=1>0`, so `T` is positive definite.
- `trace(T)=201/100`; discriminant `trace^2-4 det = 401/10000 > 0`, so the two eigenvalues are distinct and the top one is simple.
- `S` is 1x1 `[1]` (simple top, `delta_S=1`), and `0 <= C = (1-epsilon)S`.
- Put `p(lambda)=lambda^2-(201/100)lambda+1`. At `y=111/100`, `p(y)=12321/10000-22311/10000+1=1/1000>0`. Since `p(1)=-1/100<0`, the roots satisfy `lambda_-<1<lambda_+`; `y>1` and `p(y)>0` give `y>lambda_+`. Hence `lambda_+<111/100`, so `lambda_+^2<12321/10000<5/4=1/(1-1/5)`. Since `det(T)=1`, `lambda_-=1/lambda_+` and
  `Delta(T)=1-lambda_-/lambda_+ = 1-1/lambda_+^2 < 1-4/5 = 1/5`.
- But `epsilon*delta_S=99/100`, so `Delta(T)<1/5<99/100`. Numerically `lambda_+=1.1051249219...`, `lambda_-=0.9048750780...`, `Delta(T)=0.181201093...`.

### 2.2 Failure for every epsilon in (0,1)

Fix `epsilon in (0,1)` and choose an integer `m` with `1/m^2 <= 1-epsilon` and `5/m < epsilon`. Set

```
S=[1], D=[1], B=[1/m], C=[1/m^2], T_m = [[1+1/m^2, 1/m],[1/m, 1]].
```

Then `C=(1/m^2)S <= (1-epsilon)S`, `S` has `delta_S=1`, and `det(T_m)=1`, `trace(T_m)=2+1/m^2`. Put `p_m(lambda)=lambda^2-(2+1/m^2)lambda+1` and `y=1+2/m`. Exact algebra gives

```
p_m(y) = 3/m^2 - 2/m^3 = (3m-2)/m^3 > 0                    (m>=1),
y - trace(T_m)/2 = 2/m - 1/(2m^2) = (4m-1)/(2m^2) > 0,
y^2 (1-5/m) = 1 - 1/m - 16/m^2 - 20/m^3 < 1.
```

Thus `y>lambda_+` and `lambda_+^2 < 1/(1-5/m)`, hence

```
Delta(T_m) = 1 - 1/lambda_+^2 < 1 - (1-5/m) = 5/m < epsilon.
```

Since `m` is arbitrary, `inf Delta(T)=0` for every `epsilon in (0,1)` while `Delta(S)=1`.

### 2.3 Failure for every delta_S in (0,1]

Fix `epsilon in (0,1)` and `delta in (0,1]`. Choose `m` with `1/m^2 <= 1-epsilon`, `m>2/delta`, and `5/m < epsilon*delta`. Set

```
S = diag(1, 1-delta),  D=[1],  B=[1/m, 0],  C=diag(1/m^2, 0),
T_3 = [[1+1/m^2, 0, 1/m],
       [0, 1-delta, 0],
       [1/m, 0, 1]].
```

Then `S` has simple top eigenvalue `1` with `delta_S=delta` and `0 <= C <= (1-epsilon)S`. The `(0,2)` block is `T_m`; index 1 is the decoupled eigenvalue `1-delta`. From `y>lambda_+` and `y=m/(m+2)<1`, `lambda_-=1/lambda_+>1/y=m/(m+2)>1-2/m>1-delta`. Thus the top two eigenvalues of `T_3` are `lambda_+` and `lambda_-`, and

```
Delta(T_3) = Delta(T_m) < 5/m < epsilon*delta.
```

### 2.4 The simplicity clause fails

For `S=[1]`, `D=[1]`, `B=0`, `C=0`, the inequality `0 <= C <= (1-epsilon)S` holds for every `epsilon`, `S` has simple top with `delta_S=1`, but `T=I_2` has characteristic polynomial `(lambda-1)^2`; its top eigenvalue is not simple and `Delta(T)=0`. Perturbing `B` small in (2.2) yields a simple top eigenvalue with arbitrarily small positive gap.

## 3. Sharp scalar 2x2 theorem

**Theorem.** Let `S=[s]`, `D=[d]` with `s,d>0`, `c>=0`, `C=[cs]`, `B=sqrt(c s d)`, and

```
T = [[ s(1+c) , sqrt(c s d) ],
     [ sqrt(c s d) , d       ]].
```

Then

```
Delta(T) >= rho_min(c) := 2*sqrt(c(1+c)) - 2c,
```

with equality iff `d=s(1+c)`.

**Proof.** Scaling by `1/s` leaves the relative gap invariant. Put `tau=d/s>0`, `t=sqrt(tau)>0`. The normalized matrix `[[1+c,sqrt(c tau)],[sqrt(c tau),tau]]` has trace `1+c+tau` and determinant `(1+c)tau-c tau=tau`. Writing its eigenvalues as `lambda_+ = t x`, `lambda_- = t/x` with `x>=1` gives

```
x + 1/x = t + (1+c)/t =: R(t).
```

By AM-GM, `R(t) >= 2*sqrt(1+c)` with equality iff `t=sqrt(1+c)`. Since `x -> x+1/x` is strictly increasing on `[1,infty)` and `x>=1`, `x` is minimized exactly when `R(t)` is minimized, at `t=sqrt(1+c)`. The minimizer is `x_min = sqrt(1+c)+sqrt(c)` (because `(sqrt(1+c)+sqrt(c))(sqrt(1+c)-sqrt(c))=1`). As `Delta=1-1/x^2` is increasing in `x>=1`, the minimum is `1-1/x_min^2 = 1-(sqrt(1+c)-sqrt(c))^2 = 2*sqrt(c(1+c))-2c`, attained iff `t=sqrt(1+c)`, i.e. `d=s(1+c)`. QED.

**Rational extremal cases.** For `c=9/16`, `d=25/16`, `B=15/16`: `T=[[25/16,15/16],[15/16,25/16]]` has eigenvalues `5/2`, `5/8`, gap `3/4=rho_min(9/16)`. For `c=1/3`, `d=4/3`, `B=2/3`: `T=[[4/3,2/3],[2/3,4/3]]` has eigenvalues `2`, `2/3`, gap `2/3=1-c`.

**Validity threshold.** With `epsilon=1-c` (saturating `C=cS=(1-epsilon)S`) and `delta_S=1` for scalar `S`:

```
rho_min(c) >= 1-c  <=>  2*sqrt(c(1+c)) >= 1+c  <=>  4c(1+c) >= (1+c)^2  <=>  c >= 1/3.
```

At `c=1/3` equality holds; for `c<1/3` the sharp minimum is strictly below `1-c` and tends to 0 as `c -> 0` (`rho_min(c)=2*sqrt(c)+O(c^{3/2})`). Since the quoted lemma assumes only the upper bound `C <= (1-epsilon)S`, actual coupling `c << 1-epsilon` is allowed, explaining why fixed-`epsilon` failure occurs already in 2x2.

## 4. Meaning for the DtN / Schur-complement strategy

1. The finite-dimensional "gap persistence" lemma is false, not merely unproved: 2x2 and 3x3 rational PSD blocks violate both the quantitative bound and the simplicity assertion.
2. The missing control is spectral: resonance between the top scale of `S` and `spec(D)`, arbitrarily small actual coupling allowed by the one-sided bound `C <= (1-epsilon)S`, and multiplicity or near-degeneracy of `D` all drive `Delta(T)` to 0. Any repaired lemma must control the relative position of `spec(D)` and the top of `S`, the size (not only the upper bound) of the coupling, and the multiplicity/top gap of `D`.
3. What survives: the Schur determinant identity `det(T)=det(D)det(S)` and the sharp scalar 2x2 bound above. The Wilson-specific DtN cone and transfer steps, and actual 4D SU(2) Wilson / Clay, remain OPEN. This is not a no-go for all possible DtN methods.

## 5. Reproducible exact checks

The companion pure-Python-3-stdlib script (kept in the working slot directory) uses exact rational arithmetic (`fractions.Fraction`), is deterministic, reads no files and uses no network. It prints one line per check and `SUMMARY PASS=66 FAIL=0`; a nonzero exit occurs on any failure. Sections:

- **A:** the 2x2 witness `T=[[101/100,1/10],[1/10,1]]`: Schur complement `S=1`, `C=1/100=(1-99/100)S`, symmetry, positive definiteness (`det=1`), discriminant `401/10000>0`, rational certificate `p(111/100)=1/1000>0` with `(111/100)^2<5/4` giving gap `<1/5<99/100`; decimal value `0.181201093...`; two corruption tests fail as expected.
- **B:** the degenerate witness `T=I_2`, characteristic polynomial `(lambda-1)^2`, top multiplicity 2, gap 0, with `C=0<=(1-epsilon)S` for `epsilon=1/2,99/100,1/1000`.
- **C:** the 3x3 witness `delta_S=1/2`, `epsilon=1/2`, `S=diag(1,1/2)`, `D=1`, `B=(1/10,0)`: `gap(T_3)<1/5<1/4=epsilon*delta_S`.
- **D:** family `T_m`, `m=10,20,100,1000`: exact certificate `p_m(1+2/m)=(3m-2)/m^3>0` and `y^2(1-5/m)<1` proving gap `<5/m`; for `epsilon=1/2,1/10,1/100,999/1000`, an `m=10000` witness satisfies `C<=1-epsilon` and gap `<epsilon`.
- **E:** exact rational extremal cases `c=9/16` (gap `3/4`) and `c=1/3` (gap `2/3`); 50-digit Decimal sweep over rational `d` values verifies `Delta>=rho_min(c)`; checks `x+1/x=2*sqrt(1+c)` for `x=sqrt(1+c)+sqrt(c)`; checks `rho_min(c)>=1-c iff c>=1/3` on rational samples.
- **F:** `det(T)=det(D)det(S)` for the 2x2 witness, `det(T_3)=1/2`, and characteristic-polynomial coefficient checks.

**Final status:** the stated Schur-complement gap-persistence lemma is refuted (COUNTEREXAMPLE); the universal infimum-0 obstruction and the sharp scalar 2x2 bound are PROVED in the finite-dimensional class stated. Actual 4D SU(2) Wilson / Clay remains OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
