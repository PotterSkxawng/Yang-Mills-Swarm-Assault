# report - S Scout: Opening 4 (Principal-box asymptotic and `(CTL)_s`)

**Slot:** report (S Scout, Opening 4) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`CLAIMED` only for attributed external/prior statements. Finite checks certify only the listed exact arithmetic.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) principal-box status is unchanged: `(CTL)_s`, `(P)`, `(FV-LIM)_s`, `(B_tun)` and Smith `E` remain `OPEN`.** No report external material (report verified survey) supplies a weak-coupling 4D estimate closing any of them. Clay is still unsolved; an external public claim October is existence-only; all external one-box/purity/conditional reductions have open seeds. **No a candidate result or actual-Wilson breakthrough is claimed here.**
2. **Exact state map (`PROVED` unpacking of report/05, report, report, report):** at fixed principal box `s>0` one has
   - `(P)_s`: ordered finite spectral convergence `E_{e,j}^{(N,s)} → E_{e,j}^{(\infty,s)}<∞` (no escape);
   - `(CTL)_s`: every sector Laplace trace `L_{e,N}^{(s)}(t)` converges finite for **every** `t>0`;
   - `(FV-LIM)_s`: `(CTL)_s` **and** an infinite-atom discrete limit in every sector, equivalently `(CTL)_s ∧ (P)_s`;
   - `(B_tun) ⇔ ∃s>0 ∀N≥N₀: X_N(s)≤1/8192`; under `(CTL)` at all `s`, `(B_tun) ⇔ ∃s: X_cont(s)≤c` with `c=1/8192=2^{-13}`, `δ=e^c−1=1.220777633838×10⁻⁴`; `(B_tun)` needs only a **single-time** trace and is strictly weaker than `(P)` or `(CTL)`.
3. **New exact correction to `CTL_RG` (report) and `CTL_LIMIT` (report), `PROVED`:** the restriction to **odd** block factor `L` is unnecessary for the straight-path block map. Aligning the coarse centre-twist plane with fine plane `Lc` gives the exact configuration intertwining `Q_b∘C_k^{fine}(Lc)=C_k^{coarse}(c)∘Q_b` for **every** `L≥2`; hence `J C_k^{coarse}=C_k^{fine} J`, sectorwise nonzero spectra match, and `(CTL)_s ⇔ (RG-LIM)_s` holds along `N_K=L^K N_0` for **all** integer `L≥2` (including `L=2`). Verified by enumeration for `L=2,3,4` and by exact 2D `Z_2` Wilson twisted traces in `checks.py` §2-3. (Total spectrum identity was already all-`L`; only the stated oddness and its holonomy-times-`L` justification are corrected.)
4. **New abstract classification lemma, `PROVED` (tightness-escape for `(CTL)_s`):** with excited spectral measures `μ_N=Σ_j δ_{E_{N,j}}`, `L_N(t)=∫e^{-tE}dμ_N`, define `(U)` `∀t>0 sup_N L_N(t)<∞` and `(V)` vague convergence `μ_N→μ` on `[0,∞)`. Then `(CTL) ⇔ (U) ∧ (V to a limit μ with Laplace transform L)`. Vanishing tails under `(U)` make the equivalence quantitative; `(P)` does not control UV multiplicity (explicit low-level counterexample), and `(V)` without `(U)` admits exponentially escaping mass (`μ_N=δ_1+e^Nδ_N`). A Vitali/analytic-continuation corollary reduces all-`t` convergence above a level to convergence at one accumulation point plus `(U)` below it.
5. **External audit (verified through report primary evidence):** Cohen’s “One phase or many?” (Nov 27, 2026) proves *claimed* Lean equivalences only for **uniqueness of phase (U1)** inside an external public claim’s formal hierarchy; it does **not** prove uniqueness, `(CTL)_s`, `(P)`, `(FV-LIM)`, or a gap, and its Lean build is not replayed by us. `arhancanli/yang-mills-mass-gap` (Dec 22-23, 2026) is an unrefereed WIP conditional reduction relative to an external public claim’s *informal* 15 Nov construction, with **no licence** (cite only), thresholds `0.058` (open), `1/46` (Lean test), seed `b≤0.91`; its `D(n)` test is a **different functional** (raw cubic double-box defect) from our normalized aspect-2 single-box trace `X_N(s)`. Its claimed obstructions (coupling non-uniformity `D≥0.35n²`, Higgs phase `D≥2.30`, `θ=π`, odd topological charge) are candidate constraints for its test class, not inputs to 4D Wilson. The numerical equality `2^{-13}=1/8192` between its old threshold and our `c` is a **false friend**, not an identity.
6. **Top three concrete attacks** (details §5): (A1) prove fixed-coarse compactness `(UB)_s`/`(ALIM)_s` for the exact coarse actions `A_K^{(N_0)}` on the fixed torus, with explicit uniform analytic/Schatten bounds; (A2) prove the tightness input `(U)` plus convergence at one accumulation point (Vitali propagation) and attack `(P)` via infinite-atom lower bounds; (A3) push `L=2` sector-resolved exact RG-limit plus external obstruction/statement-fidelity checks (homogeneous-Higgs and topological-charge barriers, Cohen phase equivalence) as a cheap falsification triangulation.

---

## 1. State map for Opening 4

### 1.1 Exact definitions and principal-box dictionary (`PROVED`/`QUOTE`)

Fix physical box scale `s>0`, lattice spacing `a_N=1/N`, spatial lattice torus side `2T_N` with `T_N=⌊Ns⌋` (`s_N=T_N/N→s`), normalized positive trace-class Wilson transfer operator `R_{N,s}=T_{N,s}/‖T_{N,s}‖` on gauge-invariant spatial wavefunctions `H_{T_N}`; `H_{N,s}=-N log R_{N,s}≥0`; centre decomposition `e∈K=Z_2^3`; ordered eigenvalues `E_{e,j}^{(N,s)}` (`j≥j_e`, `j_e=1` neutral, `0` flux); excited traces
`L_{e,N}^{(s)}(t)=Σ_{j≥j_e} e^{-tE_{e,j}^{(N,s)}}`, `t>0`, and `X_N(s)=log Tr R_{N,s}^{T_N}=log(1+Σ_e L_{e,N}^{(s)}(s_N))`.
These are exact finite-`N` identities (`PROVED`, report (1.4)-(1.6), report §1); no continuum input is used.

| Object | Exact statement | Current status for actual 4D SU(2) Wilson |
|---|---|---|
| `(P)_s` (report) | Exists self-adjoint `H^{(s)}` with compact resolvent such that `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}<∞` for all `e,j`; no spectral weight escapes | **OPEN** (equivalent to continuum finite-box Hamiltonian construction) |
| `(CTL)_s` (report Def. 2.2) | `∀e∈Z_2^3, ∀t>0: L_{e,N}^{(s)}(t)→L_{e,∞}^{(s)}(t)<∞` | **OPEN**; no actual-SU(2) counterexample known |
| `(FV-LIM)_s` (report/EFT_GAP Def. 2.3) | `(CTL)_s` and the limit in every sector is Laplace transform of a discrete infinite spectrum with finite multiplicities (`E_j→∞`), i.e. compact-resolvent `H_∞(s)` with trace-class Gibbs semigroup | **OPEN**; under Theorem 2.1 of report, `(FV-LIM)_s ⇔ (CTL)_s ∧ (P)_s`; at least as strong as `(P)_s` alone |
| `(RG-LIM)_s` (report) | Along `N_K=L^K N_0`, fixed-coarse-spacing traces `L_{e,N_0}^{(s)}(t; A_K^{(N_0)})` converge for all `e,t>0`, `A_K^{(N_0)}=B_L^K A_{W,β_{N_K}}` | **OPEN**, exactly equivalent to `(CTL)_s` along the cofinal sequence (for all `L≥2` by §2) |
| `(B_tun)` | `∃t_0>0 ∀N≫1: X_{(2T_N)^3}(T_N;β_N)≤c=1/8192` (pinned version; moving-box equivalent up to dyadic shift) | **OPEN**; single-time trace; strictly weaker than `(P)` and `(CTL)` (escape counterexamples satisfy it) |
| `E` (Smith) | `∃ℓ_0,K ∀N≥K: D_N(h;ℓ_0)≤2/137` | **OPEN**; `E ⇔ FVC(dyadic j≥12)`; under `(P)/(CTL)_s/(FV-LIM)`, `(B_tun) ⇔ ∃s X_cont(s)≤c` and `E ⇔ ∃s D_cont(s)≤2/137` (one-way `(B_tun)⇒E` unconditional) |

Thresholds used repeatedly (`PROVED`, checked): `c=1/8192=2^{-13}=1.220703125×10^{-4}`; `δ=e^c−1=1.220777633838×10^{-4}`; `log(1/δ)=9.010852311502`; all-sector-gap sufficient/necessary threshold under `(B°)`: `s·γ_all≥log(1/δ)=9.010852311502`; weak-branch free-gluon trace `X_free=2.9541078015>c`; constant-holonomy rotor crosses only at `β_eff=0.024729` (outside EFT).

### 1.2 What is proved vs claimed vs open (scout map)

**Proved finite-`N`/abstract/conditional (`PROVED` or `PROVED-CONDITIONAL` on named open inputs):**
- Exact Laplace-spectral reconstruction: under `(CTL)_s`, unique ordered eigenvalues in `[0,∞]` with integer multiplicities, ordered extended-real convergence `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}` and canonical diagonal `H^{(s)}` (report Thm 2.1-2.2). Finite atom number in a sector ⇔ escape of all higher levels, so `(P)` is strictly stronger than `(CTL)` and `(B_tun)`.
- Reflection positivity is preserved by exact Haar block pushforward (`⟨FθF⟩_{B_L A}=⟨(F∘Q_b)θ(F∘Q_b)⟩_A≥0`), and `(ALIM)_s` (uniform local-action convergence + analytic/Schatten bounds) ⇒ `(CTL)_s` with `H_∞` the fixed-spacing transfer Hamiltonian (`PROVED-CONDITIONAL`; `PROOF SKETCH WITH GAPS` for trace-norm/all-`t` details, report Prop. 2.1); compactness `(UB)_s` ⇒ subsequential version.
- Exact block-spin spectral equivariance `spec_{≠0}(T_A(LS)^L)=spec_{≠0}(T_{B_L A}(S))` (total for all `L≥2`) and sectorwise for straight-path blocking all `L≥2` (§2); `λ_i(B_L A,S)=λ_i(A,LS)^L`; `E_{e,j}^{(N/L,s)}(B_L A)=E_{e,j}^{(N,s)}(A)`, all sector traces invariant.
- Exact 2D SU(2) Wilson benchmark: tuned `N^2[−log(I_2(β_N)/I_1(β_N))]=σ` gives `E_{1/2}=2σs` exactly, `E_j→(8σs/3)j(j+1)`, all-`t` sector trace convergence, `X_cont(s)=log Σ_{j∈½Z≥0}e^{-(8σs^2/3)j(j+1)}`, threshold `s*=2.122598951/√σ` (`checks.py` §5 re-derives `s*=2.122598951` at `σ=1`). Exact 2D `Z_2` analog: `X=log(1+e^{-2σs²})`, same `s*`. Non-vacuous for 2D, **not** 4D.
- Fixed-cutoff spin truncations are non-uniform: single-link convolution retained mass for fixed spin cutoff decays `O(β^{-3/2})`, typical spin `~√β`; 1×1×1 exact truncation error grows to 3.2% (`nmax 2→3`) at `β=1` (`PROVED`+`NUMERICAL`, report §4).

**Counterexamples / obstructions (`COUNTEREXAMPLE`, abstract or fixed-coupling/reduced models only):**
- RP + exact block-spin abstract families: `E_{K,j}=log K+j−1` gives all-`t` trace limit `0` and total escape (`(CTL)` holds, `(P)` fails); alternating `O(1)` level `E_{K,1}∈{1,2}` gives nonconvergent traces (`(CTL)` fails); low-level `E_{N,j}=j` plus `⌊e^N⌋` levels at `E=N` gives low-level convergence but `L_N(0.5)→∞` and wrong `t=1` limit (`(P)` partial, `(CTL)` fails).
- Exact 2D `Z_2`/SU(2) Wilson at fixed bare coupling: total escape, all traces `→0`; scale-tuned with oscillating `σ_N∈{1,2}`: `E_{1/2}` alternates, `(CTL)` fails.
- Actual 4D SU(2) at fixed strong coupling `0≤β_W<β_c=0.00183686636…` (or exactly `β=0`, rank-one): uniform lattice gap ⇒ every fixed level escapes and all-`t` traces `→0` (`PROVED-CONDITIONAL` on quoted KP/FVC bounds; not principal tuning). At fixed `β` the tuned weak-coupling expansion is not applicable; this is not a counterexample along `β_N≈c_1^{-1}log N`.

**Open:** actual 4D principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)_s`, `(B_tun)`, `E`, and any actual-Wilson principal-tuned counterexample. A counterexample would require nonconvergence/escape of the fixed-coarse-spacing exact coarse-action spectral traces `A_K^{(N_0)}` (`(RG-LIM)_s` fails), a dynamical assertion beyond positivity/RP/block-spin bookkeeping (report §3.4, report §5.5).

**External claims (`CLAIMED`, not independently re-proved by us; credited with licences/URLs):**
- **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, 9,477 Lean files: Wightman QFT from 4D Wilson lattice for every simple compact G; README/committee explicitly no unique infinite-volume limit and **no mass gap**. No `E/(H1)/(H2)/P` input; statement/consumer/Lean architecture reference only (report §0-1, §3.1).
- **an external public claim informal 15 Nov** (`an external public claim-informal-20261115`, `continuum-yang-mills-theory.pdf`, 9,137,044 bytes; not Lean-replayed here): base assumed by arhancanli. Treat as `CLAIMED`.
- **Cohen, “One phase or many?”** (2026-11-27, `<https://othermindset.com/papers/one-phase-or-many-v1.pdf>`, raw `the working archive`): claimed Lean 4.32 build (~130 lemmas, 8 files, standard axioms, no sorry) inside an external public claim hierarchy (`Reads`, instance `openaiReads`), equivalences for phase uniqueness `(U1)`: one phase ⇔ lattice limit clusters ⇔ `UniqueHeat` ⇔ character space ≤1 point; dimension-four phase dependence only via condensates; does not settle uniqueness and does not treat (U2) subsequence independence. Licence not verified on our copy → cite only. **Mismatch:** this is not a gap theorem and not a `(CTL)_s`/(FV-LIM) theorem; our `H^{(s)}` spectral limits are unrelated objects. No substitution for `(CTL)`.
- **arhancanli/yang-mills-mass-gap** (created 2026-12-22, pushed 2026-12-23T02:16:50Z `8e419872`; **license None** → cite only, do not copy; WIP, internal AI referees only, README: “mass gap is NOT proved”): one-box reduction relative to an external public claim 15 Nov construction. Open inequality `limsup_N max_{|b−b̄|≤ε(R₀)} [2 log Z(n;(2n)^3) − log Z(2n;(2n)^3)] < 0.058` (SYLforge threshold); Lean step-a one-box test threshold `1/46`; small box `2×4^3` SU(2) tested `0<b≤0.91` (threshold `0.0445`); gap conclusion `≥0.035/R₀`; lattice length route `exp(σb)` with `σ<4.03` (open; AF predicts `2.69`) and transport `d>0.1717` (open; one loop `0.2575`). Prior art credits an external public claim Haldane, Grover `arXiv:2611.07400`, Bhattacharjee-Bhattacharya-Lockwood-Romanov-Sessford-Singha Roy v4, Rémondière, Maloney, rStation #4, SYLforge, da Silva Jr, Misumi. Claimed Theorem 4 obstructions for its `D(n)` test (see §4.2).
- **Other report verified external comparators:** da Silva Jr Zenodo 25508176 (MIT; Lean reduction to `D_ret(L)≤0.058` seed at some even `L≥256`, open; 10,172 modules); SYLforge (no peer review/full verification claimed; 4D gap open); Rémondière Zenodo 24287758 v1.3.2 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0; SU(3) threshold `1/48`); George Zenodo 23227070 (CC-BY-4.0; localization obstruction + purity bootstrap `1/4096`); an external public claim Haldane gap (Sept 24, 2026) + Grover `arXiv:2611.07400`; rStation #2/#4/#10/#11/#20 (AI-generated, no explicit licence, cite only, all `CLAIMED`); Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0); Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap` (Apache-2.0, 396 Lean files, no sorry; Hexagon `2611.00321v2`/`2611.00369v2` CC-BY-4.0; **3D, not 4D**); Misumi `arXiv:2612.00849` (R²×T², fixed compact N); Piazza-Shen `arXiv:2610.35286` (2D LSI); Shen `arXiv:2611.39042`; Nissim `arXiv:2510.22788`; Aronow-Lopatto Hexagon `2610.00512v1`; Yi Yu Zenodo 25530047 (no licence; certified SU(3) plaquette bounds β=6, fixed spacing). **No external verified estimate closes a 4D Wilson step.**

---

## 2. Exact correction: even-`L` sectorwise block-spin equivariance (`PROVED`)

### 2.1 Setup and statement

Use the straight-path isotropic block map `Q_b` of `RG_CROSSOVER_ATTACK`/`EF_ENDPOINT_RG_ROUND2` (1.1): for coarse spatial torus `Λ_S^3` and `L≥2`, `V_{y,μ}=∏_{j=0}^{L-1}U_{Ly+j e_μ,μ}`, `μ=0,1,2,3`, with exact pushforward action `e^{-(B_L A)(V)}=∫_{Q_b^{-1}(V)}e^{-A(U)}dν_V(U)`. Let `C_k^{c}` (`k∈Z_2^3`) be the coarse centre-twist unitary multiplying coarse links of direction `μ` in a fixed coarse coordinate plane `y_μ=c` on the right by `-1` (Smith §4.8 / `OS_TRANSFER_GAP`); let `C_k^{f}(Lc)` be the fine plane twist at the aligned fine plane `x_μ=Lc`.

> **Proposition 2.1 (aligned twist intertwining; `PROVED`).** For every `L≥2` (even or odd), every coarse plane `c`, and every fine configuration `U`,
> `Q_b(C_k^{f}(Lc)\,U)=C_k^{c}\,Q_b(U)`.
> Consequently on gauge-invariant spatial functions (`Jf=f∘Q_b`), `J C_k^{c}=C_k^{f}(Lc) J`; the sector projections `Π_e=(1/8)Σ_k(-1)^{e·k}\mathsf C_k` are preserved; and for all `M≥1` the sectorwise power-trace identity holds:
> `Tr(Π_e^{c} T_{B_L A}(S)^M) = Tr(Π_e^{f} T_A(LS)^{LM})` (with sector label `e` matching), hence `E_{e,j}^{(N/L,s)}(B_L A)=E_{e,j}^{(N,s)}(A)` and `L_{e,N/L}^{(s)}(t;B_L A)=L_{e,N}^{(s)}(t;A)` for **every** integer `L≥2`.

**Proof.** A coarse link `V_{y,μ}` with `y_μ=c` is the product of fine links with base `x_μ=Lc+i`, `i=0,…,L-1`, at transverse base `L y_⊥`. Flipping all fine links of direction `μ` based in the fine coordinate plane `x_μ=Lc` flips exactly the first factor `i=0` of each such coarse link, and no other coarse link factor (links of direction `μ` with base `x_μ=Lc+i`, `i≥1`, belong to the same coarse links and are not flipped; links of other directions lie in different plane bases and are untouched by `C_k`). Thus each coarse link in plane `y_μ=c` is multiplied by `-1` once and all other coarse links are unchanged, i.e. `Q_b(C_k^{f}(Lc)U)=C_k^{c}Q_b(U)`. Equivariance of `C_k` under `Q_b` gives `J C_k^{c}=C_k^{f}(Lc)J`, hence `J Π_e^{c}=Π_e^{f} J` (same character table). The partition-function pushforward with twist insertions (or equivalently the Haar disintegration with the aligned plane twist) gives `Tr(T_{B_L A}(S)^M C_k^{c})=Tr(T_A(LS)^{LM} C_k^{f}(Lc))`; summing with `(-1)^{e·k}/8` yields the sectorwise identity. The energy and trace identities follow as in report Theorem 1.1 by `N'=N/L` and `E=-N'log r_c=-N log r_f`. ∎

### 2.2 Where prior reports overstated the hypothesis (erratum)

`CTL_RG` (report) §1.2 and `CTL_LIMIT` (report) §2.1 restrict Theorem 1.1(3)/eq. (2.3) to **odd** `L` and justify it by saying pulling back a coarse centre twist multiplies the holonomy by `L`. That justification is not the correct geometric map: the coarse twist is a *plane* twist on the coarse lattice, and its pullback is the aligned fine plane twist with eigenvalue of order 2 for every `L` (not an `L`-fold multiple). The total nonzero-spectrum identity was already proved for all `L≥2`; §2.1 shows the sectorwise identity and hence Corollary 1.2 `(CTL)_s ⇔ (RG-LIM)_s` also hold for all `L≥2`. Nothing in the earlier conclusions changes except that the odd-`L` restriction can be dropped for the straight path map; for other block maps with gauge-covariant averages the aligned-plane intertwining is an additional hypothesis and odd-`L` claims should not be transferred without proof.

### 2.3 Exact checks

`checks.py` §2 enumerates all fine `Z_2` configurations on 1D spatial cycles for `(L,S)=(2,2),(2,3),(3,2),(3,3),(4,2),(4,3)` and verifies `Q_b(C_f^{Lc}U)=C_c Q_b(U)` (up to 4,096 configurations × `S` planes); §3 verifies the exact 2D `Z_2` Wilson twisted trace identity `1−(tanhβ)^{LS·LM}=1−(tanhβ_c)^{S·M}`, `tanhβ_c=(tanhβ)^{L²}`, for `L=2,3,4`, `S=2,3,4`, `M=1,2,3`, `β=0.3,0.5,1.0` (even `L=2,4` included; error 0 within float precision). This is a finite-model check of the exact algebra, not 4D Wilson data.

---

## 3. Tightness-escape classification for `(CTL)_s`, `(P)`, `(FV-LIM)_s` (`PROVED` abstract)

### 3.1 Classification lemma

Let `(E_{N,j})_{j≥1}` be nondecreasing in `[0,∞)` with finite multiplicities for each `N`, `μ_N=Σ_j δ_{E_{N,j}}`, and `L_N(t)=∫e^{-tE}dμ_N(E)<∞` for every `t>0`. Define:
- `(U)` *uniform exponential tightness*: `∀t>0, sup_N L_N(t)<∞`;
- `(V)` *vague convergence*: `μ_N→μ` vaguely on `[0,∞)` (i.e. `∫φ dμ_N→∫φ dμ` for every continuous compactly supported `φ`), for a locally finite measure `μ` with finite Laplace transform `L_μ(t)<∞` for all `t>0`;
- `(CTL)`: `∀t>0, L_N(t)→L(t)∈[0,∞)` exists.

> **Theorem 3.1 (`PROVED`).**
> (a) `(CTL) ⇒ (U)` and `(V)` (to the unique measure `μ` of report Theorem 2.1, whose Laplace transform is `L`), and `L(t)=∫e^{-tE}dμ`.
> (b) Conversely `(U) + (V to μ) ⇒ (CTL)`, with the same limit `L_μ(t)` for every `t>0`.
> (c) In general `(V)` alone does not imply `(CTL)`, `(U)` alone does not imply `(CTL)` or `(V)`, and `(P)` (ordered convergence of each fixed level in `[0,∞)`, or even low-level convergence plus `sup_N E_{N,j}<∞` for each fixed `j`) does not imply `(CTL)` (UV multiplicity may diverge) nor does `(CTL)` imply `(P)` (escape).
> (d) Under `(CTL)`, `(FV-LIM)` ⇔ infinitely many finite atoms in every sector ⇔ `(CTL) ∧ (P)`; finite atom number in a sector ⇔ all higher ordered levels escape `E_{N,j}→+∞`.

**Proof.** (a) Convergence at each `t>0` gives `(U)`. Fix a compact `[0,M]`; `μ_N([0,M])≤e^{tM}L_N(t)` for any fixed `t>0`, hence local uniform boundedness. Helly’s selection theorem gives subsequential vague limits `ν`. For any subsequence `μ_{N_k}→ν` and any fixed `t>0`, split at `R`: on `[0,R]` dominated convergence gives `∫_{[0,R]}e^{-tE}dμ_{N_k}→∫_{[0,R]}e^{-tE}dν`; the tail is bounded by `e^{-(t/2)R}L_{N_k}(t/2)≤C e^{-(t/2)R}` uniformly under `(U)` at `t/2`. Hence `L_{N_k}(t)→∫e^{-tE}dν`; uniqueness of the Laplace transform on locally finite measures with exponential moments gives `ν=μ` from Theorem 2.1. Since every subsequential vague limit is `μ`, `μ_N→μ` vaguely.
(b) For any `t>0`, tail bound `∫_{E>R}e^{-tE}dμ_N≤e^{-tR/2}L_N(t/2)` is uniform by `(U)`; compact convergence under `(V)` and the tail bound give `L_N(t)→L_μ(t)`.
(c) Examples in §3.2 and `checks.py` §4.
(d) report Theorem 2.1/2.2 and Remark 2.2a; if finitely many finite atoms remain, `E_{N,j}→+∞` for larger `j` by the same theorem’s portmanteau argument. ∎

> **Corollary 3.2 (Vitali propagation; `PROVED`).** Suppose for some `a>0`, `sup_N L_N(a)<∞`, and `L_N(t)` converges at a sequence `t_m→t*` with `t*>a` (or at any set with an accumulation point in `(a,∞)`). Then `z↦L_N(z)=∫e^{-zE}dμ_N` is analytic on `Re z>a` and uniformly bounded by `sup_N L_N(a)<∞`; Vitali’s theorem gives convergence on the whole half-plane `Re z>a`, in particular `L_N(t)` converges for every real `t>a` (and at `t=a` if `L_N(a)` converges separately). In particular, to prove `(CTL)` from finite-`N` data it suffices to prove `(U)` at arbitrarily small `a>0` (UV-tail control) plus convergence at one accumulating family of times above each `a`.

**Scout interpretation.** `(CTL)_s` factors into two logically distinct requirements: **(i) spectral/tightness compactness `(U)` at small `t`** (uniform control of the density of states / UV multiplicity; exactly what fails in the low-level escape example), and **(ii) uniqueness of the vague spectral limit `(V)`** (no oscillating `O(1)` levels or nonconvergent coarse action). A single-time limit `L_N(s)` bounds nothing at smaller `t`; this is why `(B_tun)` is strictly weaker than `(CTL)`.

### 3.2 Four-regime dictionary and exact checks

| Regime | Example spectral family | `(P)` | `(CTL)` | `(U)` | `(V)` |
|---|---|---|---|---|---|
| Non-escape convergent | 2D tuned SU(2)/`Z_2`; abstract `E_{N,j}=j+1/(Nj)` | holds | holds finite nonzero | holds | holds |
| Escape, all-`t` trace limit `0` | `E_{N,j}=log N+(j−1)`; fixed-`β` 2D SU(2); 4D fixed strong coupling (`PROVED-CONDITIONAL`) | fails (all levels escape) | holds with `0` (`L_N(t)=N^{-t}/(1−e^{-t})→0`) | holds at each fixed `t` (`sup_N L_N(t)=1/(1−e^{-t})<∞`; note `sup_N L_N(t)` grows as `t↓0`) | holds to `μ=0` |
| Low-level convergence, trace diverges | `E_{N,j}=j (j≤N)`, `⌊e^N⌋` levels at `E=N`, tail `N+k` | low levels converge, no uniform escape statement | fails (`L_N(0.5)→∞`; `t=1` limit `1+1/(e−1)=1.58198` vs low sum `0.58198`) | fails | fails (local counting unbounded) |
| Oscillating `O(1)` level | `E_{N,1}=1`/`2` alternating, escaping tower `j≥2` | fails/escapes? `E_{N,1}` no limit | fails (`e^{-t}` vs `e^{-2t}`) | holds | fails (two vague limits) |
| Vague but exponentially escaping mass | `μ_N=δ_1+e^Nδ_N` | fails (level 2 escapes; level 1 fixed) | fails at `t=0.5`; `L_N(2)→e^{-2}` | fails | holds to `δ_1` |

Exact arithmetic in `checks.py` §4: total-escape threshold `L_N(t)≤δ` occurs at `N≥4.33×10^8` (`t=0.5`), `N≥12958.8` (`t=1`), `N≥97.33` (`t=2`) - showing single-time `(B_tun)≤c` can hold while `(P)` fails maximally; low-level `log10` high part grows `3.13, 6.26, 9.39, 12.53, 18.79, 25.05` at `N=4,8,12,16,24,32` for `t=0.5`; alternating trace limits `0.367879` vs `0.135335` at `t=1`; exponential escape `L(0.5)=55.2→1.63×10^5` while `L(2)→0.135335`.

---

## 4. External integration and statement audits (via report primary evidence)

### 4.1 Cohen “One phase or many?” - useful vocabulary, not an opening-4 input

- **What it establishes (`CLAIMED`, Lean not replayed):** within an external public claim’s formal objects (`Reads`, `openaiReads`), phase uniqueness `(U1)` is equivalent to clustering of the lattice limit, to `UniqueHeat`, and to character space ≤1 point; dimension-four phase differences are condensates (stress-trace condensate); does not settle `(U1)` or `(U2)` (subsequence independence) or a gap.
- **Mismatch/limits:** our `(CTL)_s`/`(FV-LIM)` is about convergence of renormalized finite-box transfer traces along principal tuning; Cohen’s theorem assumes an external public claim’s lattice limit hierarchy and has no spectral/Laplace/Gibbs statement. It cannot prove `(CTL)_s`, `(P)`, or `(FV-LIM)`, nor supply a gap. Even if full uniqueness/clustering of the continuum limit were known, it would not imply the fixed-box UV trace control `(U)` or `(V)`. Credit Cohen (2026) and use only as statement-fidelity comparator; no licence verified → cite only, do not copy.

### 4.2 arhancanli WIP reduction - audit and non-transferability

- **Object mismatch (important):** arhancanli’s `D(n)=16 log Z(n,n,n,n)−log Z(2n,2n,2n,2n)≥0` is a raw-partition-function double-box defect on cubic boxes (all sides even `n`), and its open inequality is `limsup_N max_{|b−b̄|≤ε(R₀)} [2log Z(n;(2n)^3)−log Z(2n;(2n)^3)]<0.058` at fixed physical `R₀` and bare couplings `β_N(R₀;b)`. Our `X_N(s)=log Tr R_{N,s}^{T_N}` is a normalized aspect-2 single-box transfer trace at fixed bare coupling `β_N`; `(B_tun)` threshold `c=1/8192`; Smith `D_N` weighted sum threshold `2/137`. **They are not the same functional and thresholds do not translate.** In particular the old `0.058`-predecessor threshold `2^{-13}` equals our `c=1/8192` numerically but is a coincidence (`checks.py` §6). Their `1/46≈0.02174` is a Lean lattice one-box threshold; `0.058` is the open continuum inequality; neither equals `1/8192`.
- **Claimed content (`CLAIMED`, internal AI referees only, no licence):** conditional reduction relative to an external public claim 15 Nov; gap `≥0.035/R₀`; small box `2×4^3` SU(2) up to `b≤0.91` (seed only); length bound `σ<4.03` open; transport `d>0.1717` open. README explicitly: mass gap NOT proved. Credit: arhancanli, an external public claim 15 Nov, SYLforge, da Silva Jr, Bhattacharjee et al., Misumi, Grover, an external public claim Haldane, Maloney, Rémondière, rStation; cite only, no copying.
- **Claimed Theorem 4 obstructions (for their `D(n)` test; not our `X_cont(s)`):**
  (a) period-2 inhomogeneous plaquette strengths `0,b`: `D(n)≥0.35n²` for all even `n` once `b≥b_0` (coupling non-uniformity; excludes every fixed `q`);
  (b) homogeneous coarse action with positive Wilson-loop couplings in Higgs phase: `D≥2.30` every even size;
  (c) `θ=π`: `D≥4log(4/3)=1.15` every even size/coupling;
  (d) `θ=0`, `D(n)≤2^{-13}` forces odd topological charge probability `≥0.34` in box `2n`.
  **Scout assessment:** these are `CLAIMED` (unverified here), concern a different defect and do not directly obstruct `(CTL)_s` or `(RG-LIM)_s`; however, (b) is a warning that positivity of Wilson-loop couplings/homogeneous coarse action does not force a one-box trace gap, and (a)/(d) indicate why uniform-in-coupling or purely local positivity proofs of compactness fail. The exact coarse action `A_K^{(N_0)}` at fixed `β_N` is translation-invariant and homogeneous (unlike (a)), so (a) does not apply verbatim; whether a Higgs-phase coarse action can arise from exact Wilson RG at fixed coarse torus/spacing is open. Do not cite these as 4D Wilson theorems.

### 4.3 an external public claim package and other external results in relation to opening 4

- an external public claim October (Apache-2.0, commit `319ecd5…`): Lean-checked existence construction; explicitly lacks uniqueness of infinite-volume limit and mass gap; no principal-box spectral convergence theorem. Use as consumer/statement-fidelity reference only. `an external public claim-YM-20261104`, QCD/chiral: related work not the Millennium problem. No copied unlicensed files (Alpöge-Sussman license None → cite only).
- Shoal `shoal/yang-mills-mass-gap` issues #8/#11: rerun/verification protocol and Alpöge-Sussman statement limits (SU(2), one observable, subsequential, no mass gap); no opening-4 input.
- Purity-bootstrap lineage (an external public claim Haldane, Grover `arXiv:2611.07400`, rStation #2/#4/#10/#11/#20, Francescato 3D SU(2), da Silva, Maloney, George): all finite-system/conditional seeds with open weak-coupling inequality; no 4D principal-box trace convergence. Compare method templates only; no direct `E/H1/H2/P` estimate.
- 3D Goldstein-Guevara abelian Higgs (Apache-2.0, 396 Lean files, no sorry; Hexagon `2611.00321v2`/`2611.00369v2` CC-BY-4.0), Misumi `arXiv:2612.00849` (R²×T²), Piazza-Shen `arXiv:2610.35286` (2D LSI all couplings), Nissim `arXiv:2510.22788`: adjacent/lower-dimensional rigor; not 4D `(CTL)_s`.

---

## 5. Top three concrete attacks for Opening 4

### Attack 1 - Prove fixed-coarse compactness `(ALIM)_s`/`(UB)_s` for the exact coarse actions `A_K^{(N_0)}`
- **Target:** at fixed `N_0` and fixed coarse torus (`2sN_0` sites), show the exact coarse action family `A_K^{(N_0)}=B_L^K A_{W,β_{N_K}}` has uniformly bounded local densities in a compact analytic class plus uniform Schatten-`p` bounds on `T_{A_K}`; then report Prop. 2.1 yields `(CTL)_s`, `(P)` if limiting `T` injective, and a fixed-spacing continuum Hamiltonian.
- **Concrete first deliverables (one slot):** (i) package the exact pushforward bound in terms of `β_{N_K}`-uniform complex-strip analyticity (Herglotz/real-analytic transfer toy of report/078/080 is the kill test: zero-free strip alone does not bound the coarse action; need quantitative strip bound and Schatten norm); (ii) test on the exactly soluble 2D `Z_2`/SU(2) and `2+1D Z_2` matrices at fixed coarse scale; (iii) prove or refute a finite-dimensional obstruction: an explicit family of exact pushforward actions (block-spin-equivariant RP) on the fixed coarse torus with unbounded coarse density but convergent traces (shows `(ALIM)` is sufficient not necessary) or with bounded density yet nonconvergent traces (would kill `(ALIM)` as a route).
- **Why concrete:** `(ALIM)_s` is the only currently written sufficient condition implying full `(CTL)_s` with trace-norm continuity; its proof reduces to a finite-torus analytic/Schatten estimate at fixed coarse spacing, independent of the continuum. **Kill test:** fixed-`β` 2D `Z_2` escape and fixed-strong-coupling 4D escape show positivity/RP alone gives no compactness; any proposed bound must use the tuning `β_N≈c_1^{-1}log N` and cannot be uniform in `β`.

### Attack 2 - Attack the tightness input `(U)` + unique vague limit via Vitali propagation and infinite-atom criterion
- **Target:** prove (or bound) `(U)`: `sup_N L_N(t)<∞` for small `t>0` (UV-tail/density control), plus convergence at one accumulation family `t_m→t*` to get all-`t` convergence by Corollary 3.2; then prove `(P)` at one `s` by showing each sector’s limit Laplace measure has infinitely many atoms (or at least the neutral/flux traces used in `(B_tun)`).
- **Concrete first deliverables:** (i) state a quantitative finite-`N` target for `(U)` at `t=a` in terms of the compact resolvent/Schatten-`p` constants of `R_{N,s}`; compare with existing strong-coupling KP bound and positive-positivity law `N_pos(β)/β→α_*=2.233423…` (fixed spin cutoffs fail at `β_N→∞`); (ii) use exact 2D tuned dynamics as calibration: compute `U`-bound constants and see how `t→0` blows up with density of states; (iii) use report §3.3 low-level example as formal kill test for any proof that controls only finitely many levels or only `t` at one point; (iv) attempt to prove `(P)` conditional on `(CTL)` via atom lower bounds from finite-volume diagonalization/trial functions (e.g. 2D exact gives infinite atoms; in 4D need a lower bound on `#{E_{e,j}≤M}` or non-finiteness of limit measure - likely as hard as a gap/bulk density statement).
- **Why concrete:** it splits `(CTL)_s` into an analytic UV-tail problem `(U)` and a weak-convergence/uniqueness problem `(V)`, each falsifiable separately; Vitali shows finite interval convergence is enough for tail times, narrowing the missing target. **Kill test:** `μ_N=δ_1+e^Nδ_N` shows `(V)` without `(U)` is insufficient; alternating-level example shows `(U)` without `(V)` is insufficient; both are positive trace-class realizable.

### Attack 3 - Exact `L=2` sector-resolved RG-limit + external obstruction triangulation
- **Target:** exploit the corrected even-`L` equivariance (§2) to take `L=2` at every blocking step and formulate `(RG-LIM)_s` as convergence of the **eight sector traces** of `A_K^{(N_0)}` on a fixed coarse torus (`N_0` fixed; smallest `2×2×2` coarse torus if `s,t` compatible) - a finite-dimensional-at-each-`K` but infinite-dimensional transfer problem. Triangulate with external obstructions/statement audit instead of importing them.
- **Concrete first deliverables:** (i) write the exact finite-coarse `L=2` recursion for `A_K` and identify the minimal fixed coarse torus supporting the even-`L` sector identity (check indexing/floor compatibility for principal box `(2s)^3` with `s` not integer); (ii) translate arhancanli Theorem 4 claims into precise tests on this fixed-coarse family: which obstructions require inhomogeneous couplings (a) or `θ` (c,d) and therefore do **not** apply to translation-invariant `θ=0` exact Wilson pushforwards, and which (b, Higgs phase) could in principle apply to a homogeneous positive coarse action; state explicitly the missing link (their `D` vs our `L_{e}` traces); (iii) verify numerically in 2D exact models and `2+1D Z_2` finite matrices that sector traces along `L=2` blocking agree (already algebraically exact; test `K`-step coarse action on a small 2+1D torus) and record any counterexample to `(ALIM)` in a controlled family.
- **Why concrete:** replaces odd-`L` restriction with the simplest `L=2` recursion, produces a fixed finite coarse torus target for future exact/numerical work, and prevents false import of external thresholds/obstructions into our engine. **Kill test:** any claimed transfer of arhancanli’s `0.058`/`1/46`/`2^-13` or obstructions to `(CTL)_s` must first map `D(n)` to `X_N(s)`; no such map exists in the current sources.

---

## 6. Ledger

| Item | Label | Location / credit |
|---|---|---|
| Definitions `(P)_s`, `(CTL)_s`, `(FV-LIM)_s`, finite-`N` `H_{N,s}`, `X_N(s)`, `L_{e,N}(t)` exact identities | `PROVED`/`QUOTE` | report, report, report; §1.1 |
| Laplace-spectral reconstruction under `(CTL)_s`; `(FV-LIM)_s ⇔ (CTL)_s ∧ (P)_s` | `PROVED`/`PROVED-CONDITIONAL on (CTL)` | report Thm 2.1-2.2; §1, §3.1(d) |
| `(ALIM)_s ⇒ (CTL)_s`; `(UB)_s ⇒` subsequential; RP preserved by pushforward | `PROVED-CONDITIONAL` (`PROOF SKETCH WITH GAPS` for trace-norm all-`t`) | report Prop. 2.1, §2.1 |
| Straight-path even-`L` centre-twist intertwining; sectorwise spectral equivariance and `(CTL)_s⇔(RG-LIM)_s` for all `L≥2` | `PROVED` (new correction; finite checks) | §2; `checks.py` §2-3; corrects earlier working reports odd-`L` justification |
| Tightness-escape classification `(CTL)⇔(U)+(V)`; Vitali corollary; four-regime/counterexample dictionary | `PROVED` (new abstract lemma; examples) | §3; `checks.py` §4 |
| 2D SU(2)/`Z_2` exact tuned `(CTL)` benchmark and `s*=2.122598951/√σ` | `PROVED` (standard Bessel bounds) + numeric check | report §3; `checks.py` §5 |
| Actual 4D principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, `E` | **OPEN** | §0-1, §5 |
| Abstract/2D/fixed-coupling escapes and failures | `COUNTEREXAMPLE` (not actual 4D principal tuning) | report §3; report §5; report §3; §3.2, `checks.py` §4 |
| External claims Cohen, arhancanli, an external public claim, Shoal, purity lineage, 3D/2D results, lead-list | `CLAIMED`/`QUOTE` from report primary evidence; no independent proof here | §4, report REPORT + credits |
| Public submission | pending/submitted via `submit_public.py --wave report --slot report --theme principal` | integrator owns review/commit/push |

**Final one-line status.** For opening 4, actual 4D principal-tuned `(CTL)_s`, `(P)`, and `(FV-LIM)_s` remain OPEN with no external input closing them; the exact new results here are the removal of the odd-`L` restriction from straight-path sector equivariance and a tightness-escape classification of `(CTL)_s` with exact counterexample dictionary and external statement audits (Cohen, arhancanli/an external public claim, 2^-13 false friend), plus three concrete attacks.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
