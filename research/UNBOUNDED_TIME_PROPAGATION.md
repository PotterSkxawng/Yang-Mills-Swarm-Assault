# Unbounded-time propagation for positive trace-class spectra: sparse Blaschke-convergent convergence sets suffice, with a convergence-set dichotomy and a floor-correction corollary

## Integrator card

- **Exact claims / labels.**
  1. **Theorem E1 (Unbounded-time propagation; `PROVED`, abstract positive trace-class spectra; exact analysis).** Fix `a>0` and a sequence of positive trace-class contractions `R_N` with excited eigenvalues `r_{N,j}∈(0,1]` and `L_N(t)=Σ_j r_{N,j}^t`. Assume `(U)_a`: `sup_N L_N(a)≤A<∞`. Let `S⊂(a,∞)` be **any unbounded** set (no density, positivity-density, or Blaschke condition). If `L_N(t)` converges in `R` for every `t∈S`, then `L_N(t)` converges in `R` for every `t>a`, with limit `≤A`, completely monotone and extendable to a bounded holomorphic function on `Re z>a`. The proof uses positivity plus atomicity/compactness of the spectra (a leading largest-differing eigenvalue dominates differences of counting measures), not Blaschke uniqueness.
  2. **Corollary 2 (Dichotomy; `PROVED`).** Under `(U)_a`, the convergence set `{t>a: L_N(t) converges}` is either bounded above or equal to all of `(a,∞)`. In particular, if `(U)` holds at every `a>0`, convergence on **any** unbounded set of times suffices for full `(CTL)`; integer-time convergence `(I)` in `(CTL)⇔(U)+(I)` may be replaced by convergence on any unbounded set.
  3. **Sharpness of the sparse regime (`PROVED` + exact rational tables).** Exact rational Blaschke sums classify sparse sets `S={1+λ_k}`: `{1+k^2}` and `{1+2^k}` are unbounded and Blaschke-convergent (finite Blaschke sum), hence were not covered by the inherited Blaschke-divergent theorem and are now covered by Theorem E1; `{1+1/k}` is Blaschke-divergent (covered by the inherited theorem); bounded `{1+1/k^2}` remains an explicitly `OPEN` bounded Blaschke-convergent class; finite sets remain non-test sets, certified by exact PTE/Thue-Morse rational counting spectra agreeing at `t=1,…,m−1` and differing at `t=m`.
  4. **Corollary 3 (Floor-correction corollary; `PROVED-CONDITIONAL`, abstract/floor-local).** If traces are floor-local at `s_N=T_N/N→s`, `(U)_a` holds for some `a<s`, and `L_N(t)` converges on an unbounded `S⊂(s,∞)`, then `L_N` converges on `(a,∞)` and hence on a left neighborhood `(s−ε,s]` of `s`; the inherited monotone floor-time correction lemma gives `L_N(s_N)→L(s)` without any uniform derivative/Lipschitz bound.
  5. **Boundary at `t=a` (`PROVED`/`COUNTEREXAMPLE`, exact algebraic endpoint family).** `(U)_a` plus convergence at all integers does not force convergence at `t=a`: with `a=3/4`, `M_N=c_N⌊2^{3N/2}⌋` (`c_N=1` even, `2` odd), `L_N(t)=M_N 4^{-tN}` satisfies `sup_N L_N(3/4)≤2`, `L_N(k)→0` for every integer `k≥1`, yet `L_N(3/4)=1` on even `N` and `→2` on odd `N`.
- **Scope.** Abstract positive trace-class/positive-spectrum statements and exact finite rational/floor arithmetic. Nothing here is an actual 4D `SU(2)` Wilson proof, estimate, or counterexample. Actual 4D `SU(2)` Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap and Clay remain **`OPEN`**; the Wilson input `(U)_{(0,1)}` is not supplied.
- **Constants.** `c=1/8192=2^{-13}`; exact rational bracket for `delta=e^c−1` inside the 17-digit rounding interval `(1.2207776338377107e−4, 1.2207776338377108e−4)` (Taylor bracket width `<10^{-70}` at 40 terms); `log 2 > 0.693 > c`; Blaschke sums bounded by `<2` (`{1+k^2}`, `{1+1/k^2}`) and `<1` (`{1+2^k}`), with exact divergence lower bound `b_k≥1/(2k)` for `{1+k}` and `{1+1/k}`.
- **Files.** `CLAIM.md`; `REPORT.md` (this note); `checks.py` (pure Python 3 stdlib, deterministic, no file reads, no network); `checks.log` (`SUMMARY: PASS=1569 FAIL=0`). Reproduce from this directory: `python3 checks.py > checks.log`.
- **One-line public summary.** Positivity and atomicity sharpen the principal-box propagation theorem: uniform tightness at one time plus convergence on any unbounded set of times forces convergence at every larger time, resolving sparse Blaschke-convergent test sets and bounding the convergence set, with exact rational tables and a floor-correction corollary.
- **Opening exploited → result → ledger status change.** Opening: the explicit open leaf in earlier report Theorem T1(a) ("sparse infinite Blaschke-convergent sets are left OPEN"), earlier report Theorem 2 (`(U)`+integer times), earlier report Theorem 1 (`(CTL)⇔(U)+(V)⇔(U)+(I)`), earlier report synthesis (`(U)_{(0,1)}` is the unique missing Wilson input), earlier report Lemma 3 (floor-time correction), earlier report route audit. Result: Theorem E1, the convergence-set dichotomy, exact rational sparse-set classification and finite-set sharpness tables, endpoint sharpness, and the floor-correction corollary. Ledger change: **C02-L1** propagation open leaf closed for all unbounded sparse time sets (`PROVED` abstract positive-spectrum scope; `(CTL)⇔(U)+(any unbounded convergence set)`); **C02-L5** residual floor-correction continuity gains a conditional criterion replacing derivative bounds by `(U)_a` + unbounded-time convergence; **C02-L8** consumer time-set criteria sharpened with no constant change; actual-Wilson targets remain `OPEN`.

---

## 1. Setting and inherited facts

For each `N`, let `R_N` be a positive trace-class contraction with simple top eigenvalue `1`; let `1>r_{N,1}≥r_{N,2}≥…≥0` be the remaining eigenvalues counted with multiplicity, `E_{N,j}=−log r_{N,j}≥0`, and

\[
L_N(t)=\sum_{j\ge1}e^{-tE_{N,j}}=\sum_{j\ge1}r_{N,j}^{t},\qquad t>0.
\]

This is the trace-class/Laplace dictionary used for principal-box excited traces (earlier report Theorem 1, earlier report §1). Define `(U)_a`: `sup_N L_N(a)≤A<∞`; `(I)`: convergence of `L_N(m)` for all integers `m≥1`; `(V)`: convergence of `(L_N(t_j))` for every sequence `t_j→t>0`; `(CTL)`: convergence of `L_N(t)` in `R` for every `t>0`.

Inherited:
- **earlier report Theorem 1 (`PROVED`):** `(CTL) ⇔ (U)+(V) ⇔ (U)+(I)` for positive trace-class spectra.
- **earlier report Theorem 2 (`PROVED`, Müntz-Laplace):** `sup_N L_N(t_0)<∞` and convergence at every integer `k>t_0` implies convergence for all `t>t_0`.
- **earlier report Theorem T1(a) (`PROVED`):** `sup_N L_N(a)≤A` and convergence on `S⊂(a,∞)` with divergent Blaschke sum `Σ_{s∈S}(s−a)/(1+(s−a)^2)=∞` implies locally uniform convergence of `F_N(z)=Σ_j e^{-zE_{N,j}}` on `Re z>a`. T1(a)'s scope note explicitly leaves sparse infinite Blaschke-convergent sets `OPEN`.
- **earlier report Theorem T1(b) (`COUNTEREXAMPLE`, finite sets):** for every finite `F⊂Q_{>0}` there are two distinct finite positive rational counting spectra with equal traces at every `t∈F` and different traces elsewhere; alternating them satisfies `(U*)` at every `t>0`.
- **earlier report Lemma 3 (`PROVED`):** if finite nonincreasing `L_N(t)` converge for all fixed `t` in a left neighborhood `(s−ε,s]` to a finite left-continuous `L`, then `L_N(s_N)→L(s)` for any `s_N≤s`, `s_N→s`.

---

## 2. Main theorem: any unbounded convergence set suffices

### Theorem E1 (Unbounded-time propagation; `PROVED`)

Fix `a>0`, suppose `sup_N L_N(a)≤A<∞`, and let `S⊂(a,∞)` be unbounded. If `L_N(s)` converges in `R` for every `s∈S`, then `L_N(t)` converges in `R` for every `t>a`. The limit `L(t)` is finite with `L(t)≤A`, completely monotone, and agrees on `(a,∞)` with the Laplace transform of a positive measure `ν` on `[0,1]` via `L(t)=∫r^{t−a}dν(r)`.

**Proof.** Put `μ_N=Σ_j δ_{r_{N,j}}` (counting measure on `[0,1]`, including zero eigenvalues if any; they contribute `0` for `t>0`) and `ν_N(dr)=r^a μ_N(dr)`. Then `ν_N` are finite positive measures on `[0,1]` of total mass `∫dν_N=L_N(a)≤A`, and for `t>a`

\[
L_N(t)=\int_{[0,1]} r^{t-a}\,d\nu_N(r).
\]

By Prokhorov/Banach-Alaoglu, every subsequence of `(ν_N)` has a further weakly convergent subsequence `ν_{N_k}⇀ν`. We record two properties of any such limit `ν`.

**(i) Atomicity with integer multiplicities on `(0,1]`.** For every `ε>0`, `μ_N([ε,1])≤L_N(a)/ε^a≤A/ε^a`; since `μ_N([ε,1])∈Z_{≥0}`, it is bounded by `⌊A/ε^a⌋` uniformly in `N`. A weak limit on the compact interval `[ε,1]` of counting measures with at most `M` unit atoms is a finite sum of at most `M` unit atoms (extract convergent subsequences of the atom positions). A diagonal argument over `ε=1/m` shows that `ν|_{(0,1]}` is a counting measure with finitely many atoms of `ν` in `[ε,1]` for every `ε>0`; `ν` may additionally carry mass at `0` which never contributes to `∫r^{t−a}dν` for `t>a`.

**(ii) For every `s∈S`, `∫r^{s−a}dν=d_s:=lim_N L_N(s)`.** The function `r↦r^{s−a}` is continuous on `[0,1]` with value `0` at `r=0`, and weak convergence gives `∫r^{s−a}dν_N→∫r^{s−a}dν`.

Suppose now `ν` and `ν'` are weak limits along two subsequences. Let `σ=ν−ν'` restricted to `(0,1]`. If `σ≠0`, choose `r_0>0` with `σ({r_0})≠0`. By (i), `ν` and `ν'` have only finitely many atoms in `[r_0/2,1]`; hence the support of `σ` in `[r_0/2,1]` is finite and nonempty, and its maximum `r*` is attained (`r*≥r_0>0`). Let `m=σ({r*})∈Z\{0}`. All other atoms of `σ` lie in `[0,r_0/2]` or in a finite set below `r*`; let `r_2<r*` be an upper bound for those atoms (e.g., the larger of `r_0/2` and the largest atom of `σ` below `r*`; if none, take `r_2=r_0/2`). Since `(r_0/2)<r*`, indeed `r_2<r*`. For `t>a`,

\[
H(t):=\int r^{t-a}d\sigma(r)=m\,(r*)^{t-a}+\int_{r<r*}r^{t-a}d\sigma(r).
\]

Both `ν` and `ν'` have total mass `≤A`; therefore the second term is bounded in absolute value by `2A (r_2)^{t-a}`. Hence

\[
H(t)=(r*)^{t-a}\bigl(m+o(1)\bigr),\qquad t\to\infty,\ t\in\mathbb R.
\]

Thus `H(t)` has the sign of `m≠0` for all sufficiently large `t`, and can vanish at most on a bounded set of `t`. But by (ii), `H(s)=0` for every `s∈S`, an unbounded set: contradiction. Hence `σ=0`, i.e. all weak subsequential limits of `(ν_N)` coincide on `(0,1]`.

Consequently `∫r^{t−a}dν_N=L_N(t)` converges as `N→∞` for every `t>a` (a bounded sequence whose every subsequence has a further subsequence with the same limit). The bound `L(t)≤A` follows from `r^{t−a}≤1`; absolute convergence on `Re z>a` and complete monotonicity come from boundedness of `r^{z−a}` for `Re z>a`. ∎

**Remark (why Blaschke-density is not needed).** A difference of two bounded holomorphic functions can vanish on an arbitrary Blaschke-convergent set; but a difference of two Laplace transforms of positive atomic spectra is a Dirichlet series with a **largest eigenvalue of nonzero coefficient** (possibly after cancellation of finitely many top eigenvalues), which dominates as `t→∞` on the real axis. Positivity/atomicity therefore excludes zeros at unbounded positive times. This is the exact point where the abstract bounded-holomorphic obstruction fails for positive trace-class spectra.

### Corollary 2 (Dichotomy and sharpened `(CTL)` criteria; `PROVED`)

1. Under `(U)_a`, the convergence set `T_a={t>a: L_N(t) converges}` is either bounded above or equal to `(a,∞)`.
2. If `(U)` holds at every `a>0` and `L_N` converges on **any** unbounded `S⊂(0,∞)` (e.g., integers, `S={2^k}`, `S={k^2}`, `S={k!}`, any nonempty arithmetic progression), then `(CTL)` holds for all `t>0`.
3. In particular, in `(CTL)⇔(U)+(I)` the integer-time condition `(I)` may be replaced by convergence on any unbounded time set. The sharp finite-time barrier (earlier report T1(b)) persists because finite sets are bounded; the obstruction is boundedness, not slow Blaschke growth.

**Proof.** (1) is the contrapositive of E1. For (2), fix any `t>0` and choose `a∈(0,t)`; `(U)_a` holds and `S∩(a,∞)` is unbounded, so E1 gives convergence at `t`. (3) is immediate. ∎

### Corollary 3 (Floor-corrected trace; `PROVED-CONDITIONAL`, floor-local)

Let `s>0`, `T_N=⌊Ns⌋`, `s_N=T_N/N→s`, and suppose the family `L_N^{(s)}` is floor-local (depends on `s` only through `s_N`). If `(U)_a` holds for some `a<s` and `L_N^{(s)}(t)` converges on an unbounded `S⊂(s,∞)`, then `L_N^{(s)}` converges on all of `(a,∞)`, hence on a left neighborhood `(s−ε,s]` (`ε<s−a`); if the limit is finite, earlier report Lemma 3 gives `L_N^{(s)}(s_N)→L^{(s)}(s)`. No uniform derivative, Lipschitz, or Schatten bound is needed for the floor shift; the remaining actual-Wilson gap is `(U)_a` and convergence on an unbounded time set.

---

## 3. Exact rational classification of sparse time sets (`checks.py` S1-S3)

Take `a=1` and `S={1+λ_k}`. The Blaschke terms are `b_k=λ_k/(1+λ_k^2)`. `checks.py` verifies every inequality in exact rational arithmetic (integers/Fractions).

| `S` (`a=1`) | `λ_k` | Blaschke terms `b_k` | Blaschke sum | earlier report T1(a) | Theorem E1 | Status |
|---|---|---|---|---|---|---|
| `N_{≥2}` | `k` | `k/(1+k^2) ≥ 1/(2k)` | diverges (`~(1/2)ln M`) | yes | yes (unbounded) | test set |
| `{1+k^2}` | `k^2` | `k^2/(1+k^4) ≤ 1/k^2` | converges, `<2` (`tail≤1/M`) | **no** | **yes** | **newly closed OPEN leaf** |
| `{1+2^k}` | `2^k` | `2^k/(1+4^k) ≤ 2^{-k}` | converges, `<1` (`tail≤2^{-M}`) | **no** | **yes** | **newly closed OPEN leaf** |
| `{1+1/k}` | `1/k` | `k/(k^2+1) ≥ 1/(2k)` | diverges | yes (accumulates at boundary `a`) | bounded, no | test set via T1(a) |
| `{1+1/k^2}` | `1/k^2` | `k^2/(k^4+1) ≤ 1/k^2` | converges, `<2` | no | bounded, no | **OPEN** (bounded Blaschke-convergent) |
| finite `F` | - | finite sum | finite | no | bounded, no | NOT a test set (T1(b), PTE below) |

Exact partial sums recorded in `checks.log`: `{1+k^2}` partial through `k=20` is `1.079757…`, exact tail `≤1/20`; `{1+2^k}` partial through `k=60` is `0.883093…`, tail `≤2^{-60}`; `{1+1/k}` partials at `M=1,2,4,8,16,32,64` are `0.5, 0.9, 1.4353, 2.0528, 2.7107, 3.3871, 4.0721`.

### Finite-set sharpness: exact PTE / Thue-Morse counting spectra (`checks.py` S1, S3)

For `m=2,…,6`, let `A_m,B_m` be the even/odd binary popcount classes in `{0,…,2^m−1}` and `x_j=(j+1)/(2^m+1)`; each `x_j` is one atom (unit multiplicity). Exact `Fraction` power sums give `Σ_{j∈A_m}x_j^k=Σ_{j∈B_m}x_j^k` for `k=0,1,…,m−1` and a nonzero difference at `k=m`:

| `m` | denominator `2^m+1` | diff at `k=m` | largest differing `r*` (mult) | exact dominance threshold `T` | equality integer times `<T` |
|---:|---:|---|---:|---:|---|
| 2 | 5 | `4/25` | `4/5` (+1) | 4 | `{1}` |
| 3 | 9 | `−16/243` | `8/9` (−1) | 15 | `{1,2}` |
| 4 | 17 | `1536/83521` | `16/17` (+1) | 42 | `{1,2,3}` |
| 5 | 33 | `−40960/13045131` | `32/33` (−1) | 109 | `{1,2,3,4}` |
| 6 | 65 | `4718592/15083778125` | `64/65` (+1) | 264 | `{1,2,3,4,5}` |

The PTE(4,3) witness `r_A={1,5,8,12}/13`, `r_B={2,3,10,11}/13` has common traces `2, 18/13, 14/13` at `t=1,2,3`, exact difference `720/28561` at `t=4`, largest differing `r*=12/13` (+1), and is dominated for every integer `t≥23` (exact rational bound `C(r_2/r*)^T<|m|` with `r_2=11/13`, `C=7`, `|m|=1`, `T=23`). This certifies quantitatively that non-identical finitely supported counting spectra can agree at only finitely many positive times (here exactly the predicted `m−1` integers), while agreeing traces at `t=1..m−1` prevents finite-set testing.

### Endpoint sharpness at `t=a` (`checks.py` S4)

Take `a=3/4`, `c_N=1` for even `N` and `2` for odd `N`, `M_N=c_N⌊2^{3N/2}⌋` (`⌊2^{3N/2}⌋=isqrt(2^{3N})`, exact integer), and `L_N(t)=M_N 4^{-tN}` (one level at energy `E_N=(t`-independent) `=N log 4`, multiplicity `M_N`; finite-multiplicity counting spectrum). Then:
- `L_N(3/4)=M_N/2^{3N/2}`: for even `N`, `3N/2∈Z` and `M_N=2^{3N/2}`, so `L_N(3/4)=1`; for odd `N`, `L_N(3/4)^2=4·isqrt(2^{3N})^2/2^{3N}∈(3,4)` for `N≥3` and tends to `4`, so `L_N(3/4)→2`. Thus `sup_N L_N(3/4)≤2` (`(U)_{3/4}`) but `L_N(3/4)` has no limit.
- For every fixed integer `t≥1`, `L_N(t)^2=M_N^2/16^{tN}≤4·2^{(3-4t)N}=4·2^{-(4t-1)N}→0`, so `L_N(t)→0` on the unbounded set `S=N_{≥1}`.

This is the sharp boundary of Theorem E1: convergence on unbounded `S⊂(a,∞)` gives all `t>a`, not `t=a`.

---

## 4. Ledger movement, consumers, and remaining OPEN items

| Item | Before | After | Evidence | Scope |
|---|---|---|---|---|
| C02-L1 propagation / sparse time sets | earlier report T1(a): Blaschke-divergent `S` suffices; sparse infinite Blaschke-convergent `S` explicitly OPEN | **`PROVED`**: any unbounded `S` suffices under `(U)_a`; convergence set above `a` is bounded or all of `(a,∞)`; `{1+k^2}`, `{1+2^k}` newly resolved positively; bounded `{1+1/k^2}` and boundary `t=a` explicit sharp limits | Theorem E1, Corollaries 2, §3 tables, S1-S4 | abstract positive trace-class spectra; **actual 4D SU(2) Wilson `(CTL)_s` remains OPEN** |
| C02-L1 `(CTL)⇔(U)+(I)` | integer-time convergence `(I)` | `(I)` replaceable by convergence on any unbounded set (in particular super-sparse `{2^k}`) | Corollary 2 | abstract; Wilson input `(U)_{(0,1)}` still missing |
| C02-L5 residual floor correction | needs left-neighborhood convergence; earlier report Cor. 2 used a uniform derivative/Lipschitz bound | **`PROVED-CONDITIONAL`**: `(U)_a` (`a<s`) + convergence on unbounded `S⊂(s,∞)` ⇒ left-neighborhood convergence ⇒ `L_N(s_N)→L(s)`; no derivative bound | Corollary 3, S5 | floor-local abstract traces; actual-Wilson floor smoothing still OPEN |
| C02-L8 consumer time criteria | converge on integers/Blaschke-divergent sets | any unbounded set suffices; no consumer constant changes (`c,δ,a_*,2/137` unchanged) | Corollary 2 | conditional bridge |
| Actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E` | OPEN | **OPEN** unchanged | throughout | no actual-Wilson theorem/estimate/counterexample |

**Remaining OPEN.**
1. Bounded infinite Blaschke-convergent time sets `S⊂(a,∞)` (e.g., `S={1+1/k^2}` accumulating at boundary `a`) remain OPEN: Theorem E1 needs unboundedness, earlier report T1(a) needs divergent Blaschke sum, and finite-set counterexamples do not apply.
2. Convergence at the boundary time `t=a` is not decided by `(U)_a` plus unbounded-time convergence (exact endpoint counterexample above).
3. For actual 4D `SU(2)` Wilson the single missing input remains uniform tightness `(U)_{(0,1)}` (and, for all `s`, the uniform floor/smoothing control across scales); no actual-Wilson time-set test can substitute for `(U)`.

**Consumers.** Principal-box campaign (C02-L1/L5/L8): use `(U)_a` + convergence on any unbounded set (e.g., integers or `{2^k}`) as equivalent sufficient propagation data on `(a,∞)`; for floor-corrected `s_N`, `(U)_a` with `a<s` plus unbounded-time convergence above `s` automatically provides the left-neighborhood hypothesis. Finite-time-only computations still cannot certify `(CTL)` outside a bounded set of sampled times (now because they are bounded, not because of Blaschke density).

---

## 5. Reproducibility

Pure Python 3 stdlib only (`fractions`, `math`, `sys`); deterministic; no file reads, no network. Run from this directory:

```
python3 checks.py > checks.log
```

`checks.log` reports `SUMMARY: PASS=1569 FAIL=0`. Sections: S0 inherited constants and exact rational `delta`/`log2` brackets; S1 PTE/Thue-Morse rational counting spectra (`m=2..6`, PTE(4,3)); S2 exact Blaschke-sum classification bounds for six sparse time-set families; S3 exact largest-differing-eigenvalue dominance thresholds and equality times; S4 exact `isqrt` endpoint family at `a=3/4`; S5 floor-incompatibility witness `s=7/10, L=3, N_0=2` (`T_2=1, T_6=4≠3`) and floor-defect identity. No external data; internal credits: earlier report Theorem 1, earlier report Theorem 2, earlier report Theorems T1-T5, earlier report synthesis, earlier report Lemma 3 and Theorem 2, earlier report route audit. All new mathematical claims are `PROVED` in the abstract positive trace-class scope, with actual 4D SU(2) Wilson kept `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
