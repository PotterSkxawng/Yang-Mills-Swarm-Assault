# Finite-group and finite-box exact testbeds for the scalar reduction: non-contractive cohomology obstruction, exhaustive contraction checks, sharp Abel constant, and frontier display erratum

## Integrator card

- **Exact claims and labels.**
  1. **Finite-group non-contractive cohomology obstruction (`PROVED` finite algebra; `COUNTEREXAMPLE` in the stated finite-group model class).** On a finite group `G` with identity `e` and an equivariant map `F:G->G`, `F(e)=e` (a group automorphism), take a stationary coefficient `c_k=c`. Then `b_k=c(e)` is constant, so the scalar criterion holds with `B=c(e)` and `M=0`. A bounded moving primitive `A_{k+1}(F x)-A_k(x)=c(x)-B` exists iff every `F`-cycle `C` is balanced, `sum_{x in C} c(x)=|C| c(e)`. Exhaustive ternary enumeration (`c:G->{0,1/2,1}`) gives exact solvable / scalar-ok-but-unsolvable counts: `Z_2` 3/6, `Z_3` 5/22, `Z_4` 9/72, `Z_5` 21/222, `Z_6` 53/676; `D4` 11/6550; `Q8` 11/6550; `S3` 11/718. Binary enumeration on cyclic translations `Z_n` gives exactly `2^n-2` scalar-ok-but-unsolvable tables for `n=2..6` (only constant tables are solvable). Explicit witness: `G=Z_2`, `F(x)=x+1 mod 2`, `c(0)=0, c(1)=1`; `b_k=0` has zero bounded partial sums, but `A_{k+2}(0)=A_k(0)+1`, so no bounded primitive exists. This proves that the implication "only `b_k` matters" fails without strict uniform contraction/Dini regularity; finite-group state dynamics is necessarily non-contractive unless it collapses (any `Lip(F)<1` on a finite metric space fixes a point and satisfies `F^n x -> e`; finiteness forces `F^n x=e` eventually), so a finite group cannot host nontrivial contractive state dependence.
  2. **Finite-box chain contraction exhaustive certificate (`PROVED` finite enumeration).** On the `D=5` state chain `X={0,1,2,3,4,5}` with norm `|0|=0`, `|x|=2^{x-1}-1/2` and metric `d(x,y)=||x|-|y||` (exact edge weights `1/2,1,2,4,8`), the shift `F(x)=max(0,x-1)` has exact `Lip(F)=1/2` and `F^5=0`. Exhaustive exact-`Fraction` checks over all `3^6=729` stationary ternary tables and all `(2^6)^2=4096` period-2 binary tables verify every automatic state coboundary `a_k^*`, every full moving primitive `A_k=alpha_k+a_k^*`, every identity `A_{k+1}(F_k x)-A_k(x)=c_k(x)-B`, and the geometric bounds `|a_k^*|<=L_c r/(1-rho)`, `Lip(a_k^*)<=L_c/(1-rho)`, `|A_k|<=M+L_c r/(1-rho)` (worst observed ratios `0.387097` and `0.5`; all identities exact). No violation in 4825 families. The normalization erratum is certified: exactly the `2048` period-2 families with `b_0 != b_1` have `alpha_1 != 0` (`A_k(0) != 0`), so the old `A_k(0)=0` normalization would exclude them, while `sup_k|A_k(0)|<infinity` admits all of them.
  3. **Sharp Abel constant (`PROVED` algebra).** For nonnegative/real `eps_k` with bounded partial sums `|E_k|<=M`, the weighted sum obeys `|T_N|<=2M/h`; the constant `2/h` is sharp: `eps_0=-M, eps_{N-1}=2M` (all other `eps_j=0`) has `|E_k|<=M` and exact `T_N=M(2/h - 1/(h+A(N-1))) -> 2M/h`, strictly below for every finite `N` (`N=1000`: `1009/5095=0.198037...` vs `1/5`). Thus `2M/h` is the sharp supremum constant, not attained at finite `N`.
  4. **Erratum to an inherited display (`ERRATUM`; frontier classification unchanged).** The inherited alternating frontier display reported `max|T_N|=0.00511486` and `<0.01 for N<=10^4` for `eps_k=(-1)^k/10`, `h=10`, `A=1/2`. Exact computation gives `T_1=1/100=0.01`, so the strict inequality fails at `N=1`; `0.00511486` is only the sampled value at `N in {100,1000,10000}` (specifically `|T_10000|=0.00511486...`). Exact correction: `T_2=-1/2100`; alternating decreasing-series bound `|T_N|<=1/100` for every `N`, attained only at `N=1` (strict for `N>=2`). The weighted sum is still bounded, so the F1/F2 frontier classification is unchanged.
  5. **Rate-frontier nonmonotonicity clarification (`AUDIT`/`CLARIFICATION`; inherited boundary statements confirmed).** The excess ratio against `C_r u^{-2}(1+log u)^M` is `R=u^{1-alpha}(1+log u)^{beta-M}` (set `C=C_r=1`). At `alpha=1,beta=32,M=32`, `R=1` identically; at `alpha=1,beta=33`, `R=1+log u>1`; at `alpha=0,beta=0,M=32`, `R=u/(1+log u)^32` is nonmonotone: its minimum is at `log u=31` (`u=e^31`) with `R=e^31/32^32=1.988e-35`, then it crosses `1` at `log u=163.243131` (`log10 u=70.8956`) and diverges. At `u=10^29` (near the inherited `U_*` scale) `R=2.55e-30`; at `u=10^100`, `R=2.23e24`. Hence asymptotic frontier failures are not effective thresholds at `U_*`, confirming the companion observation for `alpha=1/2` (`log10 u_*=165.2089`).
- **Scope:** exact finite-group cohomology over `Q`, exact finite-box rational enumeration, exact algebra for the Abel extremizer, and exact rational identities for the frontier boundary; rate numeric values are `NUMERICAL` displays only. All results are finite model-class/abstract statements. **Actual 4D SU(2) Wilson `(SI+)`/`(SI+)_as^{32}`/bounded moving coboundary, scalar sequence `b_k^0=c_{2,k}^0(R_*^G)`, its center `B_1`, bounded partial sums/weighted summability, `B_eff<=B_L`/`=B_L`, transient centering, literal L10/`(E1)`, existence, and mass gap remain `OPEN`.**
- **Constants:** inherited `c_G=11/(3 pi^2)`, `c_*=17/(3 pi^4)`, `gamma_2=51/121`, `B_L/A_L=17/(11 pi^2)`, `A_L(13)=0.952906917895741`, `B_L(13)=0.149213105997897`; finite chain `D=5`, `rho=1/2`, `r=31/2`; extremal Abel formula `2M/h - M/(h+A(N-1))`; frontier boundary `R=1` at `(alpha,beta,M)=(1,32,32)`; erratum constant `T_1=1/100`.
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (**56 PASS / 0 FAIL / 3 AUDIT**, pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary:** Finite-group and finite-box exhaustive exact testbeds show that scalar reduction "only `b_k` matters" fails for non-contractive finite-group cycles, hold in 4825 rational finite-chain families, certify the sharp Abel constant and frontier boundary, and correct a sampled-maximum display erratum without changing any frontier classification.
- **Opening exploited:** the inherited scalar-reduction iff criterion and exact constants (automatic state coboundary, unique Cesaro center `B`, bounded-partial-sum criterion), the rate/forcing frontier reports, the prior exact testbeds and edge-factorization witness, and an audit of the inherited alternating weighted-sum display.
- **Ledger item moved:** `C12-L3` - finite-group/finite-state exact certificates added: cyclic/non-abelian cohomology obstruction counts, exhaustive finite-box contraction verification of the scalar reduction and normalization erratum, sharp Abel constant certification, inherited display erratum, and asymptotic crossover clarification; actual-Wilson `C12-L3` inputs remain `OPEN`. Companion finite-group stroke for `C12-L7` (non-contractive scalar-pass/no-primitive separator).

## 1. Opening -> result -> ledger change

- **Opening.** The inherited scalar-reduction theorem says that with uniformly contracting state maps `Lip(F_k)<=rho<1` and uniformly bounded-Lipschitz `c_k`, the state part is an automatic bounded moving coboundary and only the scalar sequence `b_k=c_k(0)` matters. Existing exact checks used a two-dimensional rational-rotation model, a two-site determinant model, and real-line counterexamples (non-uniform contraction, non-uniform Lipschitz, non-Dini continuous, Holder tolerance). No finite-group/finite-state exhaustive computation existed; the inherited alternating weighted-sum display sampled only `N=100,1000,10000` while labelling its output as a maximum over `N<=10^4`; and the Abel bound `2M/h` had not been certified sharp.
- **Result.** (i) A finite-group cohomology classification and exhaustive ternary/binary count table over `Z_2..Z_6`, `D4`, `Q8`, `S3`, with an explicit `Z_2` counterexample to "only `b_k` matters" outside uniform contraction; (ii) an exhaustive finite-box chain contraction certificate (4825 exact-rational families) verifying every coboundary identity, bound, and the normalization erratum; (iii) sharpness of `2M/h`; (iv) exact erratum for the inherited alternating display; (v) exact nonmonotonicity/minimum/crossover audit for the `alpha=0` rate ratio.
- **Ledger status change.** `C12-L3` computational evidence strengthened and corrected: finite-group non-contractive obstruction and finite-box exhaustive certificates now back the uniformity caveats; the sampled-maximum erratum is recorded and repaired; Abel constant sharpness and asymptotic-vs-effective crossover are certified in model classes. Actual-Wilson scalar sequence and all physical inputs remain `OPEN` (no toy-to-Wilson promotion).

## 2. Finite-group cohomology obstruction

Let `G` be a finite group, `F:G->G` a bijection with `F(e)=e` (an automorphism; or a cyclic translation for the cyclic family, where `e` is replaced by any reference state), and `c_k(x)=c(x)` stationary rational. Then `b_k=c_k(e)=c(e)` for all `k`; the scalar criterion is satisfied with `B=c(e)` and partial sums identically zero. Along a characteristic `F`-orbit `x, F x, ...`, summing
```
A_{k+1}(F x) - A_k(x) = c(x) - c(e)
```
over one cycle of length `m` gives `A_{k+m}(x)-A_k(x)=sum_{C}(c(y)-c(e))`. If the cycle sum is nonzero, `|A_{k+jm}(x)|` grows linearly in `j`, contradicting boundedness. If every cycle has zero sum, propagating from `A_0=0` around each cycle closes consistently and yields a periodic bounded primitive; the program explicitly constructs and verifies it (including nonconstant passing tables on `D4`, `Q8`, `S3`, e.g. `b=1/2` with values `{0,1/2,1}`).

Exhaustive counts (`c:G->{0,1/2,1}`; `Z_n` uses the translation `x->x+1 mod n`; `D4`, `Q8`, `S3` use inner conjugation by an element of order `4`, `4`, `2` respectively):
```
G      |G|  F-cycle lengths        total   solvable  scalar-ok/unsolvable
Z_2     2   [2]                        9         3           6
Z_3     3   [3]                       27         5          22
Z_4     4   [4]                       81         9          72
Z_5     5   [5]                      243        21         222
Z_6     6   [6]                      729        53         676
D4      8   [1,1,1,1,2,2]           6561        11        6550
Q8      8   [1,1,1,1,2,2]           6561        11        6550
S3      6   [1,2,1,2]                729        11         718
```
Binary enumeration (`c:G->{0,1}`) on cyclic translations gives solvable `2`, failures `2^n-2` for each `n=2..6` (`2,6,14,30,62`). The explicit `Z_2` witness `c(0)=0,c(1)=1` has cycle sum `1 != 2*0`, so `A_{2m}(0)-A_0(0)=m` is unbounded while `b_k=0` has zero partial sums. This is a finite-group model-class `COUNTEREXAMPLE` to dropping uniform contraction or summability/Dini regularity; it is not a 4D Wilson counterexample.

**Finite metric collapse lemma.** If `X` is finite with a metric and `F:X->X` has a fixed point `e` and `Lip(F)=rho<1`, then `d(F^n x,e)<=rho^n d(x,e)->0`; since `X` has a positive minimum separation among distinct points, `F^n x=e` for all large `n`. Thus no nontrivial finite-state cycle can be uniformly contractive; the finite-group table necessarily probes the non-contractive boundary, while the next section probes genuine uniform contraction on a finite box.

## 3. Finite-box chain contraction: exhaustive exact certificate

On `X={0,1,...,5}` set `|0|=0`, `|x|=2^{x-1}-1/2` for `x>=1` (`|1|=1/2, |2|=3/2, |3|=7/2, |4|=15/2, |5|=31/2`), so consecutive edge lengths are `1/2,1,2,4,8`, and `d(x,y)=||x|-|y||`. With `F(x)=max(0,x-1)`, exact rational enumeration over all pairs gives `Lip(F)=1/2`, and `F^5=0`. Because `F^n x=0` for `n>=5`, the backward-orbit series for `a_k^*` terminates finitely and is computed exactly with `Fraction`.

For each family (`P=1` stationary ternary, `P=2` period-2 binary):
- `b_k=c_k(0)`, `B=(1/P) sum b_k`, `alpha_0=0`, `alpha_{k+1}=alpha_k+b_k-B`; `M=max_k|alpha_k|`;
- `L_c=max_k Lip(c_k)` (exact maximum over state pairs);
- `a_k^*(x)=-sum_{n>=0}[c_{k+n}(F^n x)-b_{k+n}]`, `A_k=alpha_k+a_k^*`;
- check `A_{k+1}(F x)-A_k(x)=c_k(x)-B` for all `k mod P, x`;
- check `|a_k^*|<=L_c r/(1-rho)`, `Lip(a_k^*)<=L_c/(1-rho)`, `|A_k|<=M+L_c r/(1-rho)` with `r=31/2`, `rho=1/2`.

Results (`checks.log`):
- Stationary ternary: `729/729` families pass all identities and bounds; worst `max|a_k^*| / (L_c r/(1-rho)) = 0.387097`, worst `Lip(a_k^*)/(L_c/(1-rho)) = 0.5`, worst `|A_k|/(M+L_c r/(1-rho)) = 0.387097`.
- Period-2 binary: `4096/4096` families pass; worst ratios `0.258065` and `0.5`.
- Normalization erratum: `2048` of the `4096` period-2 families have `b_0 != b_1`, and exactly those have `alpha_1=(b_0-b_1)/2 != 0`, so `A_k(0) != 0`; the repaired definition `sup_k|A_k(0)|<infinity` admits them, whereas `A_k(0)=0` would wrongly exclude them. Stationary tables have `alpha=0` and are unaffected.
- Alternating admissible maps `F` and `F^2`: `Lip(F^2)=1/4<=1/2`, so nonautonomous uniformly contracting families are admissible.
- The geometric constant is sharp in the continuum linear model (`|a^*(r)|=L r/(1-rho)`; at `L=1`, `a^*(31/2)=31`); the finite chain does not attain equality, consistent with strict finite-depth truncation.

## 4. Frontier audits and exact corrections

### 4.1 Alternating weighted-sum display erratum

For `eps_k=(-1)^k/10`, `h=10`, `A=1/2`, `T_N=sum_{m=0}^{N-1} eps_{N-1-m}/(h+Am)=(1/10)(-1)^{N-1} sum_{m=0}^{N-1}(-1)^m/(h+Am)`. Exact values: `T_1=1/100=0.01`, `T_2=-1/2100`, `T_3=0.00956710...`. Sample values: `T_100=-0.00428804`, `T_1000=-0.00502676`, `T_10000=-0.00511486`. The inherited display's `max|T_N|=0.00511486` is only the maximum over the three sampled `N`; over all `1<=N<=10000` the maximum is `1/100` at `N=1` (verified by exhaustive scan), and the stated strict `<0.01` fails at `N=1`. Corrected all-`N` bound: by the alternating decreasing-series first-term bound `|sum_{m<N}(-1)^m/(h+Am)|<=1/h=1/10`, hence `|T_N|<=1/100`, strict for `N>=2`. Frontier conclusion (bounded weighted sum, F1/F2 classification) is unaffected. Recorded as `ERRATUM` for the inherited check log; no proof step uses the erroneous sample maximum.

### 4.2 Sharp Abel constant

For `|E_k|<=M`, Abel summation gives `|T_N|<=2M/h`. The sequence `eps_0=-M`, `eps_{N-1}=2M`, all other `eps_j=0`, has `|E_k|<=M` and exact
```
T_N = -M/(h+A(N-1)) + 2M/h -> 2M/h.
```
Exact checks at `h=10`, `A=1/2`, `M=1`: `T_10=19/145=0.131034...`, `T_100=109/595=0.183193...`, `T_1000=1009/5095=0.198037...`, limit `1/5`. So `2M/h` is sharp as a supremum and not attained at finite `N`.

### 4.3 Rate-frontier nonmonotonicity

The excess ratio against the target `C_r u^{-2}(1+log u)^M` is `R=(C/C_r) u^{1-alpha}(1+log u)^{beta-M}`. Boundary classifications are confirmed algebraically: `(alpha,beta)=(1,32)` gives `R=1`; `(1,33)` gives `R=1+log u`; `(0,0), M=32` gives `R=u/(1+log u)^32`, which has derivative zero at `log u=31` (`u=e^31`) and minimum `e^31/32^32=1.988e-35`; it crosses `1` at `log u=163.243131` (`log10 u=70.8956`). At `u=10^29` (near inherited `U_*`) `R=2.55e-30`; at `u=10^100` `R=2.23e24`. Thus asymptotic failures can still be tiny at physically relevant couplings; the frontier is asymptotic, not an effective threshold at `U_*`. This complements the inherited `alpha=1/2,beta=0` crossover `log10 u_*=165.2089` and confirms that finite-`u` checks must not be used as proof of absorption or failure.

## 5. Scope, toy-to-Wilson overclaim flags, and remaining OPEN items

- Finite groups and the five-state chain are abstract toy state spaces; they are not lattice gauge theories, 4D SU(2) Wilson transfers, or Balaban determinants. No result here proves or refutes actual Wilson `(SI+)`, the scalar sequence `b_k^0=c_{2,k}^0(R_*^G)`, `B_1`, `B_eff<=B_L`/`=B_L`, transient centering, literal L10/`(E1)`, existence, or mass gap.
- The `Z_2`/`D4`/`Q8`/`S3` tables exhibit a logical non-implication in the non-contractive finite-group model class; they are not 4D Wilson counterexamples. Cyclic translations do not fix the identity (`F(0)!=0`), which is why the non-abelian automorphism tables are included as fixed-point-compatible witnesses.
- The alternating display erratum is a sampled-maximum labelling/numerical defect in a companion check log; the frontier conclusion survives and no inherited theorem relies on it.
- The rate-ratio minimum/crossover is arithmetic of the model ratio `u^{1-alpha}(1+log u)^{beta-M}`, not a physical gauge threshold.
- Remaining OPEN: actual-Wilson scalar sequence and center, actual-Wilson bounded partial sums/weighted summability, `(SI+)/(SI+)_as^{32}`, `B_eff<=B_L` vs `=B_L`, Gaussian-orbit transient constancy, named Smith/Balaban readings, and all downstream `E,(I1),(I2)`, UV, mass-gap inputs.

## 6. Reproducibility

From the slot directory, pure Python 3 stdlib, deterministic, reads no files:
```
python3 checks.py > checks.log 2>&1
tail -1 checks.log    # SUMMARY PASS=56 FAIL=0 AUDIT=3
```
Sections: S0 inherited constants; S1 finite-group cohomology enumerations and explicit primitive verification; S2 finite-box chain contraction exhaustive families and normalization erratum; S3 alternating display erratum; S4 Abel constant sharpness; S5 rate-frontier boundary/crossover. Exact `Fraction` identities and exhaustive finite enumerations are `PROVED` in their stated finite/matrix model classes; float/Decimal displays are `NUMERICAL`. Corruption/negative controls: the `Z_2` cycle mismatch is checked directly; the `S7.1` literal `<0.01` assertion is explicitly witnessed false at `N=1`; the 2048 normalization-failing families are counted exactly; the Abel extremizer is checked against the exact closed-form rational expression for three horizons.

## 7. Credits and licences

No external material was fetched or copied. Inherited internal seeds and background context (used read-only, no code copied): the scalar-reduction and forcing-frontier reports and their check suites cited in the campaign ledger. External background credits remain as recorded in those seeds: Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, Zenodo 24094979 (CC-BY-4.0; conditional, unrefereed); Balaban 1982/1984-88 RG papers; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit, no mass gap); Shoal issues #8/#11 (verification context only). None is a proof input for any statement above.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
