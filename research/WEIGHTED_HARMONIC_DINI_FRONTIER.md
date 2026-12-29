# Exact weighted-harmonic boundedness criterion, sharp critical histories, and triangular `q`-profile

## Scope and labels

This note concerns the scalar weighted-harmonic functional arising in the history comparison of the existence-side renormalization tail:
```
P_0^(N)=1,  P_j^(N)=prod_{l=0}^{j-1}(1-c_l^(N)),  c_l^(N) in [0,1],
W_N = sum_{j=0}^{N-1} P_j^(N)/(h+A(N-j)) = sum_{m=1}^{N} P_{N-m}^(N)/(h+Am),   h,A>0.
```
All statements below are exact statements about this abstract weighted-harmonic/linear-shooting model. They do not assert an actual four-dimensional SU(2) Wilson theorem, do not discharge unconditional `(O4c)/(LOC2*)`, and do not evaluate an actual `B_eff`; actual-Wilson targets remain open. Labels: `PROVED` for the exact operator/analytic theorems below; numerical tables are explicitly marked `NUMERICAL`.

## 1. Exact relative-dyadic criterion

For `N>=1` put `K:=floor(log_2 N)` and
```
a_k := N - floor(N/2^k)   (0<=k<=K),     R_N := sum_{k=0}^{K} P_{a_k}^(N).
```
Here `a_0=0`, `a_K=N-1`, `R_N>=1`.

**Theorem 1 (`PROVED`).** For every `N>=1` and every nonincreasing array `1=P_0>=P_1>=...>=P_{N-1}>=0`,
```
(1/(4(h+A)))(R_N-1)  <=  W_N  <=  (3/A) R_N.
```
Consequently `sup_N W_N < infinity` iff `sup_N R_N < infinity`, and `W_N -> infinity` iff `R_N -> infinity`.

*Proof.* Partition `{1,...,N}` by `J_k := {m in Z : N/2^{k+1} < m <= N/2^k}`, `0<=k<=K`, and put `H_{N,k}:=sum_{m in J_k}1/(h+Am)`. Uniformly,
`1/(4(h+A)) <= H_{N,k} <= 3/A`. For the upper bound, `J_K={1}` and for `k<K` every `m in J_k` satisfies `m>u:=N/2^{k+1}>=1` and there are at most `2u` such integers, so `sum_{m in J_k}1/m <= 2u*(1/u)=2`, giving `H_{N,k}<=2/A<=3/A`. For the lower bound, if `k=K` then `H=1/(h+A)`; if `k<K`, put `v=2u`. If `1<=u<2` then `H>=1/(h+4A)>=1/(4(h+A))`; if `u>=2`, the number of terms is `L>=u/2` and `h+Av=h+2Au<=2(h+A)u`, so `H>=L/(h+Av)>=(u/2)/(2(h+A)u)=1/(4(h+A))`.

For `m in J_k`, `j:=N-m` ranges between `a_k` and `a_{k+1}-1` (for `k<K`) or equals `a_K` (for `k=K`). Monotonicity gives `P_{a_k}>=P_{N-m}>=P_{a_{k+1}}`. Thus
```
W_N <= sum_{k=0}^{K} P_{a_k}H_{N,k} <= (3/A)R_N,
W_N >= sum_{k=0}^{K-1} P_{a_{k+1}}H_{N,k} + P_{a_K}H_{N,K}
    >= (1/(4(h+A))) sum_{k=1}^{K}P_{a_k} = (1/(4(h+A)))(R_N-1).
```
Monotonicity of `P_j` is essential: without it `W_N<=3R_N/A` can fail. ∎

## 2. Exact fixed-sequence weighted-Dini iff and hazard form

**Corollary 2 (`PROVED`).** Let `c_j in [0,1]` be independent of `N`, `P_j:=prod_{l<j}(1-c_l)`. Then
```
sup_N W_N < infinity   <=>   sup_{j>=0} P_j log(j+2) < infinity.
```
If the right side is at most `C`, then `R_N<=1+2C/ln 2` and `W_N<=(3/A)(1+2C/ln 2)` for all `N`. Conversely, if `W_N<=C` for all `N`, then `P_j<=C(h+A)/log(j+2)` for all `j>=1`.

*Proof.* Sufficiency: for `k>=1`, `a_k=N-floor(N/2^k)>=N/2`, so `P_{a_k}<=P_{floor(N/2)}`; hence `R_N<=1+(log_2 N)P_{floor(N/2)}<=1+2C/ln 2` for `N>=4`, and Theorem 1 applies. Necessity: `P_{N-m}>=P_{N-1}` for `m=1,...,N`, so `W_N>=P_{N-1}S_N` with `S_N:=sum_{m=1}^N1/(h+Am)`. Since `h+Am<=(h+A)m`, `S_N>=(1/(h+A))sum_{m=1}^N1/m>=log(N+1)/(h+A)`. Thus `W_N<=C` forces `P_{N-1}log(N+1)<=C(h+A)`; set `N=j+1`. ∎

This upgrades the earlier sufficient condition to an iff for `N`-independent survival weights and recovers the slow-divergence counterexample: there `P_j log j~log j/ln ln j->infinity`, so `W_N->infinity`. It does not assert global necessity for weights depending on `N` (see Section 4).

**Corollary 3 (hazard-sum form, `PROVED`).** If `c_l<1` all `l`, put `eta_l:=-log(1-c_l)`. Then
```
P_j log(j+2) = exp( log log(j+2) - sum_{l<j} eta_l ),
```
so the criterion is equivalent to `sum_{l<j} eta_l >= log log(j+2) - O(1)`. For `c_l<=1/2`, using `x<=-log(1-x)<=x+x^2` (`0<=x<=1/2`), `sum_{l<j}c_l>=log log(j+2)-O(1)` is sufficient, and also necessary when `sum_l c_l^2<infinity`. (If some `c_l=1`, then `P_j=0` for `j>l` and the criterion holds trivially.) Thus divergence of `sum c_l` alone is far from sufficient: the cumulative hazard must grow at least like `log log j`.

## 3. Sharp critical histories (`PROVED`)

**(a) Exact telescoping critical sequence.** Define
`c_l^*:=1-log(l+2)/log(l+3) in (0,1)`. Then
```
P_j^* = prod_{l=0}^{j-1} log(l+2)/log(l+3) = log 2 / log(j+2),
```
so `P_j^* log(j+2)=log 2` exactly (criterion saturated) and
```
W_N^* = sum_{j=0}^{N-1} [log 2/log(j+2)]/(h+A(N-j))  ->  (log 2)/A.
```
For the limit, split at `m=N-j<=N/2`: there `P_{N-m}^*=(log 2)/log N+o(1/log N)` and `sum_{m<=N/2}1/(h+Am)=(1/A)log N+O_h(1)`; the remainder `m>N/2` is `O(1/log N)`.

**(b) Parametric frontier.** For `0<gamma<=2 log 2`, let
`c_l(gamma):=gamma/((l+2)log(l+2)) in (0,1]`. Since `sum_{l<j}c_l=gamma log log(j+2)+O(1)` and `sum c_l^2<infinity`, Corollary 3 gives `P_j(gamma)=Theta_gamma((log(j+2))^{-gamma})`. Hence:
- `0<gamma<1`: `W_N=Theta((log N)^{1-gamma}) -> infinity`;
- `gamma=1`: `W_N=Theta(1)` bounded nonzero (`P_j log(j+2)=Theta(1)`);
- `gamma>1`: `W_N=O((log N)^{1-gamma}) -> 0`.

For the `gamma>1` vanishing, split at `j=N/2`: the lower half is `O((log N)^{-gamma})` using `sum_{j<N/2}(log(j+2))^{-gamma}=O(N(log N)^{-gamma})`, and the upper half is `O((log N)^{1-gamma})`. Thus `gamma=1` is the exact boundedness frontier in this family.

## 4. Triangular `u_j`-profile: exact trichotomy (`PROVED`)

Now let `u_j:=h+A(N-j)` and `c_j^(N):=gamma/u_j^q` with `0<gamma<=(h+A)^q` (so `c_j<=1`). Then
`P_{N-m}^(N)=prod_{m'=m+1}^N(1-gamma/(h+Am')^q)` and `S_N:=sum_{m=1}^N1/(h+Am)=(1/A)log N+O_h(1)`.

**Theorem 5 (`PROVED`).** As `N->infinity`:
```
0<q<1:   W_N -> 0;
q=1:     W_N -> 1/gamma   (exact, independent of h,A);
q>1:     W_N/S_N -> 1     (full logarithmic slope shift).
```
*Proof sketch.*
- `q<1`: for `m<=N/2`, the product includes the block `m' in (N/2,N]`, giving `P_{N-m}<=exp(-c N^{1-q})` and contribution `O(S_N exp(-cN^{1-q}))=o(1)`. For `m>N/2`, writing `r=N-m<=N/2`, `P_{N-m}<=exp(-gamma r/(h+AN)^q)` and `h+Am>=A(N-r)>=AN/2`; the tail contribution is at most `(2/(AN))(1+(h+AN)^q/gamma)=O(N^{q-1})->0`.
- `q=1`: with `alpha=gamma/A`, for `m->infinity` uniformly, `P_{N-m}=(1+o(1))((h+Am)/(h+AN))^alpha` (from `-log(1-x)=x+O(x^2)` and the harmonic-log comparison). Splitting at `M` and then `M->infinity`, the tail is a Riemann sum converging to
  `(1/A) int_{h+AM}^{h+AN} y^{alpha-1}(h+AN)^{-alpha} dy = (1/(A alpha))(1-((h+AM)/(h+AN))^alpha) -> 1/gamma`.
- `q>1`: the infinite product `Q_M:=prod_{m'=M+1}^infinity(1-gamma/(h+Am')^q)` is positive and tends to `1` as `M->infinity`. For `m>=M`, `P_{N-m}^(N)` is a finite subproduct of `Q_M`, hence `P_{N-m}^(N)>=Q_M`; therefore `W_N>=Q_M(S_N-S_M)`. Dividing by `S_N`, letting `N->infinity` and then `M->infinity` gives `liminf W_N/S_N>=1`; `W_N<=S_N` gives the matching upper bound. ∎

**Critical-product phenomenon.** At `q=1`, `W_N->1/gamma` is bounded nonzero while `P_{N/2}^(N)~2^{-gamma/A} N^{-gamma/A}` gives `P_{N/2}^(N) log N -> infinity`. Hence `sup_j P_j log(j+2)<infinity` is not a global necessity when `c_j^(N)` depends on `u_j,N`; the exact orbit-level criterion is the relative-dyadic one of Theorem 1. The three regimes are: constant shift vanishes (`q<1`), bounded nonzero constant shift `1/gamma` (`q=1`), full slope shift `1/A` (`q>1`).

## 5. Reproducible checks

`python3 checks.py` (pure Python 3 standard library, deterministic, no file/network reads) produces `checks.log` with `SUMMARY PASS=39 FAIL=0 TOTAL=39`:
- exact rational dyadic comparison over 216 `(pattern,N)` cases with `W_N<=3R_N` and `W_N>=(1/8)(R_N-1)` at `h=A=1`, max `W/R=0.6117`;
- exact rational critical-block `P_j=1/(floor(log2 j)+1)` with `R_{2^K}=2` (`K=2..10`) and bounded `W_{2^K}=0.8667,...,0.6707`;
- telescoping `P_j log(j+2)=log 2` to `1e-9` and `W_N->log 2` (`0.71027,0.69016,0.68168,0.67855` at `N=100,400,1600,6400`, `NUMERICAL`);
- parametric `gamma=0.5,1.0,1.3` tables (`NUMERICAL`): divergence, bounded, decay;
- triangular `q=0.5,1,2` tables at `gamma=1/2`: `W=0.2214,0.0935,0.0457,0.0226` for `q=0.5`; `1.7118,1.8661,1.9320,1.9658 -> 2` for `q=1`; `W/S=0.9225,0.9408,0.9516,0.9593 ->1` for `q=2`; `P_{N/2}log N=3.276,4.888,6.513` growing at `q=1` while `W` is bounded (`NUMERICAL`);
- exact rational `q=1,N=20,gamma=1/2`: `W=207595672639/137438953472=1.51046`;
- negative/corruption controls: nonmonotone arrays rejected; nonmonotone zeros at sampled dyadic indices break `W<=3R` (`W=3.8715`, `R=1`); `P=1` growth detection; tamper detection; limit sensitivity.

## 6. Ledger movement and residual

This moves the total-contraction / capacity-contraction / infinite-dimensional cascade ledger item by replacing the prior sufficient/slow-variation-sharp `O_h(1)` condition with an exact relative-dyadic criterion and sharp fixed/triangular threshold families; secondarily it sharpens the `O_h(1)` history-independence sub-item to an exact fixed-sequence iff and records the triangular scope correction. Opening exploited: prior weighted-harmonic sandwich, slow-divergence counterexample, and triangular `q=1` limit `1/gamma`. Result: Theorems 1, Corollaries 2-3, Theorem 4, Theorem 5. Actual 4D SU(2) Wilson statuses remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
