# Two-sided dilation-defect phase window for flat layers, lower staircase, and weight-class classification

**Public report - principal theme.** In the constrained finite-group flat-layer class, the dilation defect of a conjugation-invariant weighted flat layer is exactly `D_f = 15 log(W_f/|G|)`, where `W_f` is the total holonomy weight and `|G|` the group order. Under the repaired two-sided criterion `|D| <= 2/137`, the `E` phase is a bounded window `e^{-2/2055} <= W_f/|G| <= e^{2/2055}`, not a one-sided half-line. For cyclic uniform layers this gives an exact holding window `L(n) <= M <= U(n)` with a new lower staircase `L(n)-1` mirroring the sharp `1027/1028` upper boundary, including the razor-thin pair `D(C_1027,M=1028) = -D(C_1028,M=1027) = 15 log(1028/1027) > 2/137`. The integer order threshold quantizes only indicator or integer-multiplicity layers; arbitrary positive weights give a continuous boundary at every finite group order. All results are finite-group constrained flat-layer algebra, not actual 4D SU(2) Wilson theory; the actual-Wilson targets remain open.

## 1. Weighted flat-layer defect theorem

Let `G` be a finite group with `|G|=n>=2`, let `Lambda_L=(Z/LZ)^4` have `V=L^4` vertices, and let `f:Hom(Z^4,G)->R_{>=0}` be nonzero and conjugation-invariant. Give each flat connection `U` on `Lambda_L` the weight `f(hol(U))`, where `hol(U) in Hom(Z^4,G)` is its holonomy tuple. There are `|G|^{V-1}|Hom(Z^4,G)|` flat connections, and the number with a given conjugacy class `[phi]` is `|G|^{V-1}|[phi]|`. Define the product-Haar-normalized flat partition function and total weight
```
Z_f(L) := |G|^{-4V} sum_{U flat} f(hol(U)) = |G|^{-3V-1} W_f,     W_f := sum_{phi in Hom(Z^4,G)} f(phi).
```
**Proposition 1 (weighted flat-layer theorem; `PROVED`).**
1. `D_f = 16 log Z_f(L) - log Z_f(2L) = 15 log(W_f/|G|)` for every even side `L`; `D_f` is independent of `L` and of dyadic level.
2. The straight block map `c_2` sends flat fine connections to flat coarse connections with the same holonomy tuple and has `|G|^{15V}` flat preimages over each flat coarse connection. For the probability layer `rho_{f,2L}(U)=f(hol U)/(|G|^{16V-1}W_f)`, one has `c_{2*}rho_{f,2L}=rho_{f,L}` with `rho_{f,L}(V)=f(hol V)/(|G|^{V-1}W_f)`. Hence one fixed weight `f` defines a consistent dyadic tower with exact partition compatibility and top-level defect `D_f`.

*Proof.* (1) Since `V(2L)=16V`, the `log|G|` coefficient is `16(-3V-1)-(-48V-1)=-15` and the `log W_f` coefficient is `16-1=15`. (2) Flat counts in each holonomy class scale by `|G|^{16V-1}/|G|^{V-1}=|G|^{15V}`; straight-path lifting preserves holonomy and the count is independent of the coarse connection, so pushforward of the normalized weights is `|G|^{15V} f(hol V)/(|G|^{16V-1}W_f)=f(hol V)|G|^{1-V}/W_f=rho_{f,L}(V)`. ∎

For indicator weights `f=1_Omega` on a conjugation-invariant union `Omega` of holonomy orbits, `W_f=M_Omega=|Omega|` and `D=15 log(M_Omega/|G|)`, recovering the flat-layer defect formula of the earlier finite-group analysis.

## 2. One-sided versus two-sided `E`

The corpus uses two conventions for the seed condition `E`:

- **One-sided `E_+` (Smith transfer-matrix convention):** `exists l0,K: D_N(h;l0) <= 2/137` for all `N>=K`. Under reflection positivity, `D_N=sum_i w_i b_i >= 0` (transfer-matrix difference form), so one-sided and absolute inequalities coincide on legal reflection-positive measures. In the flat-layer class, negative `D` signals loss of reflection positivity and was historically called "E-holding algebraically".
- **Two-sided `E_2` (repaired absolute convention):** `exists l0,K: |D_N(h;l0)| <= 2/137` for all `N>=K`. The one-sided hypothesis `D_inf(l0) < 2/137` is insufficient for the absolute conclusion: the constant family `log Z=-3/2055` has `D=-3/137<2/137`, zero residual, yet `|D|=3/137>2/137`. The repaired bridge therefore uses the absolute bound.

The two conventions coincide when `D>=0` but differ for negative flat-layer defects. Prior flat-layer statements of the form "`E` holds iff `M_S/|G| <= e^{2/2055}`" and "equivalently `E` holds iff `M <= n+floor(n/q)`" are exact for `E_+`; under `E_2` they require the lower boundary derived below. Explicit `E_2` counterexamples: the identity-orbit flat layer (`M=1`) on a group of order `n>=2` has `D=-15 log n`, so `|D|>=15 log 2=10.397... >> 2/137` and `E_2` fails although `M/|G|=1/n<=e^{2/2055}`; more generally a single holonomy orbit with centralizer `C_i` has `M=|G|/|C_i|` and `D=-15 log|C_i|`, holding `E_2` iff `|C_i|=1`.

## 3. Exact two-sided cyclic phase window

Set `c=2/2055`, so `D*=15c=2/137`, and `q:=1/(e^c-1)`. Exact rational Taylor bounds give `1027.000081102 < q < 1027.000081103` (in particular `1027<q<1028`), and `e^{-c}=q/(q+1)=1-1/(q+1)`.

**Theorem 2 (`PROVED`; two-sided `E_2` for cyclic uniform layers).** For `G=C_n` and a conjugation-invariant subset `Omega` of `Hom(Z^4,C_n) ~= C_n^4` of size `M`:
```
E_2 holds  <=>  |15 log(M/n)| <= 2/137
           <=>  e^{-c} <= M/n <= e^c
           <=>  L(n) <= M <= U(n),
```
where
```
L(n) = ceil(n e^{-c}) = n - floor(n/(q+1)),      U(n) = floor(n e^c) = n + floor(n/q).
```
The holding set is nonempty (it contains `M=n`, `D=0`), has width
`U(n)-L(n)+1 = floor(n/q) + floor(n/(q+1)) + 1`,
first upper failure `U(n)+1 = floor(n e^c)+1`, and first lower failure `L(n)-1 = ceil(n e^{-c})-1 = n - floor(n/(q+1)) - 1`.

*Proof.* Monotonicity of `log` gives the first two equivalences. The floor identities are `ceil(n-n/(q+1))=n-floor(n/(q+1))` and `floor(n+n/q)=n+floor(n/q)`. Nonemptiness follows from `L(n)<=n<=U(n)`. ∎

Exact rational floor certification for all `2<=n<=5000` gives the piecewise structure:

| group order `n` | `E_2` holding set for uniform `M` | window width |
|---:|---|---:|
| `2..1027` | exactly `{n}` (`D=0` only) | 1 |
| `1028` | `{1028,1029}` | 2 |
| `1029..2054` | `{n-1,n,n+1}` | 3 |
| `2055` | `{2054,2055,2056,2057}` | 4 |
| `2056` | `{2055,2056,2057,2058}` | 4 |
| `n` general | `ceil(n e^{-c}) <= M <= floor(n e^c)` | `floor(n/q)+floor(n/(q+1))+1` |

Selected certified rows:

| `n` | min hold `L(n)` | max hold `U(n)` | upper first fail `U+1` | lower first fail `L-1` |
|---:|---:|---:|---:|---:|
| 2 | 2 | 2 | 3 | 1 |
| 6 | 6 | 6 | 7 | 5 |
| 1026 | 1026 | 1026 | 1027 | 1025 |
| 1027 | 1027 | 1027 | 1028 | 1026 |
| 1028 | 1028 | 1029 | 1030 | 1027 |
| 1029 | 1028 | 1030 | 1031 | 1027 |
| 2054 | 2053 | 2055 | 2056 | 2052 |
| 2055 | 2054 | 2057 | 2058 | 2053 |
| 2056 | 2055 | 2058 | 2059 | 2054 |
| 3081 | 3079 | 3083 | 3084 | 3078 |
| 3082 | 3080 | 3085 | 3086 | 3079 |

**Razor-thin mirrored boundary.** Rigorous alternating/atanh rational bounds for `log` certify:
- `D(C_1027,M=1028) = 15 log(1028/1027) > 2/137` (upper fail; positive margin `~1.152297e-9`);
- `D(C_1028,M=1027) = -15 log(1028/1027) < -2/137` (lower fail, exact mirror);
- `D(C_1027,M=1026) = -15 log(1027/1026) < -2/137` (lower neighbor fails);
- `0 < D(C_1028,M=1029) = 15 log(1029/1028) < 2/137` (holds under both conventions);
- `D(C_1028,M=1030) = 15 log(1030/1028) > 2/137` (upper fail);
- `D(C_1029,M=1027) = 15 log(1027/1029) < -2/137` (lower fail), while `-2/137 < D(C_1029,M=1028) < 0` holds.

Under the one-sided convention `E_+`, the holding set is instead `1<=M<=U(n)=n+floor(n/q)`; hence the earlier upper staircase `floor(n e^c)+1` is recovered exactly, and the difference is the lower phase boundary `L(n)`.

## 4. Weight-class trichotomy

Let `G` be finite with `|G|=n>=2` and `H=|Hom(Z^4,G)|>=2`; the defect depends on `f` only through `W_f`.

### 4.1 Positive real weights: continuous boundary, no order threshold

Let `f(e)=1` and `f(phi)=b>0` for every nonidentity tuple `phi`. This is conjugation-invariant and positive everywhere, with `W_f=1+(H-1)b`, so `W_f` ranges over `(1,infty)` as `b` ranges over `(0,infty)`.

**Theorem 3 (`PROVED`).** For every finite group `G` with `|G|=n>=2`:
1. `b=(n-1)/(H-1)>0` gives `W_f=n`, `D=0`; both `E_+` and `E_2` hold.
2. `W_+=U(n)+1` and `b=(W_+-1)/(H-1)>0` give `D=15 log(W_+/n)>2/137`; both conventions fail.
3. `W_-=(1+n e^{-c}_{lo})/2 in (1,n e^{-c})` (where `e^{-c}_{lo}<e^{-c}` is a rational lower bound) and `b=(W_--1)/(H-1)>0` give `D=15 log(W_-/n)<-2/137`; `E_2` fails (while `E_+` holds algebraically).
4. The exact positive-weight phase boundary consists of the two transcendental lines `W_f/|G|=e^{+-c}`; it exists at every finite group order, so the integer `1027/1028` quantization is not a threshold of the positive weighted flat-layer class.

Explicit `C_2` (`H=16`): `W_f=2` (`b=1/15`) gives `D=0`; `W_f=3` (`b=2/15`) gives `15 log(3/2)>2/137`; `W_f=3/2` (`b=1/30`) gives `15 log(3/4)<-2/137`.

### 4.2 Nonnegative integer multiplicities: universal staircase

Let `f:Hom(Z^4,G)->Z_{>=0}` be nonzero and conjugation-invariant. Then `W_f in Z_{>=1}`, and every integer `W>=1` is realized by `f(e)=W`, `f(phi)=0` for `phi!=e`.

**Theorem 4 (`PROVED`).** For every finite group `G` of order `n>=2`, the `E_2` holding window for nonnegative integer multiplicity layers is the universal integer window
```
ceil(n e^{-c}) <= W_f <= floor(n e^c),
```
with the same `L(n),U(n)` and upper/lower staircases as Theorem 2, independent of the group's orbit structure. For `n<=1027` only `W_f=n` holds; for `n=1028` holding `W_f in {1028,1029}`; for `1029<=n<=2054` holding `W_f in {n-1,n,n+1}`; for `n=2055` holding `W_f in {2054,...,2057}`. Under `E_+` the holding set is `1<=W_f<=U(n)`. For strictly positive integer multiplicities `f(phi)>=1` on every tuple, `W_f>=H>=8n` (the finite-group `N_4` lower bound) while `U(n)=n+floor(n/q)<8n`; hence every strictly positive integer-multiplicity layer lies above the upper boundary and fails both conventions. Nonnegative multiplicities (zeros allowed) are the class retaining both phases.

### 4.3 Unit indicator weights: orbit-size constraints

For `f=1_Omega`, `W_f=M_Omega` is a subset sum of holonomy-orbit sizes (identity orbit contributes 1). The thresholds `L(n),U(n)` remain exact in `M`, but not every `M` is attainable for nonabelian groups: cyclic `C_n` attains every integer `1..n^4`; nonabelian examples have orbit-size gaps. The identity orbit `M=1` is always attainable and always fails `E_2` for `n>=2`. The upper boundary `U(n)+1` still governs upper failures (including nonabelian order-`1027/1028` realizations with orbits of sizes 13 and 4), while the lower boundary `L(n)-1` is new and independent of orbit sizes.

### 4.4 Multi-box and tower invariance

By Proposition 1, `D_f` is independent of the side `L` and of the dyadic level; the pushforward identity holds for every weight `f`. Hence the same phase window applies to every box shape/side and to any finite list of boxes (multi-box observations) of one flat layer. No new threshold is produced by multi-box data.

## 5. Reproducibility and scope

All inequalities were certified by exact `Fraction` arithmetic: positive Taylor bounds for `e^c` and reciprocal bounds for `e^{-c}`; exact interval floor certification for `floor(n/q)` and `floor(n/(q+1))` over `2<=n<=5000`; alternating-harmonic/atanh rational bounds for `log 2` and all boundary logarithms; and rational constructions for weighted and multiplicity layers (44 checks, 0 failures; negative controls confirm the rejected one-sided reading at `C_2,M=1` and the sign of the razor-thin pair).

**Errata recorded.** (i) The flat-layer statement "`E` holds iff `M_S/|G|<=e^{2/2055}`" and its "equivalently `M<=n+floor(n/q)`" form are valid for one-sided `E_+` only; under two-sided `E_2` they are replaced by `e^{-c}<=W_f/|G|<=e^c` and `L(n)<=M<=U(n)`. (ii) The sharp upper `1027/1028` transition statement remains valid under both conventions; additionally `(C_1028,M=1027)` fails `E_2` at the mirrored sharp margin. (iii) Single-orbit layers with centralizer `|C_i|>=2` fail `E_2`, consistent with negative defect signalling loss of reflection positivity.

**Scope.** Every statement here is finite-group constrained flat-layer / abstract positive-partition algebra. Flat-supported laws are singular with respect to every finite-beta 4D SU(2) Wilson Gibbs measure and are not actual Wilson counterexamples. Actual 4D SU(2) Wilson residual bounds, uniform polymer bounds, seed `E`, and the mass gap remain open; no breakthrough/Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
