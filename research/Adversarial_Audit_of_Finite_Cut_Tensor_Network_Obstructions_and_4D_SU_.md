# Adversarial Audit of Finite-Cut Tensor-Network Obstructions and Finite-Lattice 4D SU(2) Wilson Plaquette Corrections

## Result card

- **Scope.** Exact finite-dimensional representation theory, formal/small-`t` character expansions, exact finite-volume strong-coupling series on periodic 4D SU(2) Wilson tori, and exact rational arithmetic. No actual 4D SU(2) Wilson continuum existence, uniqueness, physical mass gap, or Clay theorem is claimed; all remain `OPEN`.
- **Main conclusions.**
  1. **Tensor-network/finite-cut obstruction (`PROVED` representation theory; `PROVED-CONDITIONAL` on the inherited leading-weight reduction).** With orthonormal SU(2) characters `χ_n` (`χ_n(I)=n+1`, `∫χ_nχ_m dg=δ_nm`), a normalized gauge-invariant class density has character moments `b_n=m_n=c_n t^{4n}+O(t^{4n+2})`, `c_n=1/[n!((n+1)!)^3]`. The one-plaquette boundary kernel `K_n(A,B)=χ_n(AB)` has contiguous flattening rank `d_n^2=(n+1)^2` and crossing-cut rank `d_n^4=(n+1)^4`. Matching character levels `0..N` requires total cut dimension at least `S_N=Σ_{n=0}^N(n+1)^2=(N+1)(N+2)(2N+3)/6` (contiguous) or `S_N^cross=Σ_{n=0}^N(n+1)^4=(N+1)(N+2)(2N+3)(3N^2+9N+5)/30` (crossing). Any class-function ansatz with contiguous rank `D<S_{N+1}` must omit some level `n0<=N+1`; consequently its maximum character-moment error over `0<=n<=N+1`, its `L2(G)` error, and its `L∞(G)` error are each at least `|b_{N+1}(t)|=c_{N+1}t^{4(N+1)}(1+o(1))` as `t→0+`. The character truncation attains the leading constant in the formal small-`t` sense. The surviving growing-cutoff/terminal-landing lemma `UTL` and actual Wilson remain `OPEN`.
  2. **Exact finite-lattice plaquette marginal (`PROVED`, actual 4D SU(2) Wilson on periodic tori `L>=3` and `Z^4`).** The single-plaquette identity `⟨χ_{1/2}(U_p)⟩=t_{1/2}(β)` is not exact on an interacting lattice. Exact closed-cluster enumeration and SU(2) spin-network evaluation give
     `⟨χ_{1/2}(U_p)⟩ = t_{1/2}(β) + (1/4)t_{1/2}(β)^5 + O(t_{1/2}^6) = β/2 − β^3/48 + 7β^5/768 + O(β^6)`,
     where `t_{1/2}(β)=2I_2(β)/I_1(β)=β/2−β^3/48+β^5/768+O(β^7)`. For `W=χ_{1/2}/2`: `⟨W⟩=t_{1/2}/2+β^5/256+O(β^6)`. The correction comes from the four unit 3-cubes containing the plaquette, each cube boundary having exact fundamental amplitude `1/16`: `4·(1/16)=1/4`.
  3. **Variance correction (`PROVED`; corrects `−β^6/128` claim).** With `χ_{1/2}^2=χ_0+χ_1` and `⟨χ_1(U_p)⟩=t_1+(1/4)t_{1/2}^6+O(t_{1/2}^7)` (the `p`-weight spin `1/2` fuses with insertion `χ_1` to `χ_{1/2}`, giving five more spin-`1/2` faces), the exact lattice correction to the single-plaquette variance is
     `Var_Λ(χ_{1/2}) = 1+t_1−t_{1/2}^2 − β^6/256 + O(β^7)` (χ convention),
     equivalently `−β^6/1024` for the half-trace `W=χ_{1/2}/2`. The single-plaquette `β^6` coefficient is `−7/5760`. A claimed correction `−β^6/128` omits the `⟨χ_1⟩` cube term and is an erratum.
  4. **Scope/constant errata in the inherited constructive-QFT reduction.** The inherited asymptotic-scaling formula `exp(−8π²/(2N g_0²))` is wrong by a factor `11/6` in the exponent: in SU(2) with `β=4/g_0²`, one-loop asymptotic freedom gives `a(β) ≍ Λ^{-1} exp(−3π²β/11)`, not `exp(−π²β/2)`. The inherited claim that *every* convergent β/Mayer/strong-coupling expansion has radius limited by the first zero `j_{1,1}` of `J_1` overreaches: the Bessel poles `±i j_{1,1}` govern the normalized single-plaquette coefficients `t_j(β)`, while the finite-lattice partition function `Z_Λ(β)=∫exp(βΣ_p cosθ_p)` is entire in `β`. The narrower method statement for `t_j`-built expansions survives; the terminal uniform-continuum estimate `UCE` remains `OPEN`.
  5. **Certificate audit notes.** Two code defects in an earlier snapshot of a finite-cut tensor-network certificate were isolated and corrected in the live file: an empty-sum division producing a float `mu[1]` in the exact cumulant recurrence, and an alternating-cut threshold check using the contiguous threshold `S_1` instead of the crossing threshold `Q_1` (the error differs by `12·sA(1)^2=(3/256)t^8`). The remaining `LMAX=25` tail truncation in that certificate is exact only modulo `t^104` for the leading kernel; we supply the rigorous geometric tail bound `2·b_{26}^2` that validates the infinite-tail inequality used at `t=1/10`.
- **Constants verified.** `c_1=1/8`, `c_2=1/432`, `c_3=1/82944`, `c_4=1/41472000`, `c_5=1/44789760000`, `c_6=1/92177326080000`; `S_0..S_5=1,5,14,30,55,91`; `S_0..S_5^cross=1,17,98,354,979,2275`; `μ_1..μ_6=1/8,−19/3456,31/82944,−43339/1492992000,215857/89579520000,−1106586611/5309413982208000`; `t_1=β^2/8−β^4/128+β^6/1920+O(β^8)`; cube amplitude `1/16`; four cubes per plaquette; variance correction `−1/256` (`χ`) / `−1/1024` (half-trace); `L=2` 4D torus leading correction `(1/16)t_{1/2}^3=β^3/128`; 2D `2×2` torus leading correction `(1/16)t_{1/2}^3`, giving `β/2−5β^3/384+...`.
- **One-line summary.** Independent exact audit confirms the corrected finite-cut tensor-network obstruction and the cube-induced 4D SU(2) Wilson plaquette correction while correcting the variance coefficient (`−1/256`, not `−1/128`), an asymptotic-scaling exponent, a strong-coupling expansion scope overclaim, and conflicting small-torus coefficients.

---

## 1. Tensor-network cut-rank and approximation audit

### 1.1 Normalization and ranks

For `SU(2)` characters `χ_n` with `χ_n(I)=d_n=n+1`, Weyl integration gives `∫χ_nχ_m dg=δ_nm`. A class function `W(V)=Σ b_nχ_n(V)` therefore has character moment `m_n(W)=∫Wχ_n dg=b_n`, not `d_n b_n`. The legacy constants `b_1=1/16,b_2=1/1296` were computed as `c_n/(n+1)` and should be `b_1=1/8,b_2=1/432`; rank/nonvanishing conclusions are unchanged.

For `φ^n_{ab}(g)=√(d_n)D^n_{ab}(g)`, `χ_n(AB)=d_n^{-1}Σ_{a,b}φ^n_{ab}(A)φ^n_{ba}(B)`, so the contiguous kernel has exact rank `d_n^2` with coefficient `1/d_n`. Across the crossing cut `{g_1,g_3}|{g_2,g_4}`, `K_n=(d_n^{-2})Σ_{a,b,c,e}φ^n_{ab}(g_1)φ^n_{cd}(g_3)φ^n_{bc}(g_2)φ^n_{da}(g_4)`, a permutation of size `d_n^4`, giving exact rank `d_n^4` with coefficient `1/d_n^2`. Thresholds are
`S_N=Σ_{n=0}^N(n+1)^2=(N+1)(N+2)(2N+3)/6`,
`S_N^cross=Σ_{n=0}^N(n+1)^4=(N+1)(N+2)(2N+3)(3N^2+9N+5)/30`.

### 1.2 Finite-cut approximation bound

A tensor network with total cut bond dimension `D` has flattening rank `<=D`; a finite-rank gauge-invariant class function has finite character support `S` with `Σ_{n∈S}d_n^2<=D`. If `D<S_{N+1}`, some `n0<=N+1` has `b_{n0}(W_net)=0`. Then:
- the character-moment error at `n0` is `|b_{n0}(t)|`, hence the maximum over `0<=n<=N+1` is at least `min_{n<=N+1}|b_n(t)|=|b_{N+1}(t)|` for small `t>0`;
- Parseval gives `||W_net−W_t||_{L2}^2=Σ_n|b_n(W_net)−b_n(t)|^2>=|b_{n0}(t)|^2>=|b_{N+1}(t)|^2`;
- on the probability space `(G,dg)`, `||·||_{L2}<=||·||_{L∞}`, so the `L∞` error also obeys the bound.

The theory truncation `W_{<=N}=Σ_{n=0}^N b_n(t)χ_n` has rank `S_N`, is positive for small `t` (since `Σ_{n=1}^N|b_n(t)|(n+1)=O(t^4)<1`), and attains the moment error `|b_{N+1}(t)|`; its formal `L2` error squared is `|b_{N+1}(t)|^2(1+O(t^8))`. The leading constant `c_{N+1}` is therefore sharp in the formal small-`t` sense. Exact error thresholds at `D∈[S_N,S_{N+1}−1]` are `t^{4(N+1)}/[(N+1)!((N+2)!)^3]`: for `N=0..5`, `t^4/8`, `t^8/432`, `t^12/82944`, `t^16/41472000`, `t^20/44789760000`, `t^24/92177326080000`. Reflection positivity of the truncation is not asserted.

### 1.3 Certificate audit notes

- **Cumulant float bug (resolved in live certificate).** In an earlier snapshot, `ss=sum(k*mu[k]*C[n-k]...)` is `int 0` at `n=1`, so `ss/n` is float `0.0`, making `mu[1]` float and contaminating all later values. Seeding the sum with `Fraction(0)` restores exact `μ_1..μ_6`, alternating nonzero signs through `n=40`, and the exact mismatch `−μ_{N+1}`.
- **Cut-threshold test bug (resolved in live certificate).** An earlier snapshot called the alternating error routine with `S(1)=5` instead of the alternating threshold `Q(1)=17` (or `Q(2)=98` for level 2). At `D=5`, alternating error exceeds contiguous by `12sA(1)^2=(3/256)t^8`; at its own threshold `D=Q(1)` it equals the same tail `tail_after(1)`. Correcting the argument fixes the test.
- **Truncation precision.** `tail_after(N,t)` in that certificate sums through level `25`; literal equality with the full infinite tail fails because the omitted positive tail is nonzero. The omitted tail is bounded geometrically by `2 b_{26}^2` at `t=1/10` (successive ratios `<=1/2`), which rigorously validates the infinite-tail inequality used at `N=0..7`. The finite-`t` error values use the leading kernel `b(n,t)=c_n t^{4n}` and are conditional on the leading-weight expansion, not exact finite-`t` errors of the actual Wilson marginal.

---

## 2. Exact finite-lattice 4D SU(2) Wilson plaquette audit

### 2.1 One-plaquette series and cube cluster

From `w_β(U)=exp((β/2)tr U)=exp(β cosθ)`, `t_{1/2}(β)=2I_2(β)/I_1(β)=β/2−β^3/48+β^5/768+O(β^7)`, `t_1(β)=3I_3(β)/I_1(β)=β^2/8−β^4/128+β^6/1920+O(β^8)`, and the single-plaquette variance is `1+t_1−t_{1/2}^2=1−β^2/8+5β^4/384−7β^6/5760+O(β^8)`.

On a periodic 4D torus with `L>=3` (and on `Z^4`), exhaustive parity enumeration of closed plaquette sets through a fixed plaquette `p` finds no support of size `2..5`; at size `6`, it finds exactly four sets, each the boundary of a unit 3-cube containing `p`, with 12 links of degree 2. The exact fundamental SU(2) spin-network amplitude of the six-face cube boundary is `2^{V−E}=2^{8−12}=1/16`. In the numerator for `⟨χ_{1/2}(U_p)⟩`, each cube uses the constant `j=0` term of the weight at `p` (the insertion supplies spin `1/2`), with five neighbouring spin-`1/2` faces of weights `t_{1/2}^5`. Four cubes give `4·(1/16)t_{1/2}^5=(1/4)t_{1/2}^5`. The denominator starts at `O(t_{1/2}^6)` (six weighted faces on a cube), so it does not affect this order. Thus
`⟨χ_{1/2}(U_p)⟩ = t_{1/2} + (1/4)t_{1/2}^5 + O(t_{1/2}^6) = β/2 − β^3/48 + 7β^5/768 + O(β^6)`.
For the standard half-trace `W=χ_{1/2}/2`, `⟨W⟩=t_{1/2}/2+β^5/256+O(β^6)=β/4−β^3/96+7β^5/1536+...`. This refutes any claim that `⟨χ_{1/2}⟩=t_{1/2}` is exact on an interacting finite lattice; a private dangling link/free boundary special case is the exception.

### 2.2 Variance and missing `χ_1` cube term

Since `χ_{1/2}^2=χ_0+χ_1`, `⟨χ_{1/2}^2⟩=1+⟨χ_1(U_p)⟩`. For the `χ_1` observable, there is a cube cluster with weight at `p` in spin `1/2`: the fusion `χ_1·χ_{1/2}=χ_{1/2}+χ_{3/2}` contains spin `1/2`, and the five remaining cube faces can be spin `1/2`, giving coefficient `4·(1/16)t_{1/2}^6=(1/4)t_{1/2}^6`. Thus
`⟨χ_1(U_p)⟩ = t_1 + (1/4)t_{1/2}^6 + O(t_{1/2}^7)`.
Then
`Var_Λ(χ_{1/2}) = 1+t_1+(1/4)t_{1/2}^6 − (t_{1/2}+(1/4)t_{1/2}^5)^2 + ... = 1+t_1−t_{1/2}^2 − (1/4)t_{1/2}^6 + O(t_{1/2}^7) = 1+t_1−t_{1/2}^2 − β^6/256 + O(β^7)`.
For half-trace `W=χ_{1/2}/2`, `Var_Λ(W)` has correction `−β^6/1024`. A stated correction `−β^6/128` accounts only for the square of the mean correction (`−(1/2)t_{1/2}^6`) and omits the `+(1/4)t_{1/2}^6` term from `⟨χ_1⟩`; it is an erratum.

### 2.3 Small-torus checks

- **`L=2` 4D torus.** For a fixed plaquette `p`, there is exactly one closed plaquette cycle through `p` of weight `<=4`: the 4-face coordinate `2×2` torus in `p`'s coordinate plane. It has `V=4,E=8`, exact amplitude `2^{V−E}=1/16`, and with the weight constant at `p` plus three spin-`1/2` faces gives correction `(1/16)t_{1/2}^3 = β^3/128+O(β^5)`. Claims of `(3/4)β^3` are `96×` too large.
- **2D `2×2` sub-torus.** The same unique 4-face torus amplitude `1/16` gives `t_{1/2}+(1/16)t_{1/2}^3 = β/2−5β^3/384+...`, not `t_{1/2}(1+t_{1/2}^2)=β/2+5β^3/48+...`.

### 2.4 Inherited constructive-QFT reduction: what survives and errata

- **Survives.** The finite-lattice center-twist symmetry (`-I` on links crossing a cut multiplies winding loops by `(-1)^{w_μ}`; odd-winding Wilson loops vanish exactly on periodic tori); the free-Maxwell model-class counterexample (`ω_L=2asinh(sin(π/L))→0`, no mass gap; not SU(2) Wilson); the exact-RG cumulant constants `μ_1..μ_6` and zero bracket `C(−9.6343)<0<C(−9.6342)`; the Bessel zero bracket `j_{1,1}∈(3.8317059,3.8317060)`; and the OS/AQFT DAG reduction to the uniform continuum estimate `UCE` conditional on `UCE`.
- **Erratum - asymptotic scaling.** In the SU(2) convention `β=4/g_0²`, one-loop asymptotic freedom uses `β_0=11N/3=22/3`, giving `a(β)≍Λ^{-1}exp(−8π²/(β_0g_0²))=Λ^{-1}exp(−3π²β/11)`. The inherited expression `exp(−8π²/(2N g_0²))` equals `exp(−π²β/2)` for `N=2`, whose exponent magnitude is `(1/2)/(3/11)=11/6` too large. The logical `UCE` openness is unaffected.
- **Scope correction - strong-coupling analyticity.** The poles of `t_{1/2}(β)` at `±i j_{1,1}` limit power-series/polymer expansions constructed from single-plaquette normalized character coefficients `t_j(β)`. They do not limit every convergent β expansion of the full lattice: on a finite lattice `Z_Λ(β)=∫exp(βΣ_p cosθ_p)dU` is entire in `β`. The method-scope statement for `t_j`-built expansions survives; the universal "every expansion" claim is overbroad.
- **Open.** The uniform continuum estimate `UCE` (uniform UV-OS tightness plus uniform physical mass gap/clustering) and actual 4D SU(2) Wilson continuum existence, uniqueness, mass gap, and Clay remain `OPEN`. The finite-cut tensor-network/exact-RG route leaves the uniform growing-cutoff truncation-tail/terminal-landing lemma `UTL` `OPEN`.

---

## 3. Reproducibility

The public audit script is pure Python 3 standard library, deterministic, uses exact `Fraction` arithmetic, reads no files, and uses no network. It checks every constant, rank block, threshold table, error-tail identity, cube amplitude, fusion coefficient, small-torus coefficient, and erratum above; it ends `TOTAL PASS=53 FAIL=0`. The public audit log records the exact output. The independent tensor-network, finite-cut certificate, inherited constructive-QFT, and finite-lattice correction scripts were also rerun from scratch: `65/0`, `46/0` (after live repair), `41/0`, and `66/0` respectively.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
