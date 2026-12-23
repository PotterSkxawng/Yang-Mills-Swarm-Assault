# R10 weighted (I1')_varpi: exact admissibility, varpi density obstruction, and channel power

**Slot:** report · **Opening 32 / R10:** weighted `(I1')_\varpi`, atom-mass density floor, sequential martingales, exact `d_C<=5` subtraction and channel power `sigma`.
**Deliverables:** `REPORT.md` (this report), `checks.py` (pure Python 3 stdlib, read-only outside this directory), `checks.log` (**9484 PASS / 0 FAIL**).
**Labels (strict):** `PROVED` = complete elementary proof or exact finite identity checked here; `PROVED-CONDITIONAL` = proved from explicitly named unproved/source inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE` = explicit finite/abstract model or algebraic refutation (never a refutation of the actual 4D Wilson measure unless stated); `QUOTE`; `OPEN`.

---

## 0. Verdict at a glance

1. **Actual Wilson status unchanged: `OPEN`.** No top-tier or a breakthrough result; no actual 4D SU(2)/SU(N) Wilson `(I1)`, weighted `(I1')_varpi`, `(I2)`, `E`, or mass gap is proved or refuted. All finite/atomic/martingale theorems below are abstract probability statements; the channel power theorem is exact algebra/kinematics conditional on the open extended OPE `(H-OPE-ext)` and extended dictionary `(H-I1-ext)`.

2. **Exact admissibility classification (`PROVED` abstract).** For `F_j ⊂ F_l` and any `F_l`-measurable weight `w>=0` independent of `h`, the sharp weighted-pointwise constant is
   ```
   C_WPD(w) := sup_{h F_l-meas, E|h|>0} ess sup_ω w(ω)|E[h|F_j](ω)| / E|h|
              = ess sup_ω w(ω) / p_j(ω),        p_j(ω) := ν(A_j(ω)),
   ```
   with the convention `w/0=+∞` where `w>0` on a null `F_j`-atom. Hence the pointwise-maximal weight is `w^*=p_j` (`C=1`), every admissible weight obeys `w<=C p_j` a.e., and a coarse/geometry-fixed weight `w_Z` on a factor `H⊂F_j` has `C_opt=max_Z w_Z/min_{A⊂Z, F_j-atom} p_j(A)`. On a non-atomic `F_j`, every strictly positive `h`-independent weight fails (`w=0` a.e.).

3. **Complete sequential/martingale classification and exact floor iff-theorems (`PROVED` abstract).** For a finite filtration and law ν:
   - A family `(W_j)_{j<=N}` is a nonnegative ν-martingale with terminal admissibility `W_N<=C p_N` iff `W_j=E_ν[φ|F_j]` for some `0<=φ<=C p_N`. Its pointwise maximum is `C q_{j,N}=C E_ν[p_N|F_j]=C ν(A) CP_{j,N}(A)`. The atom-mass weight `p_j` is a strict supermartingale under splitting (`E_ν[p_{j+1}|F_j]=p_j CP_{j,j+1}<=p_j`), not a martingale.
   - **Arbitrary weights with floor `b_j`:** there exists `w_j>=b_j` with `C_WPD(w_j)<=C` iff `b_j<=C p_j` pointwise.
   - **Martingales with floor `b_j` and terminal bound `C p_N`:** there exists one iff `b_j<=C q_{j,N}` pointwise for all `j`; equivalently `b_j<=C E_ν[p_N|F_j]`. Sufficiency is `W=Cq`.
   - **Supermartingales with floor `b_j` and admissibility `W_j<=C p_j`:** there exists one iff `b_j<=C p_j` pointwise; sufficiency is the Snell envelope `U_j=ess sup_{k>=j} E_ν[b_k|F_j]`.
   - Thus `C q_{j,N}` (not `C p_j`) is the exact envelope of sequentially tower-controlled weights; no uniform floor survives refinement without a density/atom-mass lower bound.

4. **New obstruction to the literal Smith `varpi`-history density floor (`PROVED-CONDITIONAL` on Smith `sec06.tex:158-166,603-612`; `COUNTEREXAMPLE` to the literal floor with `w_geo=∏varpi(g_k)`).** Smith fixes `β0=1/7`, `P_k=A0(log g_k^{-2})^{p0}`, `c_ϖ<2A0/(1+β0)=7A0/4`, and proves both
   ```
   C exp[-2P_k/(1+β0)] <= varpi(g_k)          (sec06.tex:164)
   P(scale-k cell is large-field | V_{k+1}∈Ω_{k+1}) <= C exp[-2P_k/(1+β0)]   (sec06.tex:603-612).
   ```
   Comparing exponents with `t=log g_k^{-2}`: `C exp[-2P_k/(1+β0)] = C exp[-(7/4)A0 t^{p0}]`, while `varpi(g_k)=exp[-c_ϖ t^{p0}]` with `c_ϖ<7A0/4`. Therefore
   ```
   P(large-field at scale k) / varpi(g_k) <= C exp[-(7A0/4-c_ϖ)t^{p0}] -> 0.
   ```
   Any `F_j`-atom inside a one-cell scale-`k` large-field history has `ν(A) <= C exp[-(7A0/4)t^{p0}] = o(varpi(g_k))`. Hence no constant `C_ad` satisfies `varpi(g_k) <= C_ad ν(A)` for all sufficiently small `g_k`. Equivalently, the atom-wise density floor `ν_j(A)>=c w_geo` with `w_geo=∏varpi(g_k)` (report hot lead H1, literal reading) is **false asymptotically** for Smith's own `varpi`; any per-cell weight floor `exp[-c_eff t^{p0}]` must have `c_eff>=7A0/4`, i.e. lie below the primary large-field suppression, not at `c_ϖ`. Because `(log u)^{p0}=o(N)` for fixed `p0`, any such `c_eff<∞` is a logarithmic loss with power `κ=0`: the obstruction is to the literal `varpi` weight, not to the OPE power margin. This sharpens/corrects the comparison in report §4.4 (which compared `varpi` to `exp(-c u_k^α)` rather than to Smith's own faster-decaying large-field upper bound).

5. **Exact channel power theorem and refinements (`PROVED` algebra/kinematics).** With `s_j=aL^j`, `a=L^{-N}`, `j=0..N-1`, residual weighted order `w`, channel dimension `d_C`, raw pairing normalized by `β_N a^2/(2D)`:
   ```
   Raw(d_C,w) = a^{w-7} Σ_{j=0}^{N-1} s_j^{d_C-w} (logs),      σ(d_C,w)=7-min(d_C,w).
   ```
   Exact closed forms verified as Fractions:
   ```
   d_C<w: Raw = a^{d_C-7} (1-a^{w-d_C}) L^{w-d_C}/(L^{w-d_C}-1)   (σ=7-d_C)
   d_C=w: Raw = a^{w-7} N                                          (σ=7-w, critical log)
   d_C>w: Raw = a^{w-7} (1-a^{d_C-w})/(L^{d_C-w}-1)               (σ=7-w)
   ```
   - **Connectedness and `d_C=0`:** the `d_C=0` constant channel contributes zero to connected covariance (`Cov(F,c)=0`), so for connected pairings the unique minimal downward-closed subtraction set is `{d_C=4,5}`; if `d_C=0` is retained formally, the unique minimal set is `{0,4,5}`. Leaving `d_C=4` gives raw `σ=3`; leaving `d_C=5` gives raw `σ=2`; both are independent of `w`.
   - **After exact `d_C<=5` subtraction:** `w=7` gives `σ=1<2` (`d_C=6` dominant raw `a^{-1}L(1-a)/(L-1)`; `d_C=7` log `N`; `d_C>=8` `O(1)`). Hypothetical consistent `w=6` gives `d_C=6` raw `a^{-1}N` (`σ=1` plus extra log), `d_C>=7` raw `<=a^{-1}/(L^{d_C-6}-1)`.
   - **New exact order-`m=1` parity check (`PROVED` algebra):** Smith `sec07.tex:2248-2250` states the first-order `w=6` contribution carries the extra factor `L^{j+1-N}=L s_j`. Including it consistently, the per-step lattice term is `β_N a^{w-5} L^{j+1-N} s_j^{d_C-w}=β_N a L s_j^{d_C-5}`; exact sums are `β_N L^2(1-a)/(L-1)` (`d_C=4`, raw `σ=2` critical if unsubtracted), `β_N a L N` (`d_C=5`, raw `σ=1` with log if unsubtracted) and, for all `d_C>=6`, `β_N a L(1-a^{d_C-5})/(L^{d_C-5}-1)=O(β_N a)` (raw `σ=1`, **no critical log** at `d_C=6`). Thus the actual first-order parity-allowed `w=6` term is harmless after exact `d_C<=5` subtraction, further correcting the literal `w=6` comparison in Smith `s07:rem:IB`: only the unremoved `d_C=4` term is critical (`O(β_N)`).
   - **Partial suppression:** gain `a^θ` on a single unremoved channel changes raw `σ_eff=7-d_C-θ`; to reach `σ_eff<2` needs `θ>5` (`d_C=0`), `θ>1` (`d_C=4`), `θ>0` (`d_C=5`). Log-only suppression never changes a power exponent.
   - **Weight-loss `κ` and subtraction threshold:** floor `w_min≍s_j^{-κ}` gives `σ=1+κ` at `(w=7,d_C=6)`, so `σ<2 iff κ<1`; general worst unsubtracted channel `d_C=m+1` has `σ=max(7-(m+1)+κ, 7-w)`, hence one must subtract all channels with `d_C<=5+κ` (integer `d_C<=5` for `κ<1`, `d_C<=6` for `1<=κ<2`, etc.). Any logarithmic loss `(log(1/s_j))^{-Q}` has `κ=0` and is harmless.
   - **Consumer tolerance window:** `(IB_γ)` with `γ=1+η` requires `γ>1`; raw `a^{-σ}` gives lattice `a^{2-σ}`, so `γ=3-σ`, `η=2-σ`. With weight loss `κ`, `σ=1+κ`, hence `η<=1-κ` and the surviving window is `η∈(0,1-κ]`, nonempty iff `κ<1`; at `κ=0` it is `(0,1]`.

6. **External survey integration (`QUOTE`/`ASSESSMENT`; report verified).** The report survey records arhancanli/yang-mills-mass-gap (WIP, no licence, cite only; threshold `0.058`, Lean one-box `1/46`, "mass gap NOT proved", internal AI referees only) and da Silva Jr (Zenodo `25508176`, MIT; Lean reduction to a seed `D_ret(L)<=0.058` for some even `L>=256`, seed `OPEN`). These are conditional finite-box/purity reductions in unrelated chains; neither supplies Smith's `(I1)` density/operator-representative input or his `(H-OPE-ext)` coincident subtraction, and the shared decimal `0.058` is not a mathematical identification. Shoal `shoal/yang-mills-mass-gap` issues #8/#11 confirm OpenAI October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) is existence-only (no unique limit, no mass gap) and Alpoge-Sussman (`ethanwsussman/Yang--Mills-LLM-experiment`, **no licence, cite only, do not copy**) is SU(2), subsequential, one observable, no mass gap. None is a valid input to Opening 32; no external result closes or bounds the density floor or channel subtraction.

---

## 1. Exact weight admissibility classification

### 1.1 Sharp `C_WPD` (`PROVED` abstract)

Let `(Ω,F_l,ν)` be a probability space, `F_j⊂F_l`, and let `w>=0` be an `F_l`-measurable weight independent of `h`. Define the weighted-pointwise domination (WPD) constant
```
C_WPD(w)=sup_{h F_l-meas, ν|h|>0} ess sup_ω w(ω)|E_ν[h|F_j](ω)| / ν|h|.
```
**Theorem 1.1.** `C_WPD(w)=ess sup_ω w(ω)/p_j(ω)`, where `p_j(ω)=ν(A_j(ω))` is the `F_j`-atom mass (set `w/0=+∞` where `w>0`).

*Proof.* Upper: `|E_ν[h|F_j](ω)| = |ν(h 1_{A_j(ω)})|/p_j(ω) <= ν|h|/p_j(ω)` a.e. Lower: on any positive-mass `F_j`-atom `A`, test `h=1_B` for an `F_l`-event `B⊂A` with `ν(B)>0` (or `h=1_A/p_A` if `F_l=F_j` on `A`); then `E[h|F_j]=ν(B)/p_A` on `A`, `ν|h|=ν(B)`, ratio `w(ω)/p_A`. Taking `B↓{ω}` (martingale/conditional-expectation differentiation or finite atoms) attains the ess sup; on null `F_j`-atoms test `h=(1/M)1_{B_M}` on shrinking `F_l` events and let `M→∞`. `q.e.d.`

Consequences (`PROVED` abstract):
- Maximal universal state-dependent weight is `w^*(ω)=p_j(ω)` (constant on each `F_j`-atom); `C_WPD(w^*)=1`, and every admissible `w` obeys `w<=C p_j` a.e.
- For `H⊂F_j` and `w` `H`-measurable (geometry/history classes `Z∈Atoms(H)`),
  ```
  C_opt(w;H)=max_{Z} w_Z / min{ p_j(A) : A F_j-atom, A⊂Z }.
  ```
- **Floor criterion:** for a prescribed lower bound `b>=0`, a weight `w>=b` with `C_WPD(w)<=C` exists iff `b<=C p_j` a.e. (take `w=b`). For `H`-coarse floors `b_Z`: iff `b_Z<=C min_{A⊂Z}p_j(A)` for every `H`-atom `Z`. (This is the exact density/atom-mass floor; event-wise domination on a non-atom coarse union is insufficient, cf. report/235.)
- **Non-atomic obstruction:** if `F_j` is non-atomic and `w>0` on a set of positive measure, `p_j=0` there, so `C_WPD=∞`; in a uniform `m`-cell discretization any constant `w=c>0` has `C_WPD=c m→∞`.

### 1.2 Sequential martingales and floor iff-theorems (`PROVED`, finite filtration)

Let `F_0⊂...⊂F_N`, `p_j(A)=ν(A)>0` on `F_j`-atoms, and `q_{j,N}(A)=E_ν[p_N|F_j](A)=ν(A) CP_{j,N}(A)` with `CP_{j,N}(A)=Σ_{B⊂A, F_N-atom}(ν(B)/ν(A))^2`.

**Theorem 1.2 (martingale classification).**
1. `q_{j,N}` is a nonnegative ν-martingale, `q_{j,N}<=p_j`, and `C_WPD(q_{j,N})=max_A q_{j,N}(A)/p_j(A)<=1`; `q_{N,N}=p_N`.
2. If `(W_j)` is a nonnegative ν-martingale with `W_N<=C p_N` pointwise, then `W_j=E_ν[W_N|F_j]<=C E_ν[p_N|F_j]=C q_{j,N}`. Conversely every `W_j=E_ν[φ|F_j]` with `0<=φ<=C p_N` is such a martingale and is admissible with constant `C`. Thus `C q_{j,N}` is the exact pointwise envelope.
3. `p_j` is a strict supermartingale under splitting: `E_ν[p_{j+1}|F_j](A)=p_j(A) CP_{j,j+1}(A)<=p_j(A)`, equality iff no splitting; `E_ν[q_{j,N}]=κ_N:=Σ_{F_N-atoms}ν(B)^2` independent of `j`; `max E_ν[W_N]=C κ_N`.
4. **Floor theorem (martingale):** there exists a nonnegative ν-martingale `(W_j)_{0..N}` with `W_j>=b_j` pointwise for nonnegative `F_j`-measurable `b_j` and terminal bound `W_N<=C p_N` iff `b_j<=C q_{j,N}` pointwise for all `j`. Necessity is (2); sufficiency is `W=Cq`.
5. **Floor theorem (arbitrary weights):** there exists `F_j`-measurable `w_j>=b_j` with `C_WPD(w_j)<=C` iff `b_j<=C p_j` (take `w=b`).
6. **Floor theorem (supermartingale):** there exists a nonnegative supermartingale `(W_j)` with `W_j>=b_j` and `W_j<=C p_j` pointwise iff `b_j<=C p_j`. Sufficiency: Snell envelope `U_N=b_N`, `U_j=max(b_j,E_ν[U_{j+1}|F_j])` satisfies `U>=b`, `E[U_{j+1}|F_j]<=U_j`, and `U_j<=C E[p_k|F_j]<=C p_j` for the maximizing `k>=j`.

*Proof of (6) upper bound.* For any `k>=j`, `E[b_k|F_j]<=C E[p_k|F_j]<=C p_j` since `p` is a supermartingale; taking max over `k` gives `U_j<=C p_j`. `q.e.d.`

**Adaptive minimax tax (quoted/rechecked from report).** If `w_{k+1}` may depend on `|h_k|` and must obey `0<=w_{k+1}<=w_k<=1` with `w_{k+1}|h_k|<=C M_k`, `M_k=E[|h_k||F_k]`, then `X=|h_k|/M_k` has `E[X|F_k]<=1` and the sharp one-step retention is
```
ρ(C)= C, 0<C<=1/2;   ρ(C)=1-1/(4C), C>=1/2,
```
with extremizers `X=1` (`C<=1/2`) and `X=2C` w.p. `1/(2C)`, `0` otherwise (`C>=1/2`). Then `E[w_N]=ρ(C)^N` minimax, and `E[w_N]>=c` requires `C>=C_req(N,c)=c^{1/N}` (`c^{1/N}<=1/2`) or `1/[4(1-c^{1/N})]` (`c^{1/N}>=1/2`), growing like `N/(4 log(1/c))`. Note this is a different (weaker/adversarial) regime from fixed `h`-independent terminal martingales, where the exact envelope is `C q_{j,N}` with mean `C κ_N`.

---

## 2. Atom-mass density floor and the Smith `varpi` obstruction

### 2.1 Exact repair condition and status (`PROVED` abstract; actual Wilson `OPEN`)

By Theorem 1.1, for a prescribed geometry/history weight `w_geo` the weighted pointwise `(I1')_varpi` holds with constant `C` **iff**
```
w_geo(v) <= C ν_j(A_j(v))        atom-wise (or on each H-atom Z: w_geo(Z) <= C min_{A⊂Z} ν_j(A)).
```
This is exactly the density/operator-representative scalar-cavity input of Smith `sec06.tex:2851-2876` (`s06:rem:UVL`: "The averaged estimate and the tower property do not imply it ..."); averaged UVL plus tower gives only the tautological atom-mass weight `p_j` (`C=1`), which degenerates on rare atoms/non-atomic charts and cannot replace unweighted `(I1)`. No earlier working reports report proves this floor for actual Wilson. `OPEN`.

### 2.2 New obstruction: Smith's `varpi` is too large to be a lower density floor (`PROVED-CONDITIONAL` on Smith `sec06.tex:158-166,603-612`)

Smith fixes `β0=1/7`, `P_k=A0(log g_k^{-2})^{p0}` with `p0>1`, and `varpi(g)=exp(-c_ϖ p(g))`, with `c_ϖ>0` chosen so that
```
c_ϖ < 2 A0/(1+β0) = 7 A0/4.
```
He then records (loc. cit.)
```
C exp[-2P_k/(1+β0)] <= varpi(g_k)      (sec06.tex:164)
P(a given scale-k cell is large-field | V_{k+1}∈Ω_{k+1})
   <= C exp[-2P_k/(1+β0)] <= varpi(g_k) (sec06.tex:603-612, (R4)(d)).
```
Let `t=log g_k^{-2}`. Since `2P_k/(1+β0)=(7/4)A0 t^{p0}` while `-log varpi=c_ϖ t^{p0}` with `c_ϖ<7A0/4`,
```
C exp[-2P_k/(1+β0)] / varpi(g_k)
   = C exp[-(7A0/4-c_ϖ)t^{p0}]  →  0    as g_k↓0 (t→∞),
```
faster than any power of `t` because `p0>1` is fixed. On a one-cell scale-`k` large-field history `Z` with small-field parent `V_{k+1}∈Ω_{k+1}`, every fine atom `A⊂Z` obeys `ν_j(A)<=ν_j(Z)=ν(V_{k+1}∈Ω_{k+1}) P(Z|V_{k+1})<=C exp[-(7/4)A0 t^{p0}]=o(varpi(g_k))` (the factor `ν(V_{k+1}∈Ω_{k+1})<=1` only helps). Hence for every fixed `C_ad`, `varpi(g_k)>C_ad ν_j(A)` for all sufficiently small `g_k` and such histories. By the floor criterion §2.1, the literal geometry weight `w_geo=∏varpi(g_k)` per large-field cell is **not** admissible with any uniform constant. (`COUNTEREXAMPLE` abstract/asymptotic to the literal floor `ν_j(A)>=c w_geo` with `w_geo=∏varpi(g_k)`; `PROVED-CONDITIONAL` on Smith's displayed large-field estimate.)

**Sharp exponent constraint.** If a per-cell weight floor has the form `w_cell=exp[-c_eff t^{p0}]` (times at most polynomial/constant prefactors), then `w_cell<=C_ad ν_j(A)` on the single-cell history requires `c_eff>=7A0/4` (strictly larger if polynomial prefactors in the large-field estimate are present; at equality the constants must fit). Any `c_eff<7A0/4` violates the floor by the same ratio divergence. Thus the prescribed `c_ϖ<7A0/4` fails, and the density floor can only be sought at or below the primary suppression `exp[-(7/4)A0 t^{p0}]`.

**Power-margin impact.** For any finite `c_eff`, using Smith's trajectory `u_k=O(N log L)` with `N=log(1/a)/log L`, `log(1/w_cell)=c_eff (log u_k)^{p0}=O((\log N)^{p0})=o(N)`. Hence `w_cell>=a^{o(1)}` and the weight-loss exponent in §3.3 is `κ=limsup log(1/w_cell)/log(1/a)=0` (logarithmic loss only). So the literal-`varpi` obstruction does **not** threaten the `σ=1<2` power margin; it shows the correct target weight must be smaller than Smith's majorant `varpi`, and the actual lower bound for such a smaller weight remains `OPEN`. This corrects report §4.4's comparison: there the hypothetical weak floor `exp(-c u_k^α)` decays much faster (polynomial in `a`) than Smith's primary large-field bound `exp[-(7/4)A0(log u_k)^{p0}]` (sub-polynomial in `a`), so comparing `varpi` with `exp(-c u_k^α)` misses that Smith's own upper bound already rules out `varpi` while still being power-benign.

**Finite-volume remark (`PROVED` finite volume; uniform `OPEN`).** At fixed finite lattice, fixed `β`, the blocked Wilson law has a continuous positive density with respect to Haar on any compact chart, so a finite-volume density floor exists with a constant depending on volume/cutoff; nothing in this gives a cutoff-uniform floor as `a→0`, and the obstruction above shows any uniform candidate must be below the primary large-field bound.

---

## 3. Exact `d_C<=5` subtraction, log/parity terms, partial suppression, and channel power

### 3.1 Channel theorem (`PROVED` algebra/kinematics; OPE conditional)

With `s_j=aL^j`, `a=L^{-N}`, `j=0,...,N-1`, `L>=2`, Ward prefactor `β_N a^2/(2D)`, residual weighted order `w` and channel dimension `d_C`, the per-step lattice contribution is `B_j(d_C;w)<=C β_N a^{w-5}s_j^{d_C-w}(1+log(1/s_j))^P` and the raw pairing is `a^{w-7}Σ_j s_j^{d_C-w}(logs)`. Exact identities (`PROVED`, Fractions): with `p=d_C-w`,
```
Σ_{j=0}^{N-1} s_j^p =
   N,                         p=0,
   (1-a^p)/(L^p-1),           p>0,
   a^p(1-a^{-p})/(1-L^p),     p<0
```
(equivalently `a^{-m}(1-a^m)/(1-L^{-m})` for `p=-m<0`). Hence `σ(d_C,w)=7-min(d_C,w)`.

| `w` | `d_C=0` | `d_C=4` | `d_C=5` | `d_C=6` | `d_C=7` | `d_C>=8` |
|---|---|---|---|---|---|---|
| `w=7` raw `a^{-σ}` | `σ=7` (lattice `β_N a^{-5}`) | `σ=3`, `a^{-1}` | `σ=2`, `a^{-2}` | `σ=1`, `a^{-1}L(1-a)/(L-1)` | `N` (log, `σ=0`) | `(1-a^r)/(L^r-1)` (`σ=0`) |
| `w=6` consistent raw | `σ=7` | `σ=3` | `σ=2` | `a^{-1}N` (`σ=1`+log) | `a^{-1}(1-a)/(L-1)` (`σ=1`) | `a^{-1}(1-a^r)/(L^r-1)` (`σ=1`) |
| `m=1` parity `w=6` raw (with `L^{j+1-N}`) | (connectedness-killed) | `a^{-2}L^2(1-a)/(L-1)` (`σ=2` critical) | `a^{-1}LN` (`σ=1`+log) | `a^{-1}L(1-a)/(L-1)` (`σ=1`, no log) | `a^{-1}L(1-a^2)/(L^2-1)` (`σ=1`) | `a^{-1}L(1-a^{d-5})/(L^{d-5}-1)` (`σ=1`) |

**Corollaries.**
1. **Connected `d_C=0`:** `d_C=0` is the identity/constant channel; for any covariance `Cov(F_pi, c 1)=0` (constant/exchangeable part contributes zero). Thus after connectedness the unique minimal downward-closed subtraction set is `{4,5}`; if `d_C=0` is kept in the formal channel list it must be added, giving `{0,4,5}`. Leaving `d_C=4` or `5` gives `σ=3` or `σ=2` for every `w`, so exact subtraction of all `d_C<=5` channels is load-bearing for every `w`.
2. **Order-`m=1` weight-6 term:** incorporating Smith's `L^{j+1-N}=Ls_j` factor (`sec07.tex:2248-2250`) gives exact lattice totals `β_N L^2(1-a)/(L-1)` (`d_C=4`), `β_N a L N` (`d_C=5`), and `β_N a L(1-a^{d_C-5})/(L^{d_C-5}-1)=O(β_N a)` for all `d_C>=6`; no critical log remains at `d_C=6`. This closes the qualitative note in report and corrects the literal `O(β_N)` reading in Smith `s07:rem:IB`: the order-zero residual starts at `w=7` (parity), while the actual order-one `w=6` term is `O(β_N a)` after `d_C<=5` subtraction; only unsubtracted low channels (`d_C=4`, raw `σ=2`) carry a critical `β_N` scale.
3. **Partial suppression:** multiply an unremoved channel by `a^θ`; raw `σ_eff=7-d_C-θ`. To obtain `σ_eff<2`: `θ>5` for `d_C=0`, `θ>1` for `d_C=4`, `θ>0` for `d_C=5`. Logarithmic gains `(log)^{-Q}` never change `σ`.
4. **Weight-loss `κ`:** replacing `s_j^{d_C-w}` by `s_j^{d_C-w-κ}` (floor `w_min>=c s_j^{-κ}`) gives raw exponent `σ(d_C,w,κ)=max(7-d_C+κ,7-w)` (with critical logs when `d_C=w+κ`). Worst post-subtraction (smallest unsubtracted `d=m+1`) requires `m>4+κ`, i.e. subtract `d_C<=5+κ`; for `w=7,d_C=6`, `σ=1+κ`, so `σ<2 iff κ<1`; `κ=1` critical, `κ>1` fails. Any finite log weight `(log)^Q` has `κ=0`.
5. **Consumer tolerance window:** raw bound `C a^{-σ}(log)^Q` corresponds to lattice `a^{2-σ}(log)^Q`; `(IB_γ)` with `γ=1+η` requires `γ>1`; hence `γ=3-σ`, `η=2-σ`. With weight loss `κ`: `σ=1+κ`, so `η<=1-κ`; the surviving window is `η∈(0,1-κ]`, nonempty iff `κ<1` (`(0,1]` at `κ=0`). The anchored Cauchy-Schwarz bound gives `γ_CS=-4` (from `|B_chi|~s_j^{-4}`, `||I_j||~β_N a s_j^{-2}`), five powers short of `γ>1`. Conditional chain unchanged: `(H-I1-ext)+(H-OPE-ext)⇒σ=1<2⇒(IB_γ,γ>1)⇒(FT1)⇒Ward/F3⇒scalar E1 (with E)⇒scalar Wightman reconstruction`; both hypotheses remain `OPEN` and are Smith's missing inputs.

---

## 4. Integration of report verified external findings (scope audit)

`QUOTE`/`ASSESSMENT` from `[internal archive]` and `external_research/HANDOFF.md`:
- **arhancanli/yang-mills-mass-gap** (created 2026-12-22, WIP, **no LICENSE → cite only; do not copy**): conditional reduction relative to OpenAI Nov 15 informal construction; threshold `0.058`, Lean step-a one-box threshold `1/46`, small box `2×4^3` SU(2) to `b<=0.91`; explicitly "mass gap NOT proved", internal AI referees only. Its obstructions (coupling non-uniformity, Higgs phase, `θ=π`, odd topological charge) are conditional finite-box claims, **not** inputs to `(I1)/(I2)` or Smith's OPE chain. No comparison of its `0.058` with our channel constants is mathematically meaningful.
- **da Silva Jr** Zenodo `25508176` (MIT): Lean 4 reduction to seed `D_ret(L)=2 log Z(L×(2L)^3)-log Z((2L)^4)<=0.058` for some even `L>=256`; seed `OPEN`, strong-coupling/conditional only, no 4D continuum proof. Same decimal `0.058` as arhancanli is a numerical coincidence across distinct criteria.
- **Shoal** `shoal/yang-mills-mass-gap` issues #8/#11 (closed): OpenAI October package (`yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0; Wightman QFT from Wilson lattice, **no unique infinite-volume limit and no mass gap**) and Alpoge-Sussman (`ethanwsussman/Yang--Mills-LLM-experiment`, **no licence, cite only, do not copy**; SU(2), subsequential, one observable, no mass gap) do not supply `(I1)`'s density floor or `(H-OPE-ext)`. OpenAI's own OPE is inside a different existence construction and its scope is not Smith's residual `R_ν` OPE.
- **Adjacent lower-dimensional/other results** (Goldstein-Guevara 3D abelian Higgs QED3 Apache-2.0; Francescato 3D SU(2) Hexagon CC-BY-4.0; rStation AI preprints no explicit licence; Smith Zenodo 24094979 CC-BY-4.0; One Cube Hexagon `2610.00341v7` CC-BY-4.0; v4 Preprints `10.20944/preprints202611.1282.v4` MIT repo; Misumi, Shen, Piazza-Shen, Nissim, Yi Yu Zenodo 25530047 no licence cite-only): none proves or refutes actual 4D pure Wilson `(I1')_varpi`, `(I2)`, `E`, or mass gap. report's `97 PASS / 0 FAIL` survey checks were not re-run as our own; we treat its metadata/triage as verified external survey and do not import any external estimate as a proof input.

---

## 5. Status table

| Item | Result | Label |
|---|---|---|
| Sharp `C_WPD(w)` for `F_l`-measurable `h`-independent weights | `C_WPD(w)=ess sup_ω w(ω)/p_j(ω)`; maximal `w^*=p_j`, `C=1`; every admissible `w<=C p_j` | `PROVED` (abstract) |
| Coarse/geometry `H⊂F_j` criterion | `C_opt=max_Z w_Z/min_{A⊂Z}p_j(A)`; event-wise coarse union domination insufficient | `PROVED` (abstract) |
| Floor criterion for arbitrary weights | exists `w>=b` with `C_WPD(w)<=C` iff `b<=C p_j` | `PROVED` (abstract) |
| Non-atomic/uniform floor | `w=0` a.e. on non-atomic part; `C>=c m` on `m` equal cells | `PROVED` / `COUNTEREXAMPLE` (abstract) |
| Sequential martingale classification | martingales `W_j=E[φ|F_j]`, `0<=φ<=C p_N`; envelope `C q_{j,N}`; `q<=p`; `p` strict supermartingale; `E[q]=κ_N` | `PROVED` (finite/abstract) |
| Martingale floor theorem | exists martingale `W_j>=b_j`, `W_N<=C p_N` iff `b_j<=C q_{j,N}` | `PROVED` (abstract) |
| Supermartingale floor theorem | exists supermartingale `W_j>=b_j`, `W_j<=C p_j` iff `b_j<=C p_j` (Snell envelope) | `PROVED` (abstract) |
| Adaptive bounded-monotone retention | `ρ(C)=C` (`C<=1/2`), `1-1/(4C)` (`C>=1/2`); `E[w_N]=ρ(C)^N` minimax; `C_req(N,c)` exact piecewise | `PROVED` / `COUNTEREXAMPLE` (abstract) |
| Actual Smith `varpi` history floor `w_geo=∏varpi(g_k)` | Fails asymptotically: `P(large-field cell)<=C exp[-(7/4)A0 t^{p0}]=o(varpi(g_k))`; necessary exponent `c_eff>=7A0/4`; any finite `c_eff` has `κ=0` log loss | `PROVED-CONDITIONAL` (Smith `sec06:158-166,603-612`); `COUNTEREXAMPLE` to literal floor; actual Wilson lower bound `OPEN` |
| Exact channel power | `σ(d_C,w)=7-min(d_C,w)`; closed forms; connected minimal subtraction `{4,5}` (with `d_C=0`: `{0,4,5}`); unremoved `d_C=4,5` give `σ=3,2` for every `w` | `PROVED` algebra/kinematics |
| Order-`m=1` parity `w=6` with `L^{j+1-N}` | `d_C=4`: `β_N L^2(1-a)/(L-1)` critical (`σ=2`); `d_C=5`: `β_N a L N` (`σ=1`+log); `d_C>=6`: `β_N a L(1-a^{d_C-5})/(L^{d_C-5}-1)=O(β_N a)` (`σ=1`, no log) | `PROVED` algebra |
| Partial suppression / weight-loss `κ` / window | `θ>5,1,0` for `d_C=0,4,5`; `σ=1+κ`; `κ<1`; subtract `d_C<=5+κ`; `η∈(0,1-κ]`; log losses harmless | `PROVED` algebra; chain `PROVED-CONDITIONAL` |
| External arhancanli/da Silva/Shoal/OAI/Alpoge scope | Conditional finite-box reductions / existence-only; no input to `(I1')_varpi`, `(H-OPE-ext)`, `(I2)`, `E`, mass gap | `QUOTE`/`ASSESSMENT`; all actual targets `OPEN` |
| Actual 4D Wilson `(I1)`, `(I1')_varpi`, `(I2)`, `E`, mass gap | Unchanged; no breakthrough breakthrough | `OPEN` |

---

## 6. Reproducibility

```
cd [redacted]/yang-mills
python3 [internal archive] > [internal archive] 2>&1
tail -5 [internal archive]
```
`checks.py` is pure Python 3 stdlib (`fractions`, `math`, `random`, `re`/text), deterministic (fixed random seed), read-only outside `[internal archive]`. It verifies:
- §0 source locators in Smith `sec05/06/07` (including `c_ϖ<2A0/(1+β0)`, `C exp[-2P_k/(1+β0)]≤varpi`, large-field probability bound, `s06:rem:UVL`, `s07:lem:parity-ward` factor `L^{j+1-N}`, `s07:rem:IB`, `s05:lem:low` `V_0=R,V_{1,2,3}=0`) and presence/labels of report, report/230/232/233/235, plus external threshold citations `0.058`/`D_ret`;
- §1 finite-partition exact checks of `C_WPD` (brute-force spike extrema), coarse `H` formula, maximal weight, floor criterion, non-atomic divergence, Model B coarse-union refinement counterexample;
- §2 exact nested-tower checks of `p` supermartingale, `q_{j,N}` martingale/maximality/`C=1`, terminal envelope enumeration over all `2^8` terminal extreme φ, exact `κ_N`, floor iff-theorems, Snell envelope, `ρ(C)` inequalities/extremizers/random feasible X, binomial identities and exact `C_req` brackets;
- §3 exact rational exponent comparisons for the `varpi` obstruction (`β0=1/7`, `7A0/4`, `cϖ` gap), numerical log/ratio tables marked NUMERICAL, `κ=0` log-loss check;
- §4 exact Fraction channel sums over `L∈{2,3,5,7,16}`, `N=1..8`, `w∈{4..9}`, `d_C∈{0,4..10}`, connected `d_C=0` covariance check, minimal-subtraction enumeration, partial-suppression thresholds, weight-loss `κ∈{0,1/4,...,2}` exact `L=16` sums and `σ=max(7-d+κ,7-w)`/threshold checks, exact order-`m=1` `w=6` sums;
- §5 consumer-window mapping `γ=3-σ`, `η=2-σ`, `κ<1` iff nonempty `(0,1-κ]`, anchored CS `γ=-4` gap 5, per-step IB exponent checks.

Run result: `TOTAL PASS 9484 FAIL 0` (see `checks.log`).

All analytic claims are limited to the abstract probability theorems, exact finite algebra, Smith-source-conditioned `varpi` obstruction, and explicitly conditional OPE chain; no actual 4D Wilson proof or mass-gap claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
