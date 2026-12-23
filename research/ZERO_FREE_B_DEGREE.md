# report - Opening 6 (B3 Breach-Constructive/Adversarial): the sharp zero-free → B° degree law for analytic Perron-Frobenius families

**Slot:** report · **Opening 6:** Zero-free to B-degree criterion (`R5`, report) · **Role:** B3 Breach-Constructive/Adversarial
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every non-actual-Wilson toy is labelled as such; no actual 4D SU(2) Wilson theorem is claimed.

---

## 0. Verdict at a glance

Let `c := 1/8192 = 1.220703125×10^{-4}`, `δ := e^c − 1 = 1.220777633836878×10^{-4}`, and
`a_* := log(1/δ) = 9.0108523115021573060907973896759…` (70-digit value in `checks.log` A3). In the principal scaling of `BTUN_SUFFICIENT.md`, `X_N(s) = log Tr R_{N,s}^{Ns} = log(1 + Σ_{j≥1} e^{-sE_j})` and `(B°)` at `s=1` is `log Tr R^N ≤ c ⇔ Σ_{j≥1} ρ_j^N ≤ δ`, where `ρ_j = λ_j/λ0`. Put `A_N := −N log(λ1/λ0)` (the candidate criterion quantity) and `S_N := −log Σ_{j≥1} ρ_j^N` (the exact excited-trace exponent). Then `(B°) ⇔ S_N ≥ a_*`.

1. **Two-state exact classification (`PROVED`).** For an analytic two-state Perron-Frobenius family with eigenvalues `λ0=1, λ1≥0` (in particular a symmetric positive-semidefinite transfer matrix), `Tr T^N = 1 + λ1^N` and
   `(B°) ⇔ A_N ≥ a_*` **exactly** (no `ε` loss). Hence `−N log(λ1/λ0) ≥ a_*+ε` is sufficient with strict margin and is necessary with `ε=0`. In the two-state class no counterexample to the criterion exists.

2. **Necessity fails for PF without positive semidefiniteness (`COUNTEREXAMPLE`, analytic symmetric strictly-positive primitive 2×2 family).** `T(r) = ½[[1−r,1+r],[1+r,1−r]]` (`0<r<1`) is symmetric, entrywise strictly positive, primitive (`T²>0`) with simple Perron eigenvalue `1` and `λ1 = −r`. `Z_N = 1+(−r)^N`; for odd `N`, `Z_N = 1−r^N ∈(0,1)` gives `X_N<0 ≤ c` (`(B°)` holds), while `A_N = −N log r` is arbitrarily small (`<a_*`). Thus a PF hypothesis alone does not justify the criterion; one needs `λ1≥0` (equivalently positive semidefiniteness of the transfer operator) or restriction to even `N`. The physical Wilson/Osterwalder-Seiler transfer operator is positive self-adjoint, so the PSD hypothesis is the relevant one.

3. **Multi-state sharp degree law (`PROVED`, optimal).** For a `d`-state analytic PF family with `1=λ0>λ1≥…≥λ_{d−1}≥0`, put `E_N=Σ_{j=1}^{d−1}λ_j^N`; then `λ1^N ≤ E_N ≤ (d−1)λ1^N`, so
   `A_N − log(d−1) ≤ S_N ≤ A_N`.
   Consequently:
   - `(B°) ⇔ S_N ≥ a_*` (exact);
   - `A_N ≥ a_*` is **necessary**;
   - `A_N ≥ a_* + log(d−1) + ε` is **sufficient**;
   - the shift `log(d−1)` is **sharp**: the symmetric positive matrix `T = rI + (1−r)Π`, `Π = uu^T/d` (`u=(1,…,1)`), has eigenvalues `1` and `r` with multiplicity `d−1`, is analytic whenever `r(β)` is, and gives `Tr T^N = 1+(d−1)r^N`. Taking `r_N = e^{-(a_*+ε)/N}` gives `A_N = a_*+ε` and `(B°)` fails whenever `0≤ε<log(d−1)`. For every `ε>0`, `d = floor(e^ε)+2` produces a fixed-degree analytic PF PSD family with `A_N = a_*+ε` yet `(B°)` failing. Thus the proposed bound `−N log(λ1/λ0) ≥ a_*+ε` is **false without a uniform degree bound** and becomes true for all `ε>0` only if one adds `log(d−1)` (the `B`-degree correction) or an effective-multiplicity/tail bound (item 4).

4. **Trace-class / infinite-dimensional form (`PROVED`).** For nonnegative eigenvalues with finite trace, let `m_N := #{j≥1 : ρ_j ≥ ρ1/e}`. Splitting at `e^{-1}ρ1` gives `E_N ≤ m_N ρ1^N + e^{-(N−1)}ρ1^{N−1} Tr_exc(T)` for `N≥1`, so `A_N − S_N ≤ log m_N + o(1)` (`N→∞`, fixed trace and `ρ1≤1`); hence `S_N ≥ A_N − log m_N − η_N` with `η_N = log(1 + e^{-(N−1)}Tr_exc(T)/(m_N ρ1)) = O(e^{-N})`. The single-eigenvalue criterion must therefore be paired with `m_N≤M`, giving the `log M` degree shift; with `d=N`-growing spectral multiplicity it cannot hold for any fixed `ε>0`.

5. **Zero-free strips cannot substitute for the gap-versus-volume bound (`PROVED` toy/`COUNTEREXAMPLE` to every zero-free-only implication; strengthens report/333).** Along **any** prescribed tuning `β_N→∞` (in particular the actual asymptotic-freedom rate `β_N ≍ c_G N log L`, `L=13`), and for any prescribed positive sequence `A_N`, set
   `r_N(β) = exp(−(A_N/N) e^{β_N−β})`, `T_N(β) = ½[[1+r_N,1−r_N],[1−r_N,1+r_N]]`.
   Then `T_N(β)` is entire in `β`, symmetric positive semidefinite and entrywise strictly positive on `R`, with simple Perron root `1`; `Z_N(β)=1+exp(−A_N e^{−(β−β_N)})` has zeros exactly at `β = β_N − log((2k+1)π/A_N) ± iπ/2` (`k≥0`), hence maximal zero-free horizontal strip `|Im β|<π/2` for every `N`, and uniform complex-strip spectral gap on every compact substrip (and on compact real `β` along the tuning when `e^{β_N}/N→∞`, as for AF). Yet at `β_N`, `X_N = log(1+e^{−A_N})`: choosing `A_N=a_*+ε` passes `(B°)`, choosing `A_N=1` fails (`X=0.31326=2566.24/8192`), with identical `β_N` history and strip width `π/2>δ^*=0.583568`. Thus the criterion is independent of any zero-free/analytic/PF/AF-running hypothesis.

6. **Even an arbitrary zero-free strip width is insufficient without the fixed-`β` gap hypothesis (`PROVED` toy/`COUNTEREXAMPLE`).** With `r_N(β)=exp(−(A/N)cosh(κ_N(β−β_N)))`, `κ_N=1/N`, the same `2×2` construction is analytic, symmetric PSD, strictly positive on `R`, has `A_N=A` and `X_N=log(1+e^{−A})` at tuning, and zeros only on `|Im β|=πN/2`; its maximal zero-free strip width `πN/2→∞` exceeds any fixed width. Caveat: on fixed real `β`, `1−r_N(β)→0` (compact-strip uniform gap fails), so this isolates the exact role of the compact-strip gap hypothesis; together with item 5, no purely zero-free hypothesis (fixed or growing strip) supplies the quantitative criterion.

7. **Evaluation along actual Wilson tuning (`OPEN` at weak coupling; exact conditional at strong coupling).**
   - **Finite-box necessity (`PROVED` algebra; `PROVED-CONDITIONAL` for Wilson).** At every box where `(B°)` holds for the actual reflection-positive transfer operator, `A_N ≥ a_*` necessarily. In particular, in the audited v4/star/polymer window `β_W ≤ 0.3626` at the fixed principal box `T_* = 1012` (conditional on the star-chain audit, `PROVED-CONDITIONAL`), `(B°)` implies `−T_* log(λ1/λ0) ≥ a_* = 9.0108523`. This is the only regime where actual-Wilson input to the criterion is currently available.
   - **Weak-coupling / free branch fails (`PROVED` in free model; `PROOF SKETCH WITH GAPS` for Wilson reduction).** Free transverse gluons on the principal torus give `X_free = 6 Σ_{n∈Z³\{0}} −log(1−e^{−π|n|}) = 2.9541078` (`2.42×10^4` times `c`), lowest shell `6[−log(1−e^{−π})]=0.26505266 > c`, and single-mode `sE1=π=3.14159 < a_*`; so both the trace bound and the single-gap criterion fail at the perturbative weak-box end.
   - **Actual AF tuning (`OPEN`).** Under `(P)_s`, `A_N^{(N,s)} = −N log r_1(N,s)` converges to the physical lowest excitation energy `E_1(s)` at box `s`; the criterion becomes `sE_1(s) ≥ a_*+ε` (a finite-volume gap lower bound at one box) and is strictly weaker than exact `(B°)` which needs `z(s)+φ(s)≤δ`. Proving it uniformly is equivalent to the unresolved one-box gap/thermal-trace input; the AF running bounds `β_N(h)≈c_GN log L` plus positivity do not force it (item 5; `AF_UNIFORM` Prop. 3.1). A mass gap `m>0` would give it at large `s`, but that is the target hypothesis (circular). Actual 4D SU(2) Wilson `A_N ≥ a_*+ε` uniformly along tuning is **OPEN**.
   - **Single-link Bessel surrogate (`NUMERICAL`, not an actual Wilson bound).** Evaluating the one-link/one-plaquette character ratio `R(β)=I_2/I_1` at `β_N=c_GN log L`, `c_G=11/(3π²)`, `L=13`, gives `A_surr(N)=−N log R(β_N) → 3/(2c_G log L)=9π²/(22 log 13)=1.5741307 < a_*` (values `1.7621, 1.6579, 1.6019, 1.5824` at `N=4,10,30,100`; `checks.log` G2). This perturbative surrogate misses the criterion by `7.437` in `A` (about `e^{7.437}=1699×` in exponent), consistent with the exact open status of the interacting gap.

8. **Bottom line / no overclaim.** The zero-free→`B°` criterion is completely classified in the two-state and finite multi-state analytic PSD PF classes: exact in degree 2, shifted by the sharp degree term `log(d−1)` in degree `d`, and exact via `S_N` in trace class. It is refuted for non-PSD PF matrices (positive entries alone) and for unbounded-degree families, and it is not implied by zero-free strips or AF running. For actual 4D SU(2) Wilson it is only conditionally known to be necessary in the strong-coupling window; at weak coupling the uniform bound is `OPEN` and would amount to a one-box finite-volume gap lower bound. No Clay/mass-gap claim is made.

---

## 1. Setup and exact identities

Fix a finite spatial torus and a normalized positive self-adjoint transfer operator `T(β)` (Wilson/Osterwalder-Seiler setting), with simple Perron eigenvalue `λ0(β)>0` and spectrum `λ0 ≥ λ1 ≥ λ2 ≥ … ≥ 0`. Normalize `ρ_j := λ_j/λ0 ∈[0,1]` (`ρ0=1`). With `N` time steps and `s>0`, the principal-box trace is
`X_N(s;β) = log Tr R_{N,s}^{Ns} = log(1 + Σ_{j≥1} e^{−sE_j}),  E_j := −N log ρ_j` (`BTUN_SUFFICIENT` (0.1)). The threshold `c=1/8192` gives `δ=e^c−1`, `a_*=log(1/δ)`. At `s=1`, define `E_N:=Σ_{j≥1}ρ_j^N`; then `X_N=log(1+E_N)` and
`X_N ≤ c ⇔ E_N ≤ δ ⇔ S_N := −log E_N ≥ a_*`. (`S_N=+∞` if `E_N=0`.) Also `A_N := E_1 = −N log ρ1`. All formulas extend with `s≠1` by replacing `(ρ_j^N)` with `(ρ_j^{Ns})` and `A_N` with `sA_N`; the report uses `s=1` unless stated, matching the opening target `−N log(λ1/λ0) ≥ a_*+ε`.

**Lemma 1.1 (`PROVED`, exact basic inequalities).** If all `ρ_j≥0`, then `ρ1^N ≤ E_N`, hence `S_N ≤ A_N`; if additionally `ρ_j≤ρ1` for all `j` and there are at most `d−1` excited eigenvalues, `E_N ≤ (d−1)ρ1^N`, hence `S_N ≥ A_N − log(d−1)`. Therefore `(B°) ⇒ A_N ≥ a_*` and `A_N ≥ a_*+log(d−1) ⇒ (B°)`.

*Proof.* Immediate from termwise nonnegativity and counting. ∎ (`checks.log` A4, D1-D4, E1-E3.)

---

## 2. Two-state classification and the non-PSD counterexample

**Theorem 2.1 (`PROVED`, exact two-state criterion).** Let `T(β)` be an analytic `2×2` family, symmetric PSD with simple Perron eigenvalue `λ0=1` and second eigenvalue `λ1(β)∈[0,1)` for real `β`. Then `Z_N(β)=Tr T(β)^N = 1+λ1(β)^N`, and along any tuning `β_N`,
`X_N(β_N) ≤ c ⇔ −N log(λ1(β_N)/λ0(β_N)) ≥ a_*`.
Equivalently, for every `ε>0`, `A_N ≥ a_*+ε` implies `X_N ≤ log(1+e^{−a_*−ε}) < c`, and `A_N = a_*` gives `X_N=c`. There is no gap between necessity and sufficiency up to the endpoint `ε=0`.

*Proof.* `E_N=ρ1^N=e^{−A_N}`; use `log(1+E_N)≤c ⇔ E_N≤δ`. ∎ (`checks.log` B1-B3.)

**Counterexample 2.2 (`COUNTEREXAMPLE` to necessity without PSD; analytic symmetric strictly-positive primitive PF family).** For `0<r<1`, set
`T(r) = ½ [[1−r, 1+r],[1+r, 1−r]]`.
Then `T` is symmetric, all four entries are strictly positive, `T²` is strictly positive (primitive), trace `=1−r`, determinant `=−r`, so eigenvalues are `1` and `−r`: simple Perron root `1`, `|−r|<1`. Thus `T` satisfies Perron-Frobenius and positivity-improving, and is analytic in `r` (choose any analytic `r(β)∈(0,1)`). `Z_N = 1+(−r)^N`. For odd `N`, `Z_N = 1−r^N ∈ (0,1)`, so `X_N = log Z_N < 0 ≤ c` (`(B°)` holds), while `A_N = −N log r` can be made arbitrarily small (`r↑1`) and is `< a_*`. For even `N`, `Z_N=1+r^N` and the criterion with `|λ1|` is exact. Hence positive-entry PF alone is insufficient; positive semidefiniteness (or even-`N` restriction) is necessary for the necessity direction. (`checks.log` C1-C6; e.g. `r=0.999,N=3`: `X=−5.81`, `A_N=0.003 < 9.0109`.)

*Remark 2.3 (non-symmetric/complex case; `PROVED` structural).* For a non-symmetric nonnegative primitive analytic family, `λ1` can be complex; `Tr T^N = Σ_j λ_j^N` may have cancellations, so `|λ1|^N` neither bounds `E_N` above nor necessarily below in a sign-definite way. Positivity of the trace for all `N` does not prevent `Z_N<1`. Only self-adjointness with `λ_j≥0` gives the clean two-sided control used below; this is the standard physical transfer-operator class.

---

## 3. Multi-state degree law: fixed `d`, growing degree, and trace class

**Theorem 3.1 (`PROVED`, sharp `B`-degree law).** Let `d≥2`, and let `T(β)` be an analytic `d×d` symmetric PSD PF family normalized `λ0=1` with eigenvalues `1=λ0>λ1≥…≥λ_{d−1}≥0`. Then for every tuning `β_N`:
(i) `(B°) ⇔ S_N ≥ a_*`, where `S_N = −log Σ_{j=1}^{d−1}ρ_j^N`;
(ii) `A_N ≥ a_*+log(d−1)+ε` (`ε>0`) is sufficient;
(iii) the shift is optimal: for every `0≤ε<log(d−1)` there is such a `d`-state analytic family with `A_N=a_*+ε` for all large `N` and `(B°)` failing. Explicitly take `T_d(r):=rI+(1−r)Π`, `Π=uu^T/d`, `r_N=e^{−(a_*+ε)/N}` at tuning. `T_d(r)` is symmetric, entrywise positive, PSD, with eigenvalues `1` (simple) and `r` (multiplicity `d−1`); `Z_N=1+(d−1)r_N^N=1+(d−1)e^{−(a_*+ε)}`, so `X_N > c` iff `(d−1)e^{−(a_*+ε)}>δ` iff `ε<log(d−1)`.

*Proof.* `T_d(r)u = (r+(1−r))u = u`, and on `u^⊥`, `Π=0` so `T_d r=rI`; all entries equal `r+(1−r)/d` on diagonal and `(1−r)/d` off-diagonal, positive for `0<r<1`. The trace formula and threshold are immediate. ∎ (`checks.log` D1-D4; thresholds `a_*+log(d−1)` for `d=2..10` in A4, e.g. `d=3: 9.70399949`, `d=4: 10.10946460`.)

**Corollary 3.2 (`PROVED`, no fixed `ε>0` works without a degree bound).** For any `ε>0`, choosing `d=floor(e^ε)+2` gives `d−1>e^ε` and the family of Theorem 3.1(iii) has `A_N=a_*+ε` and `(B°)` failing (`X_N−c>0`). For example `ε=0.1,d=3`: `(d−1)e^{−(a_*+0.1)}/δ=1.8097>1`; `ε=0.01,d=3`: ratio `1.9801`; `ε=0.693,d=3`: ratio `1.00015` (near `log2`); `ε=1,d=4`: ratio `1.1036`; `ε=5,d=150`: ratio `1.0040`. Thus if the number of excited states is not uniformly bounded, `−N log(λ1/λ0) ≥ a_*+ε` is false for every fixed `ε>0`. If `d≤D` is known uniformly, the exact sufficient criterion is `A_N ≥ a_*+log(D−1)+ε`.

**Theorem 3.3 (`PROVED`, trace-class/effective multiplicity).** Let `T` be positive self-adjoint trace-class, `λ0=1>λ1≥λ2≥…≥0`, `ρ_j=λ_j`. Let `m_N := #{j≥1: ρ_j ≥ e^{−1}ρ1}` and `C := Tr_exc T <∞` (or any finite upper bound). Then for `N≥1`,
`E_N = Σ_{j≤m_N}ρ_j^N + Σ_{j>m_N}ρ_j^N ≤ m_N ρ1^N + e^{−(N−1)}ρ1^{N−1} C`,
so
`E_N ≤ m_N ρ1^N + e^{−(N−1)}ρ1^{N−1} C`.
Dividing by `ρ1^N` gives `E_N/ρ1^N ≤ m_N + e^{−(N−1)} C/ρ1`, hence
`S_N ≥ A_N − log(m_N + e^{−(N−1)} C/ρ1)`.
Thus `A_N ≥ a_* + log m_N + ε` (with `ε>0`) implies `S_N>a_*` once the exponentially small tail is below `ε`. The `m_N`-dependent shift cannot be replaced by a constant when `m_N→∞`; the geometric spectrum `λ_j=ρ1 ρ^{j−1}` has exact `S_N=A_N+log(1−ρ^N)` (`checks.log` E1), and `m_N=⌊−1/log ρ⌋+1` (`E2`).

---

## 4. Zero-free strips, PF positivity, and AF running do not imply the criterion

The report/333 two-state toy had `β_N=log N` and `A_N=a` fixed. We extend it to arbitrary tunings (including the actual AF rate) and arbitrary prescribed `A_N`, and record the exact zero geometry.

**Theorem 4.1 (`PROVED` toy/`COUNTEREXAMPLE`).** Fix a positive sequence `A_N>0`, a tuning `β_N→∞`, and define for `z=β−β_N`
`r_N(β)=exp(−(A_N/N)e^{−z})`, `T_N(β)=½[[1+r_N,1−r_N],[1−r_N,1+r_N]]`.
Then:
(a) `T_N(β)` is entire in `β`, symmetric positive semidefinite for `r_N∈[0,1]`, entrywise strictly positive on real `β` (where `0<r_N<1`), with simple Perron eigenvalue `1` and second eigenvalue `r_N(β)`.
(b) `Z_N(β)=Tr T_N(β)^N = 1+exp(−A_N e^{−z})`. Its zeros are exactly
`z = −log((2k+1)π/A_N) ± iπ/2`, `k=0,1,2,…`; hence `Z_N` is zero-free in the maximal strip `|Im β|<π/2` for every `N`.
(c) If `A_N` is bounded below by `A_->0` and `e^{β_N}/N→∞` (in particular along the AF tuning `β_N=c_GN log L`), then on every compact subset of `{Reβ in a bounded set, |Imβ|≤π/2−η}` and every compact real interval, `|r_N(β)|→0` uniformly; hence `T_N` has a uniform complex-`β` spectral gap `1−|r_N|→1` on compact real intervals. If `e^{β_N}/N→1` (e.g. `β_N=log N`), `r_N(β)→e^{−A_N e^{−β}}` on compact real intervals, again giving a positive uniform gap.
(d) At tuning, `A_N=−N log r_N(β_N)` and `X_N(β_N)=log(1+e^{−A_N})`. Thus `A_N=a_*+ε` passes `(B°)`, while `A_N=1` fails (`X=0.3132616875 > c`), with identical tuning and identical maximal strip `π/2>δ^*=0.583568`.

*Proof.* (a) `r_N` is a composition of entire functions, positive on `R`; matrix entries positive; eigenvalues `1,r_N`, and for `0<r<1` the matrix is PSD (principal minors `(1+r)/2>0` and determinant `r>0`). (b) `r_N^N=exp(−A_N e^{−z})`; `1+e^{−w}=0 ⇔ w=±iπ(2k+1)`; solving `A_N e^{−z}=±iπ(2k+1)` gives `−z=log((2k+1)π/A_N)±iπ/2`, i.e. `Im z=∓π/2`, `Re z=−log((2k+1)π/A_N)`. (c) `|r_N(β)|=exp(−(A_N/N)e^{Re z}cos(Imβ))`; on `|Imβ|≤π/2−η`, `cos(Imβ)≥sin η>0`, and `e^{Re z}=e^{β_N−Reβ}`; similarly compact real. (d) evaluate. ∎ (`checks.log` F1-F5; zeros verified to `≤2.6×10^{-15}`, interior sample `|Z|>0.56`.)

**Theorem 4.2 (`PROVED` toy/`COUNTEREXAMPLE`; arbitrarily wide zero-free strip without the fixed-`β` gap).** With `κ_N=1/N`, `A>0`, `r_N(β)=exp(−(A/N)cosh(κ_N(β−β_N)))` and the same `2×2` matrix:
(i) `T_N` is entire, symmetric, entrywise positive and PSD on `R`; `A_N=A`, `X_N=log(1+e^{−A})` at `β_N`.
(ii) `Z_N(β)=1+exp(−A cosh(κ_N z))` (`z=β−β_N`); zeros satisfy `cosh(κ_N z)=±iπ(2k+1)/A`, giving `κ_N Im z=±π/2` and `κ_N Re z=±asinh((2k+1)π/A)`. Thus the maximal zero-free strip is `|Im z|<πN/2`, whose width grows linearly in `N` and exceeds every fixed width (in particular `π/2`, `δ^*`, and any `δ`).
(iii) Caveat: on fixed real `β`, `r_N(β)→1` (`1−r_N=O(A cosh(c_GlogL)/N)→0` along AF); the fixed-`β` compact-strip gap hypothesis fails. This shows that an arbitrary-width zero-free strip by itself still does not imply the criterion; only the tuning-relative quantitative gap `A_N` does. (`checks.log` F7a-F7e; zeros to `1.2×10^{-15}`, `1−r_N(0)=0.258,0.138,0.048,0.015` at `N=5,10,30,100`.)

**Corollary 4.3 (`PROVED` toy/`COUNTEREXAMPLE` via AF-compatible completion).** For the actual one-loop AF tuning rate `β_N(h)≈h+A_LN` (`A_L=c_G log L`), Theorem 4.1 with `A_N=a_*+ε` vs `A_N=1` produces two analytic symmetric PSD PF families with the same `β_N` history, the same maximal zero-free strip `π/2`, and a uniform complex spectral gap on compact real intervals, one satisfying `(B°)` and one failing it. This is the Opening-6 counterpart of `AF_UNIFORM` Prop. 3.1 and shows the missing datum is a quantitative gap-versus-volume (degree-multiplicity) bound, not more zero-free/AF input.

---

## 5. Evaluation along actual Wilson tuning

### 5.1 Finite box and the strong-coupling window (`PROVED` / `PROVED-CONDITIONAL`)

For any finite box where actual reflection-positive Wilson transfer satisfies `(B°)`, Lemma 1.1 gives `−T_0 log(λ1/λ0) ≥ a_*`. In the audited v4/star/polymer range `β_W ≤ 0.3626` at fixed box `T_*=1012` (an earlier working report, `B_ALONG_TUNING`, `BTUN_SUFFICIENT`, conditional on the v4 star-chain audit), `(B°)` holds (`PROVED-CONDITIONAL`), so necessarily `−T_* log(λ1/λ0) ≥ a_* = 9.0108523115`. This is currently the only actual-Wilson evaluation of the criterion. It is a pure necessary condition: it does not supply a uniform proof at weak coupling (`β_W(N)≈c_G N log L` leaves the star window at `N≈2.65`).

### 5.2 Weak-coupling/free branch (`PROVED` free model; `PROOF SKETCH WITH GAPS` for Wilson reduction)

From `AF_UNIFORM`/`CONTINUUM_HAM` (recomputed independently in `checks.log` G1):
- `X_free = 6 Σ_{n∈Z³\{0}} −log(1−e^{−π|n|}) = 2.9541078`, versus `c=1.2207×10^{-4}` (ratio `2.42×10^4`);
- the lowest nonzero-momentum shell `|n|=1` contributes `6[−log(1−e^{−π})]=0.26505266 > c`;
- the lowest single-particle exponent is `sE1=π=3.14159 < a_*=9.01085`.
So on the perturbative free transverse-gluon branch both the single-eigenvalue criterion and exact `(B°)` fail. For actual Wilson this branch is the weak-effective-coupling end of the principal box (`PROOF SKETCH WITH GAPS`, standard zero-mode/free-gas reduction; `OPEN` at `β_eff=O(1)`).

### 5.3 Actual AF tuning (`OPEN`)

Under the principal spectral convergence `(P)_s` (`OPEN` for actual 4D SU(2)), `A_N^{(N,s)}=-N log r_1(N,s)→E_1(s)`, the physical lowest excitation energy above the vacuum at box `s` (including neutral and flux sectors). The criterion `A_N≥a_*+ε` becomes `sE_1(s)≥a_*+ε`; exact `(B°)` is the stronger full-trace condition `z(s)+φ(s)≤δ`. Proving `sE_1(s)≥a_*+ε` uniformly at one box is a finite-volume gap lower bound of the same crossover type as the mass-gap problem; no zero-free/analytic/PF/AF argument can force it (Theorems 4.1-4.2, Cor. 4.3). If the continuum theory has a mass gap `m>0`, then `E_1(s)≥c>0` and large `s` gives `(B°)` - but assuming the conclusion is circular. Actual 4D SU(2) Wilson `A_N≥a_*+ε` uniformly along the tuning is **OPEN**; no unconditional value of `A_N` at weak coupling is known.

### 5.4 Single-link Bessel surrogate (`NUMERICAL`, not an actual Wilson bound)

For illustration only, the one-link/one-plaquette SU(2) character ratio `R(β)=I_2(β)/I_1(β)` (weak-coupling `R(z)=1−(3/2)z+…`, `z=1/β`; `BOREL_BPRIME`/`4D_BOREL_REMAINDER`) evaluated at the AF tuning `β_N=c_GN log L` (`c_G=11/(3π²)=0.3715110067`, `L=13`, `logL=2.5649493575`) gives:

| `N` | `β_N` | `R(β_N)=I_2/I_1` | `A_surr(N)=−N log R` |
|---:|---:|---:|---:|
| 4 | 3.81163 | 0.643695 | 1.762121 |
| 10 | 9.52907 | 0.847224 | 1.657899 |
| 30 | 28.58721 | 0.948005 | 1.601875 |
| 100 | 95.29069 | 0.984300 | 1.582411 |
| `∞` | - | `1−3/(2β_N)+…` | `9π²/(22 log 13)=1.5741307` |

This limit is below `a_*` by `7.43672` (`e^{7.4367}=1698.8`). This surrogate is a perturbative single-link probe, **not** a bound on the actual Wilson transfer gap; it is reported only to satisfy the "evaluate along tuning from single-link Bessel bounds" request and is labelled `NUMERICAL`.

---

## 6. External survey integration (report) and credit ledger

`the working archive` (snapshot 2026-12-23 04:20Z; 97 PASS checks; raw evidence in `the working archive`) verified that **no external result closes or bounds** the actual 4D SU(2) Wilson targets `E`, `(H1)`, `(H2)`, `P`, or the mass gap, and none supplies a weak-coupling one-box gap/trace bound usable here. Relevant verified findings:
- Clay problem remains **Unsolved**; KITP 3rd/4th statements (Nov 9/25, 2026) validate statement fidelity but explicitly do not endorse uniqueness or a gap (`FACT`/`QUOTE`).
- an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files) proves a Wightman QFT from 4D Wilson lattice for simple compact `G`, but no unique infinite-volume limit and no mass gap (`QUOTE` README/Shoal). Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no license → cite only, no copying) is SU(2), subsequential, one observable, no gap; Shoal issues #8 (V-2) and #11 (V-5) at <https://shoal.club/shoal/yang-mills-mass-gap> are verification/statement-fidelity work, no gap.
- Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon 2611.00321v2/2611.00369v2, CC-BY-4.0) proves a 3D abelian-Higgs/scalar-QED3 gap with full Lean, **not** 4D pure YM; Francescato 3D SU(2) certificates (Hexagon 2612.00919v3/2612.03348v2, CC-BY-4.0) are 3D; Misumi arXiv:2612.00849 is `R²×T²` with 't Hooft flux; Piazza-Shen arXiv:2610.35286 is 2D SU(N) LSI; Shen arXiv:2611.39042 anisotropic semi-strong coupling; Nissim arXiv:2510.22788 U(N) large-N; none is 4D weak-coupling.
- Conditional 4D reductions (Smith Zenodo 24094979 CC-BY-4.0; One Cube/Hexagon 2610.00341v7 CC-BY-4.0; v4 six-author Preprints 202611.1282.v4; da Silva Jr Zenodo 25508176 MIT; arhancanli/yang-mills-mass-gap no license cite only; Agience/Sessford; George Zenodo 23227070 CC-BY-4.0; Rémondière; Maloney; rStation AI preprints no explicit license cite only) all leave their weak-coupling seed open and are `CLAIMED`; they provide method comparisons (purity/one-box/twist architectures), not a bound on `A_N`.
- Strong-coupling external windows (Shen-Zhu-Zhu 2023; rStation #2/#10/#11 claimed `β_W<1/8,1/9,9/56`; Osterwalder-Seiler) lie in the strong-coupling regime and do not reach the AF tuning; our strong-coupling necessity statement in §5.1 is internal/quoted conditional, not an external weak-coupling theorem.
- Other cited context from report: `scottnarmstrong/yang-mills-informalization` (Apache-2.0), `hairer/humanise-yang-mills` (CC-BY-4.0), `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0), `ColinBundschu/mass-gap` (Apache-2.0), `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0), Grover arXiv:2611.07400, an external public claim Haldane gap (Sept 24, 2026), Meurice arXiv:2612.06189, Yi Yu Zenodo 25530047 (no license, cite only), Cohen "One phase or many?", full-claim flood items explicitly `NO-BEARING`. Full credit details are in `the working archive` §7-§8; nothing external is copied.

---

## 7. Reproducibility

`checks.py` is pure Python 3 stdlib (Decimal 70-digit constants, exact rational `Fraction` where used, complex arithmetic for zero checks, matrix powers, modified Bessel series), deterministic, reads no files. `python3 checks.py` → `checks.log` **196 PASS / 0 FAIL**:

- **A1-A5:** `c`, `δ`, `a_*` 70-digit values; degree thresholds `a_*+log(d−1)` for `d=2..10` (residual `<1e-55`).
- **B1-B3:** two-state exact iff `A⇔r^N≤δ` at `A=a_*±0.01,a_*` for `N=1,2,5,17,1012`; equality `X=c` at `A=a_*`; float cross-check.
- **C1-C6:** symmetric positive primitive non-PSD counterexample: `T,T²>0`, eigenvalues `1,−r`, odd `N` `X<0≤c` with `A_N=0.003<a_*`; even `N` exact.
- **D1-D4:** `T_d(r)=rI+(1−r)Π` traces `1+(d−1)r^N`, positivity; equality at `A=a_*+log(d−1)`; failures at `ε=log(d−1)/2`; defeat of every fixed `ε∈{0.01,…,5}` with `d=floor(e^ε)+2`.
- **E1-E3:** geometric-spectrum identity `S_N=A_N+log(1−ρ^N)`, `S_N≤A_N`, effective multiplicity bounds, finite spectra.
- **F1-F7e:** AF-tuned analytic family: tuning value `A_N=A`, pass/fail `B°` iff `A≷a_*`, exact zeros on `Imβ=±π/2` (max residual `2.6e-15`), interior nonzero, compact-strip gap, report toy reproduction (`A_N=1` fail), cosh family zeros on `|Imβ|=πN/2` (residual `1.2e-15`), `1−r_N(0)` decreasing to `0`.
- **G1-G3b:** free-gluon `X_free=2.9541078`, lowest shell `0.2650526554>c`, `π<a_*`; Bessel surrogate values and limit `9π²/(22 log13)=1.5741307<a_*`; necessity arithmetic `X≤c ⇒ A_nec≥a_*`, `X=2c ⇒ A_nec<a_*`.

---

## 8. OPEN items and blockers

1. **OPEN (actual 4D SU(2) Wilson):** uniform bound `−N log(λ1/λ0) ≥ a_*+ε` along the weak-coupling AF tuning. This is equivalent (under `(P)_s`) to a finite-volume gap lower bound `sE_1(s)≥a_*+ε`; even the exact `(B°)` needs the full trace `z(s)+φ(s)≤δ`. No proof or refutation is known; the abstract counterexamples here only rule out proofs from zero-free strips, analyticity, PF/PSD, or AF running alone.
2. **OPEN (actual Wilson multi-state degree):** an effective multiplicity/tail bound `m_N` (or continuum Weyl/trace control) that would turn the single-eigenvalue criterion into exact `(B°)`; the finite-`d` law only identifies the required form `log m_N`.
3. **OPEN (physical transfer positivity):** confirming that every actual Wilson `T` used at the relevant boxes is PSD (not merely entrywise positive) - standard via reflection positivity/Osterwalder-Seiler and assumed in the audited `BTUN`/`v4` framework, but not re-proved here from scratch.
4. **No external shortcut:** report confirms no external 4D weak-coupling gap/one-box trace theorem exists; conditional reductions all leave seeds open.
5. **Scope blocker:** `A_surr(N)` is a one-link surrogate only; it must not be cited as an evaluation or bound of the actual Wilson transfer gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
