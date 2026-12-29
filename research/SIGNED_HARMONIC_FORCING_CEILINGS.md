# Signed harmonic forcing ceilings and orbitwise scalar reduction for literal L10 / (E1)

## Integrator card

- **Exact claims / labels.**
  1. **Theorem 1 (signed harmonic-forcing classes; `PROVED`, abstract scalar difference-equation class).** For bounded real defect sequences `eps=(eps_k)` and `h>0, A>0`, let `T_N^h(eps)=sum_{m=0}^{N-1} eps_{N-1-m}/(h+Am)`. Define the Abel class `A={sup_N|E_N|<infty, E_N=sum_{j<N}eps_j}`, the termwise absolute class `V={sup_N sum_{j<N}|eps_j|/(h+A(N-1-j))<infty}`, and `T={sup_N|T_N^h(eps)|<infty}`. Then `A union V` is a strict subset of `T`; `A` and `V` are incomparable; the inclusions are proved with the sharp Abel constant `|T_N|<=M(2/h-1/(h+A(N-1)))<=2M/h` and the exact dyadic termwise majorant `|T_N|<=W_N`, `V_N<=W_N<=2V_N`. For nonnegative defects the dyadic comparison `D_N<=T_N<=2D_N` is recovered. The inclusions are strict/incomparable with explicit bounded witnesses: alternating (`eps_k=(-1)^k`) has bounded `T` and bounded partial sums but divergent `V`; harmonic `1/(k+2)` has bounded `T,V` (indeed `T_N->0`) but divergent partial sums; their sum `(-1)^k+1/(k+2)` has bounded `T` (`|T_N|<=2` at `h=A=1`) while both partial sums and `V` diverge, so `T` is strictly larger than `A union V`.
  2. **Theorem 2 (orbitwise scalar reduction beyond Dini; `PROVED`, abstract Banach-tail class).** Let `F_k:B_r->B_r`, `F_k(0)=0`, `Lip(F_k)<=rho<1`, and let `c_k:B_r->R` be uniformly bounded without assuming continuity or a modulus. Suppose `b_k=c_k(0)` has bounded centered partial sums with primitive `alpha_k` (`alpha_0=0`, `alpha_{k+1}-alpha_k=b_k-B`, `|alpha_k|<=M`). If the state backward series is orbitwise absolutely summable with `K_*=sup_{k,delta} sum_{n>=0}|c_{k+n}(F_{k,n}delta)-b_{k+n}|<infty`, then `A_k(delta)=alpha_k-sum_{n>=0}[c_{k+n}(F_{k,n}delta)-b_{k+n}]` is a bounded exact primitive (`|A_k|<=M+K_*`) for `A_{k+1}(F_k delta)-A_k(delta)=c_k(delta)-B`. Uniform Lipschitz/Dini modulus (`sum omega(rho^n r)<infty`) is sufficient for `K_*<infty` but not necessary.
  3. **Counterexample to necessity of Dini for exact scalar reduction (`COUNTEREXAMPLE`, continuous stationary model class).** On `B_1=[-1,1]`, `F(delta)=delta/2`, define continuous piecewise-linear `g` with disjoint triangular spikes of height `h_n=1/(n+1)` and half-width `w_n=2^{-2n-10}` at `x_n=2^{-n}a_n`, `a_n=3/5+1/(10(n+2)) in [3/5,7/10]`. Then the Dini modulus fails (`omega(2^{-n})>=1/(n+1)`, harmonic divergence) and `g` is not Lipschitz, yet every backward orbit hits at most one spike, so `K_*<=1` and `A(delta)=-sum_{n>=0}g(2^{-n}delta)` is a bounded exact primitive with `b_k=g(0)=0`. Thus Dini summability is sharp for uniform-modulus control, not necessary for existence of a bounded primitive in the exact equation; earlier report's non-Dini failure (`g(2^{-n})=1/(n+1)` on the geometric orbit) and this success pair to locate the exact obstruction at orbitwise summability. With nonzero generation `Psi` the primitive here is not Lipschitz and the tolerance bound can fail as in earlier report Proposition 3.
  4. **Erratum / wording clarification (`ERRATUM`, abstract).** The nonnegative dyadic criterion of earlier report Proposition 4 (`D_N<=T_N<=2D_N`) is a theorem about nonnegative `eps`; it does not extend to signed `eps` by taking absolute values of `eps`, and termwise absolute domination `V<infty` is sufficient but not necessary for bounded signed `T_N`. Any statement calling the dyadic/absolute class necessary for signed harmonic convolution, or conflating the exact moving-coboundary frontier with the tolerance/weighted frontiers, must be read at the three distinct classes of Theorem 1.
- **Scope.** All unconditional statements are exact abstract difference-equation/scalar-model theorems or explicit continuous/model-class counterexamples. **No actual 4D SU(2) Wilson `(SI+)`, scalar Wilson sequence `b_k=c_{2,k}(R_*^G)`, `B_eff<=B_L`/`=B_L`, literal L10/`(E1)`, transient centering, or mass gap is proved or refuted.** The actual-Wilson leaf of C12-L3 remains `OPEN`.
- **Constants.** Inherited `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `gamma_2=c_*/c_G^2=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11 pi^2)`. New exact objects: Abel ceiling `2M/h` (exact finite form `M(2/h-1/(h+A(N-1)))`); dyadic majorant `W_N=|eps_{N-1}|/h+sum_{j>=1}[2/(h+A2^j)]sum_{m in B_j}|eps_{N-1-m}|` with `|T_N|<=W_N`, `V_N<=W_N<=2V_N`; alternating witness bound `|T_N|<=eta/h` and `V_N` lower bound `sum_{j=1}^J 2^{j-1}/(h+A2^j)`; harmonic closed form `T_N=(H_{N+1}+H_N-1)/(N+2)` at `h=A=1`; mixed witness `|T_N|<=2`; spike model `a_n=3/5+1/(10(n+2))`, `h_n=1/(n+1)`, `w_n=2^{-2n-10}`, `K_*<=1`.
- **Files.** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log` (`SUMMARY PASS=106 FAIL=0`, pure Python 3 stdlib, deterministic, reads no files, writes only its own log).
- **One-line public summary.** The signed harmonic-forcing operator has exact Abel and termwise-absolute ceilings that are sharp and strictly below the cancellation class, while exact scalar reduction holds under orbitwise summability even when the Dini/Lipschitz modulus fails.
- **Opening exploited.** earlier report Theorem A and earlier report Dini scalar reduction (state part automatic, scalar sequence `b_k=c_{2,k}(R_*^G)` the only obstruction); earlier report Theorem 1 and earlier report Proposition 4/earlier report Theorem 2 (harmonic-convolution `T_N^h` forcing frontier, proved for nonnegative defects); earlier report §3.3 explicitly left the signed-forcing exact boundary to this proof lane. No repeat of the moving-CFN algebra, nonnegative dyadic proof, tolerance viability, or finite-testbed computations of sibling lanes.
- **Ledger item moved.** `C12-L3` (scalar reduction; rate/forcing frontiers): abstract signed harmonic-convolution boundary classified into strict classes `A`, `V`, and cancellation `T`; nonnegative dyadic criterion scoped to nonnegative defects; exact scalar reduction extended from Dini/Lipschitz to orbitwise absolute summability with a non-Dini continuous model-class witness. Actual-Wilson C12-L1/L2/L3 inputs remain `OPEN`.

---

## 1. Opening -> result -> ledger change

1. **Opening.** The C12-L3 seed claim "only `b_k=c_{2,k}(R_*^G)` matters" is proved in earlier report under uniform Lipschitz (or earlier report under a Dini modulus). Its forcing frontier uses the harmonic convolution `T_N^h(eps)=sum_{m=0}^{N-1}eps_{N-1-m}/(h+Am)`: earlier report Proposition 4 gives an exact dyadic criterion for nonnegative `eps`, earlier report/earlier report assert `T_N` bounds for the coarse normal-form conclusions, and earlier report left the signed-forcing/harmonic-convolution boundary explicitly open (its §3.3: "left to the signed-forcing/harmonic-convolution proof lane").
2. **Result.** Theorem 1 below shows the signed boundary cannot be reduced to positive/absolute dyadic domination: there are two sharp sufficient ceilings (Abel partial sums and termwise absolute weights) that are incomparable and both strictly weaker than boundedness of the signed convolution itself; an explicit bounded witness lies outside their union while `T_N` stays bounded. Theorem 2 sharpens the regularity frontier of scalar reduction: uniform Lipschitz/Dini is sufficient but not necessary for the exact bounded moving primitive; the exact obstruction is orbitwise (absolute) summability, demonstrated by a continuous stationary non-Dini coefficient with bounded exact primitive and by the harmonic-spike failure of earlier report.
3. **Ledger status change.** `C12-L3` abstract/model scope: signed harmonic-forcing classes (`PROVED`, sharp `2M/h` and dyadic majorant, strictness/incomparability witnesses) and orbitwise scalar-reduction theorem with Dini-non-necessity counterexample (`PROVED`/`COUNTEREXAMPLE` model class) added; wording erratum fixes the scope of the nonnegative dyadic criterion. Actual-Wilson `(SI+)`, actual scalar sequence, `B_eff<=B_L`/`=B_L`, literal `(E1)`, transient centering, and mass gap remain `OPEN`.

---

## 2. Setting and inherited exact facts

Let `h>0`, `A>0`, and `eps=(eps_k)_{k>=0}` be a real sequence (bounded where stated). For a horizon `N>=1` and `0<=j<N`, let `w^N_j:=1/(h+A(N-1-j))`, which increases with `j`, and define

```
T_N^h(eps) := sum_{j=0}^{N-1} eps_j / (h+A(N-1-j))
            = sum_{m=0}^{N-1} eps_{N-1-m}/(h+Am).                 (2.1)
```

Let `E_N:=sum_{j=0}^{N-1}eps_j` (`E_0=0`). We use three conditions uniformly in `N`:

```
(A) Abel:        M := sup_{N>=1} |E_N| < infinity.
(V) abs weight:  V := sup_{N>=1} sum_{j=0}^{N-1} |eps_j|/(h+A(N-1-j)) < infinity.
(T) convolution: sup_{N>=1} |T_N^h(eps)| < infinity.                (2.2)
```

Inherited facts used as data: `T_N^h` is the harmonic convolution frontier of earlier report Theorem 1 / earlier report Proposition 4 / earlier report Theorem 2; for nonnegative `eps`, `D_N<=T_N<=2D_N` with `D_N=eps_{N-1}/h+sum_{j>=1}S_{N,j}/(h+A2^j)`, `S_{N,j}=sum_{m in B_j}eps_{N-1-m}`, `B_j=[2^{j-1},min(2^j,N))` (earlier report Proposition 4). The Abel lemma `|sum eps_j/v_j|<=2M/h` for monotone weights is earlier report §7 S4. All constants `c_G,c_*,gamma_2,A_L,B_L` are inherited and checked (`gamma_2=51/121` exact).

**Why signed `T` differs.** `T_N^h` is a linear functional of `eps` with positive decreasing weights in `m`, so cancellation can occur between opposite-signed terms and between dyadic scales. Absolute/positive criteria discard this cancellation.

---

## 3. Theorem 1 - signed harmonic-forcing classes

**Theorem 1 (`PROVED`, abstract scalar model class).**
1. **(Abel ceiling.)** If `(A)` holds with bound `M`, then for every `N>=1`

   ```
   |T_N^h(eps)| <= M (2/h - 1/(h+A(N-1))) <= 2M/h.                 (3.1)
   ```

   The constant `2/h` is sharp over sequences with `sup_N|E_N|<=M`: for `N>=2`, taking `eps_0=-M`, `eps_{N-1}=2M`, and all other `eps_j=0` gives `E_k=-M` for `1<=k<=N-1`, `E_N=M`, `M=sup|E_N|`, and `T_N^h(eps)=2M/h - M/(h+A(N-1)) -> 2M/h`.

2. **(Termwise absolute and dyadic majorant.)** If `(V)` holds, then `|T_N^h(eps)|<=V_N<=V`, so `(V)=>(T)`. With dyadic blocks `B_j=[2^{j-1},min(2^j,N))` define

   ```
   W_N := |eps_{N-1}|/h + sum_{j>=1} 2/(h+A2^j) * sum_{m in B_j} |eps_{N-1-m}|.
   ```

   Then for every `N`,

   ```
   |T_N^h(eps)| <= W_N,       V_N <= W_N <= 2 V_N.                 (3.2)
   ```

   Hence `V_N` is bounded iff `W_N` is bounded, and both imply `(T)`. For nonnegative `eps`, `D_N<=T_N<=2D_N` (earlier report Proposition 4) is recovered; for signed `eps`, `|T_N|<=W_N` (not `|T_N|<=2D_N` with signed block sums).

3. **(Strictness and incomparability.)**
   - **Alternating:** `eps_k=(-1)^k eta` (`eta>0`) satisfies `(A)` with `M=eta` and `(T)` with `|T_N^h(eps)|<=eta/h` (alternating decreasing series), but `V_N` diverges: for `N=2^J` and `h>0,A>0`, the `2^{j-1}` terms of block `B_j` are all of modulus `eta`, so
     ```
     V_N >= eta * sum_{j=1}^J 2^{j-1}/(h+A2^j)
          >= eta * J / (2(h+A)) -> infinity.                         (3.3)
     ```
     Thus `(A)` does not imply `(V)`; the absolute class is not necessary for bounded signed `T_N`.
   - **Harmonic:** for `eps_k=1/(k+2)` (positive) with `h=A=1`,
     ```
     T_N = sum_{k=0}^{N-1} 1/[(k+2)(N-k)] = (H_{N+1}+H_N-1)/(N+2) -> 0,   (3.4)
     ```
     and `V_N=T_N` is bounded, while `E_N=sum_{k<N}1/(k+2)=H_{N+2}-3/2 -> infinity`. Thus `(V)`/`(T)` do not imply `(A)`.
   - **Outside the union:** at `h=A=1` let `eps_k=(-1)^k+1/(k+2)`. By linearity and (3.4) plus the alternating bound, `|T_N|<=1+1=2` for all `N` (`(T)` holds). Yet `E_N` is bounded-alternating plus `H_{N+2}-3/2`, hence unbounded, so `(A)` fails. Also `|eps_k|>=1/2` for every `k` (even `k`: `>=1`; odd `k`: `=-1+1/(k+2)<=-1/2`), so `V_N >= (1/2)sum_{m=0}^{N-1}1/(1+m) = (1/2)H_N -> infinity`, and `(V)` fails. Therefore `A union V` is a proper subset of `T`.

*Proof.*
(1) Summation by parts with `E_0=0`, `eps_j=E_{j+1}-E_j`, and `w_j:=w^N_j` increasing:
`T_N=sum_{j=0}^{N-1}(E_{j+1}-E_j)w_j = E_N w_{N-1} - sum_{j=1}^{N-1}E_j(w_j-w_{j-1})`.
Since `w_{N-1}=1/h`, `w_0=1/(h+A(N-1))`, and `sum_{j=1}^{N-1}(w_j-w_{j-1})=w_{N-1}-w_0`, the triangle inequality gives `|T_N|<=M w_{N-1}+M(w_{N-1}-w_0)=M(2/h-1/(h+A(N-1)))`. The extremal sequence gives equality in the bound: with `E_k=-M` (`1<=k<=N-1`) and `E_N=M`, one has `eps_0=-M`, `eps_{N-1}=2M`, all other `eps_j=0`, and `T_N=-M w_0+2M w_{N-1}=2M/h - M/(h+A(N-1))`, which is exactly the right side. ∎
(2) On a dyadic block `B_j` and `m in B_j`, `h+A2^{j-1}<=h+Am<=h+A(2^j-1)<h+A2^j`. Hence `1/(h+Am)<=1/(h+A2^{j-1})<=2/(h+A2^j)` (using `h+A2^j<=2(h+A2^{j-1})`) and `1/(h+Am)>=1/(h+A2^j)`. Multiplying by `|eps_{N-1-m}|` and summing over blocks yields `V_N<=W_N<=2V_N`; the first inequality yields `|T_N|<=sum |eps|/(h+Am)=V_N<=W_N`. For nonnegative `eps`, `D_N<=T_N<=2D_N` is earlier report Proposition 4 (reproved by the same block weight bounds). ∎
(3) Direct from (3.1), (3.2), and the displayed witnesses. For the alternating series bound: the first term has modulus `eta/h` and terms `eta/(h+Am)` strictly decrease to `0`, so Leibniz gives `|T_N|<=eta/h`. For the alternating partial sums: `E_N in {0,1}`. For the harmonic closed form: partial fractions `1/[(k+2)(N-k)]=(1/(N+2))[1/(k+2)+1/(N-k)]`, summing `k=0..N-1` gives `(1/(N+2))[(H_{N+1}-1)+H_N]`. ∎

**Corollary 3.1 (scope of the nonnegative dyadic criterion; `PROVED`/`ERRATUM`).** The nonnegative dyadic comparison `D_N<=T_N<=2D_N` of earlier report Proposition 4 is valid for `eps>=0`; for signed `eps` it cannot be used with `|eps|` to obtain a necessary condition for bounded `T_N`. The termwise absolute majorant `W_N` of (3.2) is sufficient but not necessary (`alternating` has `W_N~log N` and bounded `T_N`). Any proof that discards cancellation must either restrict to `eps>=0`, assume `(V)`, or keep the signed block sums `S_{N,j}`.

**Corollary 3.2 (relation to the coarse normal-form frontier; `PROVED` abstract).** In the frozen scalar tail model (`u_k=u_N+A(N-k)`, `u_N=h`) the omitted-forcing term in the CFN comparison is exactly `S_N=-sum_{j<N}eps_j/u_j=-T_N^h(eps)`; hence bounded `T_N` is the exact signed harmonic-convolution criterion there, and earlier report's nonnegative dyadic equivalence is sharp only under `eps>=0`. The actual nonlinear-orbit comparison remains the one of earlier report Theorem 1/earlier report master theorem; no claim is made here that bounded `T_N` is equivalent to bounded actual weighted sum for signed defects without the orbit comparison. In particular the witness `(-1)^k+1/(k+2)` has bounded `T_N` and is a valid coarse-harmless signed scalar defect at the frozen harmonic-convolution level, while its unweighted partial sums and termwise absolute harmonic sum both diverge.

---

## 4. Theorem 2 - orbitwise scalar reduction beyond Dini

**Setting.** Let `(E,||.||)` be a real Banach space, `B_r` its closed `r`-ball, `F_k:B_r->B_r` satisfy `F_k(0)=0`, `Lip(F_k)<=rho<1` for a single `rho<1`. Write `F_{k,0}=Id`, `F_{k,n}=F_{k+n-1} o ... o F_k` (`n>=1`). Let `c_k:B_r->R` be uniformly bounded (`C_c:=sup_k sup_{B_r}|c_k|<infty`); no continuity, Lipschitz, or modulus is assumed. Put `b_k:=c_k(0)`. Define

```
S_k(delta) := sum_{n=0}^{infty} [ c_{k+n}(F_{k,n}delta) - b_{k+n} ],
K_* := sup_{k>=0, delta in B_r} sum_{n=0}^{infty} | c_{k+n}(F_{k,n}delta) - b_{k+n} |.   (4.1)
```

**Theorem 2 (`PROVED`, abstract model class).** Assume `b_k` has bounded centered partial sums: there exist `B in R` and `M<infty` with `|sum_{j<N}(b_j-B)|<=M` for all `N`. Put `alpha_0=0`, `alpha_{k+1}=alpha_k+b_k-B` (so `|alpha_k|<=M`).
1. If `K_*<infty`, then the series (4.1) converges absolutely and uniformly in `(k,delta)`, and
   ```
   A_k(delta) := alpha_k - S_k(delta)
   ```
   is bounded (`|A_k(delta)|<=M+K_*`) and satisfies the exact moving coboundary
   ```
   A_{k+1}(F_k delta) - A_k(delta) = c_k(delta) - B     for all k>=0, delta in B_r.   (4.2)
   ```
2. Conversely, if a bounded exact primitive `A_k` (`sup_k sup_{B_r}|A_k|=C_A<infty`) exists for some `B`, then for every `k,delta` the state-tail partial sums are uniformly bounded:
   ```
   | sum_{n=0}^{N-1} [c_{k+n}(F_{k,n}delta) - b_{k+n}] | <= 4 C_A     for all N;   (4.3)
   ```
   in particular orbitwise partial sums converge if they converge at all; absolute summability `K_*<infty` is sufficient but not necessary (see the spike model below). If in addition the tails converge (e.g. absolute summability), then their limit is `-S_k(delta)` and `A_k=alpha_k-S_k` up to a bounded time-dependent constant sequence.
3. (Dini comparison.) If `c_k` has a uniform modulus `omega` with `sum_{n>=0}omega(rho^n r)<infty` (earlier report condition (D)), then `sum_n |c_{k+n}(F_{k,n}delta)-b_{k+n}| <= sum_n omega(rho^n r)<infty`, so `K_*<infty` and Theorem 2 applies. The converse is false.

*Proof.*
(1) By `||F_{k,n}delta||<=rho^n r` and uniform boundedness, the series converges absolutely; reindexing gives
`S_{k+1}(F_k delta) = sum_{n>=0}[c_{k+1+n}(F_{k+1,n}F_k delta)-b_{k+1+n}] = sum_{n>=1}[c_{k+n}(F_{k,n}delta)-b_{k+n}] = S_k(delta) - [c_k(delta)-b_k]`.
Hence `A_{k+1}(F_k delta)-A_k(delta) = (alpha_{k+1}-alpha_k) - S_{k+1}(F_k delta)+S_k(delta) = (b_k-B)+c_k(delta)-b_k = c_k(delta)-B`. Bounds follow from `|alpha_k|<=M` and `|S_k|<=K_*`. ∎

(2) At `delta=0` and `F_k(0)=0`, (4.2) gives `A_{k+1}(0)-A_k(0)=b_k-B` (if `A_k` solves with the same `B`), so `|b_k-B|`... Wait the exact equation at `0` requires `F_k(0)=0`, yes. But if `A_k` has a different coefficient `B'`, sum: define `d_k:=A_k-A_k(0)`, then `d_k(0)=0` and subtracting the `delta=0` relation from (4.2) yields
`d_{k+1}(F_k delta)-d_k(delta)=c_k(delta)-b_k`, with `|d_k|<=2C_A`.
Iterating along `delta_n=F_{k,n}delta` gives
`d_{k+N}(F_{k,N}delta)-d_k(delta)=sum_{n=0}^{N-1}[c_{k+n}(F_{k,n}delta)-b_{k+n}]`.
The left side is bounded by `4C_A`, proving (4.3). ∎

**Sharpness / non-necessity of Dini: continuous stationary spike model (`COUNTEREXAMPLE`, model class).** Let `E=R`, `B_1=[-1,1]`, `F(delta)=delta/2` (`rho=1/2`), and for `n>=0` set

```
a_n := 3/5 + 1/(10(n+2)) in [3/5,7/10],
x_n := 2^{-n} a_n,
h_n := 1/(n+1),
w_n := 2^{-2n-10},
g(x) := sum_{n>=0} h_n max(0, 1 - |x-x_n|/w_n)   for x in (0,1],   g(x)=0 for x<=0.
```

Then `g` is continuous on `[-1,1]`, stationary `c_k:=g`, `b_k=g(0)=0`, `|g|<=1`. Its spikes are disjoint since `x_n-x_{n+1}=2^{-n}(a_n-a_{n+1}/2)>=2^{-n}(3/5-7/20)=2^{-n}/4 > w_n+w_{n+1}`. Each spike has slope `h_n/w_n=(2^{2n+10})/(n+1)`, so `g` is not Lipschitz and no Dini modulus exists: `g(x_n)=h_n`, `g(x_n+w_n)=0`, `w_n<2^{-n}`, hence `omega(2^{-n})>=h_n=1/(n+1)` and `sum_n omega(2^{-n})` diverges harmonically.

**Orbit hit claim.** For any `delta in [-1,1]`, the forward orbit `{2^{-n}delta}_{n>=0}` meets the spike-center set `{x_m}_{m>=0}` at most once. Indeed if `2^{-n}delta=x_m=2^{-m}a_m` and `2^{-n'}delta=x_{m'}=2^{-m'}a_{m'}`, then `a_m/a_{m'}=2^{(n'-m')-(n-m)}` is a power of two. But `a_m/a_{m'}` lies in `[6/7,7/6]`, whose only power of two is `1`; distinctness of the `a_n` gives `m=m'`, and then `n=n'`. Therefore at most one term `g(2^{-n}delta)` is nonzero, and `|g(2^{-n}delta)|<=h_m<=1`. Hence

```
K_* = sup_{delta in [-1,1]} sum_{n>=0} |g(2^{-n}delta)| <= 1 < infinity.
```

Theorem 2 gives `A(delta)=-sum_{n>=0}g(2^{-n}delta)` with `|A|<=1` and exact coboundary `A(delta/2)-A(delta)=g(delta)` (`b_k=0`, `B=0`). Thus the exact scalar reduction ("only `b_k` matters") holds for this continuous non-Dini, non-Lipschitz stationary `c`, contradicting any reading of Dini summability as necessary for existence of a bounded exact primitive. The companion geometric spike `g_C1(2^{-n})=1/(n+1)` of earlier report makes the orbit from `1` meet every spike and forces `sum_{n<N}g_C1(2^{-n})=H_N->infinity`, so orbitwise partial sums, not the global modulus alone, decide existence.

**Remark (tolerance and generation).** For the spike model, the exact primitive is bounded but not Lipschitz. With nonzero `Psi_k` of size `O(1/u_k)`, the tolerance term `theta_k(delta)=A(F delta+Psi_k(delta))-A(F delta)` need not obey `O(u_k^{-1}(1+log u_k)^M)`; earlier report Proposition 3 gives the Holder `1/2` failure mechanism. Thus the exact (`theta=0`) equation and the tolerance/generated equation have different regularity frontiers; this report does not weaken the tolerance theorem.

---

## 5. Consumers, scope, and remaining open items

- **C12-L3 consumers.** earlier report Chief verdict card / earlier report Deputy: add Theorem 1 classes (`A`, `V`, signed `T`) and the errata on absolute dyadic necessity; add Theorem 2 orbitwise formulation and the Dini-non-necessity spike model to the scalar-reduction clause bookkeeping. earlier report (multi-scale/weighted forcing): the signed witness `(-1)^k+1/(k+2)` satisfies bounded harmonic convolution but is outside the Abel and termwise-absolute subclasses; state the harmonic-convolution clause as signed `T`, with `A` and `V` as sufficient ceilings. earlier report/233 red-team: check the dyadic reverse implication only under `eps>=0`; check the spike separation arithmetic and orbit-hit proof. earlier report computation: its positive power-log frontier and finite testbeds are consistent with Theorem 1; its §3.3 signed gap is closed at the frozen harmonic-convolution level by Theorem 1.
- **Actual-Wilson scope.** Nothing here proves or refutes actual-Wilson `(SI+)`, `b_k^0=c_{2,k}^0(R_*^G)` bounded partial sums/Cesaro center, `B_eff<=B_L`/`=B_L`, literal physical `(E1)`, transient centering, named Smith/Balaban readings, existence, or mass gap. All actual-Wilson C12-L1/L2/L3/L4 inputs remain `OPEN`. The spike and scalar model counterexamples are finite-dimensional/model-class statements and are not 4D SU(2) Wilson counterexamples.
- **Remaining open mathematical leaf.** For bounded signed `eps` along a genuinely nonlinear perturbed orbit, whether bounded frozen harmonic convolution `T_N^h(eps)` is equivalent to bounded actual weighted sum `sum eps_j/v_j` without a threshold on `sup|eps|` relative to `h` is not claimed here; the exact frozen-model criterion and the signed cancellation classes are settled. The actual Wilson scalar sequence and `B` comparison remain the open physical leaf.

---

## 6. Reproducibility and exact checks

From the slot directory, pure Python 3 stdlib (`fractions`; deterministic; no file reads; writes its own `checks.log`):

```
python3 checks.py
```

`checks.log`: **SUMMARY PASS=106 FAIL=0 TOTAL=106**. Coverage (`Fraction` exact for every pass/fail):
- **S0 (3):** `gamma_2=51/121`, `c_*=c_G^2*51/121*...` rational identity `(51/121)(121/9)=17/3`, `B_L/A_L!=1`.
- **S1 (17):** exact nonnegative dyadic `D<=T<=2D` on six horizons; signed `|T|<=W` and `V<=W<=2V` on five horizons; mixed-sign sample strictness.
- **S2 (12):** alternating `|T_N|<=eta/h` through `N=64`; exact `V_N` growth `V_16<V_64<V_256`; bounded partial sums `M=eta`; dyadic absolute lower bounds at `N=2^4,2^6,2^8`.
- **S3 (18):** harmonic closed form `T_N=(H_{N+1}+H_N-1)/(N+2)` through `N=48`; `0<T_N<=1`; exact partial-sum growth at `N=16,64,256`; `V=T` bounded.
- **S4 (15):** mixed witness `|T_N|<=2` through `N=48`; unbounded exact partial sums; `|eps_k|>=1/2`; `V_N` lower bounds and growth `V_16<V_64<V_256`.
- **S5 (12):** Abel extremal sequences `eps_0=-1, eps_{N-1}=2` at `N=5,20,100`: exact `M=1`, `T=2/h-1/(h+A(N-1))`, exact bound and near-attainment.
- **S6 (25):** spike-model arithmetic: ratios in `[3/5,7/10]`, distinct, no distinct ratio a power of two; exact spike heights/zeros; `Dini` harmonic lower bound `>4`; orbit `delta=1` avoids spikes; sampled orbits hit at most one spike (`max=1`) and backward sums `<=1`; exact coboundary on rational grid; non-Lipschitz slope; comparison `H_32>4` for the failure spike.
- **S7 (4):** corruption controls (signed control nonzero; alternating bound passes; doubled alternating violates `eta/h` at `N=1`; out-of-interval spike ratio rejected).

All transcendental constants used in prose are inherited/displayed only; every pass/fail identity in `checks.py` is exact `Fraction` arithmetic.

---

## 7. Credits, inputs, and licences

Internal inputs read as data: earlier report (weighted forcing, harmonic convolution, coupling rate, autonomy), earlier report (moving-coboundary iff), earlier report (two-scale, slow forcing), earlier report (sharpened constants/hierarchy), earlier report (scalar reduction Theorem A), earlier report synthesis, earlier report (vanishing tolerance), earlier report (Dini reduction, dyadic frontier, Holder counterexample), earlier report (testbeds/non-uniform witnesses), earlier report/earlier report (errata), earlier report (M=20 and harmonic forcing statement), earlier report (master multi-scale theorem, non-Dini separator), earlier report (three-frontier theorem and signed-forcing open clause), earlier report (unit-lattice autonomy line-lock; only context for actual-Wilson scope). External inputs are inherited context only and none closes C12-L3 or the 4D Wilson gap: A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, Zenodo `24094979` (CC-BY-4.0, unrefereed, Hypothesis 10.16 open); Balaban 1982/1984-88 RG papers (DOIs inherited); `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit/mass gap); Shoal issues #8/#11 (verification context); Alpoge-Sussman (no licence; cite only); da Silva Jr Zenodo `25508176` (MIT); lower-dimensional comparators (cite-only/context). No unlicensed material was copied; no external source is used as a proof input for a 4D Wilson claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
