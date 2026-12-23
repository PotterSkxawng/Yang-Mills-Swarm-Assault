# Red-team audit of principal-box (CTL)_s: cofinal convergence, sector equivariance, and escape barriers


**Labels:** `PROVED` (exact algebra/finite-dimensional statement only), `PROVED-CONDITIONAL` (explicit hypothesis named), `PROOF SKETCH WITH GAPS`, `NUMERICAL` (decimal/reproducible computation), `COUNTEREXAMPLE` (explicit abstract/toy/positive-transfer construction; never an actual 4D SU(2) Wilson counterexample unless stated), `OPEN`. No claim below is an actual 4D SU(2) Wilson theorem.

---

## 0. Bottom line / verdict at a glance

1. **Actual-Wilson status unchanged: `OPEN`.** Nothing here proves or refutes principal-tuned 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(B_tun)`, or fixed-coarse trace convergence. There is no actual 4D SU(2) principal-tuning counterexample and no breakthrough. Clay remains unsolved.
2. **New red-team result F1 (`COUNTEREXAMPLE` to an overbroad inference in `CTL_RG` Cor. 1.2; repair given).** `CTL_RG`'s exact equivalence “`(CTL)_s` along a fixed cofinal sequence `N_K=L^K N_0` ⇔ convergence of the exact coarse traces along that sequence” is correct. But its parenthetical claim that applying the equivalence to every block-compatible cofinal sequence gives the **full-sequence** statement is false. Two explicit positive trace-class normalized spectral families refute it:
   - odd-`L` parity family `E_N=1` (N even), `E_N=2` (N odd): constant along every odd-`L` cofinal sequence, nonconvergent in the full sequence (`checks.py` S4);
   - all-`L` prime family `E_N=2` (N prime), `E_N=1` (N composite): along **every** sequence `{N_0 L^K}` with `L≥2` the tail `K≥2` is composite, so every such sequence converges to `e^{-t}`, yet the full sequence oscillates between `e^{-2t}` on primes and `e^{-t}` on composites (`checks.py` S4). Thus even proving `(RG-LIM)` along every block-compatible cofinal sequence (with common limit) does not by itself prove full-sequence `(CTL)_s` without an additional no-sparse-exception/uniformity hypothesis.
3. **F2 (`PROVED` repair/simplification).** Exact straight-path block-spin equivariance of the centre-sector decomposition holds for **every integer block factor `L≥2`**, not only odd `L`. The stated justification in `CTL_RG`/`CTL_LIMIT` (“pulling a coarse centre twist around a spatial cycle back to the fine lattice multiplies the holonomy by `L`”) is incorrect for straight-path blocking: the coarse cycle holonomy is the product of coarse links, hence equals the fine holonomy around the once-winding long cycle; a coarse centre twist lifts to the same `Z_2` twist class for every `L` (`checks.py` S3, explicit holonomy/twist check for `L=2..5`). The odd-`L` restriction is therefore unnecessary.
4. **F3 (`PROVED` quantifier/floor audit).** The exact finite-`N` identity `E_{e,j}^{(N/L,s)}(B_L A)=E_{e,j}^{(N,s)}(A)` requires the spatial lattice side `T_N=⌊Ns⌋` to be compatible: `T_N=L T_{N/L}`. For principal floors this fails for general `s,N`: e.g. `L=3, N_0=2, s=0.7` gives `⌊N_0s⌋=1` and `⌊LN_0s⌋=4≠3·1` (`checks.py` S3). The exact reduction therefore holds along compatible sequences (e.g. `N_0 s∈ℕ`), not literally for all `s,N`; continuity Lemma 2.3 of `CONTINUUM_HAM` addresses `t`-dependence only after convergence is known and does not repair the exact step for irrational/general `s`. Repair wording is given in §2.3.
5. **F4 (`PROVED` classification).** Under `(CTL)_s`, the limit in each sector is automatically a purely atomic measure with integer multiplicities and no finite accumulation point; ordered eigenvalues converge in `[0,∞]`; a uniform local counting tightness bound `#\{E≤R\}≤⌊M_0e^{t_0R}⌋` holds; and no-escape in sector `e` is exactly `lim_{t↓0}L_{e,∞}^{(s)}(t)=∞` (finite atom number equals the finite limit; `PROVED`, §2.4). This gives a complete four-type escape/nonconvergence classification (vacuum-only, partial finite-atom, infinite-atom `(P)`, nonconvergent) with abstract positive realizations, and separates local compactness tightness from UV-tail escape/mass loss at infinity.
6. **F5 (`NUMERICAL`/`PROVED` audit of exact benchmarks).** Independent pure-stdlib checks reproduce: all threshold constants (`δ=e^{1/8192}−1=1.220777633837711×10^{-4}`, `log(1/δ)=9.010852311502`, `r_min=0.999755874276`, `log(j/δ)` ladder), pinned replacement margin `(32/63)^{15/2}/64=9.71383545×10^{-5}<c`, strong-coupling `s_*=0.626357893967`, `β_c=0.00183686636165`, free-gluon `X_free=2.954107801467`, rotor threshold `x^*=10.109545977620`, 2D `Z_2`/SU(2) principal thresholds `s=2.1225989154/2.1225989508`; the exact 2D SU(2) Wilson CTL benchmark (`E_{1/2}=2` for `N=4,8,16,32`, `N^2/β_N→2/3`, `E_1→16/3`, `E_{3/2}→10`, sector-trace errors `4.55×10^{-9}`, `1.93×10^{-10}` at `N=32`); single-link Bessel identity and fixed-spin mass table (`0.962127, 0.250812, 0.010799, 0.000352`); Bessel ratio bounds (3.9) on the grid with no violations (worst slacks `−6.06×10^{-4}`, `−1.41×10^{-2}`); flux identities and twist budgets `r_7(0)=0.999860499586`, `r_3(0)=0.999918624759`. The finite-spin truncation is confirmed non-uniform (`j~√β`, `β^{3/2}` mass→11.17; 99% quantiles `4,11,34,107`).
7. **F6 (minor erratum + threshold discipline).** In `CTL_RG` §3.3 the strong-coupling bound gives `γ_min(S)→t` (not `t/2`); the displayed asymptotic line `Nγ_min(2Ns)∼N·(t/2)` is a factor-2 wording slip, while the table values (`0.1078, 0.2752, 0.2882` at `t=0.304031`, `S=100,1000,2000`) and divergence conclusion survive (`checks.py` S5). Opening-4 threshold families must not be conflated: one-box `c=1/8192`, `δ=e^c−1=1.2208×10^{-4}`; FVC `2/137=0.0145985`; twist `q^*=9.132425×10^{-4}`, `r_min^*=0.998175`; external `arhancanli` seed `0.058` and Lean `1/46`; `log(3/δ)=10.109465` vs `log(3/q^*)=8.097121` vs `log(7/δ)=10.956762`. C1/C2 positive-sector counterexamples reproduce (`X/c=1.9999`, `1.1157`).
8. **F7 (external statement-fidelity / licence audit).** Verified external survey report supplies **no input** to Opening 4. Cohen’s “One phase or many?” equivalences are `CLAIMED` (not replayed) and concern phase uniqueness, not fixed-box `(CTL)_s`/spectral convergence; the October OpenAI Lean package (pin `319ecd5`, 9,477 Lean files, Apache-2.0) proves no unique infinite-volume limit and no mass gap and does not supply `(CTL)_s`; Alpöge-Sussman (no license; cite only) is SU(2), subsequential, one observable, no gap; `arhancanli/yang-mills-mass-gap` (no license; cite only) is WIP conditional, `mass gap NOT proved`, internal AI referees only; Shoal issues #8/#11 are verification protocol, not math inputs; 3D/2D results (Goldstein-Guevara scalar QED3, Francescato 3D SU(2), Misumi R²×T², Aronow-Lopatto 3D) are adjacent only; rStation strong-coupling LSI windows (`β_W<1/8`, `<9/56`) are `CLAIMED`, fixed-spacing, far from `β_N→∞`; Yi Yu Zenodo 25530047 is fixed-spacing SU(3) β=6 with no continuum/gap; tensor geometry/TRG no bearing. Credit/licence lines are in §5.

---

## 1. Target statements and inherited exact facts (labels preserved)

Fix `s>0`, `N≥1`, `a_N=1/N`, `T_N=⌊Ns⌋`, `s_N=T_N/N→s`, spatial lattice torus `(2T_N)^3`, `β_N→∞` along the principal tuning `ℓ(β_N)=log N+C(h)+o(1)` (if used). Let `T_{N,s}=T_{(2T_N)^3}(β_N)` be the Wilson transfer operator on gauge-invariant spatial wavefunctions, `R_{N,s}=T_{N,s}/‖T_{N,s}‖`, and
\[
H_{N,s}:=-N\log R_{N,s}\ge0,\qquad
E_{e,j}^{(N,s)}\ \text{increasing in }j,\quad e\in\mathbb Z_2^3,
\]
with `j_e=1` for `e=0` (vacuum removed) and `j_e=0` for `e≠0`. For `t>0`,
\[
L_{e,N}^{(s)}(t):=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}},\qquad
\theta_N(t):=\sum_e L_{e,N}^{(s)}(t),\qquad
\operatorname{Tr}R_{N,s}^{T_N}=1+\theta_N(s_N),\quad X_N(s)=\log(1+\theta_N(s_N)).
\]
Constants: `c=1/8192`, `δ=e^c−1=1.220777633837711×10^{-4}`, `log(1/δ)=9.010852311502`,
`r_{\rm nec}=(1−δ)/(1+δ)=0.999755874276`.

- **Definition `(CTL)_s`** (`CONTINUUM_HAM` Def. 2.2; `QUOTE`): for every `e∈Z_2^3` and every `t>0`, `L_{e,N}^{(s)}(t)→L_{e,∞}^{(s)}(t)` exists and is finite as `N→∞` along the principal sequence.
- **Theorem 2.1 (`PROVED`, `CONTINUUM_HAM`; independently audited §2.4):** all-`t` finite trace limits force a unique ordered sequence `0≤E_{e,1}^{∞}≤…`, `E_{e,j}^{∞}\in[0,∞]`, finite multiplicities, no finite accumulation, `L_{e,∞}^{(s)}(t)=Σ_{E<∞}e^{-tE}`, and `E_{e,j}^{(N,s)}→E_{e,j}^{∞}` in `[0,∞]` for every `j`.
- **`(P)`/`(FV-LIM)` (`QUOTE` `CONTINUUM_HAM` §2, `RENORMALIZED_SPECTRUM` Def. 2.1):** under `(CTL)_s`, the no-escape form `(P)` at `s` is: every ordered limit is finite (`E_{e,j}^{∞}<∞` for all `e,j`), equivalently each sector has infinitely many atoms; then the diagonal continuum Hamiltonian `H^{(s)}` exists with compact resolvent and trace-class Gibbs semigroup. `(FV-LIM)(\ell)` is the sector-resolved all-`t` trace-limit statement with the stated atomic-spectrum conclusion at fixed physical torus `\ell`; Theorem 2.1 shows the atomic-spectrum part is a theorem, not an extra hypothesis.
- **One-time trace criterion (`PROVED`, `CONTINUUM_HAM` Prop. 4.1, Thm. 4.2):** `(B_tun)⇔∃s>0 ∃N_0 ∀N≥N_0: X_N(s)≤c`; if the single-time limit `θ_N(s_N)→θ_∞(s)` exists and `<δ`, then `(B_tun)` holds; if `liminf_N θ_N(s_N)>δ` for every `s>0`, `(B_tun)` fails; borderline undecided. `(CTL)_s` at all `t` is strictly stronger than the one-time trace needed for `(B_tun)`.
- **Escape/failure facts (`QUOTE`/`PROVED`):** fixed-`β` 2D `Z_2` and 2D SU(2) Wilson escape totally; actual 4D SU(2) at `β=0` is rank one (`PROVED`), at fixed `0≤β<β_c=0.00183686636` the quoted KP/FVC bounds give uniform lattice gap and total trace escape (`PROVED-CONDITIONAL` on those bounds); abstract RP+block-spin families escape or oscillate. None is principal-tuned.

Labels below distinguish our new audit results from these inherited facts.

---

## 2. Red-team findings (proofs, counterexamples, repairs)

### 2.1 F1 - Cofinal block-sequence convergence does NOT imply full-sequence `(CTL)_s` (`COUNTEREXAMPLE`; repair)

`CTL_RG` Corollary 1.2 states the exact sequence-wise equivalence: for fixed odd `L≥3`, fixed `N_0`, and compatible `s,t`, along `N_K=L^K N_0`,
\[
(CTL)_s\text{ along }\{N_K\}\iff
\forall e,t>0:\ L_{e,N_0}^{(s)}(t;B_L^K A_{W,\beta_{N_K}})\ \text{converges finitely}.
\tag{2.1}
\]
This equivalence is `PROVED` (from Theorem 1.1, see F3 for compatibility). The problematic sentence is the parenthetical after (1.8): “applying it to every such cofinal sequence ... gives the full-sequence statement.” The inference is invalid.

**Counterexample A (odd-`L` parity family).** On a fixed separable Hilbert space let `R_N` be the normalized positive trace-class operator with spectrum `{1, e^{-E_N}}`, where `E_N=1` for even `N`, `E_N=2` for odd `N` (add a positive rank-one smoothing if strict positivity/positivity-improvement is wanted; qualitative limits unchanged). Then `L_N(t)=e^{-tE_N}` takes the two values `e^{-t}, e^{-2t}` and fails `(CTL)_s` in the full sequence. For every odd `L≥3` and every `N_0≥1`, `N_K=N_0L^K≡N_0 (mod 2)`, so `E_{N_K}` is constant in `K` and `L_{N_K}(t)` converges along every odd-`L` cofinal sequence (`checks.py` S4 verifies constant values for `L=3,5,7`, `N_0=1..6`, `t=0.5,1,2`).

**Counterexample B (all-`L` prime family; stronger).** Let `E_N=2` when `N` is prime and `E_N=1` otherwise, with `L_N(t)=e^{-tE_N}`. For every integer `L≥2` and `N_0≥1`, `N_K=N_0L^K` is composite for all `K≥2` (it is divisible by `L`), so `L_{N_K}(t)=e^{-t}` for all `K≥2` and every block-compatible cofinal sequence - for every available `L≥2`, not only odd `L` - converges to the **same** limit `e^{-t}`. Yet the full sequence has `L_p(t)=e^{-2t}` at every prime `p` and `L_n(t)=e^{-t}` at every composite `n>1`, so `(CTL)_s` fails in the full sequence (`checks.py` S4 checks primality/compositeness for `L=2..10`, `N_0=1..40`, `K=2..12`, and verifies the two limit values). This is an explicit abstract positive-transfer/spectral family, not actual 4D SU(2) Wilson.

**Why it matters.** Proving `(RG-LIM)` along a fixed cofinal sequence (or even along every multiplicative block-compatible sequence) controls only geometric-progression tails; a sparse set of exceptional scales (primes) can carry a different `O(1)` coarse-level datum. The exact repair options are:
1. State `(CTL)_s` along a fixed cofinal sequence `{L^K N_0}` (the actual content of Cor. 1.2), with no claim about the full sequence;
2. For the full sequence, require a genuine uniformity/common-limit statement over all starting cutoffs `N_0` and all block factors (e.g., coarse trace convergence for `A_K^{(N_0)}` uniform in `N_0` as `K→∞`, or directly a uniform action-compactness assumption `(ALIM)_s`/`(UB)_s` in the fine `N` variable), not merely sequence-wise limits. No such uniformity is proved for principal-tuned Wilson.

### 2.2 F2 - Exact sector equivariance holds for every `L≥2`, not only odd `L` (`PROVED`; repair of stated rationale)

`CTL_RG` Theorem 1.1 (1.4)-(1.5) proves the nonzero-spectrum identity `spec_{≠0}(T_A(LS)^L)=spec_{≠0}(T_{B_L A}(S))` for every integer block factor `L≥2` (the Fredholm/power-trace argument is parity-blind). The sector-by-sector version (1.6) was stated only for odd `L`, with the proof sentence: “pulling a coarse centre twist around a spatial cycle back to the fine lattice multiplies the holonomy by `L`, which is the identity on `Z_2` for `L` odd”. That sentence is incorrect for the straight-path block map. The correct lift argument is:

Let `V_{y,\mu}=∏_{j=0}^{L-1}U_{Ly+je_\mu,\mu}` be the coarse links on a spatial cycle of length `S` (fine length `LS`). The coarse holonomy around a coarse cycle is
\[
\prod_{y=0}^{S-1}V_{y,\mu}
=\prod_{y=0}^{S-1}\prod_{j=0}^{L-1}U_{Ly+j,\mu}
=\prod_{x=0}^{LS-1}U_{x,\mu},
\]
which is exactly the fine holonomy around the once-winding long cycle. A coarse centre twist `k∈Z_2^3` changes a coarse cycle holonomy by `(-1)^{k\cdot e_\mu}`. Lift it to fine links by flipping one fine link in each affected coarse block; the fine holonomy around the same cycle flips by the same sign. Any two lifts differ by a `Z_2` 1-cochain with zero holonomy around all cycles, hence a coboundary on `T^3` (`H^1(T^3,Z_2)=Z_2^3`), so the lifted twist class is unique and equals `k` for **every** `L≥2`. The same argument applies to the time seam (a twist inserted at the coarse time boundary lifts to the same fine spatial twist). `checks.py` S3 verifies the holonomy/twist identity explicitly for `L=2,3,4,5`, `S=3,4`.

**Consequence (`PROVED` repair).** Theorem 1.1(1.6), Corollary 1.2, and `CTL_LIMIT` §2.1 hold for all integer `L≥2`; the odd-`L` convention is unnecessary and the stated “multiplies by `L`” justification should be replaced by the holonomy identity above. (For even `L`, nothing in the sector grading fails.)

### 2.3 F3 - Floor/quantifier compatibility in the exact reduction (`PROVED` audit)

`H_{N,s}` in `CONTINUUM_HAM` is defined using the spatial side `T_N=⌊Ns⌋`. The block-spin identity compares a fine transfer operator on `LS` spatial sites with a coarse one on `S` sites. Therefore the exact equality
\[
E_{e,j}^{(N/L,s)}(B_LA)=E_{e,j}^{(N,s)}(A)
\tag{2.2}
\]
requires `T_N=L T_{N/L}` (equivalently `⌊Ns⌋=L⌊Ns/L⌋`), which holds automatically when `N_0s∈ℕ` along `N_K=L^KN_0`, but fails for general rational/irrational `s` and general `N`: for `L=3,N_0=2,s=0.7`, `⌊N_0s⌋=1` while `⌊LN_0s⌋=⌊4.2⌋=4≠3·1` (`checks.py` S3). In that case the fine spatial torus has `4` sites per direction while the `L^K`-blocked coarse torus derived from the fixed coarse lattice would have `3`; the exact spectral identity does not apply to the two `H_{N,s}` objects as literally defined.

**Repair statement (`PROVED`).**
- For fixed `L≥2,N_0` with `N_0s∈ℕ` (and for `X,t`-identities likewise taking `N_0t∈ℕ` or using all-`t` Laplace traces), Corollary 1.2 is exact: `(CTL)_s` along `{L^KN_0}` ⇔ convergence of `L_{e,N_0}^{(s)}(t;B_L^KA_{W,\beta_{N_K}})` for all `e,t>0`, with `A_K^{(N_0)}` living on the fixed coarse torus of side `2N_0s`.
- For general `s`, one must either (i) define the cutoff family on compatible sizes `T_K=L^KT_0` with `s_K=T_K/N_K→s` and use smoothness in `s` only *after* full convergence, or (ii) state the reduction at fixed `s` with explicit floor-error terms `O(L/N)` included, not as an exact identity. Lemma 2.3 of `CONTINUUM_HAM` (equicontinuity of `L_{e,N}(t)` in `t` once `(CTL)_s` holds) does not supply the missing exact spatial-side identity before convergence. This is a hidden uniformity gap in the claim that the exact RG-limit reformulation covers all `s>0` literally; no injury to the OPEN verdict.

### 2.4 F4 - Tightness/escape classification under `(CTL)_s` (`PROVED` synthesis + abstract `COUNTEREXAMPLE` realizations)

**Lemma A (Laplace reconstruction; `PROVED`, restated from `CONTINUUM_HAM` Thm 2.1 with its key tightness estimate).** Suppose for each `N`, `L_N(t)=Σ_{j≥1}e^{-tE_{N,j}}<∞` for all `t>0` with finite multiplicities, and `L_N(t)→L(t)<∞` for all `t>0`. Fix `t_0>0`, `M_0=sup_NL_N(t_0)<∞`. Then the counting measures `μ_N=Σ_jδ_{E_{N,j}}` satisfy for every `R>0`
\[
\#\{j:E_{N,j}\le R\}=\mu_N([0,R])\le e^{t_0R}L_N(t_0)\le M_0e^{t_0R}.
\tag{2.3}
\]
Hence `μ_N` has a unique vague limit `ν` on `[0,∞)`, `∫e^{-tx}dν=L(t)`, and `ν` is purely atomic with integer multiplicities and no finite accumulation point; ordered extended-real convergence `E_{N,j}→E_j^∞∈[0,∞]` holds for every `j`. This is an exact local-tightness statement: it bounds mass on every compact `[0,R]` uniformly in `N` but does **not** bound total UV mass; mass may escape to `+∞`, producing finite atom number `E_j^∞=∞` beyond the last atom.

**Proposition B (no-escape criterion; `PROVED`).** Under the Lemma A hypotheses, for the limit measure in a sector let `N_atoms:=ν([0,∞))∈ℕ_0∪{∞}` (finite by local finiteness on each compact; could be infinite). Then
\[
\lim_{t\downarrow0}L(t)=N_{\rm atoms}\in[0,\infty],
\tag{2.4}
\]
where the limit is `∞` iff the sector has infinitely many atoms. *Proof:* by monotone convergence `L(t)=Σ_{E_j^\infty<∞}e^{-tE_j^\infty}↑Σ_{E_j^\infty<∞}1=N_atoms` as `t↓0` (terms are nonnegative increasing as `t↓0`). `checks.py` S5 illustrates: three atoms `E=1,2,3` give `Σe^{-10^{-3}j}=2.994→3`; infinite atoms `E_j=j` give `Σ_{j=1}^{39999}e^{-10^{-3}j}>900→∞`. Consequently, under `(CTL)_s`,
\[
(P)\text{ at }s\iff \forall e\in\mathbb Z_2^3:\ \lim_{t\downarrow0}L_{e,∞}^{(s)}(t)=+\infty,
\tag{2.5}
\]
i.e., `(P)` is exactly the divergence of the limit sector traces as `t↓0`, equivalently infinite-atom limit in every sector. Since `L_{e,∞}(t)` is finite at every `t>0` by `(CTL)_s`, this is a clean criterion separating no-escape from finite-atom escape. In particular trace convergence alone at any fixed `t>0` cannot decide `(P)`.

**Classification table (all types realized by positive normalized trace-class spectral families; labels `PROVED` for abstract implications, `COUNTEREXAMPLE` for abstract realizations, actual Wilson status `OPEN`).**

| Type | Sector limit `ν` / ordered eigenvalues | `(CTL)_s` | `(P)` | `(B_tun)`-type `X_N(s)≤c` | Abstract realization / status |
|---|---|---:|---:|---:|---|
| 0 vacuum-only total escape | zero atoms; `E_j^∞=∞` all `j`; `L_∞(t)=0` | holds | fails | holds vacuously for large `N` (all `s>0`) | `E_{N,j}=log N+(j-1)`: `L_N(t)=N^{-t}/(1-e^{-t})→0`; crossing `K^{-1}/(1-e^{-1})=δ` at `K≈12958.76` (`checks.py` S5). Actual Wilson at fixed strong coupling `β<β_c` (`PROVED-CONDITIONAL` on KP/FVC), `β=0` (`PROVED`), 2D toy `β=0.3` confining (`NUMERICAL`). Not principal-tuned. |
| I partial finite-atom escape | finite `N_e≥1` atoms in some sector; higher levels `→∞` | holds | fails | can hold or fail | `E_{N,1}=1`, `E_{N,j}=log N+(j-2)` (`j≥2`): `L_N(t)→e^{-t}` (`CONTINUUM_HAM` §3.2). 2+1D deconfined `Z_2` (3 atoms, `X→log4`) and 3D spatial `Z_2` (7 nonzero-flux atoms, `X→log8`) (`NUMERICAL`, CTL_TOYS); actual Wilson deconfined not established. |
| II infinite-atom no-escape | infinite atoms every sector, `E_{e,j}^∞<∞` increasing `→∞` | holds | holds | finite continuum trace `X_cont(s)` | continuum free massive scalar (`PROVED`/`NUMERICAL` benchmark); 2D SU(2)/`Z_2` principal tuning (2D models, not 4D); actual 4D principal-tuned Wilson `OPEN`. |
| IIIa low-level oscillation | nonconvergent `O(1)` coarse level | fails | - | can oscillate/fail | Alternate a single level `E=1,2` (abstract RP+block-spin, `COUNTEREXAMPLE`); 2D `Z_2` tuned `σ_N∈{1,2}` (`PROVED` model); not actual principal 4D Wilson. |
| IIIb UV-tail failure | low levels converge, trace diverges | fails | - | can fail | `E_{N,j}=j` for `j≤N`, `⌊e^N⌋` states at `E=N`, tail `N+k` (`COUNTEREXAMPLE`, `CONTINUUM_HAM` §3.3). |
| IIIc sparse/cofinal failure | every block-cofinal sequence converges, full sequence does not | fails (full) | - | can fail | prime/composite and parity families F1 (`COUNTEREXAMPLE`, `checks.py` S4). |

**What this classification does and does not settle.** It proves that within the reflection-positive / exact-block-spin / positive-transfer class every qualitative fate is represented, so positivity/trace-convergence/blocking bookkeeping alone cannot decide actual-Wilson `(P)` or `(B_tun)`. It does not construct a principal-tuned 4D SU(2) Wilson counterexample; that remains a dynamical statement about the exact coarse trajectory (`OPEN`).

### 2.5 F5 - Exact 2D SU(2) Wilson benchmark, nonuniform fixed-spin truncations, and constants audit (`PROVED`/`NUMERICAL`)

We independently re-derived and checked the 2D reduced-model benchmark (`CTL_LIMIT` §3, `CTL_TOYS` §4):
- 2D SU(2) Wilson has transfer multipliers `e_j(β)=a_j(β)/(2j+1)=2I_{2j+1}(β)/β >0` with one state per half-integer `j` (multiplicity 1; the `d_j^2` multiplicity in older `EXACT_GAUGE_SPECTRA` is wrong, consistent with `CTL_TOYS` §4), centre charge `(-1)^{2j}`.
- Principal tuning `N^2[-log(I_2(β_N)/I_1(β_N))]=σ` fixes `E_{1/2}=2σs` exactly; Bessel asymptotics give `N^2/β_N→2σ/3` and `E_j^{(N,s)}→(8σs/3)j(j+1)`; dominated convergence with the standard bounds `I_n(x)/I_0(x)≤e^{-n^2/[2(x+n)]}`, `I_0(x)/I_1(x)≤e^{1/x}` (`x≥1`) yields `(CTL)_s` and `X_cont(s)=log Σ_{m≥0}e^{-(2σs²/3)m(m+2)}`, threshold `s_*=2.1225989508/√σ` (vs `2.1225989154` for 2D `Z_2`; difference `3.54×10^{-8}`).
- `checks.py` S2 independently verifies with a pure-stdlib log-sum-exp Bessel series: single-link sum rule `Σ_{n≥1}n^2(2/β)I_n(β)e^{-β}=1` (error `<1e-11` at `β=0.5,1,5,20`); fixed-spin mass table at `β=1,10,100,1000`: `mass(j≤1)=0.962127, 0.250812, 0.010799, 0.000352` with `β^{3/2}mass→11.13` at `β=1000`; `n_{99}=4,11,34,107`; tuning at `N=4,8,16,32`: `E_{1/2}=2` to `<1e-8`, `E_1→5.33333239` at `N=32` (limit `16/3`), `E_{3/2}=9.99999576` (limit `10`), `N^2/β_N=0.666450` (limit `2/3`); sector-trace errors at `t=1` for `N=32`: `4.55×10^{-9}` (even), `1.93×10^{-10}` (odd); `X_cont(s_*)=c` to `<1e-10`; Bessel ratio bounds hold on the full grid `x=1..35,n=1..35` (worst slacks negative). Labels: exact reduced-model identities `PROVED`; decimal values `NUMERICAL`; no 4D inference.
- Fixed-spin truncations fail uniformly at large `β`: retained mass for any fixed `n≤2J+1` is `O(β^{-3/2})` with `j~√β`; along principal tuning `β_N→∞` (`~c_1^{-1}\log N` in 4D, `~N²` in 2D), no fixed representation cutoff can prove 4D `(CTL)_s`; the quoted 1×1×1 4D truncated drift is `NUMERICAL`/`QUOTE` report (not re-run here). This remains a nonuniformity obstruction, not a proof of failure.

### 2.6 F6 - Strong-coupling/asymptotic errata and threshold audit (`PROVED`/`NUMERICAL`)

- **`CTL_RG` §3.3 factor-2 wording.** With `δ_i=224S^4(s_*/21)e^{-tS}/w_i` and `φ(m)=2log(1+m)−log(1+m²)`, `φ^{-1}(δ_i)∼δ_i/2` as `S→∞`, so `γ_i(S)≥(1/S)log(1/φ^{-1}(δ_i))→t` (not `t/2`). Our S5 reproduces `γ_min(100,1000,2000)=0.1078,0.2752,0.2882` at `t=0.304031` (`w_i=1`) and shows `γ_min(2000)=0.2882>0.9t`; the line `E_j≥Nγ_min(2Ns)∼N·(t/2)` should read `∼N·t`. The divergence conclusion `E_j^{(N,s)}→∞` and trace escape `L_{e,N}^{(s)}(t_{\rm phys})→0` at fixed `β<β_c` are unchanged; still `PROVED-CONDITIONAL` on the quoted KP/FVC bounds and **not** along the principal trajectory.
- **Threshold constants audited** (`checks.py` S1/S5/S6): `δ=e^{1/8192}−1=1.220777633837711×10^{-4}`; `log(1/δ)=9.010852311502`; `log(j/δ)` for `j=1,2,3,7,8,100` equals `9.01085231, 9.70399949, 10.10946460, 10.95676246, 11.09029385, 13.61602250`; `r_{\rm nec}=0.999755874276`; pinned margin `(32/63)^{15/2}/64=9.71383545×10^{-5}<c` (ratio `1.25666`); `s_*=0.626357893967` solves `s^2+(21/20)s−21/20=0`; `β_c=0.00183686636165`; `X_free=2.954107801467`; `x_*=10.109545977620`, `β_eff^*=1/(4x_*)=0.02472910`, `g^{2*}=161.75`; 2D thresholds as in F5.
- **Flux/twist dictionary audited** (`checks.py` S6): exact identities `8/Σ_k r_k=1+q` and `Σ_{k≠0}(1−r_k)=8q/(1+q)` hold on 200 deterministic random positive 8-sector probability vectors to `<1e-11(1+q)`; `r_7(0)=(7−δ)/(7(1+δ))=0.999860499586`, `r_3(0)=(3+δ)/(3(1+δ))=0.999918624759`, `r_{\rm nec}<r_7(0)<r_3(0)<1`; positive-sector counterexamples C1 (`X=log(1+2δ)`, `X/c=1.9999`) and C2 (`3e^{-10}>δ`, `X/c=1.1157`) verified. Note distinct threshold families are not interchangeable: `c=1/8192` vs FVC `2/137` vs twist `q^*=9.132425×10^{-4}` (`log(1/q^*)=6.998509`, `log(3/q^*)=8.097121`) vs external `0.058`; a proof or disproof at one threshold does not transfer automatically.
- **What was not re-run:** `report` 1×1×1 4D truncated spin-network tables, `report` 2+1D/3D transfer matrices, and FVC/KP proofs from `FVC_STRONG_COUPLING`; they are treated as `QUOTE`/`NUMERICAL`/`PROVED-CONDITIONAL` in their source labels and not as actual-Wilson theorems here.

### 2.7 F7 - External statement-fidelity and licence audit (report integration; no external input to Opening 4)

All external items are from the verified survey the working archive (§0-§7) and handoff snapshot 2026-12-23 04:05Z; I did not fetch external material beyond that. None supplies `(CTL)_s`, fixed-coarse convergence, `(P)`, or an actual-Wilson escape counterexample.

| Source (credit/licence) | Claimed content relevant to Opening 4 | Audit / relation to Opening 4 | Label |
|---|---|---|---|
| **Cohen, “One phase or many?”** (2026-11-27, `othermindset.com/papers/one-phase-or-many-v1.pdf`; Alexander Ross Cohen, ORCID 0009-0006-2755-8313; site/author, cite) | Claims ~130 Lean lemmas in 8 files inside OpenAI public hierarchy: one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point; phase differences via condensates; does not settle uniqueness | Not replayed; `CLAIMED`. It concerns infinite-volume phase uniqueness, **not** fixed-box all-`t` spectral convergence `(CTL)_s` or escape/no-escape. Do not cite as proving or requiring `(CTL)_s`; `(CTL)_s` can hold with vacuum-only or partial-atom limit and does not establish uniqueness. | `CLAIMED`, no input |
| **OpenAI October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files / 9,508 blobs; folder `submissions/openai-20261028/submission`) | Lean-checked Wightman QFT from 4D Wilson lattice for every simple compact G; explicitly **no** unique infinite-volume limit and **no** mass gap | Statement-fidelity comparator only. A (subsequential) Wightman/OS existence construction on torus/infinite volume is not the fixed-box all-`t` spectral statement `(CTL)_s`; no uniform coarse-trace convergence or large-`β` spin bound is supplied. Cite pin + Shoal issue #8; do not conflate existence with opening target. | `FACT` metadata / `QUOTE` limits; no input |
| **OpenAI November 15 informal** `OpenAI-informal-20261115` (`continuum-yang-mills-theory.pdf`, pushed 2026-11-25; informal, not replayed) | Informal continuum construction covering November packages | Not independently verified; no direct mathematical input to `(CTL)_s`; any use must be labelled `CLAIMED`, not proved. | `CLAIMED`; no input |
| **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; **cite only; do not copy files**) | SU(2), subsequential, one observable (renormalized Lagrangian density), OS axioms/asymptotic freedom; no gap/unique limit; 12,591 Lean files | Comparator for public statement/consumer chain; not `(CTL)_s`; no gap; no copying. Shoal #11 records replay ~9h54m, standard axioms, subsequential, one observable. | `CLAIMED`/Shoal `FACT`; no input |
| **Shoal**, `shoal/yang-mills-mass-gap` <https://shoal.club/shoal/yang-mills-mass-gap> issues #8 (V-2), #11 (V-5) | Verification protocol; isolated rerun, second-party replay, banned-token/axiom checks; no gap proof | Verification-protocol template only; not a math estimate for `(CTL)_s`. Credit issues #8/#11. | `FACT`/`QUOTE`; no input |
| **arhancanli/yang-mills-mass-gap** (created 2026-12-22; latest `8e419872`; **no licence; cite only**) | WIP conditional reduction relative to OpenAI 15 Nov; threshold `0.058`, Lean step-a one-box `1/46`, small box `2×4³` up to `b≤0.91`, open `σ<4.03`/transport; claimed obstructions (coupling non-uniformity `D(n)≥0.35n²`, Higgs phase `D≥2.30`, `θ=π`, odd topological charge); explicitly “mass gap NOT proved”, internal AI referees only | Not an input to `(CTL)_s`; its thresholds/obstructions are `CLAIMED` and unverified, and the `0.058` seed defect is a different functional from our `c=1/8192`/`δ`/`2/137`. No `(CTL)_s` proof, no fixed-coarse trace convergence. Do not copy. | `CLAIMED`; no input |
| **Goldstein-Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0) | 3D abelian Higgs/scalar QED3 continuum + Hardy gap + nontrivial 4-point, Lean 396 files/no sorry/standard axioms; not unique/rotation-invariant, not pure YM | 3D different model; method/Lean template only. No 4D `(CTL)_s` input. Credit authors, `balaban-lean` (S. Armstrong, Apache-2.0). | `CLAIMED`; adjacent only |
| **Francescato**, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0, AI-generated, unrefereed) | 3D SU(2) Wilson transfer gap, unique periodic limit, area law for `0<β≤1.80` via computer-certified seeds/purity bootstrap; conditional on arithmetic/implementation hypotheses | 3D not 4D; no `(CTL)_s`/principal tuning input; do not import constants into 4D. | `CLAIMED`; adjacent only |
| **rStation** papers #2,#4,#10,#11,#19,#20 (AI-generated; no explicit licence; cite URLs, do not copy) | Strong-coupling LSI/Bakry-Émery windows 4D SU(2) `β_W<1/8`, `<9/56`, Dobrushin `β<1/9`, purity recursion `1−Q≤1/69`, etc. | `CLAIMED`, unrefereed, fixed-spacing strong coupling; irrelevant at principal tuning `β_N→∞`; no `(CTL)_s` input. Do not treat `verify.py` scripts as replayed. | `CLAIMED`; no input |
| **OpenAI Haldane gap** (openai/math family 268, 2026-09-24) + **Grover** arXiv:2611.07400 | Purity bootstrap finite-system criterion → thermodynamic gap; arbitrary dimensions/twists/PEPS | Method template only; not `(CTL)_s` or fixed-box trace convergence. | `CLAIMED`; no input |
| **Misumi** arXiv:2612.00849; **Aronow-Lopatto** Hexagon `2610.00512v1`; **Piazza-Shen** arXiv:2610.35286; **Shen** arXiv:2611.39042; **Nissim** arXiv:2510.22788; **Meurice** arXiv:2612.06189 | R²×T² 't Hooft flux; 3D SU(2) continuum; 2D LSI; anisotropic semi-strong coupling; large-N; TRG roadmap | Adjacent/lower-dimensional/numerical, not 4D principal fixed-box spectral convergence. | `CLAIMED`; no input |
| **Yi Yu** Zenodo 25530047 (no licence; cite only), **da Silva Jr** Zenodo 25508176 (MIT), **SYLforge**, **Rémondière**, **Maloney**, **George**, **Agience/Sessford**, **One Cube v7**, **six-author v4**, **Smith** Zenodo 24094979 (CC-BY-4.0) | Conditional one-box/purity/seed/LSI reductions and finite plaquette bounds; all list open inputs; none proves gap | Comparator thresholds/lineage only; none proves `(CTL)_s` or supplies the missing uniform Wilson estimates; do not conflate thresholds. | `CLAIMED`; no input |
| **Tensor geometry follow-ups** (Bryant-Tupper arXiv:2612.34058; Feng arXiv:2612.21913) and flood families (Eriksson, Wirkung, umpolungfish, etc.) | No gauge/lattice/transfer operator; full-claim flood unverified | No bearing; log only; do not treat mirrors/flood as corroboration. | `NO-BEARING` |

**Statement-fidelity warnings.** (i) Cohen/OpenAI/Alpöge concern existence/uniqueness of phases or subsequential continuum limits, whereas Opening 4 `(CTL)_s` is a fixed-box all-`t` centre-sector spectral trace limit and `(P)` is no-escape; neither implies the other without extra work. (ii) `arhancanli` explicitly says mass gap NOT proved; citing its `0.058`, `1/46`, `b≤0.91` or obstruction constants as estimates for `(CTL)_s`/`(B_tun)` would be a statement mismatch. (iii) 3D/2D rigorous or certified results (Goldstein-Guevara, Francescato, Aronow-Lopatto, Misumi) do not transfer to 4D principal boxes. (iv) rStation/arhancanli/Yi Yu are unrefereed/AI-generated; cite only and do not copy unlicensed files.

---

## 3. What remains OPEN / what would decide the opening

- **Actual 4D SU(2) Wilson principal-tuned `(CTL)_s` at any `s>0`:** **OPEN**. No proof and no actual-SU(2) counterexample. A proof needs uniform control of the **full** sequence (not merely one block-cofinal sequence, by F1): either a uniform action-compactness/limit theorem `(ALIM)_s`/`(UB)_s` in the fine cutoff variable with trace-norm convergence on the fixed coarse torus, or a direct Wilson-specific all-spin uniform trace bound at one box (e.g., uniform `L^p` Schatten bounds/Laplace tail estimates along `β_N→∞`).
- **Fixed-coarse trace convergence (`(RG-LIM)_s`):** sequence-wise equivalence `PROVED` (with floor compatibility F3 and all `L≥2` F2); uniform/common-limit full-sequence version **OPEN**.
- **`(P)`/no-escape / `(FV-LIM)`:** **OPEN**; classification in F4 shows trace convergence alone does not decide infinite atoms; criterion (2.5) isolates the exact extra content. Actual-Wilson escape at fixed strong coupling is `PROVED-CONDITIONAL` on KP/FVC bounds and does not address principal tuning.
- **`(B_tun)` and FVC thresholds:** **OPEN**; one-time trace criterion is `PROVED-CONDITIONAL` on a single-time limit; no actual Wilson estimate for `z(s),φ(s)`, `m_0,Θ,Δ_f,Φ_ref`, or twists.
- **Doc repairs requested via integrator (no the public repository edit by this slot):** `CTL_RG` Remark 1.1/Theorem 1.1 proof sentence (odd-`L` rationale; all `L≥2`), `CTL_RG` Cor. 1.2 parenthetical full-sequence inference (F1), `CTL_RG` §3.3 `γ_min→t`/`t/2` wording (F6), `CONTINUUM_HAM`/`CTL_RG` exact floor compatibility statement (F3); `CTL_LIMIT` §2.1 “odd block factor” can be relaxed to all `L≥2`. All changes are wording/scope repairs; none changes any OPEN verdict or constant.
- **No breakthrough claimed.**

---

## 4. Reproducibility

`checks.py` (pure stdlib, deterministic, reads no files) → `checks.log`; sections:
- **S1 constants:** `δ`, `log(1/δ)`, `r_min`, `log(j/δ)` ladder, pinned margin, `s_*`, `β_c`, `X_free`, rotor `x_*`, 2D `Z_2`/SU(2) thresholds.
- **S2 2D SU(2) exact CTL:** single-link Bessel sum rule, fixed-spin mass/quantile table, `β^{3/2}` law, Bessel ratio bounds grid, tuning `β_N` for `N=4,8,16,32`, exact `E_{1/2}=2`, limits `E_1→16/3`, `E_{3/2}→10`, sector traces vs continuum sums, threshold `X_cont(s_*)=c`.
- **S3 block-spin:** finite positive 5×5 Jacobi eigenvalues/power-trace/normalized-gap identities for `L=2,3,5`; Z2 straight-path holonomy/twist lift for `L=2..5`; floor compatibility/mismatch example.
- **S4 cofinal counterexamples:** odd-`L` parity family and all-`L` prime family (sieve/compositeness verification, full-sequence nonconvergence).
- **S5 escape/strong-coupling:** `E_{K,j}=log K+(j-1)` traces and exact `K` threshold `12958.76`; alternating-level failure; finite/infinite atom `t↓0` criterion; `γ_min(100,1000,2000)` strong-coupling table and `t` limit.
- **S6 flux algebra:** random 8-sector identity checks, `r_7(0)`, `r_3(0)`, C1/C2 positive-sector counterexamples.

Run: `python3 checks.py` (or `/usr/bin/python3 checks.py`); output ends `ALL report CHECKS PASSED`. No third-party packages, no network, no file reads.

---

## 5. Credit lines (external sources; see the working archive for raw evidence)

- **Shoal**, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues **#8** (V-2) and **#11** (V-5).
- **OpenAI**, 2026 Yang-Mills Lean construction package, `yang-mills-group/YM`, commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; folder `submissions/openai-20261028/submission`; 9,477 Lean files); related `OpenAI-YM-20261028`, `OpenAI-YM-20261104`, `OpenAI-informal-20261115`; KITP Yang-Mills Working Group statements #3 (2026-11-09) and #4 (2026-11-25).
- **L. Alpöge and E. Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (**no licence file; cite only; do not copy files**; SU(2), subsequential, one observable, no mass gap).
- **M. Goldstein and A. Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0), paper `paper/mass_gap_abelian_higgs_3d.pdf`; Hexagon `2611.00321v2`, `2611.00369v2` (CC-BY-4.0); **S. Armstrong**, `scottnarmstrong/balaban-lean` (Apache-2.0), `scottnarmstrong/yang-mills-informalization` (Apache-2.0); **M. Hairer et al.**, `hairer/humanise-yang-mills` (CC-BY-4.0; PR #339 free-field control).
- **A. Francescato**, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0, AI-generated, unrefereed); **P. M. Aronow & P. Lopatto**, Hexagon `2610.00512v1` (CC-BY-4.0).
- **rStation**, <https://rstation.ai/problems/yang_mills/papers> (20 AI-generated preprints; no explicit licence found; cite URLs only; no copying).
- **arhancanli/yang-mills-mass-gap** (no licence; AI-assisted; internal AI referees only; cite only); **Yi Yu**, Zenodo 25530047 (no licence listed; cite only); **da Silva Jr**, Zenodo 25508176 (MIT); **SYLforge**, `yang-mills-spectral-tests`; **Rémondière**, Zenodo 24287758 v1.3.2 (CC-BY-4.0); **Maloney**, Zenodo 24628312 (CC-BY-4.0); **J. G. George**, Zenodo 23227070 (CC-BY-4.0); **Agience/Sessford**, `entroptics-mass-gap` v0.4.3 (code Apache-2.0, paper CC-BY-4.0); **Smith**, Zenodo 24094979 (CC-BY-4.0); **One Cube/Hexagon** `2610.00341v7` (CC-BY-4.0); six-author Preprints `10.20944/preprints202611.1282.v4` and `anaxia-research/4Y-M` (MIT).
- **T. Grover**, arXiv:2611.07400; **OpenAI**, “The periodic spin-one Haldane gap” (2026-09-24, `openai/math` family 268); **Y. Meurice**, arXiv:2612.06189; **T. Misumi**, arXiv:2612.00849; **H. Shen**, arXiv:2611.39042; **J. Piazza & H. Shen**, arXiv:2610.35286; **R. Nissim**, arXiv:2510.22788; **Bryant-Tupper** arXiv:2612.34058; **P. Feng** arXiv:2612.21913.
- **A. R. Cohen**, “One phase or many?” (2026-11-27, `othermindset.com/papers/one-phase-or-many-v1.pdf`, ORCID 0009-0006-2755-8313; claims Lean-checked equivalences not replayed here); **AIdevsmartdata/yang-mills-lean-statement** (Apache-2.0); **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0; strong-coupling area-law Lean); **ColinBundschu/mass-gap** (Apache-2.0). Full 50-repo/25-paper lead-list attribution and blocked-site status are in the working archive.
- Internal campaign inputs credited in text: `CONTINUUM_HAM` (report), `RENORMALIZED_SPECTRUM` (report), `CTL_RG` (report), `CTL_LIMIT` (report), `CTL_TOYS` (report), `PRINCIPAL_FLUX` (report), `ZERO_MODES_PRINCIPAL` (report), `FVC_STRONG_COUPLING`/`FVC_THEOREM`, report/320/291/294, report.

---

## 6. Ledger

| Item | Label | Evidence / location |
|---|---|---|
| Sequence-wise `(CTL)_s` along `{L^K N_0}` ⇔ coarse trace convergence; all `L≥2` sector equivariance; exact floor-compatible reduction | `PROVED` + repair | §2.2-2.3; `checks.py` S3 |
| Cofinal-sequence convergence (odd-`L` parity; all-`L` prime family) does NOT imply full-sequence `(CTL)_s` | `COUNTEREXAMPLE` (abstract positive transfer) | §2.1; `checks.py` S4 |
| Exact holonomy lift; odd-`L` rationale in `CTL_RG` is wrong; matching holds for all `L≥2` | `PROVED` repair | §2.2; `checks.py` S3 |
| Floor mismatch for exact `H_{N,s}` equivalence unless `T_N=L T_{N/L}` | `PROVED` audit | §2.3; `checks.py` S3 |
| Limit atomic/integer-multiplicity, uniform local counting tightness, ordered extended-real convergence, no-escape criterion `lim_{t↓0}L∞(t)=∞`, 4-type classification | `PROVED` synthesis; `COUNTEREXAMPLE` abstract realizations | §2.4; `checks.py` S5 |
| 2D SU(2) exact CTL benchmark, tuning `β_N`, traces, Bessel bounds, fixed-spin nonuniformity, constants | `PROVED`/`NUMERICAL` (2D model; not 4D) | §2.5; `checks.py` S1-S2 |
| Strong-coupling `γ_min→t` wording erratum; constants and flux identities | `PROVED`/`NUMERICAL` | §2.6; `checks.py` S1,S5,S6 |
| External comparators: no input to `(CTL)_s`; licences/statement-fidelity audited | `CLAIMED`/`FACT`/`QUOTE`; no input | §2.7, §5 |
| Actual 4D SU(2) principal-tuned `(CTL)_s`, full-sequence `(RG-LIM)`, `(P)`, `(FV-LIM)`, `(B_tun)`, `E` | **OPEN** | §3 |
| Actual 4D SU(2) principal-tuning counterexample to `(CTL)_s`/`(P)` | **OPEN** | §3 |

**Final one-line status.** The sequence-wise block-spin reformulation of `(CTL)_s` is exact (with all `L≥2` and floor-compatible cutoffs), but cofinal block-sequence convergence does not imply full-sequence convergence (explicit positive-transfer counterexamples); under `(CTL)_s` the limit spectrum is atomic and no-escape is exactly `lim_{t↓0}L_{e,∞}(t)=∞`; exact 2D SU(2) and threshold checks pass; external survey provides no input; actual 4D SU(2) principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(B_tun)` remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
