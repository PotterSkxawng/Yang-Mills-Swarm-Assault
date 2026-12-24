# C11-L3 exact testbeds: sharper p0=24 lower witness and simultaneous 15D row-sum Wick saturation

## Integrator card

- **Claims / labels:**
  1. **PROVED (exact finite combinatorics).** For the diagonal six-leg tree-localization witness `x=(D,D,D,D)` in `Z^4`, the fixed-rate lower bound of earlier report is strictly sharpened:
     `S_6(x) >= N_chain(D) e^{-4 delta D}`, with
     `N_chain(D)=sum_{k=1}^6 C_k(D) k! S(6,k)`,
     where `C_k(D)` is the exact number of unordered strict `k`-chains in the product poset `[0,D]^4` and `S(6,k)` are Stirling numbers of the second kind. Exact values `D=1..10`: ratios `N_chain(D)/C(D+6,6)^4` rise monotonically from `98.994586` to `684.784278` and tend to `6!=720`; leading coefficient improves from `1/(6!)^4` to `1/(6!)^3`.
  2. **PROVED (exact rational Gaussian moment testbed).** The row-sum Wick constant `15 A0^5 D` is attained simultaneously by all five Wick channels: at `A0=Gamma0=1`, `C=I_D`, `a_i=q_ii=v_iii=r_iiii=1`, i.e. `report=sum_i(B_i+B_i^3)`, `report=sum_i(B_i^2+B_i^4)`, gives `z2=E[report+1/2 report^2]=15D` exactly for every `D`, with channels `qC=D`, `rCC=3D`, `aaC=D/2`, `avCC=3D`, `vvCCC=15D/2`. The cubic-only witness `report=sum B_i^3, report=0` gives only `(15/2)D` (vvCCC alone).
  3. **PROVED / exact reproduction.** `23=1+3+1+3+15` pairings, `463=4+27+9+48+375` ordered product-rule monomials, vvCCC split `9+6`; independent exact rational Gaussian oracle agrees in `D=2,3,4`; 3-terminal Steiner identity holds on all `81x81` pairs of `[-1,1]^4`.
- **Scope:** finite combinatorial, exact rational polynomial/Gaussian, and finite-box identities only. **No actual 4D SU(2) Wilson proof, no unconditional `(O4c)`/`(LOC2*)`, no evaluation of `c2_infinity`, history independence, `B_eff`, mass gap, or Clay claim.**
- **Constants:** `N_chain(1)=237686` vs `C(7,6)^4=2401` (ratio 98.994586); `N_chain(10)=2816112748762511231` vs `C(16,6)^4=4112408592388096` (ratio 684.784278); `N_chain(D)/C(D+6,6)^4 -> 720`; diagonal Wick witness `z2=15D`; channel coefficients `1,3,1/2,3,15/2` summing to `15`.
- **Files:** `REPORT.md`, `checks.py` (pure stdlib, deterministic, no network/file reads), `checks.log` (`SUMMARY PASS=41 FAIL=0 TOTAL=41`), `table_chain_counts.csv`.
- **One-line public summary:** Exact finite-poset and rational Wick testbeds sharpen the six-leg `p0=24` lower witness by up to a factor approaching `720` and give an explicit diagonal witness saturating all five row-sum channels at `15D`, while keeping all actual-Wilson targets open.
- **Opening exploited:** earlier report Theorem 1.2 lower witness `C(D+6,6)^4 e^{-4 delta D}`, earlier report Theorem 2 / earlier report §1 row-sum bound `|z2|<=15 A0^5 D`, and the 23-pairing/463-monomial census.
- **Ledger item moved:** C11-L3 (23-pairing/463-monomial Wick/tree localization, N_b bounds, p0=24 sharpness): certified exact refinement of the p0=24 lower witness and first exact simultaneous saturation witness for the constant `15D`; other subclaims reproduced. Overall ledger item remains `OPEN` for actual-Wilson scope; this is a computation/certification change, not an analytic Wilson theorem.

---

## 1. Sharper p0=24 lower witness

Let `x=(D,D,D,D)`, `D>=1`, `delta>0`, and
`S_6(x)=sum_{y_1,...,y_6 in Z^4} exp(-delta T({0,x} union {y_i}))`,
where `T` is minimal connected-tree length in `Z^4`.

**Theorem 1 (`PROVED`, finite combinatorics).**
`S_6(x) >= N_chain(D) e^{-4 delta D}` with
`N_chain(D)=sum_{k=1}^6 C_k(D) k! S(6,k)`,
`C_k(D)=#{strict k-chains in [0,D]^4}` and `S(6,k)` the Stirling number of the second kind.

**Proof.** A tuple `(y_1,...,y_6) in [0,D]^{4 x 6}` is counted only if its set of distinct values is a chain `p_1<...<p_k` in the coordinatewise product order. Sorting the tuple by that order gives a monotone path `0 -> p_1 -> ... -> p_k -> x` of length `sum_mu D=4D`; since `T>=dist_1(0,x)=4D`, equality `T({0,x} union {y_i})=4D` holds. For each unordered strict `k`-chain there are exactly `k! S(6,k)` surjective maps `[6]->{1,...,k}`, i.e. that many ordered tuples. Summing over `k<=6` proves the lower bound. (This strictly contains earlier report's coordinatewise nondecreasing sorted tuples, which are the single sorted ordering of each weak chain and count `C(D+6,6)^4`.) ∎

**Exact enumeration (`checks.py` §C).** `C_k(D)` is computed by exact integer dynamic programming on the grid `[0,D]^4`: for each `k`, a 4-dimensional prefix sum of `dp_{k-1}(q)` over `q<=p` minus `dp_{k-1}(p)` gives the number of strict `k`-chains ending at `p`. Values for `D=1..10` are in `table_chain_counts.csv`; for example `D=1` gives `C_1..C_6=(16,65,110,84,24,0)` and `N_chain=237686`, independently reproduced by memoized brute force over all `16^6` ordered tuples of `{0,1}^4` (`237686`). The old count is `C(7,6)^4=2401`, ratio `98.994586`; at `D=10`, `N_chain=2816112748762511231`, old `C(16,6)^4=4112408592388096`, ratio `684.784278`; ratios are monotonically increasing over `D=1..10` and `<720`. Leading term: the dominant `k=6` term contributes `6! * C_6(D)`, while `C_6(D) ~ D^24/(6!)^4`, giving coefficient `1/(6!)^3` vs the old `1/(6!)^4`, ratio `720`. **No exponent or rate changes:** `p0=24` remains sharp at fixed rate `delta`; only the exact lower constant improves.

## 2. Simultaneous saturation of the 15D row-sum Wick bound

For `report=a_i B_i+v_ijk B_i B_j B_k`, `report=q_ij B_i B_j+r_ijkl B_i B_j B_k B_l` and centered Gaussian `B` with covariance `C`, the five channel expectations are `qC`, `rCC`, `aaC`, `avCC`, `vvCCC` with row-sum coefficient bounds `A0 Gamma0`, `3 A0 Gamma0^2`, `(1/2) A0^3`, `3 A0^3 Gamma0`, `(15/2) A0^3 Gamma0^2`; at `A0=Gamma0=1` they sum to `15D` (`D=d_G N_b`).

**Theorem 2 (`PROVED`, exact rational identity).** At `A0=Gamma0=1`, take `C=I_D`, diagonal tensors `a_i=q_ii=v_iii=r_iiii=1` (all other entries zero). Then `report=sum_i(B_i+B_i^3)`, `report=sum_i(B_i^2+B_i^4)` and
`z2=E[report+(1/2)report^2]=sum_i E[B_i^2+B_i^4+(1/2)(B_i+B_i^3)^2]=D(1+3+(1/2)(1+6+15))=15D`.
Every channel saturates simultaneously: `qC=D`, `rCC=3D`, `aaC=D/2`, `avCC=3D`, `vvCCC=15D/2`. All row sums equal `1` and `C=I_D` is a valid covariance.

**Certification (`checks.py` §B).** Direct exact `Fraction` Gaussian moment recursion on the polynomial `report+(1/2)report^2` equals `15D` for `D=1,2,3,4` and agrees with the five-channel decomposition; the single-coordinate moment check `1+3+(1/2)(1+6+15)=15` is exact. An inherited partial witness `report=sum_i B_i^3`, `report=0` gives only `(15/2)D` (the `vvCCC` channel); earlier report's sharp linear family `q_ii` with `report=0` gives only `D/2`. Neither alone establishes the sharpness of the full constant `15D`; the diagonal witness above does.

## 3. Pairing/monomial and finite-box certifications

`checks.py` §A independently enumerates perfect matchings: `qC:1`, `rCC:3`, `aaC:1`, `avCC:3`, `vvCCC:15` (total `23`), product-rule monomials `1*2^2+3*3^2+1*3^2+3*4^2+15*5^2=4+27+9+48+375=463`, and `vvCCC` split `9` one-cross + `6` three-cross. Exact rational Gaussian oracle (direct polynomial-Wick moment recursion vs the 23-channel formula) agrees for `D=2,3,4` at deterministic seeds (`checks.log`). §D verifies the three-terminal Steiner identity `T({0,x,y})=|x|_1+dist_1(y,Box(x))` on all `81*81` pairs `x,y in [-1,1]^4`, reproduces `C(16,6)^4=4112408592388096` and `41^6=4750104241`, and checks sample chain tuples lie on monotone paths of length `4D`.

## 4. Scope and toy-to-Wilson audit

- `N_chain(D)` is a finite combinatorial count in `Z^4`; it certifies the worst-case polynomial exponent `24` and exact finite lower constants inside the fixed-rate tree-localization bound. It does **not** prove a Wilson estimate: actual `(LOC2*)⇒(O4c)` still requires the named Smith/Balaban readings `(W),(H),(A),(TL),(B5')`, and unconditional actual-Wilson `(O4c)` is `OPEN`.
- The `15D` saturation witness is an abstract Gaussian-polydisc/row-sum identity; it verifies sharpness of the abstract constant and does not construct a 4D SU(2) Wilson block covariance or prove `(LOC2*)` row sums.
- The low-`D` Gaussian oracle and finite-box Steiner checks are exact finite testbeds; they are **not** evidence for actual Wilson `c2_infinity=B_L`, history independence, `B_eff=B_L`, mass gap, or Clay. A finite-group testbed would also be group-combinatorial only and is not used as a Wilson proof.
- No inherited constant is weakened: the previously reported `p0=24` exponent, 23/463 counts, and `15D` upper bound survive; only the exact lower witness and exact saturation witness are strengthened/clarified.

## 5. Reproducibility and labels

From this directory: `python3 checks.py` → `checks.log` **SUMMARY PASS=41 FAIL=0 TOTAL=41** and `table_chain_counts.csv` (pure Python 3 stdlib `fractions`/`itertools`/`math`, deterministic, no network or file reads).

**Labels:** Theorem 1 (strictly sharper exact lower witness and finite DP counts), Theorem 2 (simultaneous `15D` diagonal saturation), 23/463 census, exact low-`D` oracle, and finite-box Steiner checks: `PROVED` (finite algebra/combinatorics/exact rational). Actual-Wilson `(O4c)/(LOC2*)`, `N_b` analytic bounds, `c2_infinity`, history independence, `B_eff`, mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
