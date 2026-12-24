# report - Weighted conditional-expectation norms, Wilson density-floor obstruction, and exact OPE channel-margin theorem

**Slot:** report (Campaign C19, Proof/Breach P4 synthesis) · **Files:** this `REPORT.md`, `checks.py`, `checks.log` (**11908 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, reads no files).

## 0. Deliverables and verdict

This thread synthesizes the weighted-(I1)/I2/OPE/Ward/reconstruction chain into the shortest rigorous conditional implication chain with explicit constants, and adds five exact results with complete proofs and certified finite checks:

1. **Weighted conditional-expectation norm dictionary (Theorem 1):** the exact operator norms of `h ↦ w E[h|G]` on `L^1(ν)`, `L^2(ν)`, and `L^q(ν)`; the unique norm that yields the atom-mass density floor `w ≤ C p_G` is `L^1 → L^∞`, with constant `ess sup w/p_G`. Sharp counterexample families show `L^1→L^2` (and averaged) bounds with uniform constant do not imply a pointwise floor.
2. **Finite-volume Wilson block density theorem (Theorem 2):** for the actual finite-lattice 4D SU(2) Wilson measure, the conditional density of a block of `n'^4` sites w.r.t. product Haar obeys `ρ ≥ exp(-768 β n'^4)` (explicit constant, sharp at `n'=1` in the counting bound). Along dyadic scales this is `exp(-c s_j^{-4})`, an inverse-scale exponential with `κ=∞`, so bounded-action Gibbs positivity alone cannot supply a finite-`κ` density floor.
3. **Exact channel-margin theorem with weight loss `κ`, damping `θ`, log power `P` (Theorem 3):** exact raw exponent `σ(w,d_C;κ,θ)=max(7-w-θ, 7-d_C+κ-θ)`, exact `σ<2` threshold `w+θ>5`, `m+θ>4+κ`, minimal subtraction cutoff `m_min(κ,θ)=floor(4+κ-θ)+1`, and an **if-and-only-if endpoint theorem** for Smith's `(IB_η)`: with `η_max=m-4+θ-κ` (worst channel `d=m+1`, `w=7`), `(IB_η)` holds for every `0<η<η_max`, fails for `η>η_max`, and at `η=η_max` holds iff the total log power is `P=0` (for `P>0` the `j=0` ratio is `(1+N log L)^P/q_0→∞`).
4. **Exact coincident-subtraction lattice (Theorem 4):** allowed channel dimensions `{0,4,5,6,...}` (dimensions `1,2,3` vanish), low space dimension `1+21+120=142` (`141` connected), seven downward-closed subsets of `{0,4,5,6,7,8}`, exactly four passing `σ_worst<2` at `(w,κ,θ)=(7,0,0)`, unique inclusion-minimal set `{0,4,5}` (or `{4,5}` when `d_C=0` is killed by connectedness).
5. **Finite-filtration envelope/floor classification (Theorem 5):** sharp `C_WPD`, tower envelope `q_{j,N}=p_j CP_{j,N}`, exact martingale/supermartingale floor iff-theorems, balanced-`m`-ary `C_min=m^N`, and refinement obstruction `m_0>C p/m`.

**Full-chain result:** the shortest conditional chain from the named hypotheses to scalar Wightman reconstruction and the two mass-gap routes is given in §5 with every constant. The five upstream analytic inputs (`(I1)`, `(H-I1-ext)`, repaired `(H-OPE-ext)`, `E`, and Wall-II `(H2)/BP` data) remain unproved for actual Wilson; no actual 4D SU(2) Wilson theorem or Clay claim is made.

---

## 1. Theorem 1 - weighted conditional-expectation norm dictionary

Let `(Ω,F,ν)` be a probability space, `G⊂F` a sub-σ-algebra, `P_G h=E_ν[h|G]`, `p_G(ω)=ν(A_G(ω))` the `G`-atom mass (with `w/0:=+∞` where `w>0` on a null atom), and `w≥0` `G`-measurable.

**Theorem 1 (`PROVED`, abstract; finite checks A1-A14).**
1. The weighted pointwise domination (WPD) constant is
   `C_WPD(w)=sup_{h∈L^1(F), ν|h|>0} ess sup_ω w(ω)|E[h|G](ω)| / ν|h| = ess sup_ω w(ω)/p_G(ω)`.
   Moreover `||w P_G||_{L^1(ν)→L^∞(ν)}=ess sup w/p_G`.
2. For `1≤q<∞`, `||w P_G||_{L^1(ν)→L^q(ν)} = ess sup_ω w(ω) p_G(ω)^{1/q-1}`. In particular `q=2` gives `ess sup w/√p_G`.
3. `||w P_G||_{L^2(ν)→L^2(ν)} = ess sup_ω w(ω)`.
4. For `2≤q≤∞`, `||w P_G||_{L^2(ν)→L^q(ν)} = ess sup_ω w(ω) p_G(ω)^{1/q-1/2}`; `q=∞` again gives `ess sup w/√p_G`.

*Proof.* On each `G`-atom `A` of mass `p_A`, `P_G h|_A=(∫_A h dν/p_A)1_A` and `wP_G h|_A=w_A(∫_A h/p_A)1_A`. For (1), `|E[h|G](ω)|≤ν|h|/p_G(ω)`. Sharpness: if `B⊂A` is an `F`-event with `ν(B)=q>0`, take `h=1_B`; on `A`, `|E[h|G]|=q/p_A` and `ν|h|=q`, ratio `w_A/p_A` (for split atoms; for `A∈F` take `h=1_A`). Taking events shrinking to a maximizing `ω` gives the ess sup (finite atoms attain it exactly). For (2), `(Σ_A |w_A|^q |∫_A h|^q p_A^{1-q})^{1/q} ≤ (max_A |w_A|p_A^{1/q-1}) Σ_A|∫_A h| ≤ C ν|h|`, using `Σ_A|∫_A h|≤ν|h|`; sharpness with `h=1_B⊂A` gives `|w_A|q/p_A · p_A^{1/q}/q = |w_A|p_A^{1/q-1}`. For (3), `||wP_Gh||_2²=Σ_A w_A²|∫_A h|²/p_A ≤ (max_A w_A²)Σ_A∫_A|h|²` by Cauchy-Schwarz; sharp with `h=1_A`. For (4), Jensen/Cauchy-Schwarz on each atom plus `(Σ_A ||h||_{L^2(A)}^q)^{1/q}≤||h||_2` for `q≥2` gives upper; `h=1_A` gives ratio `|w_A|p_A^{1/q-1/2}`. `q.e.d.`

**Consequences.**
- Every admissible weight for the pointwise weighted `(I1')` obeys `w≤C p_G` a.e. `w*=p_G` has `C=1`; for a geometry/history weight `w_Z` on `H⊂G`, `C_opt(w;H)=max_Z w_Z / min_{A⊂Z}p_G(A)` (floor criterion).
- For fixed `p∈(0,1]`, `p^{1/q-1}` increases with `q` (from `p^{-1}`? check: at `q=1`, exponent `0` gives `1`; at `q=∞`, exponent `-1` gives `p^{-1}`; wait `p^{1/q-1}`: q=1→p^0=1; q=2→p^{-1/2}; q=∞→p^{-1}; increases), so `L^1→L^∞` is the strongest norm in the family. The other norms see only `w p_G^{1/q-1}` and vanish as `p_G→0` for `w` bounded below when `q<∞`.
- **Sharp counterexample (`COUNTEREXAMPLE`, abstract):** on `m=k²` equal atoms `p=1/k²`, set `w=1/k`. Then `||wP_G||_{L^1→L^2}=max w/√p=1` for every `k`, while `C_WPD(w)=w/p=k→∞` and `w→0`. Thus a uniform `L^1→L^2` (or `L^2→L^2`, `L^1→L^q` finite-`q`) bound cannot imply the pointwise density floor `w≤C p_G`. The only pointwise floor-producing norm is `L^1→L^∞` (equivalently `L^2→L^∞` for `w/√p`, or `L^1→L^q` only if the mass factor is separately bounded below). Exact finite checks A1-A14 verify all four formulas, sub-atom sharpness `w_A/p_A`, and the `m=k²` family.
- **Smith `varpi` obstruction (from prior audit, rechecked):** Smith's own large-field bound gives `P(large-field cell)≤C exp[-(7/4)A_0 t^{p_0}]=o(varpi(g_k))` since `c_ϖ<7A_0/4`, so the literal history floor `w_geo=∏varpi(g_k)` fails the atom-wise floor criterion at small `g_k`; any admissible per-cell exponent must satisfy `c_eff≥7A_0/4` (and any finite `c_eff` has `κ=0` logarithmic loss in the cutoff). Label `PROVED-CONDITIONAL` on Smith's printed `sec06` inequalities.

---

## 2. Theorem 2 - finite-volume Wilson block density floor and `κ=∞` obstruction

Let `T_N^4` be a finite 4D torus with lattice spacing 1, `SU(2)` link variables, and Wilson action
`S(U)=β Σ_{p}(1 - ½ Tr U_p)` with `β≥0`. Let `B` be a block of `n'^4` sites and let `U_B` be the fine links with at least one endpoint in `B`; condition on all complement (boundary/outside) links.

**Theorem 2 (`PROVED`, finite volume).** For every boundary configuration,
`ρ_B(U_B) := e^{-S_B(U_B)} / ∫ e^{-S_B(U_B')} dU_B'` w.r.t. product Haar satisfies
`e^{-2β N_P(B)} ≤ ρ_B(U_B) ≤ e^{2β N_P(B)}`,
where `N_P(B)` is the number of plaquettes containing at least one link of `U_B`. For a block of `n'^4` sites in the 4D torus,
`N_P(B) ≤ 6·4(n'+1)^4 = 24(n'+1)^4 ≤ 384 n'^4` (`n'≥1`, equality in the crude last bound at `n'=1`),
hence
`ρ_B(U_B) ≥ exp(-768 β n'^4)`.

*Proof.* For `SU(2)`, `Tr U_p ∈[-2,2]`, so `s_p:=1-½Tr U_p∈[0,2]` (attained at `U_p=±I`). Thus `0≤S_B≤2β N_P(B)` and `e^{-2β N_P(B)}≤e^{-S_B}≤1`, while `e^{-2β N_P(B)}≤Z_B:=∫e^{-S_B}≤1`; the ratio lies in `[e^{-2βN_P}, e^{2βN_P}]`. Counting: every link of `U_B` has an endpoint in `B`; the `1`-neighborhood of `B` in the 4-torus fits in a box of `(n'+1)^4` vertices. Each vertex has 4 positively oriented links, so `|links touching B|≤4(n'+1)^4`. Each 1D link lies in `(d-1)·2=6` plaquettes, and every plaquette touching `U_B` contains such a link, giving `N_P(B)≤24(n'+1)^4`. For `n'≥1`, `(n'+1)^4≤16 n'^4`. `q.e.d.`

**Consequence (`PROVED` obstruction to positivity-only floors).** Put `n'=2n`, `a=L^{-N}~1/n'`. The elementary bounded-action density floor is
`ρ ≥ exp(-768 β (2n)^4)=exp(-12288 β n^4)=exp(-c s_j^{-4})`.
This is an inverse-scale exponential weight loss: at the coarsest step `s_j=a`, `1/w_min=exp(c a^{-4})` grows faster than any power of `a`, i.e. `κ=∞` in the classification of Theorem 3; the `j=0` channel term `a·exp(c a^{-4})→∞`, so no finite channel subtraction restores `σ<2`. Therefore the finite-volume Gibbs positivity/bounded-action argument alone cannot prove the weighted `(I1')` floor with finite `κ`; any viable actual-Wilson floor must exploit RG cancellations (not mere positivity) or prove a different weighted norm (Theorem 1). This theorem does not assert that the true Wilson RG weight lacks a better floor; that floor remains `OPEN`.

---

## 3. Theorem 3 - exact OPE channel-margin threshold and `(IB_η)` endpoint criterion

Use Smith's data: `s_j=aL^j=L^{j-N}`, `a=L^{-N}`, `j=0,...,N-1`, `L≥2`, `N≥1`; residual `R_ν` starts at weighted order `w`, frame field dimension `d_B=4`, channel dimension `d_C` in allowed set `{0,4,5,6,...}`. A weighted `(I1')` floor with `w_min(s)≥c s^{κ}(log(1/s))^{-P}` (correct sign `s^{+κ}`; `1/w_min≤C s^{-κ}(log)^P`) and optional channel damping `a^θ` multiplies each per-step term by `s_j^{-κ}a^θ`. The Ward prefactor is `β_N a^{w-5}` (from `β_N a^{w-5}/(2D)·a^4Σ_x`), giving per-step and raw-pairing terms
`B_j(d_C)=β_N a^{w-5-θ} s_j^{d_C-w-κ}(1+\log(1/s_j))^P`,
`Raw(w,d_C;κ,θ,P)=a^{w-7+θ} Σ_{j=0}^{N-1} s_j^{d_C-w-κ}(1+\log(1/s_j))^P` (after dividing by `β_N a²/(2D)`).

**Theorem 3A (exact sums and power; `PROVED` algebra, checks C1-C8).** Put `p:=d_C-w-κ`.
- `p>0`: `Σ_j s_j^p=(1-a^p)/(L^p-1)`, `Raw=a^{-(7-w-θ)}(1-a^p)/(L^p-1)(log)^P`, so `σ=7-w-θ`; factor `Q=(1-a^p)/(L^p-1)∈(0,1/(L-1)]`.
- `p=0`: `Σ_j 1=N` (with `(1+\log(1/s_j))^P`, `Σ_{j=0}^{N-1}(1+(N-j)\log L)^P=Θ(N^{P+1})`), `Raw=a^{-(7-w-θ)}N^{P+1}`, `σ=7-w-θ` critical log.
- `p<0` (write `t=-p>0`): `Σ_j s_j^{-t}=a^{-t}(1-a^t)/(1-L^{-t})`, `Raw=a^{-(7-d_C+κ-θ)}(1-a^t)/(1-L^{-t})(log)^P`, so `σ=7-d_C+κ-θ`; factor `Q=(1-a^t)/(1-L^{-t})∈[1,L/(L-1)]`.
In all cases (including `p=0` for exponents),
`σ(w,d_C;κ,θ)=max(7-w-θ, 7-d_C+κ-θ)=7-min(w+θ, d_C-κ+θ)-θ`.
For `w=7,κ=0,θ=0`: `σ=7-min(7,d_C)`: `d_C=0→7`, `d_C=4→3`, `d_C=5→2`, `d_C=6→1`, `d_C=7→0` (log), `d_C≥8→≤0`.

**Theorem 3B (threshold and minimal subtraction; `PROVED` algebra, checks C7-C18).** Let `m≥4` be a cutoff on the allowed channel set (so remaining allowed dimensions are `{m+1,m+2,...}` when `m≥4`; for `m=5` this is `{6,7,...}`). After exact removal of all channels `d_C≤m`, the worst remaining channel is `d_C=m+1`, giving
`σ_worst(w;m,κ,θ)=max(7-w-θ, 6-m+κ-θ)`.
Hence
`σ_worst<2 ⇔ w+θ>5 and m+θ>4+κ`.
The minimal integer cutoff is `m_min(κ,θ)=floor(4+κ-θ)+1` (in the relevant window `m≥4`, i.e. `κ-θ<0` gives `m_min≤4` and the formula remains valid with the `{0,4}` removal; for `κ≥0,θ=0`, `m_min=floor(4+κ)+1`). In particular, at `θ=0`: `κ<1` survives with `d_C≤5` subtraction (`m=5`); `κ=1` gives `m_min=6` (`d_C≤6` also needed); `κ∈[1,2)` needs `d_C≤6`; etc. With `m=5`, `w=7`, `κ≥0`, `σ_worst=max(0,1+κ)=1+κ`; `σ<2` iff `κ<1`. Leaving `d_C=5` unremoved gives `σ=max(7-w-θ,2+κ-θ)≥2`; leaving `d_C=4` gives `≥3+κ-θ`; `d_C=0` gives `7+κ-θ`. The `κ` sign is load-bearing: `w_min≥c s_j^{-κ}` would give `σ=1-κ` (wrong direction); exact checks C5/C6 verify the `s^{+κ}` convention.

**Theorem 3C (exact `(IB_η)` endpoint criterion; `PROVED` algebra, checks D1-D8).** Fix `w=7`, after removing `d_C≤m` with `m≥5`; worst channel `d_C=m+1`. Smith's `(IB_η)` requires a per-step bound `≤C s_j^{1+η}||I_j||_j` (`η>0`); using the producer bound `||I_j||_j≤C q_j β_N a s_j^{-2}` with `q_j≥1` (polynomial in `j`, `q_0≥1`), the ratio of `B_j(m+1)` to this RHS is
`R_j=a^{1+θ}s_j^{m-5-κ-η}(1+\log(1/s_j))^P/q_j`.
Set `η_max:=m-4+θ-κ`. Then:
1. If `0<η<η_max`, `R_j≤a^{η_max-η}(1+N\log L)^P/q_j→0`; hence `(IB_η)` holds.
2. If `η=η_max`, `R_j=a^{1+θ}s_j^{-1-θ}(1+\log(1/s_j))^P/q_j≤(1+N\log L)^P`; for `P=0`, `R_j=L^{-j}/q_j≤1` (valid with constant `1`); for `P>0`, `R_0=(1+N\log L)^P/q_0→∞`, so `(IB_η)` fails.
3. If `η>η_max`, `R_0=a^{-(η-η_max)}(1+N\log L)^P/q_0→∞`, so `(IB_η)` fails.
Thus `(IB_η)` holds iff `0<η<η_max`, or `η=η_max` with `P=0`. A nonempty window exists iff `η_max>0 ⇔ m+θ>4+κ`. In the Smith case `w=7,κ=0,θ=0,m=5` (`d_C≤5` removed): `η_max=1`; `(IB_η)` holds for every `η∈(0,1)` and at `η=1` iff `P=0`; Smith's `(FT1)` requires some `η∈(0,1)`, so choose `η=1/2` (no endpoint issue). A weight loss `κ<1` leaves `η_max=1-κ>0`, so any `η<(1-κ)` works. Exact checks D1-D8 verify the ratios, endpoint `P=0` constant `1`, and `P>0` divergence.

**Exact post-subtraction budget (for `w=7,θ=0` after `d_C≤5` removal; `PROVED` algebra).** With `β_N` suppressed: `d_C=6`: `β_N a L(1-a)/(L-1)≤2β_N a`; `d_C=7`: `β_N a² N≤Cβ_N a(log(1/a))`; `d_C≥8`: `β_N a² Σ_{j}s_j^p=β_N a²(1-a^p)/(L^p-1)≤β_N a²/(L-1)`; summing `d_C≥8` gives finite `C_L=Σ_{r≥1}1/(L^r-1)≤L/(L-1)²` (values `C_2≈1.60670, C_3≈0.68215, C_16≈0.07085`). Total: `O(β_N a(log(1/a))^Q)`, raw `O(a^{-1}(log)^Q)`, `σ=1<2`.

---

## 4. Theorem 4 - low-grade subtraction lattice

From Smith `s05:lem:low` and `sec07.tex:2152-2154`: `fiveV_0=R` (`d_C=0`, dimension `1`), `fiveV_1=fiveV_2=fiveV_3=0`, `dim fiveV_4=21`, `dim fiveV_5=120`; allowed channel dimensions are `{0,4,5,6,7,...}`.

**Theorem 4 (`PROVED` kinematic, with Smith dimension inputs; checks C9-C15).**
1. The low-grade subtraction space has dimension `1+21+120=142` (`141` if `d_C=0` is dropped via connectedness); "all `d_C≤5`" means exactly `{0,4,5}`.
2. Among downward-closed subsets of `{0,4,5,6,7,8}` (seven prefixes), the subsets whose complement has `σ_worst<2` at `(w,κ,θ)=(7,0,0)` are exactly four:
   `{0,4,5}`, `{0,4,5,6}`, `{0,4,5,6,7}`, `{0,4,5,6,7,8}`;
   the unique inclusion-minimal correct subtraction set is `{0,4,5}`.
3. If the constant channel `d_C=0` is killed by connectedness, allowed dims `{4,5,6,7,8}` give four passing sets `{4,5}`, `{4,5,6}`, `{4,5,6,7}`, `{4,5,6,7,8}`, unique minimal `{4,5}`.
4. `d_C=0` is killed for single-field probes by `μ_a(A^χ_0)=0` and `W_a(π)=Cov(F_π,A^χ_0)`; for multi-field probes/contact terms it is not automatic and must be included in `(H-OPE-ext)(iii)` or separately killed. Any leftover `d_C=4` or `5` destroys `σ<2` for all `w,κ,θ` in the relevant range; parity `w≥7` only removes the critical `d_C=6` logarithm for a hypothetical `w=6` residual, not the load-bearing subtraction.

**Kinematic sharpness (`PROVED` model lower bound, checks C2/C5).** Positive single-channel data saturate `Raw·a^{σ}=Q` with exact `Q≥1` (`d_C<w+κ`) or `Q=N` (critical), so the exponent table cannot be improved from channel-count assumptions alone. This is a model of the OPE coefficients, not a construction for actual Wilson `R_ν`.

---

## 5. Theorem 5 - weight/martingale envelope and shortest conditional chain

### 5.1 Finite-filtration envelope (`PROVED`, abstract; checks E1-E10)

Let `F_0⊂...⊂F_N`, atom masses `p_j(A)=ν(A)`, `q_{j,N}(A)=E_ν[p_N|F_j](A)=p_j(A)CP_{j,N}(A)` with `CP_{j,N}(A)=Σ_{B⊂A}(p_N(B)/p_j(A))²∈[1/m_A,1]`, and `κ_N=Σ_{B∈F_N}p_N(B)²`.
1. `q_{j,N}≤p_j`, `q_{j,N}` is admissible at level `j` with `C=1`, `(q_{j,N})_{j≤N}` is a ν-martingale with mean `κ_N`; `p_j` is a strict supermartingale under splitting (`E[p_{j+1}|F_j]=p_j CP_{j,j+1}≤p_j`).
2. A nonnegative martingale `(W_j)` with `W_N≤C p_N` obeys `W_j≤C q_{j,N}`; conversely every `W_j=E[φ|F_j]`, `0≤φ≤C p_N`, is admissible with constant `C`.
3. **Martingale floor theorem:** exists `(W_j)` martingale with `W_j≥b_j` and `W_N≤C p_N` iff `b_j≤C q_{j,N}` pointwise. **Arbitrary-weight floor:** exists `w_j≥b_j` with `C_WPD(w_j)≤C` iff `b_j≤C p_j`. **Supermartingale floor:** exists with `W_j≥b_j`, `W_j≤C p_j` iff `b_j≤C p_j` (Snell envelope).
4. **Normalized martingale criterion:** exists normalized `(W_j)` with `W_j≥m` all `j` and `W_j≤C p_j` iff `m≤1`, `Cκ_N≥1`, and `m≤C min_{0≤j≤N,A} q_{j,N}(A)`; construction `φ=m+s(Cp_N-m)`, `s=(1-m)/(Cκ_N-m)`.
5. Uniform `m`-ary tree depth `N`: `p_j=m^{-j}`, `q_{j,N}=m^{-N}`, `κ_N=m^{-N}`; normalized floor `1` has minimal `C=m^N` (`W=1`), and balanced refinement gives `q=p/m`, so any floor `m_0>Cp/m` fails. Thus no uniform atom-wise floor survives refinement without a density/purity lower bound.

### 5.2 Complete conditional chain with constants

**Named open hypotheses (all `OPEN` for actual Wilson):**
- **(H-I1-ext):** Smith's pointwise joining-scale history-weighted local-norm `(I1)` for an extended dictionary containing `W_7=a^{-7}R_ν`, its renormalized representative, lower-mixing partners, and frame fields.
- **(H-OPE-ext repaired):** `R_ν`-vs-frame OPE analogue of Smith `s06:thm:ope`: (i) remainder `≤C_{n,Ψ}g(r)^n r^{-11}`; (ii) cell-smeared coefficient bound `|〈C^c_{W_7,B},φ〉|≤C s_j^{d_C-11}(log)^P‖φ‖_{C^1}`; (iii) fixed finite dictionary/truncation `D_ext,D` independent of `a,N,volume`; (iv) exact coincident subtraction/identification of `{0,4,5}` with low parts `K_j`, uniformly controlled subtraction map (lower-mixing lower blocks of `Z^{-1}` grow like `a^{-(d_A-d_B)}`, so boundedness is not automatic), no leftover contact term, and `d_C=0` removed for multi-field probes.
- **(E):** Smith Hypothesis 10.16 terminal clustering/gap seed (`m>0`).
- **Wall-II alternative:** `(H2)_diag`/`BP(n0,ϖ0)` + splitting constants + Def.-44 diagonal limit + nontriviality `H≠CΩ` + uniform `Z_k`/AC regularity.

**Chain A (OPE → Ward/F3 → scalar Wightman; `PROVED-CONDITIONAL`):**
```
H-I1-ext + H-OPE-ext repaired + Smith standing existence/RG hypotheses
  ⇒ exact {0,4,5} subtraction and channel sum O(β_N a (log(1/a))^Q), σ=1<2
       [Theorem 3 + Theorem 4; w=7, κ=0, θ=0, m=5; Q=Q(P,D_ext,D)]
  ⇒ (IB_η) for every η∈(0,1), choose η=1/2
       [Theorem 3C: η_max=1, R_j≤a^{1/2}(log)/q_j; endpoint η=1 only if P=0]
  ⇒ (FT1),(FT) [Smith Prop. s07:prop:FT; uses (SD),(LF)]
  ⇒ Theorem s07:thm:ward (hypotheses of thm:local-fields(ii) + (I2)=(IB)):
       symmetric stress T=xA+yδD+zδS, Ward identity on scalar-sector probes,
       conservation away insertions, canonical normalization, T≠0
  ⇒ F3 = s08:F3 Ward identity (W_{K,Q}) on scalar-sector lists D_n=E_n\Delta_n
  ⇒ with E (Hyp 10.16): F4 gap + (AN) annulus + thm:euclidean(ii) + s08:spin-form
       ⇒ E1_scalar: SO(4) covariance on scalar D_0, tests S_{n,≠}
  ⇒ with E0',E2,E3 (existence chain): Thm s10:reconstruction-thm
       ⇒ scalar Wightman theory on H_0 for D_0
```
Exact scope: scalar sector `D_0` and tests `S_{n,≠}` only; no sharp-time operator fields; no restriction across spatial coincidences; frame/nonscalar `E1` needs extra unproved `(SD)` on two-frame lists, Ward identity on frame lists, and `(AN)` (plus `N=0`/extension for all frame lists).

**Chain B (mass gap constants, two independent inputs; `PROVED-CONDITIONAL`):**
- **Via `E`:** `E` (Hyp 10.16, rate `m>0`) ⇒ coordinate `E4` (Prop 11.2) and physical spectral gap `m>0` (Smith `thm:mass-gap`). `E` is not implied by `(I2)`.
- **Via Wall-II `BP`:** `(H2)_diag`/`BP` tower split with constants `C_A≤C_A`, suffix products `∏_{i=j}^k C_{B,i}≤Γ`, `ϖ=min(ϖ0,1/C_A)/Γ` ⇒ `BP⇒BP_loc`; repaired Theorem A′/B2 with Def.-44 limit/nontriviality/regularity ⇒ spectral gap
  `m* = 16ϖ/(625 e² ℓ)` (official), improved `m_imp = ϖ/(16 e² ℓ)` for `n_k→∞`, ratio `m_imp/m* = 625/256 = 2.44140625`.
  Constants: `q_n=(2+1/n)^4`, `q_n>16`, `q_n≤625/16` for `n≥2`, `q_2=625/16`; `m_n=ϖ/(e² q_n n)≥16ϖ/(625e²ℓ)` when `n≤ℓ`; check F1-F8 certifies all identities and inequality `q_n n≤(625/16)ℓ`.

**No circularity:** `(H-I1-ext)+(H-OPE-ext)⇒(IB)⇒(FT)⇒Ward⇒F3⇒E1`; `E` enters only downstream; `E` is not used to prove `(IB)`. The original `(I1)` for Smith Thm 7.43 is separate from `(H-I1-ext)`. All actual-Wilson inputs remain `OPEN`.

---

## 6. Adversarial audit and inherited errata

Certified checks independently re-derive the channel sums, weighted closed forms, thresholds, endpoint ratios, low-grade enumeration, finite-tower floor criteria and consumer constants. No new error found in the core formulas of report/298/373; the following inherited corrections are incorporated and checked where relevant:
- **Weight-loss sign:** consistent floor is `w_min≥c s_j^{+κ}` (`1/w_min≤C s_j^{-κ}`), giving `σ=1+κ`; the printed `s_j^{-κ}` in earlier working reports copies is inconsistent (would give `σ=1-κ`). Checks C5/C6 fix the sign.
- **Endpoint `η`:** closed window `(0,1-κ]` endpoint `η=1-κ` is valid iff log power `Q=0`; for `Q>0` it is open `(0,1-κ)`. Theorem 3C proves the exact statement for general `m`.
- **`σ_eff` (report):** exact `σ_eff=7-min(d_C-κ,w)=max(7-w,7-d_C+κ)`, not `7+κ-min(d_C,w)`; verified by C6.
- **`Q` range (report):** `Q∈(0,1/(L-1)]` for `d_C>w+κ`, `Q≥1` for `d_C<w+κ`, `Q=N` critical; checked C2/C5.
- **`d_C=0`:** must be included in formal subtraction `{0,4,5}` (dimension 142); connected single-field probes kill it (`{4,5}`, dimension 141); multi-field/contact survival is part of `(H-OPE-ext)`.
- **Absolute vs relative budget (earlier working reports):** `E[w_N]=ρ(C)^N` holds for relative budget `w_{k+1}|h_k|≤Cw_k M_k`, not absolute `w_{k+1}|h_k|≤C M_k` (where explicit two-step `E[w_2]=19/32>ρ(1)^2=9/16` and exact minimax `U_2=(101-14√7)/108≈0.592217`); admissibility/floor/channel conclusions unaffected, but the budget wording must be fixed.
- **Finite-`n` thresholds (report):** `SDPI_GRAM_CLOSE` needs `n≥max(4,K_0+2K_1)` (not `2K_1`); `SCHUR_CAPACITY_H2` repair `K=2(K_1+K_2/δ)` for `n≥2K_2/δ`, exact sharp condition `n≥K K_2/δ`; Wilson `V₂` weighted quotient `→1/64` (`n'=4:5/896`), not `1/16` (check F14-F15).
- **`β_B` statement lock:** Smith B4/Lean use `0≤β_B`; Prop 4.30 fails at `β_B=0` (`D'γ²≤0`), so `0<β_B≤1/7` must be locked from CRE p.255/LF2 p.389; Remark 4.7 remains a source-reading `PROOF SKETCH WITH GAPS`. Not a new mathematical input but a formal-statement gap.

---

## 7. Lean-ready statements (rational/algebra core)

1. `weighted_norm_L1_Lq`: finite probability space, sub-σ-algebra `G`, atoms `A` masses `p_A>0`, weight `w_A≥0`, `1≤q<∞` rational: `max_A w_A * p_A^(1/q - 1)` is the sharp operator norm of `h ↦ w E[h|G]` from `L¹` to `L^q`; `q=2` gives `max_A w_A / sqrt(p_A)`. `weighted_floor_criterion`: existence of `w≥b` with WPD constant `≤C` iff `∀A, b_A≤C p_A`.
2. `channel_raw_closed_form`: for integers `L≥2,N≥1,w,d`, rational `κ,θ` with compatible perfect-power `L` (or cleared denominators), `Raw = a^(w-7+θ) Σ_{j=0}^{N-1} s_j^(d-w-κ)` equals the three exact closed forms above, and `σ = max(7-w-θ, 7-d+κ-θ)`; `channel_margin_threshold`: for `m≥4`, `σ_worst<2 ↔ w+θ>5 ∧ m+θ>4+κ`; `m_min=floor(4+κ-θ)+1`.
3. `low_grade_subtraction_minimal`: allowed dims `{0,4,5,6,...}`, low space dim `1+21+120=142`; among downward-closed subsets the unique inclusion-minimal `σ<2` subtraction at `(w,κ,θ)=(7,0,0)` is `{0,4,5}` (connected: `{4,5}`).
4. `IB_eta_endpoint`: with `η_max=m-4+θ-κ`, step ratio `R_j=a^(1+θ) s_j^(m-5-κ-η) (1+log(1/s_j))^P/q_j`, `q_j≥1`: `(IB_η)` holds for `0<η<η_max`; at `η=η_max` holds iff `P=0`; fails for `η>η_max`.
5. `wilson_block_density_floor`: finite torus 4D SU(2) Wilson, `β≥0`, block of `n'^4` sites: conditional density w.r.t. Haar `≥ exp(-768 β n'^4)`; along `n'=2n` this is `exp(-c s^{-4})`, `κ=∞`.
6. `martingale_floor`: finite filtration `q_{j,N}=E[p_N|F_j]`; floor criteria `b_j≤C q_{j,N}` (martingale), `b_j≤C p_j` (arbitrary/supermartingale), normalized `m≤min(1, C min q_{j,N})` and `Cκ_N≥1`; uniform `m`-ary `C_min=m^N`.

---

## 8. Reproducibility and files

- `the working archive` - pure Python 3 stdlib, deterministic, reads no files; run `python3 the working archive`.
- `the working archive` - **TOTAL PASS=11908 FAIL=0**. Sections: A weighted norm dictionary/counterexample (checks A1-A14), B Wilson block density arithmetic (B1-B5), C exact unweighted/weighted channel sums, `σ` formulas, thresholds, low-grade pass sets, `m_min` (C1-C18), D `(IB_η)` endpoint and log divergence (D1-D8), E finite-filtration floor criteria/martingale/supermartingale (E1-E10), F consumer constants `q_n`, `m*`, threshold orderings, `V₂` quotient, DAG acyclicity (F1-F18). All comparisons exact `Fraction` except explicitly labelled `math.log` growth checks (B4, D6-D8).
- This `REPORT.md`; public candidate submitted via `the release process/submit_public.py --wave report --slot report --theme existence --src the working archive --dest research/W38_WEIGHTED_I1_OPE_WARD_CHAIN.md` with `--extra the working archive:research/checks/report.py` and `--extra the working archive:research/checks/report.log` (integrator owns review/commit/push; `the public repository` not edited).
- **Credits (internal):** report, report, report, report, report, report, report, report, report, report, report; Smith TeX `sec05/06/07/08/10.tex` locators and constants. **External credits (context only, none used as proof input; full URLs/licences in prior survey):** Smith Zenodo 24094979 (CC-BY-4.0); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence only, no unique limit/no gap); Alpoge-Sussman (no licence, cite only); KITP statements 3/4; Clay CMI (unsolved); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0, 3D abelian Higgs); Armstrong `balaban-lean` (Apache-2.0); Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0); Piazza-Shen, Shen, Nissim, Misumi arXiv credits; rStation/arhancanli/Yi Yu (cite only); `humanise-yang-mills` (CC-BY-4.0); `yang-mills-informalization`, `bharathsrivats/fisher-lorentz-formalization`, `ColinBundschu/mass-gap` (Apache-2.0); da Silva Jr Zenodo 25508176 (MIT); Maloney/George/Rémondière/Maloney Zenodo items (CC-BY-4.0).

---

## 9. Exact labels

- Theorem 1 (weighted norm dictionary, `L^1→L^∞` floor characterization, sharp `m=k²` counterexample): **PROVED** (finite/abstract), with explicit **COUNTEREXAMPLE** to deriving a pointwise floor from finite-`q` averaged norms.
- Theorem 2 (finite-volume Wilson block density lower bound `exp(-768βn'^4)` and `κ=∞` obstruction to positivity-only floor): **PROVED** (finite volume / abstract obstruction); actual Wilson RG density floor: **OPEN**.
- Theorem 3 (exact channel sums, `σ(w,d_C;κ,θ)`, threshold `m_min`, exact `(IB_η)` endpoint criterion): **PROVED** (exact algebra/kinematics).
- Theorem 4 (low-grade subtraction `{0,4,5}`, dim 142 / connected 141, unique minimal pass set, kinematic sharpness): **PROVED** (kinematic; Smith dimension inputs quoted).
- Theorem 5 (finite-filtration envelope/floor classification): **PROVED** (finite/abstract).
- Conditional OPE/Ward/F3/scalar-Wightman and mass-gap chains: **PROVED-CONDITIONAL** on named open inputs `(H-I1-ext)`, repaired `(H-OPE-ext)`, `(I2)`, `E`, Wall-II `BP` data, and Smith's standing UV/OS hypotheses; `β_B>0` statement lock **PROVED-CONDITIONAL** on printed CRE p.255/LF2 p.389, Remark 4.7 **PROOF SKETCH WITH GAPS**.
- Actual 4D SU(2) Wilson `(I1)`, `(H-I1-ext)`, repaired `(H-OPE-ext)`, exact `{0,4,5}` coincident subtraction, density/operator-representative floor, `(I2)`, `E`, scalar/frame `E1`, Wightman reconstruction, mass gap and Clay problem: **OPEN**. No top-tier or a candidate result is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
