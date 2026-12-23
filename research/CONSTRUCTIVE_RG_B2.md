# report - B2 Breach-Independent, Opening 12: Constructive RG and strong-coupling closure

**Slot:** report (Opening 12, B2 Breach-Independent) · **Wave:** report · **Date:** 2026-12-23
**Scope:** precise common specification of `(CF)_SN` and `(UCA*)`; recoupling positivity or obstruction; terminal landing `(CB0)/(CB1)`; O4 chain links and consumer constants. Independent second-method attack; does not merely restate B1 (an earlier working report, whose report was still a skeleton at this slot's snapshot).

**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All finite/exact statements below were recomputed in `checks.py`; none is a proof or disproof for the actual 4D SU(2) Wilson measure unless explicitly said so.

---

## 0. Verdict at a glance

1. **No actual-4D-SU(2)-Wilson closure; Clay problem remains `OPEN`.** `E`, `(CF)_SN`, `(UCA*)`, terminal landing `(CB0)/(CB1)`, `(O4c)` unconditionally, `(O4-unif)`, `c₂=B_L`/`c₂≤B_L`, v4's `(P)`, mass-gap routeI (`(H2)_diag`/`(BL)`/`(X_avg)`/SDPI) and Smith's gap consumer all remain `OPEN`. This slot claims **no breakthrough result is claimed**.
2. **Independent B2 deliverables (all exact-checked):**
   - **Non-circular common specification:** explicit boxed definitions of `(UCA*)` and `(CF)_SN` with fixed reference measure, fixed quantifier order, `n_0≥n_0^crit`, and a genuine cumulant KP norm `‖w^{c,(N)}‖_{KP,a}` (not "small enough that the expansion converges"). The repaired composite link `(REF)_KP + (CF)_SN ⇒ (UCA*) ⇒ E` is `PROVED-CONDITIONAL` on standard Kotecký-Preiss/polymer algebra, with every constant named.
   - **Wrapping-constant repair:** the factor `17 C n_0^4 e^{-c a n_0}` quoted in earlier working reports is valid as written only if `e^{-c a n_0}≤1/16`; the universal bound is `32 C n_0^4 e^{-c a n_0}`. We put `e^{-c a n_0}≤1/16` into the definition of `n_0^crit(a,θ_*)`, or use `32C`. (`PROVED` arithmetic.)
   - **Recoupling sign obstruction (`PROVED`):** SU(2) Wigner 6j symbols are sign-indefinite. Exact smallest-sum rational negative example: `{0 1 1; 1 1 1} = -1/3`; a negative example with **all six labels strictly positive** exists (exact value in §2.1; `checks.py` scans labelled spins `1..3`, and 304 negative 6j entries occur in `{0..3}^6`). For oriented embedded degree-2 fundamental loop networks (the 4D one-step surfaces used here), we prove the exact positive formula `Amp = 2^{V-E}>0` (cube `1/16`, flat `2×2` block `1/8`, each of 16 bumped surfaces `1/128`, 4D `L=2` wrapped sheet `1/16`). Local recoupling positivity is also basis-dependent: `T=P_0⊗P_0+(1/3)P_1⊗P_1` has positive eigenvalues `1, 1/3` in the spin-projector basis, while strand/permutation expansions have negative coefficients (report/188, re-audited here).
   - **Terminal landing independent exact audit:** exact 4D one-step coarse coefficients `a_1=β⁴/128−β⁶/768+β⁸/1536+O(β¹⁰)`, `a_2=β⁸/110592+O(β¹⁰)`, Wilson match `β_eff=β⁴/64−β⁶/384+β⁸/768+O(β¹⁰)`, ratio `8/27`, mismatch `19β⁸/884736`, derived from an independent exact surface enumeration (`1` flat + `16` bumped surfaces) and exact Fraction power series. Exact 2D benchmark landing thresholds `X(0.3626,T_0=2)=4.37×10⁻⁹`, `X(1,T_0=2)=1.108×10⁻⁵`, `X(2.2,T_0=3)=1.012×10⁻⁶ < 1/8192`; strong-coupling separation `2.2/0.3626=11000/1813=6.067`, `2.2/β_*=51.84`. `(CB0)`/`(CB1)` precise quantifiers given; actual 4D `OPEN`.
   - **O4 chain link table + arithmetic audit:** exact `c_G²γ₂=c_*`, `M=4a+8=32` at `a=6`, 23 Wick pairings, **exact 463 product-rule monomials** `1·2²+3·3²+1·3²+3·4²+15·5²` (confirms report, corrects report's 437; the earlier `≤575` is only a bound), Gaussian `c₂`-shift counterexample `∂₀∂₁F₂=θ+λ`, `B_L(13)=0.149213106`, `310547/33032192<2/137`, and consumer constants `C_*=1708/25`, `q=3416/3425`, `δ_10^max=9.892662648×10⁻⁴`, `x_*=0.002711571818`, `s_*=0.002715251454`.
3. **Cross-checks / agreement:** every quantitative value cited from report/060/062/064/291/294/320, report, report and report was reproduced independently or found consistent (one refinement: the 17/32 wrapping factor above; one prior typo confirmed: 463 not 437 or 575 exact). report external survey supplies no new estimate for `E/H1/H2/P` (its own conclusion); we use it only for statement-fidelity/credit context.

---

## 1. `(CF)_SN` / `(UCA*)` common specification (B2 formulation)

### 1.1 Terminal data and exact defect

Fix `G=SU(2)` in the fundamental representation, odd block factor `L≥13`, terminal physical scale `h≥h_F` (Smith's standing data: `a_N=L^{-N}`, exact-shooting `β_N(h)`, localization constant `M_B`, admissible physical side `ℓ_0∈2M_B\mathbb N`, lattice side `n_N=ℓ_0L^N`, terminal density `ρ_*^{(N)}` at block spacing `a_*=L^{m_*}` with `m_*` independent of `N` and `n_0=ℓ_0/a_*∈2M_B\mathbb N`). Write `|P|` for the number of coarse plaquettes of a finite connected set `P⊂Z^4` (translation class), and
```
D_N(h;S) := 16 log Z_N(S) - log Z_N(2S),
D(ρ;n_0) := 16 log Z_{ρ,n_0} - log Z_{ρ,2n_0}.
```
Exact block pushforward with block factor `b=L^{N-m_*}` gives the exact defect invariance `D_N(h;ℓ_0)=D(ρ_*^{(N)};n_0)` (`PROVED` algebra: `Z_N(bn)=Z_{ρ_*^{(N)}}(n)`; report (1.7), re-used). `E` is `∃ℓ_0∈2M_B\mathbb N ∃K ∀N≥K : D_N(h;ℓ_0)≤2/137` (`2/137=0.014598540146...`).

### 1.2 Definition `(UCA*)` (repaired common specification; boxed)

> **`(UCA*)`.** There exist `a>0`, `θ_*≤a/4`, an integer `m_*≥0` (`a_*=L^{m_*}`), `K`, and admissible `ℓ_0∈2M_B\mathbb N` with `n_0=ℓ_0/a_*` satisfying
> ```
> n_0 ≥ n_0^crit(a,θ_*) := min{ n≥1 : 32 C_0(a,θ_*) n^4 e^{-c a n} ≤ 2/137  and  e^{-c a n} ≤ 1/16 }
> ```
> (where `C_0,c>0` are the fixed KP wrapping constants of Lemma 1.3, independent of `N`), and a **single** compatible family of translation-invariant polymer activities `w_*^{(N)}(P)` on finite connected `P⊂Z^4` such that for all `N≥K`:
> 1. (**same specification on both tori**) the finite-volume polymer partition function of `w_*^{(N)}` on the periodic tori of side `n_0` and side `2n_0` equals `Z_{ρ_*^{(N)},n_0}` and `Z_{ρ_*^{(N)},2n_0}` respectively (the total activity family is the sum `w_0 + w^{c,(N)}` of §1.4);
> 2. (**uniform KP bound**) `sup_{N≥K} sup_{x∈Z^4} Σ_{P∋x} |w_*^{(N)}(P)| e^{a|P|} ≤ θ_*`.

All of `(a,θ_*,m_*,\ell_0,K)` may depend on `G,L,h,M_B`; none depends on `N`. The two clauses `n_0≥n_0^crit` (including `e^{-ca n_0}≤1/16`) and "single compatible family" are the essential B2 additions to report's literal `(UCA)`. (`θ_*≤a/4` can be replaced by any explicit `θ_*≤a/8`; the definitions are monotone.)

### 1.3 Lemma 1.3 (`(UCA*) ⇒ E`; `PROVED-CONDITIONAL` on standard KP) and the 17/32 repair

Assume `(UCA*)` and the standard Kotecký-Preiss polymer expansion for a translation-invariant activity family satisfying `Σ_{P∋x}|w(P)|e^{a|P|}≤θ_*≤a/4`. Then:

1. **(Bulk cancellation identity, `PROVED`.)** Let `f` be the infinite-volume free energy per site. Wrapping-polymer estimates on the periodic torus of side `n` give `|log Z_{n} - n^4 f| ≤ ε_n` with `ε_n ≤ C n^4 e^{-c a n}` (`C=C(a,θ_*)` independent of `N`). Since `16 n_0^4-(2n_0)^4=0`,
   ```
   D(ρ;n_0) = 16(log Z_{n_0} - n_0^4 f) - (log Z_{2n_0} - (2n_0)^4 f)
            = 16 ε_{n_0} - ε_{2n_0}.
   ```
2. **(Wrapping bound, sharpened.)** `|D(ρ;n_0)| ≤ 16 C n_0^4 e^{-c a n_0} + C(2n_0)^4 e^{-2c a n_0} ≤ 32 C n_0^4 e^{-c a n_0}`. If `e^{-c a n_0}≤1/16`, the second term is `≤ C n_0^4 e^{-c a n_0}` and the bound improves to `17 C n_0^4 e^{-c a n_0}`. Hence the published `17C` constant is valid under the extra condition `e^{-ca n_0}≤1/16`, which is why we included it in `n_0^crit`; without it the correct universal constant is `32C`. (`PROVED` arithmetic; `checks.py` §4.)
3. **(Conclusion `E`.)** Choose `n_0≥n_0^crit(a,θ_*)`; then `|D(ρ_*^{(N)};n_0)|≤2/137` uniformly for `N≥K`, and exact defect invariance gives `D_N(h;ℓ_0)≤2/137`, i.e. `E`. `∎`

**Why literal `(UCA)` fails (`COUNTEREXAMPLE`, exact).** With separate representations on the two tori, take `a=1`, `θ_*=0.1≤a/2`, `n_0=2`, `u=0.01`: the `n_0`-torus single-site activity has `u e^a=0.027182≤0.1`, the `2n_0`-torus activity is `0≤0.1`, yet
```
D = 16 log(1+u)^{n_0^4} = 16 n_0^4 log(1+u) = 256 log(1.01) = 2.5472847 > 2/137.
```
Using the **same** activity on both tori cancels the bulk exactly: `D=16n_0^4 log(1+u)-(2n_0)^4 log(1+u)=0`. This independently reproduces the report quantifier counterexample and shows both clauses of `(UCA*)` are load-bearing. The second quantifier gap (enlarging `n_0` after obtaining `(a,θ_*)`) is removed by requiring a single compatible family on all `n≥n_0` and putting `n_0≥n_0^crit` inside the existential block.

**Status:** `(UCA*)=>E` is `PROVED-CONDITIONAL` on standard KP; `(UCA*)` itself is `OPEN` for actual 4D SU(2) Wilson. No converse `E⇒(UCA*)` is proved; the claim that `(UCA*)` is "strictly stronger than `E`" remains `OPEN`/`CONJECTURE`, not a theorem.

### 1.4 Definition `(CF)_SN` (non-circular B2 definition) and the composite link

Choose the reference single-plaquette class function `V_0` (real, even, gauge-invariant), and put
```
w_0(U_p) := e^{-V_0(U_p)} - 1,       ||w_0||_{KP,a} := e^a ||w_0||_∞ .
```
Fix the exact terminal density `ρ_*^{(N)}` on the torus (positive, gauge-invariant) and normalize the interaction `W^{(N)}(U) := -log ρ_*^{(N)}(U) + log ν_0^{⊗}(U) + const` so that `W^{(N)}` vanishes at the ordered (all-identity) configuration; `ν_0^{⊗}` is the product measure with single-plaquette weight `e^{-V_0}`. Let `w^{c,(N)}(P)` denote the **connected (Ursell/Mayer) polymer coefficients** of `e^{-W^{(N)}}` relative to `ν_0^{⊗}`: explicitly, in the convergent-or-formal expansion over collections `Γ` of pairwise disjoint connected plaquette sets,
```
e^{-W^{(N)}(U)} = Σ_{Γ} ∏_{P∈Γ} w^{c,(N)}(P; U_P),
```
with `w^{c,(N)}(P;·)` the connected cumulant supported on `P`; expand each `w^{c,(N)}(P;U_P)` in the exact spin-network/character basis, retaining the recoupling amplitudes `W_Λ(m)` (not `∏_e N_e`). Define its absolute-value KP norm by
```
||w^{c,(N)}||_{KP,a} := sup_{x∈Z^4} Σ_{P∋x, P connected} ( Σ_{basis terms α of P} |w^{c,(N)}_α(P)| ) e^{a|P|} .
```
> **`(CF)_SN(a,θ_W; V_0)`.** There exist `m_*≥0`, `K`, admissible `ℓ_0` (`n_0=ℓ_0/a_*`) such that for all `N≥K`,
> `||w^{c,(N)}||_{KP,a} ≤ θ_W` and `θ_W < ∞`; `(REF)_KP(a,θ_0;V_0)` is the explicit inequality `e^a||e^{-V_0}-1||_∞ ≤ θ_0`.

> **Lemma 1.5 (composite link; `PROVED-CONDITIONAL` on standard KP/Ursell algebra).** If `(REF)_KP(a,θ_0;V_0)` and `(CF)_SN(a,θ_W;V_0)` hold with `θ_0+θ_W ≤ θ_*(a) ≤ a/4` at the same `(a,m_*,\ell_0)` and if the reference single-plaquette polymer gas itself satisfies the KP bound on both tori, then the total finite-volume activity family `w_*^{(N)}(P) := w_0(P) + w^{c,(N)}(P)` satisfies `(UCA*)` with `(a,θ_*=|θ_0+θ_W|)` (the triangle inequality in the KP norm is exact: `sup_x Σ_{P∋x}|w_0+w^c|e^{a|P|} ≤ θ_0+θ_W`). Hence `(REF)_KP + (CF)_SN ⇒ (UCA*) ⇒ E`.

**Why this is non-circular.** `(CF)_SN` is now a numerical inequality on an explicitly defined connected cumulant of the exact terminal density; it contains no hidden "small enough that the cluster expansion converges" clause, and `θ_W` no longer defines the object it bounds. What remains open for actual Wilson is proving `(CF)_SN` (plus a reference satisfying `(REF)_KP`), which is the same crossover/terminal-scale problem as `(UCA*)`/`(CB0)`: `OPEN`.

**Reference obstruction at the crossover (`PROVED` bounds/NUMERICAL).** For a bare single-plaquette Wilson reference `V_0=-β cosθ`, `||e^{-V_0}-1||_∞=e^β-1`, so `(REF)_KP(a,θ_0)` requires `e^a(e^β-1)≤a/4`; this fails for every modest `a` at the crossover `β_eff≈1-2.2` (at `β=2.2`, `e^{2.2}-1=8.025`). This is the exact reason `(CF)_SN` must be stated at the **RG-evolved** terminal density, or the reference must be RG-evolved, never at bare coupling.

### 1.5 Independent checks on the bare dual and the 2D benchmark

- **Bare dual is not a positive dilute gas (`PROVED` exact arithmetic + `NUMERICAL`).** The exact character expansion of the Wilson weight is `Z=e^{-β|P|}Σ_m (∏_p a_{m_p}) W_Λ(m)` with `W_Λ` the spin-network contraction, not `∏_e N_e`. For six equal spins, `N_e(m^6)=dim Inv(V_m^{⊗6})=(m+1)(m^2+2m+2)/2=((m+2)^4-m^4)/16`; checked by integer representation-ring tensoring for `m=0..12`, with `N_e(1^5,2)=0`, `N_e(1^5,3)=4`, `N_e(1,1,0,0,0,0)=1`. With `t_m=a_m/a_0=(m+1)I_{m+1}/I_1`, the all-spin-`m` vs all-zero ratio is `R_m(β)^{n^4}`, `R_m=t_m^6 N_m^4`. Exact float evaluation gives `R_1(2.2)=401.66`, `R_2(2.2)=521.62`, threshold `β_fus=0.697726133...` (`R_1(β_fus)=1`), and exact large-β limits `R_1→2^6 5^4=40000`, `R_2→3^6 15^4=36,905,625`. Thus no bare-dual termwise positive/KP proof of `(CF)_SN` or `(UCA*)` can reach the crossover; the true signed recoupling amplitudes are essential.
- **Exact 2D SU(2) torus (`PROVED` series/Q-formula).** The exact 2D Wilson torus is `Z_n=Σ_m (a_m/(m+1))^{n^2}=a_0^{n^2}Σ_m b_m^{n^2}`, `b_m=I_{m+1}/I_1`, with defect `D_n=4log S_n-log S_{2n}`, not the `p_m=a_m/(m+1)^2` toy. Our exact `Fraction` raw series (without `e^{-βn²}`) gives exact `1+β/4+β²/6+5β³/192+β⁴/120` versus p-toy `1+β/8+5β²/36+3β³/256+89β⁴/14400`; with the `e^{-β}` prefactor the exact derivative is `-3/4` (`-7/8` for the p-toy). Uniform-in-β 2D bounds fail for actual Wilson (`D_n→∞` as `β→∞`); the 2D exact model is a valid **terminal-landing benchmark** (§3.3) but not a uniform testbed for `(CF)_SN`.
- **Cube/plane counterexample to `∏_e N_e`:** exact fundamental amplitude `1/16` on the unit cube and on the 4D `L=2` wrapped sheet versus `∏_e N_e=1` (`PROVED`; §2.2).

---

## 2. Recoupling positivity or obstruction

### 2.1 Exact SU(2) 6j signs (`PROVED`, exact rational arithmetic)

Using the Racah formula in exact `Fraction` arithmetic for integer spin labels `j∈{0,1,2,3}` (`6j = Δ(j1j2j3)Δ(j1j5j6)Δ(j4j2j6)Δ(j4j5j3) Σ_z (-1)^z (z+1)!/∏(...)`; `checks.py` §3):

- `{1 1 1; 1 1 1} = 1/6 > 0`.
- Smallest-sum **rational negative** example: `{0 1 1; 1 1 1} = -1/3` (this is the exact one-zero phase formula `(-1)^{j2+j4+j6}/√((2j2+1)(2j4+1)) = -1/3`).
- Among `{0,1,2,3}^6` there are **304 negative** 6j entries (including irrational `total·√ds` values); both signs occur.
- A negative 6j with **all six labels strictly positive** exists: first (minimal weight) example `{1 1 1; 1 2 2} = -360\sqrt{1/2592000} = -1/\sqrt{20} = -1/(2\sqrt5) \approx -0.2236068`; there are 238 negative entries with labels in `{1,2,3}^6` (`checks.py` §3, `checks.log` line 29).
- **Consequence for recoupling positivity:** a tetrahedral trivalent SU(2) spin network with edge labels `(j1..j6)` evaluates (in the standard normalized-intertwiner convention, up to convention-dependent vertex phases) to the corresponding 6j symbol. Hence **no general positivity theorem for closed connected recoupling amplitudes holds in the abstract spin-network class**; any `(CF)_SN` proof must control absolute values/signs of `W_Λ(m)`, not assume termwise positivity. This agrees with report/182/184/187/189 (abstract negative supports; explicit `Amp=-1/8` for a 4-plaquette abstract support in report) and with the literature sign-indefiniteness quoted in `DUALITY_ROUTES` (BGDF).

### 2.2 Exact positivity theorem for oriented embedded degree-2 fundamental surfaces (`PROVED`)

Let `S` be a finite collection of oriented unit plaquettes (all faces in the fundamental representation `χ_{1/2}`) with an oriented boundary loop (also fundamental), such that every lattice link is incident to exactly two face/boundary occurrences with opposite orientations. Integrating the `E` link `SU(2)` Haar variables with `∫U_{ab}U^{-1}_{cd}dU=(1/2)δ_{ad}δ_{bc}` gives `2^{-E}` per link; the delta pairings trace `c` index loops, each contributing `2`. For each oriented embedded disk/surface complex in our list, the index loops are in bijection with the vertices of the surface complex (`c=V`), so
```
Amp(S) = 2^{V-E} > 0.        (PROVED for this class)
```
Independent exact enumeration in `checks.py` (§2):
- flat `2×2` block bounding the coarse `8`-link loop: `|S|=4`, `V=9,E=12`, `Amp=1/8`;
- exactly `16` bumped surfaces (`4` faces × `2` transverse directions × `2` sides) obtained by replacing one fine plaquette with the five other faces of an adjacent unit cube: `|S|=8`, same boundary loop, `V=13,E=20`, `Amp=1/128` each; all 16 distinct;
- unit cube boundary (6 fundamental faces): `V=8,E=12`, `Amp=1/16` (`=2^{-4}`), while `∏_e N_e=1`;
- 4D `L=2` wrapped spin-1/2 sheet: `V=4,E=8`, `Amp=1/16`, `∏_e N_e=1`;
- sum of area-`≤8` boundary amplitudes `1/8+16/128=1/4` (the exact prefactor structure behind `a_1=2r_1^4+32r_1^8`).

Thus for **embedded orientable degree-2 fundamental surfaces** the exact weight is manifestly positive and computable by Euler-character-like counting `2^{V-E}`; negative amplitudes require abstract/mixed-representation/nonorientable or non-degree-2 networks (report/182). Whether all **lattice-embeddable** closed connected 4D spin-network supports have `W_Λ(m)≥0` beyond the tested weight `10` (report/189) remains `OPEN`.

### 2.3 Basis-dependence of "local positivity" (`PROVED` matrix check)

For two spin-1/2 pairs, let `I4` be the identity and `Swap` the flip on `C²⊗C²`; `P_0=(I4-Swap)/2`, `P_1=(I4+Swap)/2`. Exact matrix arithmetic (`Fraction`) verifies `P_0²=P_0`, `P_1²=P_1`, `P_0P_1=0`, `P_0+P_1=I4`, `Tr P_0=1`, `Tr P_1=3`, and for `T=P_0⊗P_0+(1/3)P_1⊗P_1` on `(C²)^⊗4`: `Tr T=4`, `Tr T²=2`, i.e. eigenvalues `1` (multiplicity 1) and `1/3` (multiplicity 9), all positive. The same operator expanded in the strand/permutation pairing basis has coefficients `(1/3,-1/6,-1/6,1/3)` (report/188), showing that "recoupling positivity" is basis- and orientation-dependent and cannot replace an absolute-value norm bound.

---

## 3. Terminal landing `(CB0)/(CB1)`

### 3.1 Exact statements and implications (`PROVED` algebra / `PROVED-CONDITIONAL` consumer)

For an isotropic block factor `S=L^K`, exact coarse action `A^{(K)}=𝒞^K A_f` and pinned boxes `(2T_0)^3×T_0`, `(2T_0)^4`, report Theorem 1 gives exact propagation:
```
X_{(2T_0)^3}(T_0;A^{(K)}) = X_{(2ST_0)^3}(ST_0;A_f),
ψ_{T_0}(A^{(K)}) = ψ_{ST_0}(A_f),
γ((2T_0)^3,A^{(K)}) = S·γ((2ST_0)^3,A_f).
```
Hence the inequality part of `(CB0)` on the coarse box is **equivalent** to the fine scaled one-box bound; the only extra content of `(CB0)` is that the exact **non-Wilson** coarse action belongs to a controlled strong-coupling class.

> **`(CB0)` (exact-RG terminal landing).** Fix `L≥2`, `T_0∈ℕ`, tuning family `A_f^{(N)}` at cutoff `S=N` (or `S=L^N`), exact coarse action `A_{coarse}^{(N)}=𝒞^{log_L S} A_f^{(N)}`. There are `b>0` and, for all large `S`, a controlled strong-coupling class `𝒦` containing `A_{coarse}^{(N)}` on the boxes `(2T_0)^3×T_0`, `(2T_0)^4` with `X_{(2T_0)^3}(T_0;A_{coarse}^{(N)})≤1/8192` (or gap `≥b>0`). Then `(B_tun)` (or the uniform physical gap) holds at the pinned fine boxes. **Actual 4D SU(2): OPEN.**

> **`(CB1)` (approximate/reference-RG comparison).** Reference actions `\tilde A_r`, residuals `W_r=𝒞_r(\tilde A_r)-\tilde A_{r+1}`, `\tilde A_0=A_f`, satisfy (i) `\tilde A_K∈𝒦` with `X^{(K)}_{(2T_0)^3}(T_0)≤1/8192-ε_*` (or gap `≥b`), and (ii) `Σ_{r=0}^{K-1}(2ε_{r,1}+ε_{r,2})≤ε_*` (free-energy comparison errors), with the quoted report Thm 2 summed error budget `<1/4097`. Then the fine pinned bound follows by the telescope; `(CB0)` is the special case `W_r≡0`. **Actual 4D SU(2): OPEN.**

Thresholds audited (`checks.py` §5): `2/137=0.014598540146`, `1/8192=0.0001220703125`, `1/4097=0.000244081...`; `310547/33032192<2/137` by exact cross-multiplication.

### 3.2 Exact one-step 4D coarse action (`PROVED` exact series + surface enumeration)

Let `w_β(U)=e^{β cosθ}=Σ_n d_n c_n(β)χ_n(U)`, `d_n=n+1`, `c_n=2I_{n+1}(β)/β`, `r_n=c_n/c_0`. The exact coarse marginal `a_m(β)=E_{A'}[χ_m(W_P)]` obeys `a_1=2r_1^4+32r_1^8+O(β^{10})` (flat `2×2` block `I=1/8` plus 16 bumped surfaces `I=1/128`) and `a_2=3r_2^4+O(β^{10})`. Exact `Fraction` series (`checks.py` §1) give:
```
r_1 = β/4 - β³/96 + β⁵/1536 + ...;     r_2 = β²/24 + ...
a_1 = β⁴/128 - β⁶/768 + β⁸/1536 + O(β¹⁰)       (planar-only would give β⁸/6144; bumps add 1/2048)
a_2 = β⁸/110592 + O(β¹⁰)
β_eff = β⁴/64 - β⁶/384 + β⁸/768 + O(β¹⁰)       (from 2r_1(β_eff)=a_1)
a_2^{Wilson,pred} = 3r_2(β_eff) = β⁸/32768 + O(β¹²)
a_2^{exact}/a_2^{Wilson} = 8/27 + O(β²);   a_2^{Wilson}-a_2^{exact} = 19β⁸/884736 + O(β¹⁰).
```
Thus no single Wilson coupling matches the exact one-step coarse marginal even at the first non-planar order: a `(CB1)` reference using only a matched `β_eff` has a nonzero residual at order `β⁸`. `(CB0)` requires a class containing the exact non-Wilson bumped/higher terms.

### 3.3 2D exact benchmark and strong-coupling separation (`PROVED` exact RG; `NUMERICAL` values)

In 2D, side-2 straight-path blocking gives exactly `r_n↦r_n^4`; on a spatial ring `L` with time `T`, `X_L(T)=log Σ_{n≥0} r_n(β)^{LT}`. Exact 2D terminal landing is unconditional: `X_{2T_0}(T_0)→0` for every `β>0`. Our Bessel evaluation reproduces `T_0=2,2,3` at `β_eff=0.3626,1,2.2`, with values `4.37×10⁻⁹`, `1.108×10⁻⁵`, `1.012×10⁻⁶`, all `<1/8192`, and `r_1` values `0.090157, 0.240194, 0.464479`. This is a **2D toy/benchmark, not 4D evidence**, but it proves there is no structural SU(2)/positivity obstruction to `(CB0)` and calibrates the non-Wilson mismatch.

4D strong-coupling certificates stop at `β≤0.3626` (v4 star) or conditional `109/300=0.363333` or `β_*= (3-√5)/18=0.042440668`; crossover is `β_eff≈1-2.2`. Exact ratios: `2.2/0.3626=11000/1813=6.067`, `1/0.3626=5000/1813=2.758`, `2.2/β_*=51.84`. Every current character/polymer certificate is separated by a factor `≥2.75` in coupling from `β_eff≈O(1)`; this obstructs current methods, not `(CB0)` itself.

### 3.4 Status of obstructions

- Exact `β⁸` non-Wilson mismatch (`PROVED`) kills single-Wilson-coupling reference actions at order `β⁸`; a `(CB1)` proof must carry the exact non-Wilson terms or a bulk-subtracted residual with provable `<1/4097` budget.
- Abstract counterexamples quoted from earlier working reports etc. (two completions agreeing on tube/strong-coupling seed with `X≤1/8192` or `X≥log2`; PSTS family; massless Maxwell) are class-level, **not** 4D SU(2) counterexamples.
- **Actual 4D SU(2) `(CB0)` and `(CB1)` remain `OPEN`.**

---

## 4. O4 chain links and consumer constants

### 4.1 O4 chain link table

| Link | Statement (short) | Status | Source / B2 note |
|---|---|---|---|
| L0 | Balaban/Smith `(B1),(B2),(B3)(a,b),(B5),(B5')`; `c_G=11/(3π²)`, `γ₂=51/121`, `c_*=17/(3π⁴)`, `c_G²γ₂=c_*` | `QUOTE`/`PROVED-CONDITIONAL` inputs | report; exact identity rechecked (`Fraction(121,9)*Fraction(51,121)=17/3`) |
| L1 `(O4a)` | `F_g(A)=E_T^{(k+1)}(U_A)-E_T^{(k+1)}(U_0)` holomorphic on `D_{r₀}`, `|F_g|≤2M₀`, `F_g→ℓ̃` uniformly, `‖F_g−ℓ̃‖≤4M₀` on `D_{r₀/2}`, real `≤2K₁N_b³g²`, `K₂=576eK₁/r₀²` | `PROVED-CONDITIONAL` on Smith Thm 4.1 + Lemma 4.13 | report §2; no `(H_C)` needed |
| L2 `(O4b+)` | `e_T(g,A)−e_T(g,0)=g²F₂(A)+O(K₄N_b^6g⁴)`, `F₂(A)=E_A[W_{A,2}+½W_{A,1}²]−(A=0)`, `|F₂|≤K₂N_b³` on `D_{r₀/2}`, `a=6` | `PROVED-CONDITIONAL` on `(A1)-(A3)` (complexified `(B3)(b)`, `M₀` bound, Lemma 4.13) | earlier working reports; closes implicit bidisc bound of literal `(O4b)` |
| L3 | Two-constants Lemma 4.14 + `(O4a,b+)` ⇒ `|Π^{(T)}(g;x)−Π^{(T),Z}(x)−g²Π^{(T),2}(x)|≤C N_b^6g⁴(1+log1/g)²` | `PROVED-CONDITIONAL` | report §5; `Λ²` factor |
| L4 `(O4c)` | `Π^{(2)}_{μν}(x)=lim Π^{(T),2}_{μν}(x)` exists, `|Π^{(2)}(x)|≤C₅^{(2)}e^{-δ₁^{(2)}|x|}`, finite second moment, torus comparison `C_V^{(2)}e^{-κ_V^{(2)}ℓ}`, uniform in step/history/torus/g | `PROVED-CONDITIONAL` on `(LOC2)=(L1*)-(L3*)`; derivation of `(LOC2)` from `(B1),(B2),(B5)` `PROOF SKETCH WITH GAPS`; unconditional `OPEN` | report §3; 23 pairings ≤3 covariance factors, product-rule bound `≤1024` monomials |
| L5 `(O4-unif)` | history/step independence of `F₂`/`c₂` up to `O(g²)` | `OPEN`; exact Gaussian counterexample to `(O4a-c)⇒c₂=B_L` below | report §4; report §5 |
| L6 | Summation: `β^B_{j+1}=b_j+g_j²c₂+O(g_j⁴(1+log1/g_j)^{4a+8})`, `c₂=Σ_{x,μ≠ν}x_μx_νΠ^{(2)}_{μν}(x)`, `M=4a+8=32` at `a=6` | `PROVED-CONDITIONAL` on L1-L4 + history-uniformity | report Thm 3; arithmetic: `a=6→N_b^6→log^{24}`, `+2+6=32` |
| L7 | `b_j=c_GlogL`, uniform `c₂(k,g_{<k})≤B_L:=c_*logL` ⇒ upper pinning `ℓ(u_n)≤log N_{v4}+C`; choose `ℓ_0` ⇒ `D_n(h;ℓ_0)≤310547/33032192<2/137` at `T_0(n)=ℓ_0L^n/2`, provided v4 `(P)` at `u_n` | `PROVED-CONDITIONAL` on v4 `(P)` and uniform `c₂≤B_L`; both `OPEN` for actual Wilson | report §6, report; two-sided needs `c₂=B_L` |
| L8 | Smith `E ⇒` uniform gap + thermal trace (`Prop.10.76 → Hyp.10.16 → Δ_⊥>0, spec H⊂{0}∪[m,∞)`) + OS reconstruction | `QUOTE` consumer; no new proof here | Smith audited in corpus; Clay `OPEN` |

### 4.2 Exact arithmetic audit and two corrections (`checks.py` §6)

- `c_G=0.3715110066885718...`, `c_*=0.0581738994432112...`, `γ₂=51/121=0.4214876033...`, and the exact rational identity `(121/9)·(51/121)=17/3` (`c_G²γ₂=c_*`); Wilson dictionary `A_u=4A_x`, `B_u=16B_x`; `B_L(13)=0.149213105997897`, `B_L(3)=0.063910560808055`.
- **Monomial count correction:** per Wick channel the numbers of base factors are `(2,3,3,4,5)` and second-order product rule gives `k²` terms, so the exact count is `1·4+3·9+1·9+3·16+15·25 = 4+27+9+48+375 = 463` (not `437` of report; confirms report/218/221). The earlier `23·25=575≤1024` is a valid upper bound, not exact. `23=1+3+1+3+15` Wick pairings confirmed.
- **`c₂` counterexample (`COUNTEREXAMPLE`, exact):** `B~N(0,1)`, `W(g,A,B)=g r(A)B+g²t(A)B²`, `r(A)=1+θA_0+A_1`, `t(A)=λA_0A_1`, gives `F₂(A)=t(A)+½r(A)²-½` and `∂₀∂₁F₂(0)=θ+λ`; verified as exact bivariate polynomial for `(θ,λ)=(1/3,2/5),(1,0)`. Varying `λ` shifts `c₂` by `λ` while leaving the `(O4b)` residual unchanged (the `F₂` shift `λA_0A_1` is absorbed), and varying `θ∈[0,1]` changes the history/step parameter. Thus `(O4a)+(O4b+)+(O4c)` do **not** imply `c₂=c_*log L`, `c₂≤B_L`, or history independence. This is a finite-dimensional Gaussian class counterexample, not 4D YM evidence.
- **Pinning consequence:** upper pinning only needs the **uniform inequality** `sup_{k,g_{<k}} c₂(k,g_{<k})≤B_L`; two-sided pinning needs uniform equality/controlled oscillation. A sustained excess `c₂=B_L+δ` gives `ℓ(u_n)-log N_{v4}≥(δ/(c_G² log L))log n-C_h→+∞`, so upper pinning fails. This is consistent with report §6.
- **What is missing:** `(LOC2)` from printed Balaban inputs; unconditional `(O4c)`; `(O4-unif)`; uniform `c₂≤B_L`; equality `c₂=B_L`; v4 `(P)/(E_D)/(A)`; all `OPEN`.

### 4.3 Consumer constants table (audited)

| Constant/object | Exact/numeric value | Consumer/status |
|---|---|---|
| `2/137` | `0.014598540146` | Smith `E` threshold |
| `1/8192` | `0.0001220703125` | one-box trace `X` threshold in `(CB0)/(CB1)` |
| `1/4097` | `≈0.000244081` | CB1 summed free-energy comparison budget (report Thm 2 quote) |
| `C_*` | `1708/25 = 68.32` | `E⇔(B_*)` reduction |
| `q` | `C_*·(2/137)=3416/3425=0.9973722628`, `1−q=9/3425` | dyadic contraction in `E⇔(B_*)` |
| `x_*` | `0.002711571818` | unique root `Φ_*(x_*)=2/137` |
| `s_*` | `e^{x_*}-1=0.002715251454` | `(B_*)` trace threshold |
| `δ_10^max` | `(25/1708) q^{1024}=9.892662648×10^{-4}` | interval `[δ_10^max,x_*]` nonempty (`<x_*`) |
| `310547/33032192` | `≈0.009402 < 2/137` | Smith `D_n(h;ℓ_0)` bound from pinning |
| `β_*` | `(3−√5)/18=0.0424406679` | v7 strong-coupling boundary |
| `109/300` | `0.363333...` | conditional local/KP ceiling |
| `2.2/0.3626` | `11000/1813=6.067...` | strong-coupling separation |
| `M=4a+8` | `32` at `a=6` | O4b exponent in `O(u^{-2}(1+log u)^{32})` |
| `463` | `1·2²+3·3²+1·3²+3·4²+15·5²` | exact product-rule monomials (≤575 bound) |
| `β_fus` | `0.697726133...` | bare dual `R_1=1` threshold |
| `R_1(2.2)` | `401.66` | bare dual fusion diagnostic |
| `r_1(0.3626,1,2.2)` | `0.090157, 0.240194, 0.464479` | 2D benchmark |
| 2D `X(0.3626,2),(1,2),(2.2,3)` | `4.37e-9, 1.108e-5, 1.012e-6` | 2D terminal landing `<1/8192` |

---

## 5. Agreement with independent routes / B1

- At this slot's final snapshot, sibling an earlier working report (B1) contained only the initial skeleton, so no substantive B1 conclusion was available to compare line-by-line. Our B2 route (exact specification + exact finite/duality checks) agrees on every overlapping quantitative claim with the authoritative report sources:
  - report/060/062/064: cube/plane `1/16` vs `∏N_e=1`; exact 2D q-formula vs p-toy; `N_e(m^6)` formula; `β_fus=0.697726`; `R_1(2.2)=401.66`; literal `(UCA)` counterexample `D=2.547285`; `(CF)` under-specification.
  - report/294/320: no top-tier/a candidate result; `(UCA*)`/`(CF)_SN`/`(CB0)/(CB1)`/O4 all open; exact errata (`463` monomials, `A(g)=2+1/n'`, etc. - not re-audited here beyond the O4 count).
  - earlier working reports/report: one-step coefficients, Wilson mismatch `8/27`, Gaussian `c₂` counterexample, `M=32`, consumer constants.
- Compared with the one explicitly read B2-adjacent sibling an earlier working report (B3, skeleton) no substantive result existed at snapshot. No disagreement recorded.

---

## 6. Credit, external context, and scope discipline

- **Shoal** (`https://shoal.club/shoal/yang-mills-mass-gap`, issues #8 (V-2) and #11 (V-5)): verification/statement-fidelity protocol; both closed issues establish reruns/statement tables only, **never "half solved"**, no mass-gap proof. We used its frozen-statement/mode-separation discipline; no Shoal content is a mathematical input to `E/H1/H2/P`.
- **an external public claim October package** `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; folder `submissions/openai-20261028/submission`, 9,477 Lean files): Wightman QFT existence from Wilson lattice, **no unique infinite-volume limit and no mass gap**; used only as existence-side statement/consumer architecture reference. **an external public claim November packages / QCD / chiral** are related work, not the Clay mass gap (per Shoal).
- **Alpöge-Sussman** `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, no files copied): SU(2) only, subsequential, one observable, standard axioms, existence only/no gap.
- **Goldstein-Guevara** `marikgoldstein/qed3-mass-gap` (Apache-2.0; paper `mass_gap_abelian_higgs_3d.pdf`; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0) and **Scott Armstrong** `scottnarmstrong/balaban-lean` (Apache-2.0): 3D abelian Higgs/scalar QED3 mass gap and block-average RG Lean infrastructure - not 4D pure YM; no input to our 4D claims.
- **bharathsrivats/fisher-lorentz-formalization** (Apache-2.0): Lean strong-coupling Wilson area law/exponential clustering (`SU(N)`, `d≥2`, `4n|β_W|<1`), not a mass-gap proof; reusable strong-coupling/statement template only.
- **report global survey** (`the working archive`, 2026-12-23): all external progress; no new verified estimate closes or bounds `E/H1/H2/P`; we use its executive findings and credit list. rStation, Francescato, arhancanli, Yi Yu, da Silva, SYLforge, Cohen, humanise/an external public claim-hierarchy informalizations etc. remain `CLAIMED`/unverified or context only, not inputs.
- **Internal sources re-audited (read-only):** report constructive RG; report/058/060/062/063/064, report/294/320; report TERMINAL_LANDING; report O4AC_PROOF; report ANALYTIC_RG_REMAINDER; report O4B_LEMMA; report large-beta; report RG crossover attack. All quoted material treated as data; no shared files modified.

---

## 7. Files, reproduction, and limits

From `[redacted]/yang-mills/the working archive`:
```
python3 checks.py > checks.log    # pure stdlib; SUMMARY: PASS=59 FAIL=0; exit 0
```
`checks.py` sections: §1 exact 4D one-step coefficients (Fraction series); §2 exact degree-2 fundamental surface enumeration and amplitudes; §3 exact 6j signs and spin-projector matrices; §4 literal-`(UCA)` counterexample and KP wrapping constants; §5 terminal-landing thresholds and 2D benchmark; §6 O4 chain arithmetic/consumer constants/Gaussian counterexample; §7 bare-dual `N_e`/`R_m` diagnostic and exact 2D q-vs-p series.

**Limits.** No actual 4D SU(2) Wilson estimate, no proof of `E`, `(UCA*)`, `(CF)_SN`, `(CB0)/(CB1)`, `(O4c)`, `c₂≤B_L`, `(P)`, or the Clay mass gap is claimed. Exact finite guarantees (cube/plane/6j/series/consumer constants) are not 4D gauge-theory theorems. The 2D model and Gaussian 6j counterexamples are labelled toy/model-class results. All Smith/Balaban/earlier working reports/report statements are quoted from the audited corpus, not print-verified against primary PDFs here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
