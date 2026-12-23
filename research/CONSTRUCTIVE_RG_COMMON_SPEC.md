# report - B1 Breach-Direct, Opening 12: Constructive RG and strong-coupling closure

**Slot:** report (Opening 12, B1 Breach-Direct) · **Wave:** report · **Date:** 2026-12-23
**Scope:** common specification of `(CF)_SN` / `(UCA*)`, recoupling sign/positivity, terminal landing `(CB0)/(CB1)` and `(UPT)`, O4 chain links and consumer constants.

---

## 0. Executive verdict

1. **No actual 4D SU(2) Wilson theorem is proved here; `E`, `(UCA*)`, `(CF)_SN`, `(CB0)/(CB1)`, `(UPT)`, `(R0)`, `(O4c)` and the Clay mass gap remain `OPEN`.** Every result below is a precise statement/quantifier repair, a deterministic conditional implication, an exact finite/spin-network computation, or an exact abstract/countermodel separation. **No top-tier/a candidate result/Clay claim.**

2. **Common specification delivered (Definitions D1-D7, §1).** `(UCA*)` is defined with (i) one **fixed** reference measure `μ_0` that is itself KP-small with constants `(a_0,θ_0)`, (ii) one **single compatible translation-invariant** polymer activity family `{w_γ}` on all admissible tori `N≥K`, (iii) the existential order `∃(a,θ_*,μ_0) → ∃n_0^crit(a,θ_*,θ_0) → ∃(n_0,ℓ_0,m_*,K)` with `n_0≥n_0^crit` inside the quantifier, and (iv) combined KP smallness `θ_*≤a/4`. `(CF)_SN(θ_c)` is defined as a uniform absolute-value KP norm bound on the **connected spin-network cumulants** `W^{(N)}` of the terminal density relative to the same fixed KP-small reference with `θ_c≤θ_c^{max}(a)`. Under standard Kotecký-Preiss/Mayer expansion (named input, as in report): `(CF)_SN ⇔ (UCA*)` up to explicit constants (`PROVED-CONDITIONAL`), and `(UCA*) ⇒ E` (`PROVED-CONDITIONAL`). **Reference-smallness is load-bearing** (`COUNTEREXAMPLE`-type obstruction at Wilson `β_eff=2.2`, §2), and literal `(UCA)` without a common specification does not imply `E` (`PROVED` exact counterexample `D≥2.5472>2/137`, §2).

3. **Recoupling positivity/obstruction reconciled with report/187/297 (independent exact proof, §3).** A two-vertex reduction of the weight-8 seam `S_8` gives
   `Amp_{S_8}(m_1^4,m_2^4) = (min(m_1,m_2)+1)/((m_1+1)^4(m_2+1)^4) > 0` for all spins (`PROVED`), with `1/128` at `(m_1,m_2)=(1,1)`, `1/648` at `(2,1)`, `1/2187` at `(2,2)`. This independently confirms report/186/187/188/190/297 that **report's `98/6561` "erratum" is itself an evaluator artifact** (stale pre-fix report value from the orientation-sign bug fixed in report; report and report confirm `1/648`). Consequently the sibling formula stands (`PROVED` for `S_8`), the full-spin support activity `I(S_8;β)>0` for every `β>0` (`PROVED` from positive Bessel coefficients), and report's errata against report/188/190 must be withdrawn. The local no-go remains valid only in the all-δ index-pairing / positive-loop-fugacity class; global full-spin `I(A)≥0` on all connected supports remains `OPEN`.

4. **Terminal landing `(CB0)/(CB1)` and `(UPT)` audit (§4).** Exact implications `(CB0)⇒E`, `(CB1)⇒E`, `(UPT)⇒(R0)⇒E`, `(UPT)⇒(UCA*)` are `PROVED-CONDITIONAL` on their named inputs; exact abstract separations `(R0)⇏E`, `E+(R3)⇏R0`, `(CB0)⇏(R0)`, `(CB0)⇏(UPT)`, `(UCA*)⇏(UPT)` are verified (`PROVED` in the abstract positive-partition class). Canonical inversion constants `1/(16−2^p)` (`1/15` at `p=0`), `16+2^p`, product `17/15`, and `p=4` criticality verified. All actual-Wilson targets `OPEN`.

5. **O4 chain links and consumer constants audited (§5).** Exact DAG check: `O4a`, `O4b+`, `O4c`, `L10_LITERAL`, `P0_BYPASS` have **no path** to any Smith existence/OS target (`T48_14`, `T48_5`, `EXIST_BASE`, `EXIST_OPE`, `EXIST_WARD`, `E1_SCALAR`, `E4_COORD`, `WIGHTMAN_SCALAR`); `O4a/O4b+/O4c` are mutually independent; the audited graph is acyclic; `E` feeds only `E1/E4/Wightman`. O4 constants verified: 23 pairings `1+3+1+3+15`, 463 differentiated monomials `4+27+9+48+375` (vs crude `575≤1024`), 6 legs → `ℓ^24` maxima at `24/48`, `K_2=576eK_1/r_0^2`, Cauchy-min sharpness `2^{T/2}=16` at `T=8`, pointwise correction `N_b^{1+n/2}` (`√(d_G N_b)/2=8.660` at `d_G=3,N_b=100`), `c_G=11/(3π^2)=0.371511`, `c_*=17/(3π^4)=0.0581739`, `γ_2=51/121=0.4214876`. Consumer constants verified: `x_*=0.002711571818`, `s_*=0.002715251454`, `C_*=1708/25`, `q=3416/3425`, `δ_{10}^{max}=9.89266×10^{-4}<x_*`, `4logζ(9)=0.0080255<2/137`, purity comparator thresholds `1/69,1/450,1/4096<2/137<1/48`. O4 remains an optional literal-L10 branch, not a step to `E`.

6. **External adaptation (context only; report survey integrated).** Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) supply a verification/statement-fidelity protocol (no gap input); an external public claim Oct package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files; no uniqueness/gap) is Lean architecture context; `marikgoldstein/qed3-mass-gap` (Apache-2.0; 396 Lean files, no sorry, standard axioms; 3D abelian Higgs only) + `scottnarmstrong/balaban-lean` (Apache-2.0) and `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling area law, not gap) are method/template context only. report confirms no external estimate closes `E/(H1)/(H2)/P`; all conditional reductions (Smith, One Cube, v4, da Silva, arhancanli) have open inputs; rStation/Hexagon AI preprints are unrefereed, cite-only where unlicensed, and give no 4D weak-coupling input.

---

## 1. Common specification (definitions)

**Setting.** `G=SU(2)`, periodic torus `T_N` of side `N` (lattice links/plaquettes `P_N`); a polymer `γ` is a nonempty finite link-connected set of plaquettes, `|γ|` its plaquette count; compatibility `γ~γ'` means `γ∩γ'=∅` (standard polymer gas); translation acts on plaquettes. For an activity `w` write `‖w‖_{KP,a}:=sup_x Σ_{γ∋x}|w(γ)|e^{a|γ|}`.

**D1 (reference-smallness `(R_kp)`).** A fixed translation-invariant reference density `μ_0` (independent of `N`) satisfies `(R_kp)(a_0,θ_0)` if for every admissible `N` the density `dμ_{0,N}` is a polymer gas relative to Haar with a single compatible translation-invariant activity `w_0` satisfying `‖w_0^{(N)}‖_{KP,a_0}≤θ_0` and `θ_0≤a_0/4`. A single-plaquette weight `w_0(U)=Σ_{m≥0}a_m^0χ_m(U)` with `a_0^0=1` qualifies only if its induced connected support activities obey this bound (not automatic, §2). `μ_0=Haar` qualifies with `(a_0,θ_0)=(∞,0)`.

**D2 (`(UCA*)`, repaired uniform common specification).** There exist `a>0`, `θ_*∈(0,a/4]`, a fixed reference `μ_0` satisfying `(R_kp)(a_0,θ_0)` with `a_0≥a`, `θ_0≤a/4`, an integer `m_*≥0` (scale `a_*=L^{m_*}`), `n_0^crit=n_0^crit(a,θ_*,θ_0,μ_0)<∞`, and `ℓ_0∈2M_Bℕ`, `K`, with `n_0:=ℓ_0/a_*∈2M_Bℕ` and `n_0≥n_0^crit`, such that for every `N≥K` and on **both** tori `T_{n_0}`, `T_{2n_0}` the exact terminal density `ρ_*^{(N)}` equals `μ_0 × Ξ(w^{(N)})`, where **one** compatible translation-invariant activity family `{w_γ}` (independent of `N`; wrapping polymers consistently projected from the same local specification) satisfies
`sup_{N≥K}‖w^{(N)}‖_{KP,a} ≤ θ_*`. All constants may depend on `(G,L,h,M_B,ℓ_0,m_*)`; none depends on `N`. The order is explicitly `∃(a,θ_*,μ_0)[(R_kp)] → ∃n_0^crit → ∃(ℓ_0,m_*,K) → ∀N≥K`. This repairs both report defects: no separate specifications on `n_0` and `2n_0`, and `n_0≥n_0^crit` sits inside the existential order.

**D3 (`(CF)_SN`, connected spin-network cumulant bound).** Write the terminal log-density relative to the fixed `μ_0` as `−W^{(N)}=−Σ_{γ∈Π(T_{n_0})} W^{(N)}(γ)` where `W^{(N)}(γ)=Σ_{spin decorations m_γ} ∏ t_{m_p} W^{(SN)}_{γ}(m_γ)` is the connected spin-network cumulant activity of the connected decorated support `γ` (the signed spin-network amplitudes `W^{(SN)}_γ` are kept signed; positivity is **not** assumed). Define `‖W^{(N)}‖_{KP,a}:=sup_x Σ_{γ∋x}|W^{(N)}(γ)|e^{a|γ|}`. Then `(CF)_SN(θ_c)`: `∃a>0`, fixed reference `μ_0` satisfying `(R_kp)(a_0,θ_0)` with `a_0≥a`, `θ_0≤a/4`, `ℓ_0,K,m_*` with `n_0≥n_0^crit` (same order as D2), such that
`sup_{N≥K}‖W^{(N)}‖_{KP,a} ≤ θ_c ≤ θ_c^{max}(a)`,
where `θ_c^{max}(a)>0` is the explicit Mayer/Ursesll radius (for a fixed `a`, any `θ_c` below the standard KP convergence threshold; e.g. `θ_c^{max}(a)≥(a/8)e^{-4ea}` is a safe conservative choice). The terminal density is required to contain no connected terms other than spin-network cumulants (a construction requirement; bare Wilson does, RG-evolved terminal densities are not shown to - `OPEN`).

**D4 (`(UPT)`, uniform all-torus polymer tail; quote/restate report §4).** There are constants `a>0`, `θ<∞`, `ρ_0>0` (independent of `K,N,S,h` on the tuned family) such that for every depth `K`, fine depth `N≥K`, and admissible coarse torus side `M=S L^K`, both exact coarse actions `A_K^W` and `A_K^W+W_{N,K}` (same norm `‖·‖_*`) admit a KP polymer representation with activity norm `≤θ` and `‖W_{N,K}‖_*≤x_K≤ρ_0`. Then `|G_{K,W}(S)−G_K(S)|≤C_poly x_K` uniformly in `S` and `(R0)` holds with `C_0=C_poly A_0`.

**D5 (`(CB0)`, `(CB1)`, terminal landing; quote/restate report/249).**
- `(CB0)`: fixed `L,T_0` and the two fixed coarse boxes `(2T_0)^3×T_0`, `(2T_0)^4` have exact coarse action in a controlled strong-coupling/polymer class with one-box defect `X≤1/8192` (or transfer gap `≥b`). By exact block-spin propagation this gives the fine pinned one-box bound `(B_tun)` and `E`; it says nothing about other sides.
- `(CB1)`: approximate-RG telescope with reference actions `Ã_r`, residuals `W_r`, terminal one-box bound, and the **fixed-box** summed free-energy comparison budget `Σ_r(2ε_{r,1}+ε_{r,2})≤ε_*<1/4097`. Implies `E` by the telescope; `W_r≡0` special case gives `(R0)` with `C_0=0` only for that exact-orbit pair.

**D6 (`(R_p)`, `(R_p^D)` canonical residual/defect; quote/restate report).** With `D_N(h;S)=16logZ_N(S)−logZ_N(2S)`, `G_r(S)=logZ_r(S)−F_rS^4=o(S^4)`, `ρ^can_{N,K}(S)=G_N(S)−G_K(S)`: `(R_p)` is `|ρ^can_{N,K}(S)|≤C_p S^p L^{-(a−υ)K}` for all `N≥K≥1` and all admissible sides; `(R_p^D)` is the same for `|D_N(S)−D_K(S)|`. Canonical inversion gives constants `1/(16−2^p)` (`16+2^p` forward), product `17/15` at `p=0`; `p=4` is the critical kernel exponent; `(R0)` zero-residual is `ρ^can=0 ⇔ D_N=D_K` on doubling-closed classes, but `(R0)` supplies no seed and does not imply `E`.

**D7 (Implication diagram; deterministic arrows, all conditional on named KP/Mayer inputs).**

```
(CF)_SN  <=>  (UCA*)  ==>  E  ==>  (B_*)  ==>  Smith uniform gap/trace (Prop 10.76)
   ^             |
   |             +--(no arrow)--> (R0)/(UPT)      [UCA* is fixed-scale, two tori]
(UPT) ==> (R0) ==> E   and   (UPT) ==> (UCA*)   and   (UPT) ==> E directly
(CB0) ==> E     (CB1) ==> E     (CB0)/(CB1) =/=> (R0)   (CB0)/(CB1) =/=> (UPT)
O4a/O4b+/O4c ==> optional literal L10 only (disjoint from E and from Smith chain)
```

**Proposition 1 (`PROVED-CONDITIONAL` on standard Kotecký-Preiss/Mayer expansion).**
(a) `(CF)_SN(θ_c) ⇒ (UCA*)` with the same fixed reference and constants `(a/2, f(a,θ_c))` where `f` is explicit from the Mayer/Ursell expansion of `exp(−W)` and `f(a,θ_c)→0` as `θ_c→0`.
(b) `(UCA*) ⇒ (CF)_SN` with `θ_c≤g(a,θ_*)` from the inverse Mayer expansion, so within the fixed-reference KP class the two specifications are equivalent.
(c) `(UCA*) ⇒ E`: combine the two KP-small gases `μ_0` and `w` (product/composition of KP gases is KP-small with `a' = min(a_0,a)/2 = a/2` and explicit `θ'≤θ_*+θ_0+...≤a/2`), apply the KP wrapping bound on `T_{n_0}` and `T_{2n_0}`: `|log Z_{n_0}−n_0^4 f|≤C(a,θ)n_0^4 e^{-c a n_0}` with `C,c>0` depending only on `(G,d,a,θ)`; bulk cancels in `D=16logZ_{n_0}−logZ_{2n_0}` because `16n_0^4−(2n_0)^4=0`, so
`|D(ρ_*^{(N)};n_0)| ≤ 17 C(a,θ) n_0^4 e^{-c a n_0} ≤ 2/137` for all `n_0≥n_0^crit(a,θ)`; exact defect invariance `D_N(h;ℓ_0)=D(ρ_*^{(N)};n_0)` then gives `E`.
*Status:* all deterministic algebra and quantifier bookkeeping is `PROVED`; the KP/Mayer convergence and wrapping bound are the standard external theorem used throughout report/`LANDING_SPEC`/report, not re-proved here.

---

## 2. Reference-smallness and literal-`(UCA)` counterexamples

**(a) Literal `(UCA)` without common specification fails (`PROVED`, verified in `checks.py B1-B3`).** With `n_0=2`, `a=1`, `θ_*=0.1≤a/2=0.5`, single-site activity `u=0.01` on the `n_0` torus and `0` on the `2n_0` torus: both KP bounds hold (`u e^a=0.0271828≤0.1`), yet `D=16n_0^4 log(1+u)=256 log(1.01)=2.547284698…>2/137=0.01459854`. Rational lower bound: `log(1.01)>1/100−1/20000=0.00995`, so `D>256·0.00995=2.5472`. This is exactly report's counterexample, re-verified with an explicit rational enclosure.

**(b) Reference-smallness is indispensable (`PROVED`/`NUMERICAL`; verified `checks.py A10-A15`).** At the crossover upper scale `β_eff=β=11/5=2.2`, the normalized single-plaquette Wilson weight is `w_β(U)/a_0=1+h(U)`, `h=Σ_{m≥1}t_mχ_m`, with
`a_m(β)=2(m+1)I_{m+1}(β)/β`, `a_0=2I_1/β=1.7400860460`, `u:=a_0−1=0.7400860460`, `t_m=a_m/a_0=(m+1)I_{m+1}/I_1`, `r_m=I_{m+1}/((m+1)I_1)`, `Σ_{m≥1}t_m=1.6109269278`, `Σ_{m≥1}r_m=0.2961754446`. The naive single-face KP test `∃a>0: Σ_{m≥1}r_m e^{am}≤a` (report (3.5)) **fails** (`max_a(a−Σ r_m e^{am})=−0.08098785` at `a≈0.570`; `NUMERICAL`); rigorous failure of the `a=1` inequality follows from positive finite sums: `Σ_{m=1}^6 r_m e^m≥1.36184>1` and `Σ_{m=1}^6 t_m e^m≥13.5747>1` (rational Bessel/e enclosures, `checks.py A10-A11`). Character-coefficient test `t_m` fails even at `β_c^{char}=0.5342151` (vs `β_c^{≈}1.9833511` for the `r_m` test; quoted from earlier working reports, `NUMERICAL`). **Consequence:** a bound on the connected interaction `W^{(N)}` alone (without the fixed reference being KP-small) does not yield `(UCA*)` through the cluster expansion around that reference. The repair is to include reference-smallness `(R_kp)` in `(CF)_SN`/`(UCA*)` (or use the RG-evolved terminal marginal as the reference and verify its KP smallness). This does not refute the RG-evolved `(UCA*)` itself; it kills the under-specified report `(CF)⇒(UCA)` sketch as written.

**(c) `β_c`/KP ceiling quoted diagnostics (NUMERICAL, earlier working reports):** `β_c(r)=1.9833511`, `β_c^{char}=0.5342151`, single-plaquette `β_KP=0.3824366`; bare 4D fusion ratio `R_1(2.2)=401.66`, `R_2(2.2)=521.62`, `R_1(0.35)=0.0174`, `β_fus=0.6977261331`; no bare-dual polymer proof at crossover.

---

## 3. Recoupling positivity/obstruction and the `S_8` seam formula

### 3.1 Independent exact proof of the `S_8` all-spin amplitude (`PROVED`)

`S_8=P01∪P02` on the `2^4` torus (two intersecting coordinate 2-tori; 8 faces, 14 links = 12 two-valent links + two four-valent links at link ids `0,32`). Put spins `m_1` on the four `P01` faces and `m_2` on the four `P02` faces, `d_i=m_i+1`.
- Every two-valent link joins two same-type faces of equal spin; its Haar integral is `δ_{ad}δ_{bc}/d_i`, giving `d_1^{-6}d_2^{-6}` over the 6+6 links.
- Contracting the 12 two-valent links leaves two pure-spin index loops of each type (`d_1^2 d_2^2`) and 8 index paths pairing the two four-valent vertices `A,B` identically.
- Contracting the two four-valent vertices gives
  `∫dg dh χ_{j_1}(gh)χ_{j_2}(gh)χ_{j_1}(hg)χ_{j_2}(hg) = ∫_{SU(2)}χ_{j_1}(x)^2χ_{j_2}(x)^2 dx = dim Inv(V_{j_1}^{⊗2}⊗V_{j_2}^{⊗2}) = min(m_1,m_2)+1`
  (using SU(2) character ring `χ_mχ_n=Σ_{k=|m−n|,step 2}^{m+n}χ_k`).
- Therefore
  `Amp_{S_8}(m_1^4,m_2^4) = d_1^2 d_2^2 · d_1^{-6}d_2^{-6} · (min(m_1,m_2)+1) = (min(m_1,m_2)+1)/((m_1+1)^4(m_2+1)^4) > 0`.
Values: `Amp(1/2,1/2)=2/2^8=1/128`, `Amp(1,1/2)=2/(3^4·2^4)=1/648`, `Amp(1,1)=3/3^8=1/2187`; matches the sibling formula `min(d,e)/(d^4e^4)` and the block-gluing derivation of report/187.

**Erratum reconciliation (`PROVED`; verified `checks.py A3-A9`).** report §0(5)/§3 reported `98/6561` at `(1,1/2)` and declared the sibling formula refuted. `98/6561` is exactly the stale pre-fix report value from the orientation-sign bug in the report `eval_multi`/`amp_spin_labels` evaluator (fixed in report `eval_multi_fast.py`; report `_dig_late` lines 463-470 lists corrected orbit 0 `=1/648`, and report confirms `1/648` with MC z=+0.32 vs wrong z=−55.91). report's two "independent" computations both use the same unfixed report/`block_spin_amp.py` lineage, so independence fails. report §2.1(2) and report §0.5 already flagged this; our exact two-vertex derivation is an independent proof. **Action:** withdraw report's `S_8` erratum; restore the sibling formula for `S_8` (as `PROVED` here) and retain only checked statements in report/188/190.

**Full-spin support activity (`PROVED`, `checks.py A6-A7`).** Since only constant-on-plane spin labelings contribute, `I(S_8;β)=Σ_{m_1,m_2≥1}t_{m_1}^4t_{m_2}^4 Amp_{S_8}(m_1,m_2)>0` for every `β>0` (all `t_m=(m+1)I_{m+1}/I_1>0`, convergent). Thus the global sign test `I(A)≥0` passes for the minimal intersecting seam for all spins and all `β>0`. This does **not** settle general connected supports.

### 3.2 Remaining recoupling facts and obstruction scope (integrated from report/187/188/189/190/297)

- `PROVED` local tensor facts (exact Fractions): `T=(1/6)(TA+TB+TC)` in the three strand pairings (all weights `+1/6`); `T=(1/3)A+(1/3)D−(1/6)B−(1/6)C` in the four all-δ pairings (8 entries `−1/6`, histogram `−1/6:8, 0:220, 1/6:16, 1/3:12`); `T=P_0⊗P_0+(1/3)P_1⊗P_1` (positive spin-channel coefficients `1,1/3`). `PROVED` no-go only for nonnegative all-δ index pairings / positive loop fugacity (loop weight `2(−1)^{q/2}`, `q=2 → −2`); `180/363` nonzero `6j` in labels `1..4` are negative. Baseline-dependent; does not exclude every local recoupling basis or signed/nonlocal gases.
- `PROVED` on solved infinite families (report): embedded surfaces `I(A;β)=∏_cΣ_{d≥2}d^{2−2g_c}(I_d/I_1)^{F_c}>0`; two-cube local seam `I>0`; two-plane tower `I_{A_L}(β)>0` for all `L≥2,β>0` conditional on `Amp_L=min(d,e)/(d^{L²}e^{L²})` (proved at `L=2` all spins here/report; checked numerically for `L≥3`). Yet the `β`-Taylor series is **not** termwise positive: the first negative coefficient is `−(L²/12)·2^{1−4L²}` at order `2L²+2` for every `L≥2` (`PROVED`, report). So termwise-positive expansions cannot prove `I(A)≥0`.
- `OPEN`: global `I(A)≥0` for all connected supports (a counterexample must involve multi-seam mixed spins); lattice embeddability of report's abstract negative `Amp=−1/8` support; any positive nonlocal support gas; and the fine-to-coarse transfer to `D_x`/PBC/`(BL)` (no theorem transfers fine support positivity to coarse boundary domination).

---

## 4. Terminal landing `(CB0)/(CB1)`, `(UPT)`, `(R0)` - audit and constants

### 4.1 Exact conditional implications (`PROVED-CONDITIONAL` on named inputs; logic `PROVED`)

- **`(CB0)⇒E`.** Coarse box strong-coupling data at `(2T_0)^3×T_0` and `(2T_0)^4` (`X≤1/8192`) propagate by exact block-spin identities to the fine pinned one-box bound `(B_tun)`/gap `≥b`, hence `E` (Smith Prop. 10.76 chain); uses no `(R_p)`. Threshold comparison `1/8192=0.0001221<2/137=0.0145985` (does not by itself relate the two constants; different objects).
- **`(CB1)⇒E`.** Approximate-RG telescope with summed fixed-box budget `ε_*<1/4097=0.0002441<2/137`; exact/exponentially finite-size-controlled reference needed; no `(R_p)` claimed.
- **`(UPT)⇒(R0)`** with `C_0=C_poly A_0` (differentiate `logZ` along `A+tW`, `t∈[0,1]`; only wrapping polymers contribute, `|G_{K,W}−G_K|≤C_poly x_K` uniformly in `S`); **`(UPT)⇒E`** directly via KP wrapping at fixed physical `ℓ_0` as `K→∞`; **`(UPT)⇒(UCA*)`** by restricting `(UPT)` to the two fixed tori `T_{n_0},T_{2n_0}` at scale `K` and transferring `W_{N,K}` KP smallness to the terminal density relative to `A_K^W`; choose `n_0≥n_0^crit` and `x_K` below `θ_c^{max}` (conditional on the standard KP composition/Mayer step of Prop. 1). All actual-Wilson versions `OPEN`.

### 4.2 Exact abstract separations (`PROVED` in the abstract positive-partition class; `checks.py C1-C6`)

- **`(R0)⇏E`:** `logZ_r(S)=log2/15` for all `r,S`: `F_r=0`, `G_r=log2/15`, `ρ^can=0` (`C_0=0`), yet `D_r(S)=log2=0.693147>2/137` for all `r,S`.
- **`E+(R3)⇏(R0)`:** profile `logI_N(S_K)=1/16` for `N≥K+1`, `0` for `N≤K` or off the disjoint orbit `S_K=3^K` (`L=3`): `E` holds at `ℓ_0=1`, `(R_3)` and `(R_4)` hold with `C=1/16`, while `(R0)` fails for every finite `C_0` once `3^K>17C_0`; verified for `C_0=1,10,100,10^6` (`C5`).
- **`(CB0)⇏(R0)`:** zero coarse action on the two `(CB0)` boxes `(2,2,2,1),(2,2,2,2)` (`X=0≤1/8192`) plus the above defect profile on sides `3^K`; box sides `{1,2}` are disjoint from `{3^K}` (`C6`), so all two-box `(CB0)` data hold while `(R0)` fails.
- **`(UCA*)⇏(UPT)`:** the same disjoint-orbit profile (trivial on the fixed `n_0,2n_0` tori, defect on `3^K`) satisfies `(UCA*)` on the two fixed tori while failing `(R0)` and hence `(UPT)`; this only uses that `(UCA*)` is a two-torus, one-scale statement, matching report §3.2 item 4. Likewise `(CB0)/(CB1)` do not imply `(UPT)`.
- **Canonical inversion (`PROVED`; `C2-C4`):** for `p<4`, `(R_p)⇔(R_p^D)` on canonical residuals with constants `16+2^p` and `1/(16−2^p)` (`p=0: 17, 1/15, product 17/15`; `p=4` critical, geometric sum `=n` diverges). Exact-orbit `ρ^can=0 ⇔ D_N=D_K` on doubling-closed classes; no seed from `(R0)` alone; no circularity: a route using `(R0)` needs an independent seed, while `(CB0)/(CB1)/(UCA*)` give `E` directly; `(UPT)` is stronger than both `(CB0)` and `(UCA*)` (report).

---

## 5. O4 chain links and consumer constants

### 5.1 Link ledger (all actual-Wilson `OPEN`)

| Link | Exact inputs (quoted/verified from report/223/258) | Constants / status |
|---|---|---|
| **O4a** | `(B1)+(B3)(a,b)+Lemmas 4.13-4.14`; independent of `B2,B4,B5,B6` | `K_2=576eK_1/r_0^2`; scale-sharpened conditional `(O4b+)`-type `a=0,M=8` vs old `M=32`; constant order cleared via PBG Thm 3.15; `PROVED-CONDITIONAL` on printed B1/B3 |
| **O4b+** | `(B1)+(B2)+(B3)(a,b)+(B5)` + complex-`B` holomorphy (printed RG2 Lemma 1/2 OCR; dangling `BP_RG2_COMPLEX_B.md` only supplied absorbable factor 2) + Cauchy-min | 23 pairings `1+3+1+3+15`; 463 differentiated monomials `4+27+9+48+375` (vs crude `575≤1024`); 6 fluctuation legs → `ℓ^{24}`, max at `ℓ=24` and `ℓ=48`; Cauchy-min `δ/2` sharp (`2^{T/2}=16`, `T=8,D=4`); pointwise bound corrected to `C_0N_b^{1+n/2}(Ξ^n+Ξ^{n+2})` (end-to-end `N_b^3` survives; `√(d_G N_b)/2=8.660` at `d_G=3,N_b=100`); `(a,b)` stars `c_G=11/(3π^2)=0.371511`, `c_*=17/(3π^4)=0.0581739`, `γ_2=51/121=0.4214876`; history boundary `λ<1`+`O(g^2)`; `c_2^∞=B_L` independent linear-source input `OPEN` |
| **O4c/LOC2** | `(B2)+(B5)+(RW2)+(LOC5)` or `(LOC2*)` via `(W,H,A,TL)` Cauchy-min; slow-coordinate `(L1_T)` counterexample kills row-sum-only | `PROVED-CONDITIONAL` on unprinted readings `(RW2),(LOC5)`; `OPEN` unconditionally; pure-Wilson/`c_2` underdetermined |
| **Literal L10** | `O4a+O4b+O4c` + tail `(NF1)-(NF4)` + coefficient condition `(E4)`/`B_eff≤B_L` | `OPEN`; structural package does not imply coefficient/tail (report Gaussian counterexample) |

**DAG isolation (`PROVED` for audited edges; `checks.py D1-D11`).** No path from any of `O4a,O4b+,O4c,L10_LITERAL,P0_BYPASS` to any Smith target `T48_14,T48_5,EXIST_BASE,EXIST_OPE,EXIST_WARD,E1_SCALAR,E4_COORD,WIGHTMAN_SCALAR`; `O4a,O4b+,O4c` mutually disconnected; graph acyclic; `E` feeds only `E1,E4,Wightman_scalar`; `T48_14` uses `(B1)-(B3)` only; any impression that O4 closes Balaban inputs needed by Smith or feeds `E/(UCA*)/(CB0)` is false. O4 chain is an optional check on literal L10.

### 5.2 Consumer constants (verified exactly in `checks.py C7-C14, D1-D7`)

- `E ⇔ (B_*)` constants: `x_*=0.002711571818`, `s_*=e^{x_*}−1=0.002715251454`, `C_*=1708/25=68.32`, `q=C_*(2/137)=3416/3425=0.9973722628`, `δ_{10}^{max}=(25/1708)q^{1024}=9.892662648×10^{-4}<x_*≈2.71×10^{-3}`; `Φ_*(x_*)=2/137`.
- Defect asymptotics: `D_n(β)=22.5logβ+15loglogβ+O_n(1)` (coefficient `22.5` rechecked by `−16(9n^4−3)/2+(144n^4−3)/2` for `n=1..4`); crossing `22.5logβ>2/137` at `β>exp((2/137)/22.5)=1.000649`; `4logζ(9)=0.0080255<2/137`.
- Comparator purity thresholds: `1/69=0.014493<2/137=0.014599<1/48=0.020833`, `1/450`, `1/4096`; these are external calibration constants only, not inputs to our chain.
- Wrapping-bound numerical illustration: if `|logZ_n−n^4f|≤C n^4e^{-α n}` with `C=1,α=1`, then `17n^4e^{-n}≤2/137` requires `n≥19` (`17·19^4e^{-19}≈0.0079<0.0146`, `n=18` gives `0.0177>0.0146`); structural only, not a Wilson constant.
- Hard-core cycle toy (`checks.py C14`): `Z_M=Tr T^M=λ^M+r^M`, `T=[[1,z],[1,0]]`, `z=0.1`, `λ=(1+√1.4)/2`, `r=(1−√1.4)/2=−0.091608`, `M=2..8` exact; `|r|<0.1` confirms the wrapping-decay mechanism `(UPT)⇒(R0)` in a solvable toy (not 4D gauge).

---

## 6. Status table and OPEN/blockers

| Object | Status for actual 4D SU(2) Wilson | Evidence |
|---|---|---|
| `E` (fixed-box seed `D≤2/137`) | `OPEN` | §0, report/060 |
| `(CF)_SN`, `(UCA*)` | `OPEN`; precise common specification delivered here | §1; Prop. 1 |
| literal `(UCA)⇒E` / `(CF)⇒(UCA)` without fixed reference | `COUNTEREXAMPLE` to literal statements | §2 (a),(b) |
| `(CB0)`, `(CB1)`, `(UPT)`, `(R0)` | `OPEN`; exact conditional implications and abstract separations | §4 |
| Recoupling positivity `I(S_8;β)>0`, `Amp_{S_8}` formula | `PROVED` (all spins, all `β>0`) | §3.1 |
| Local positive all-δ/positive-loop gas no-go | `PROVED` in stated class | §3.2 |
| Global full-spin `I(A)≥0` all connected supports | `OPEN` | §3.2 |
| O4a/O4b+/O4c/L10 | `OPEN`/`PROVED-CONDITIONAL` on printed/unprinted readings; disjoint from Smith/E | §5 |
| Clay mass gap | `OPEN` | unchanged |

**Blockers / what would move things:** (1) an actual-Wilson proof of uniform KP smallness of the RG-evolved terminal density/reference on `n_0,2n_0` (the crossover core), not supplied by Balaban/L10, Polchinski-H2, or Fisher-Lorentz area-law Lean; (2) a proof of `(UPT)` or `(CB0)/(CB1)` (each at least as hard as `E` and strictly stronger in scope than `(UCA*)`); (3) a counterexample or proof for full-spin global `I(A)≥0` beyond the solved seam families, and a transfer theorem from fine support positivity to coarse `D_x`/PBC/`(BL)` if the Opening-21 route is to be used; (4) O4c readings `(RW2)+(LOC5)` and `c_2^∞=B_L` - none touches the critical path to `E`/gap.

---

## 7. Reproduction

- `python3 the working archive > the working archive` - **44 PASS / 0 FAIL** (pure stdlib `fractions`, `decimal`, `math`; no file reads, deterministic).
  - A1-A15: SU(2) character ring/integrals, `S_8` formula/positivity, report stale-value reconciliation, Bessel activities at `β=2.2` and rigorous rational lower bounds.
  - B1-B4: literal-`(UCA)` counterexample and threshold inequalities.
  - C1-C14: canonical inversion, abstract `(R0)/(CB0)` separations, consumer constants, defect asymptotics, hard-core toy.
  - D1-D11: O4 pairing/monomial/leg/Cauchy-min/constant checks and DAG isolation/acyclicity.
- No shared files, public repo, or other slots modified. Public submission prepared via `the release process/submit_public.py --wave report --slot report`.

**Credits.** Internal sources audited: report `CONSTRUCTIVE_RG`; report/058/060/062/063/064 (Opening 7 `(CF)/(UCA)` audits); report/186/187/188/189/190/297 (Opening 21 spin-network/loop representation, report evaluator erratum); report/258 (O4 chain); report/249/250/251 (terminal landing/P0); report/320; report (report corrected amplitudes); report external survey. External: Shoal <https://shoal.club/shoal/yang-mills-mass-gap> issues #8 (V-2), #11 (V-5); an external public claim, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; Oct 2026 package, no uniqueness/gap); M. Goldstein & A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs only) and S. Armstrong `balaban-lean` (Apache-2.0); bharathsrivats `fisher-lorentz-formalization` (Apache-2.0; strong-coupling area law, not gap); L. Alpöge & E. Sussman `Yang--Mills-LLM-experiment` (no license; cite only, do not copy); KITP statements 3-4; report external survey. No external claim is promoted as a 4D SU(2) Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
