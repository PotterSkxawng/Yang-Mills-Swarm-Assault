# earlier report - Sharp coupled dyadic telescope for wrapping defects and uniform step control (C10-L3)

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (exact rational algebra).** For any `C,c,a>0`, `n0>=1`, `u=e^{-ca n0} in (0,1)`, `n_r=2^r n0`, `T_r=C n_r^4 e^{-ca n_r}=C n0^4 16^r u^{2^r-1}`, any `R>=1`, any real `c,d`, and any sequence with `|epsilon_n|<=C n^4 e^{-ca n}`:
     `sum_{r=0}^{R-1}(c epsilon_{n_r}+d epsilon_{n_{r+1}}) = c epsilon_{n0} + (c+d) sum_{r=1}^{R-1} epsilon_{n_r} + d epsilon_{n_R}`,
     hence the sharp bound `|S_R| <= |c|T_0 + |c+d| sum_{r=1}^{R-1}T_r + |d|T_R =: T_0 K_R(c,d;u)`. Equality is attained for every `(R,u,c,d)` by choosing `epsilon_{n_r}` with sign of the corresponding coefficient (`c`, `c+d`, ..., `d`) and magnitude `T_r`; the intermediate coefficient is `|c+d|`, not `|c|+|d|`.
  2. **`PROVED` (sharp wrapping-defect corollary `c=16,d=-1`).** For `D_r=16 epsilon_{n_r}-epsilon_{2n_r}`,
     `K_R(u)=16+15 sum_{r=1}^{R-1}16^r u^{2^r-1}+16^R u^{2^R-1}`,
     strictly below the independent per-step triangle bound `K_R^{ind}(u)=16+17 sum_{r=1}^{R-1}16^r u^{2^r-1}+16^R u^{2^R-1}` by `2 sum_{r=1}^{R-1}T_r` (exact `32u T_0` at `R=2`). The exact depth-uniform limit is `K_inf(u)=1+15G(u)`, `G(u)=sum_{r>=0}16^r u^{2^r-1}`, finite for every `u in (0,1)`, strictly increasing in `u`, with `K_inf(u) -> 16` as `u->0` and `K_inf(u) -> infinity` as `u->1`. `K_inf(u)` is the least constant valid for all depths `R`; any smaller constant is refuted by an explicit sign profile.
  3. **`PROVED`/`COUNTEREXAMPLE` (sharp ceiling vs inherited routes).** On the monotone tail `n>4/(ca)`, exact interval-certified threshold tables show the coupled bound attains the earliest possible first-defect threshold while the per-step `17` summation `17 sum T_r` and geometric `17` majorant `17T_0/(1-16u)` lose 1-2 steps on the listed points and `32T_0` loses up to 4 steps. At `(C,c,a)=(1/5120,1,1)`, `n=5`, budget `2/137`, the coupled bound is `0.014491095... < 0.014598540... < 0.014668568...` (independent per-step sum), so the exact coupled bound certifies the budget while both independent per-step summation and the `17` geometric route fail; the same separation holds at depth `R=2` (`0.014490193...` vs `0.014667537...`). Explicit `R=2` profile `epsilon_{n0}=T_0, epsilon_{2n0}=T_1, epsilon_{4n0}=-T_2` at `u=1/16` attains `497/16=31.0625`, refuting the `17` coefficient `14` and showing the independent value `529/16` is a strict non-sharp overestimate.
- **Scope:** Exact sequence-class algebra and certified rational-interval arithmetic only. The equality profiles are abstract positive sequences `Z_n=e^{epsilon_n}`, not realized torus partition functions of a 4D Wilson theory. **No actual 4D SU(2) Wilson theorem is claimed**; actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, seed `E`, and the mass gap remain `OPEN`.
- **Constants:** `u=e^{-ca n0}`; `K_R`, `K_inf=1+15G(u)`; `K_1=16(1+u)` matches earlier report Theorem 1; `K_2=16+240u+256u^3`, `K_2^{ind}=16+272u+256u^3`; `u=1/16`: `K_1=17`, `K_2=497/16`, `K_2^{ind}=529/16`, `K_inf in [31.93772888,31.93772894] < 32`, while independent limit `17G-1 in [34.062759,34.062760] > 32`; `u=1/32`: `K_inf in [23.617189288,23.617189289] < 31 < 34`; `u=9/10`: `K_inf > 1.17e6`. Thresholds at `2/137`: `(1,1,1)` coupled/single/17sum/geo `19/19/19/19`, `32` `20`; `(1,1,1/4)` `102/102/103/103`, `32` `106`; `(1,1,1/5)` `133/133/134/134`, `32` `137`; separating point `(1/5120,1,1)` `5` vs independent/17sum/geo `6`, `32` `7`. At `1/4097`: `(1,1,1)` `24/24/24/24`, `32` `25`; `(1/10,1,1)` `21/21/22/22`, `32` `22`.
- **Files:** `the working archive/earlier report/CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY: PASS=106 FAIL=0`, pure Python 3 stdlib, deterministic, reads no files).
- **Public one-line summary:** An exact coupled dyadic-telescope identity sharpens multi-step wrapping-defect sums from the independent `16+17+...` bound to the exact `16+15+...` constant `K_inf(u)=1+15G(u)`, with certified thresholds and a separating parameter point where only the coupled bound certifies the budget.
- **Opening exploited:** earlier report Theorem 1 single-defect constant `16(1+u)` and earlier report dyadic independent-scale geometric majorant `17T_0/(1-16u)` left the adjacent-step overlap unused: the same `epsilon_{2n_r}` is both the negative term of step `r` and the positive `16 epsilon` term of step `r+1`. Reindexing the sum cancels one unit per intermediate scale (`16-1=15`).
- **Ledger item moved:** C10-L3 (wrapping lemma sharp constants 17 vs 32 and uniform step control). The uniform multi-step wrapping-defect constant is now exact (`K_R`, `K_inf`), strictly sharper than the inherited per-step summation and geometric majorant at every depth `R>=2`, with certified budget thresholds and a separating test point; actual-Wilson uniform step control remains `OPEN`.

---

## 1. Opening -> result -> ledger change

earlier report proved the pointwise-sharp single wrapping-defect bound `|16 epsilon_n - epsilon_{2n}| <= 16(1+u) C n^4 e^{-ca n}` and its depth-`R` summation criteria, but treated successive steps by scalar per-step bounds. earlier report bounded a dyadic sum of scale errors `sum_r T_r` by the geometric majorant `T_0/(1-16u)` and multiplied by a per-step `17`. earlier report studied sign-coherent single defects and finite-`a` cumulant/activity conversion (its log had `FAIL=2` and no REPORT); earlier report studied sharp conversion/SU(2) truncation (log `FAIL=1`, no REPORT). None used the exact linear relation between consecutive dyadic wrapping defects.

Here we exploit that relation. For a single KP-error sequence `epsilon_n` evaluated at dyadic scales `n_r=2^r n0`, the wrapping defects are `D_r=16 epsilon_{n_r}-epsilon_{2n_r}=16 epsilon_{n_r}-epsilon_{n_{r+1}}`. Summing `R` defects telescopes the interior coefficients:
`sum_{r=0}^{R-1} D_r = 16 epsilon_{n0} + 15 sum_{r=1}^{R-1} epsilon_{n_r} - epsilon_{n_R}`.
The coefficient `15`, not `17`, is exact; the independent per-step summation double-counts because it allows conflicting signs at shared scales, which no single sequence can realize. This yields a new sharp uniform-step ceiling for C10-L3 and exact budget thresholds.

---

## 2. Sharp linear dyadic-telescope theorem

### 2.1 Theorem 1 (`PROVED`, exact algebra)

Fix `C,c,a>0`, `n0>=1`, `u=e^{-ca n0} in (0,1)`, `n_r=2^r n0`, and `T_r:=C n_r^4 e^{-ca n_r}=C n0^4 16^r u^{2^r-1}`. Let `(epsilon_n)_{n>=1}` satisfy the pointwise KP wrapping profile bound `|epsilon_n|<=C n^4 e^{-ca n}` for all `n`. For any `R>=1` and any `c,d in R`, put `S_R:=sum_{r=0}^{R-1}(c epsilon_{n_r}+d epsilon_{n_{r+1}})`. Then
```
S_R = c epsilon_{n0} + (c+d) sum_{r=1}^{R-1} epsilon_{n_r} + d epsilon_{n_R},
```
and consequently
```
|S_R| <= |c| T_0 + |c+d| sum_{r=1}^{R-1} T_r + |d| T_R
      =: T_0 K_R(c,d;u).
```
**Sharpness.** For every `R>=1`, `u in (0,1)`, `C>0`, `n0`, and `c,d`, choose at the dyadic points `epsilon_{n0}=sgn(c)T_0`, `epsilon_{n_r}=sgn(c+d)T_r` (`1<=r<=R-1`), `epsilon_{n_R}=sgn(d)T_R`, and `epsilon_n=0` at non-dyadic `n` (with `sgn(0):=0`). Then `|epsilon_{n_r}|=T_r=C n_r^4 e^{-ca n_r}=C n_r^4 u^{n_r/n0}`, so the profile bound is saturated at dyadic points and satisfied elsewhere; every term in `S_R` aligns with its coefficient, so equality `|S_R|=T_0 K_R(c,d;u)` holds.

**Proof.** Substitute `epsilon_{2n_r}=epsilon_{n_{r+1}}` and collect the coefficient of each `epsilon_{n_r}`: `epsilon_{n0}` appears once with `c`; each intermediate `epsilon_{n_r}` (`1<=r<=R-1`) appears with `c` from step `r` and `d` from step `r-1`, total `c+d`; `epsilon_{n_R}` appears once with `d`. The triangle inequality and `|epsilon_{n_r}|<=T_r` give the bound; the sign choice gives equality. QED.

**Corollary (coupling gain).** The independent per-step triangle sum is `|c|T_0 + sum_{r=1}^{R-1}(|c|+|d|)T_r + |d|T_R`. Thus coupling saves
`sum_{r=1}^{R-1} (|c|+|d|-|c+d|) T_r = 2 min(|c|,|d|) sum_{r=1}^{R-1}T_r` when `cd<0`, and `0` when `cd>=0`. Special cases: `c=1,d=-1` gives pure telescoping `|epsilon_{n0}-epsilon_{n_R}|<=T_0+T_R`; `c=2,d=1` gives no gain; `c=0` or `d=0` gives a single-scale endpoint.

### 2.2 Wrapping-defect corollary (`c=16,d=-1`; `PROVED`)

For `D_r:=16 epsilon_{n_r}-epsilon_{n_{r+1}}`,
```
|sum_{r=0}^{R-1} D_r| <= T_0 K_R(u),
K_R(u) := 16 + 15 sum_{r=1}^{R-1} 16^r u^{2^r-1} + 16^R u^{2^R-1}.
```
The independent per-step bound is `K_R^{ind}(u)=16+17 sum_{r=1}^{R-1}16^r u^{2^r-1}+16^R u^{2^R-1}`, so
```
K_R^{ind}(u) - K_R(u) = 2 sum_{r=1}^{R-1}16^r u^{2^r-1} > 0   (R>=2, u>0).
```
In particular, for `R=2`, `K_2(u)=16+240u+256u^3` while `K_2^{ind}(u)=16+272u+256u^3` (gap `32u`). For `R=1`, `K_1(u)=16+16u=16(1+u)`, exactly earlier report Theorem 1. For every `R>=1`, `K_R(u)` is strictly increasing in `R` and converges to
```
K_inf(u) := 1 + 15 G(u),   G(u):=sum_{r=0}^{infinity}16^r u^{2^r-1} = 1 + 16u + 256u^3 + 4096u^7 + ... .
```
`G(u)` is finite for every `u in (0,1)`: for `a_r:=16^r u^{2^r-1}`, `a_{r+1}/a_r=16 u^{2^r}->0`; `G` is strictly increasing in `u`, `G(0+)=1`, and `G(u)>=1+16u+256u^3->infinity` as `u->1`. Hence `K_inf(0+)=16`, `K_inf(u)->infinity` as `u->1`; unlike the single-defect constant `32`, there is no finite uniform constant over all `u in (0,1)` for arbitrarily deep telescopes.

**Depth-uniform sharpness.** Any constant `K<K_inf(u)` fails for `R` sufficiently large: since `K_R(u)↑K_inf(u)`, choose `R` with `K_R(u)>K` and use the Theorem 1 sign profile, which attains `K_R(u)T_0>K T_0`. Thus `K_inf(u)` is the least depth-uniform constant.

**Comparison with the earlier report geometric majorant.** If `u<1/16` (equivalently `q:=16u<1`), then `a_{r+1}/a_r=16u^{2^r}<=q`, so `G(u)<=1/(1-q)` and
```
K_inf(u) <= 1 + 15/(1-q) = (16-q)/(1-q) < 17/(1-q),
```
with strict gap `(1+q)/(1-q)>0`. The exact coupled constant is therefore strictly below the `17T_0/(1-16u)` geometric route for every `q in (0,1)`; the gap tends to `1` as `u->0` (from `16` vs `17`) and grows as `u->1/16`.

### 2.3 Certified values at rational `u`

All intervals below are certified with outward rounding (`DIG=45` decimal digits) in `checks.py`; decimals shown are display only.

| `u` | `K_1=16(1+u)` | `K_2=16+240u+256u^3` | `K_2^{ind}` | `K_inf` certified bracket |
|---:|---:|---:|---:|---|
| `1/2` | 24 | 168 | 184 | `[1126.007324, 1126.007326]` |
| `1/4` | 20 | 80 | 88 | `[139.7509155, 139.7509158]` |
| `1/8` | 18 | `93/2` | `101/2` | `[53.52929690, 53.52929691]` |
| `1/16` | 17 | `497/16` | `529/16` | `[31.93772888, 31.93772894]` |
| `1/32` | `33/2` | `3009/128` | `3137/128` | `[23.617189288, 23.617189289]` |
| `1/64` | `65/4` | `20225/1024` | `20737/1024` | `[19.76464845, 19.76464846]` |
| `1/100` | `404/25` | `287504/15625` | `292504/15625` | `[18.40384, 18.40384]` |
| `9/10` | `152/5` | `52328/125` | `55928/125` | `[1170793.607, 1170793.608]` |

Selected exact integer/rational checks: at `u=1/16`, `K_3=2093057/65536=31.937515258...`, `K_4=561854468325377/17592186044416=31.9377288818...`, and `K_inf` lies in `[2093071/65536, 31.93772894...]` and is `<32`; meanwhile `K_inf^{ind}=17G-1 in [34.0627594, 34.0627595] >32`. At `u=1/16`, `K_3>319/10=31.9` and `K_3>K_inf-1/1000`, so an explicit `R=3` sign profile already refutes any claimed depth-uniform constant `31.9` or `K_inf-10^{-3}`. At `u=9/10`, `K_inf>1.17e6`, showing divergence as `u->1`.

---

## 3. Budget thresholds and separating parameter point

For a budget `B` and parameters `(C,c,a)`, define the tail `n>4/(ca)` (where each `T_r(n)=C(2^r n)^4 e^{-ca 2^r n}` is strictly decreasing: `d log T_r/dn = 4/n - ca 2^r < 4/n - ca <0`; `K_inf(u)` decreases with `n` since `u=e^{-can}` decreases and `K_inf` increases with `u`; `1-16u` increases with `n`). Hence every route's threshold scan from `tail:=floor(4/(ca))+1` is permanent. `checks.py` certifies the first passing `n` with `hi<=B`, the preceding tail value with `lo>B`, and persistence at `n+1`, using exact `Fraction` interval exp enclosures.

Routes compared: `single` = `16(1+u)T_0` (earlier report single defect); `coup` = `K_inf(u)T_0` (this work, depth-uniform); `ind` = `(17G(u)-1)T_0` (independent per-step triangle sum with exact endpoints); `17sum` = `17G(u)T_0` (naive `17` per step including the first); `geo17` = `17T_0/(1-16u)` (earlier report geometric majorant, valid `u<1/16`); `32` = `32T_0`; `coup2`/`ind2` = depth `R=2` coupled/independent.

### 3.1 Budget `2/137`

| `(C,c,a)` | `single` | `coup` | `ind` | `17sum` | `geo17` | `32` | `coup2` | `ind2` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `(1,1,1)` | 19 | 19 | 19 | 19 | 19 | 20 | 19 | 19 |
| `(1,1,1/2)` | 45 | 45 | 45 | 45 | 45 | 47 | 45 | 45 |
| `(1,1,1/4)` | 102 | 102 | 102 | 103 | 103 | 106 | 102 | 102 |
| `(1,1,1/5)` | 133 | 133 | 133 | 134 | 134 | 137 | 133 | 133 |
| `(1,1,2)` | 8 | 8 | 8 | 8 | 8 | 9 | 8 | 8 |
| `(1,1,3)` | 5 | 5 | 5 | 5 | 5 | 5 | 5 | 5 |
| `(10,1,1)` | 22 | 22 | 22 | 22 | 22 | 23 | 22 | 22 |
| `(1/10,1,1)` | 16 | 16 | 16 | 16 | 16 | 17 | 16 | 16 |
| `(100,1,1)` | 25 | 25 | 25 | 25 | 25 | 26 | 25 | 25 |
| `(1/5120,1,1)` | **5** | **5** | **6** | **6** | **6** | **7** | **5** | **6** |

### 3.2 Budget `1/4097`

| `(C,c,a)` | `single` | `coup` | `ind` | `17sum` | `geo17` | `32` |
|---|---:|---:|---:|---:|---:|---:|
| `(1,1,1)` | 24 | 24 | 24 | 24 | 24 | 25 |
| `(1,1,1/2)` | 55 | 55 | 55 | 55 | 55 | 56 |
| `(1,1,1/4)` | 122 | 122 | 122 | 122 | 122 | 125 |
| `(1,1,1/5)` | 157 | 157 | 157 | 157 | 157 | 161 |
| `(1/10,1,1)` | 21 | 21 | 21 | 21 | 22 | 22 |
| `(100,1,1)` | 30 | 30 | 30 | 30 | 30 | 30 |
| `(1/5120,1,1)` | 13 | 13 | 13 | 13 | 13 | 14 |

At `(1,1,1/4)`, `2/137`, `n=102`: coupled bound `<=2/137` while `17sum` and `geo17` are strictly `>2/137`; `32` at `n=105` still fails. At `(1/10,1,1)`, `1/4097`, `n=21`: coupled passes while `17sum`, `geo17`, and `32` fail (`32` passes at `22`). The canonical `(1,1,1)` threshold remains `19` for the exact single/coupled route and `20` for `32`, matching earlier report.

### 3.3 Separating parameter point `(C,c,a)=(1/5120,1,1)`, `n=5`, `B=2/137 = 0.014598540145985...`

Here `u=e^{-5}=0.006737946999...<1/16` and `n=5>4/(ca)=4` (tail condition). Exact certified intervals at `n=5`:

| Route | certified enclosure | verdict vs `2/137` |
|---|---|---|
| `single_exact` | `0.0132487244704...` | pass |
| `coup` (`K_inf T0`) | `[0.0144910949656, 0.0144910956679]` | **pass** |
| `coup2` (`R=2`) | `0.0144901932109...` | **pass** |
| `single17` | `0.0139825560284...` | pass |
| `ind` (independent sum) | `[0.0146685672633, 0.0146685680593]` | **fail** |
| `ind2` (`R=2` independent) | `0.0146675366865...` | **fail** |
| `17sum` | `[0.0154910705591, 0.0154910713551]` | **fail** |
| `geo17` | `0.0156721229715...` | **fail** |
| `32` | `0.0263201054652...` | **fail** |

Thus at the very first tail scale `n=5`, the exact coupled bound certifies the budget while both the independent per-step summation and the `17` geometric route fail; the depth-2 coupled bound already separates from the depth-2 independent bound. Exact route thresholds at this point are `single=5`, `coup=5`, `coup2=5`, `ind=6`, `ind2=6`, `17sum=6`, `geo17=6`, `32=7`.

---

## 4. Counterexamples, sharpness ceilings, and corruption checks

1. **Coefficient `14` is refuted (`COUNTEREXAMPLE`).** At `u=1/16`, `R=2`, the profile `epsilon_{n0}=T_0`, `epsilon_{2n0}=T_1`, `epsilon_{4n0}=-T_2` gives `D_0=16T_0-T_1`, `D_1=16T_1+T_2`, so `S=D_0+D_1=16T_0+15T_1+T_2=(497/16)T_0`. Any claimed constant `16+14*16u+256u^3=481/16` is strictly violated (`497/16>481/16`).
2. **Independent per-step bound is a strict non-sharp overestimate.** At `u=1/16`, `R=2`, `K_2=497/16` is attained by the sign profile above, while `K_2^{ind}=529/16`; the difference `2T_1/T_0=2` is never attained because maximizing `D_0` forces `epsilon_{2n0}` negative while maximizing `D_1` forces it positive.
3. **Depth-uniform constants below `K_inf` are refuted.** At `u=1/16`, explicit `R=3` profile `(T_0,T_1,T_2,-T_3)` attains `K_3=2093057/65536>319/10=31.9` and `>K_inf-1/1000`; `R=4` profile attains `K_4` above `K_inf-1/1000`. The general proof uses `K_R(u)↑K_inf(u)`.
4. **No uniform constant as `u->1`.** At `u=9/10`, `K_inf>1,170,793`, so no constant independent of `u` can bound the coupled telescope over all `u in (0,1)`; by contrast the single-defect envelope `16(1+u)` stays below `32`. `K_inf(u)<32` holds at `u=1/16` (`31.93772894...`), showing the `32` single-defect worst case is not the relevant multi-step constant in the `u<=1/16` tail.
5. **Scope guard / no Wilson overclaim.** Equality profiles are abstract positive sequences `Z_n=e^{epsilon_n}` in the KP profile class, not actual torus partition functions of 4D SU(2) Wilson theory; no `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, seed `E`, or mass-gap statement is proved here.

---

## 5. Verification, files, and labels

- Run from repository root:
  ```
  python3 the working archive/earlier report/checks.py > the working archive/earlier report/checks.log
  ```
  Output: `SUMMARY: PASS=106 FAIL=0`, exit 0. Pure Python 3 stdlib (`fractions` only), deterministic, reads no files; exact `Fraction` rational arithmetic and outward-rounded rational intervals for `exp` and `G(u)`; all printed decimals are display only.
- `checks.py` sections: A (linear identity, sharpness, coefficient gain, specializations), B (rational-`u` `K_inf` brackets, monotone limits, sharpness candidates), C (exact threshold scans for both budgets, separating point), D (counterexamples and strict non-sharpness), E (inherited constants/scope audit, interval ordering).
- Files: `the working archive/earlier report/CLAIM.md`, `the working archive/earlier report/checks.py`, `the working archive/earlier report/checks.log`, `the working archive/earlier report/REPORT.md`.
- **Labels:** Theorem 1 and its sharpness/equality profiles, Corollary `c=16,d=-1`, `K_R`/`K_inf` monotonicity and limits, coupling-gain formula, comparison inequalities, exact threshold tables and separating-point enclosures: `PROVED` exact algebra / certified rational-interval arithmetic (sequence class). Strict non-sharpness of the independent per-step bound and refutation of smaller constants/coefficient `14`: `COUNTEREXAMPLE`/`PROVED` in the same exact classes. Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, seed `E`, mass gap, Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
