# Campaign C19 F2: Independent reproducibility package, minimax correction, and audit

**Campaign:** C19 (weighted `(I1)/I2`, OPE subtraction, Ward/F3, reconstruction)
**Role:** F2 Formalization/Reproducibility 2
**Reproducibility files:** `REPORT.md`; `verify_c19.py`; `verify_c19.log` (**TOTAL PASS 219 FAIL 0**); `RUN_MANIFEST.json`; `build_manifest.py`.
**Labels:** `PROVED` = complete finite/abstract proof or exact rational certificate in this package; `PROVED-CONDITIONAL` = proved from explicitly named open inputs; `COUNTEREXAMPLE` = explicit finite/abstract/kinematic counterexample (never an actual 4D Wilson counterexample); `ERRATUM`; `OPEN`.

---

## 0. Verdict card

1. **Independent rerun package delivered.** `verify_c19.py` is a self-contained pure Python 3 stdlib script (`hashlib,itertools,math,os,sys,fractions`; Python 3.9.6 tested) that re-derives from scratch, without importing any upstream module, the key C19 finite/kinematic claims: fresh depth-4 rational tree WPD/floor/martingale checks, exact channel sums and fractional-`kappa` powers, subtraction frontier, tail/log interval/endpoint certificates, `B_4` character/Hom table `(0,3,0,12)/(3,0,26,0)`, and an acyclic Ward/F3/reconstruction DAG. `RUN_MANIFEST.json` records file hashes, exact commands, dependencies, claimed upstream log counts and artifact inventory. **No missing upstream artifacts and no non-stdlib requirements were found** in the C19 reproducibility chain.
2. **New correction to a prior report absolute-budget theorem (`COUNTEREXAMPLE` to literal universal wording; minimax theorem `PROVED`).** A prior report §0(4)/§3.2 states the universal bound `E[w_N] <= V^N(1) <= 4C/(N+4C)` and `E[w_{k+1}|F_k] <= V(w_k)` for "any strategy". As literally written over arbitrary laws `X_k=|h_k|/M_k` with `E[X_k|F_k]=1`, this is false: the law `X_k ≡ 1` makes `w_k ≡ 1` admissible for `C>=1` (constraint `w'X<=C`, `w'<=w`), so `E[w_N]=1 > 4C/(N+4C)` and `E[w_{k+1}|F_k]=1 > V(1)=3/4`. The intended statement is the **minimax value** `U_N(w)=inf_{adapted laws} sup_{admissible strategies} E[w_N]`: `U_1(1)=3/4`, exact `U_2(1)=(101-14\sqrt7)/108≈0.592217` (exact `Q(sqrt7)` verification), `U_N(1)<=V^N(1)<=4C/(N+4C)` (`V(w)=w-w^2/(4C)` on `w<=2C`, `V=C` otherwise), with exact iterates `u_1=3/4,u_2=39/64,u_3=8463/16384`. The explicit two-step law of a prior report giving `19/32 > 9/16` is exactly reproduced and is consistent with the minimax value `U_2<19/32`; only its quantifier direction was misstated.
3. **Two minor inherited errata (`ERRATUM`).** (i) a prior report §2.2 item 2 bounds the raw `w>=8,d_C=6` factor by `a^{-1}/(L-1)`; this is false: at `L=2,N=2,w=8,d=6` the exact factor is `5/4>1=1/(L-1)` (the correct universal bound is `a^{-1}L/(L-1)`, as a prior report states). (ii) a prior report §3.2 states the partial sum `Σ_{n=0}^4 81^n=43,584,804`; exact value is `43,584,805` (off by one; conclusion `L^{n(Q-M)}` divergence unchanged).
4. **Independent agreement on the C19 finite/kinematic core.** All checked claims agree with prior reports and a prior report synthesis: atom-mass weight `w_*=nu(A_j)` is the unique maximal admissible weight (`C=1`); floors require an atom/density floor (no positive non-atomic or coarse-history/polynomial floor from averaged UVL+tower); purity-adjusted sequential martingale bound `W_j<=C q_{j,N}=C nu(A)CP_{j,N}`; exact channel power law `sigma(w,d,kappa)=max(7-w,7-d+kappa)=7-min(w,d-kappa)` with critical log at `d=w+kappa`; `sigma<2` iff `w>=6` and subtraction cutoff `m>4+kappa` (`m_min=floor(5+kappa)`); at `kappa=0` minimal exact subtraction is `{d_C<=5}` (`{0,4,5}` formally, `{4,5}` under connectedness); `kappa<1` survival with endpoint `eta=1-kappa` valid iff `P<=K`; `F3` does not need `E`; scalar reconstruction needs `E` and `(I2)` plus open `(H-I1-ext)+(H-OPE-ext)`.
5. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** No actual-Wilson `(I1)`, `(I1')_varpi` density floor, `R_nu`-frame OPE with exact coincident `d_C<=5` subtraction, `(I2)`, `E`, Ward/F3/scalar E1 for Wilson, Wightman reconstruction, or mass gap is proved or refuted. All abstract/finite results above are not 4D Wilson theorems; reconstruction chain is `PROVED-CONDITIONAL` on named open inputs.

---

## 1. Independent rerun design (`verify_c19.py`)

Run from the repository root:
```
python3 verify_c19.py > verify_c19.log 2>&1
python3 build_manifest.py     # refreshes RUN_MANIFEST.json
```
Pure stdlib only; deterministic; reads only Smith TeX and upstream C19/the prior campaign report files read-only; writes only stdout. Sections:

- **S0 Environment/source/inventory.** Verifies Python version, SHA-256 prefixes of Smith TeX (`sec05 8cc991e3…`, `sec06 da0361f9…`, `sec07 0f5cfd28…`, `sec08 6d8db1e1…`, `sec09 7f6e2d7e…`, `sec10 8573025c…`), normalized key source phrases (`s05:lem:low`, `s06:rem:UVL`, `s06:thm:averaged-UVL`, `s07:lem:parity-ward`, `s07:rem:IB`, `thm:ward`, `s08:F3`, `s08:F4` dependency, reconstruction), and existence of the six upstream C19-relevant the prior campaign slots/files.
- **S1 Fresh depth-4 rational tree** (not the the prior campaign tree): masses `L1: A=2/5, B=3/5`; `L2: A1=A2=1/5, B1=1/10, B2=1/2`; `L3: 1/10,1/10,1/20,3/20,1/20,1/20,1/5,3/10`. Exact checks: `kappa_3=9/50`, `q_{j,3}` definitions/`CP` factorization/range `[1/m_A,1]`, `q<=p` equality iff unsplit, `q` martingale, `p` strict supermartingale, `E[q]=kappa_3`, WPD constant `C=3` on chosen level-2 weight, exhaustive `h∈{0,1}^8` WPD test, spike attainment, floor profile `Q(C,c0)` vs subset feasibility, layer-cake piecewise integral, quantile `C_min=c0/t_p`, purity-adjusted floor `c0/q > c0/p`, harmonic-mean transport bound and exact `w*_j/m_A`.
- **S2 Channel/OPE algebra.** 144 exact integer `(L,N,w,d)` channel sums `S(q)=(1-a^q)/(L^q-1)` and raw closed forms/bounds/`sigma` (`L∈{2,3},N=1..3,w=5..8,d=4..9`); 192 exact quarter-fractional `kappa` cases on `L=16` using exact rational `L^q` (no floating point; `kappa∈{0,1/2,1,3/2}`); subtraction frontier grid `w∈{5,6,7},m∈{3,4,5,6},kappa∈{0,1/2,1,3/2}`; low-channel values `d=0..5`; tail bounds `Σ_{p=1}^{30}1/(L^p-1)<=L/(L-1)^2`, exact `L=2` partial `1.606695152414...` plus `2^-39<1.608`; certified rational `ln` intervals for critical/geometric log sums `P=0..2` (`L∈{2,5,16},N=1..3`); endpoint `delta=0` divergence lower bounds `(1+2N)^Q` and `delta>0` samples; exact per-step vs summed spike example `A_per=128`, `A_sum=1920`, ratio `15`.
- **S3 `B_4` representation certificates.** Enumerates all 384 signed permutation matrices; exact characters for `V=R^4`, `Λ^2` (dim 6), `V_4=Sym^2(Λ^2)` (dim 21), `V_5=Λ^2⊗(V⊗Λ^2/Λ^3)` (dim 120); central signs `+6,+21,-120`; invariants `(V_4)^{B_4}=1`, `(V_5)^{B_4}=0`; character inner products `Hom_{B_4}(Sym^m R^4⊗R^4,V_4)=(0,3,0,12)`, `…,V_5)=(3,0,26,0)` for `m=0..3`; parity minima `(7,6,7,6,7)`. Hence parity does not exclude even-dimensional `d_C=6`.
- **S4 Ward/F3/scalar-reconstruction DAG.** 20-node acyclic dependency graph; topological sort; `F3` ancestors exclude `E`; scalar reconstruction ancestors include `E,I2,H-I1-ext,H-OPE-ext,F3,F4,AN,Twisted,SO4cov,E1_scalar`; scalar E1 does not depend on reconstruction; frame E1 requires extra open `SD_twoframe,Ward_frame,AN_frame`; no backward cycle.
- **S5 New minimax/audit section.** Exact counterexample to literal a prior report universal bound; `Q(sqrt7)` verification of `U_2`; strict minimum bracket with rational `sqrt7` bounds; exact `19/32`; `V`-iteration `39/64,8463/16384` and exact iterates `n<=7`; induction `V(4C/(n+4))<=4C/(n+5)` for sample `C∈{1/2,1,2}, n=1..10`; `U_2<V^2(1)`; a prior report factor counterexample `5/4>1`; a prior report off-by-one sum `43,584,805`.

`verify_c19.log` records **TOTAL PASS 219 FAIL 0**; `RUN_MANIFEST.json` records the file hashes, Python 3.9.6, stdlib-only dependencies, no missing artifacts, and parsed upstream claimed totals (a prior report `46680/0`, a prior report `8395/0`, a prior report `14839/0`, a prior report `140/0`, a prior report `188/0`, a prior report `108/0` plus `13/0`).

All certificates use exact `Fraction` or certified rational interval enclosures; no floating point is used in any pass/fail predicate. `build_manifest.py` records SHA-256 hashes of this package and upstream files, Python version, exact command lines, expected log status, and parses upstream `checks.log` claimed PASS/FAIL totals read-only. It flags any non-stdlib import or missing artifact.

---

## 2. New minimax correction to a prior report (`COUNTEREXAMPLE` + `PROVED`)

**Setup.** At step `k`, `X_k=|h_k|/M_k` with `E[X_k|F_k]=1`; a causal weight `w_{k+1} in [0,w_k]` meets the absolute budget `w_{k+1}X_k<=C` pointwise. The explicit a prior report absolute-budget value function
`V(w)=inf_{EX=1} E[min(w,C/X)] = C` for `w>=2C`, `w-w^2/(4C)` for `w<=2C`
is the one-step **lower value** (player maximises retained weight by taking `w'=min(w,C/X)`, adversary minimises over laws with mean 1), not an upper bound for arbitrary laws.

**Counterexample to literal universal wording (`PROVED`/`COUNTEREXAMPLE`).** Take `C=1`, `N>=1`, `X_k ≡ 1` (valid: `E[X_k|F_k]=1`) and `w_k≡1`. Then `0<=w'<=w`, `w'X_k<=C` hold, so `E[w_N]=1`, `E[w_{N+1}|F_N]=1`. But `V(1)=3/4<1` and `4C/(N+4C)=4/(N+4)<1`. Therefore the displayed statements "for any strategy `E[w_{k+1}|F_k]<=V(w_k)`" and "`E[w_N]<=4C/(N+4C)`" in a prior report §0(4)/§3.2 are false without the minimax/optimal-adversary qualifier. (a prior report's own explicit law with `19/32>9/16` already shows `E[w_2]` can exceed `V^2(1)` for non-minimising laws.)

**Correct minimax theorem (`PROVED`, abstract).** Define `U_0(w)=w`, `U_{n+1}(w)=inf_{EX=1} E[U_n(min(w,C/X))]`; this is the value of the finite-horizon absolute-budget game (player uses maximal `w'=min(w,C/X)`; `U_n` concave increasing by induction). Then:
- `U_1(w)=V(w)`; for `C=1`, exact `U_2(1)=(101-14√7)/108` (verified in `Q(sqrt7)`: at `t*=(4-√7)/3`, `f(t)=3/4-3t/4+t^2-t^3/4` gives `(101-14√7)/108`; `f''>0` on `[0,1]`, unique minimiser).
- `U_N(1)<=V^N(1)<=4C/(N+4C)`: induction uses a minimising adversarial law at each step (giving `EY=V(w)`) and Jensen for concave `V^n`; the explicit induction `V(4C/(n+4))<=4C/(n+5)` holds for `n>=1`.
- Exact iterates for `C=1`: `V(1)=3/4`, `V^2(1)=39/64`, `V^3(1)=8463/16384`; `U_2(1)=(101-14√7)/108 in (9/16,19/32)` and `<39/64`.

This repairs the quantifier error while preserving the intended polynomial-in-`1/N` minimax bound (contrasting with relative-budget exponential `rho(C)^N`).

---

## 3. Minor errata in inherited C19 constants (`ERRATUM`)

1. **a prior report §2.2 item 2 (`w>=8,d_C=6` bound).** Claims raw `w>=8` bounded by `a^{-1}/(L-1)`. Exact factor `L^p(1-a^p)/(L^p-1)` with `p=w-6>=2`: for `L=2,N=2,w=8,d=6` it equals `5/4`, exceeding `1/(L-1)=1`; correct universal bound is `a^{-1}L/(L-1)` (compare a prior report §1.2: `1<=factor<=L/(L-1)`). Does not change `sigma=1` conclusion.
2. **a prior report §3.2 polynomial-weight example.** `Σ_{n=0}^4 81^n = 43,584,805`, not `43,584,804`. Divergence ratio `81` and conclusion `M<=Q` fails unchanged.
3. **a prior report absolute-budget quantifier (detailed §2).** Literal universal bound false; corrected minimax statement above.

No load-bearing conclusion of prior reports is reversed; inherited constants checked against this package are otherwise consistent.

---

## 4. Full conditional mass-gap / reconstruction chain (carried unchanged, labels explicit)

```
(H-I1-ext): Smith pointwise (I1) for extended dictionary incl. W_7=a^{-7}R_nu [OPEN]
(H-OPE-ext): R_nu-frame OPE with exact coincident subtraction of d_C<=5 [OPEN]
  + exact channel power sigma=1 (w=7; d_C=6 worst)  [PROVED algebra, §S2]
  => (I2)/(IB) [PROVED-CONDITIONAL]
  => (FT1)/(FT) => Ward/stress thm:ward => F3 [no E; PROVED-CONDITIONAL]
E = Hypothesis 10.16 [OPEN] => F4 scalar gap => (AN) => twisted identity => SO(4) covariance
  => scalar E1 => scalar Wightman reconstruction on H_0 [PROVED-CONDITIONAL on E + (I2) + named open inputs]
```
Nonscalar/frame E1 still needs extra `(SD)` two-frame, Ward on frame lists, `(AN)` (all `OPEN`); sharp-time fields/spatial coincidences remain `OPEN`. Weight floor `w_j>=c s_j^kappa(log)^K` gives `sigma=1+kappa` and survival iff `kappa<1`, endpoint `eta=1-kappa` iff `P<=K` (corrected closed-endpoint qualification of prior reports). Actual 4D SU(2) Wilson `(I1)`, `(I2)`, `E`, mass gap: `OPEN`; Clay remains `OPEN`.

---

## 5. Manifest, dependencies, reproducibility, credits

- **Manifest:** `RUN_MANIFEST.json` (generated by `build_manifest.py`) lists SHA-256 of `verify_c19.py`, `REPORT.md`, `verify_c19.log`, Smith TeX inputs, upstream `checks.py` and `checks.log`; exact commands; Python 3.9.6; dependencies `{stdlib only}`; upstream paths read-only; claimed upstream PASS/FAIL parsed (e.g. A prior report claims `TOTAL PASS 46680 FAIL 0`, a prior report `8395/0`, a prior report `14839/0`, a prior report `140/0`, a prior report `188/0`, a prior report `108/0` + `13/0`). **Flagged:** no non-stdlib dependencies and no missing artifacts in this set. Upstream scripts are not modified or trusted as certificates here; this slot's independent script re-derives the checked identities rather than importing them.
- **External credits (statement-fidelity context only; no input to C19):** the external public package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence, no unique infinite-volume limit/mass gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; KITP statements 3-4; Smith Zenodo 24094979 and local Smith TeX locators; a prior report survey. None discharges `(I1)/(I2)/E`, residual OPE/coincident subtraction, or mass gap.
- **Status:** independent reproduction package + exact finite/abstract theorems + explicit counterexample/errata complete; actual Wilson targets remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
