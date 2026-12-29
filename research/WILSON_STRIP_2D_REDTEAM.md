# Red-team on exact 2D SU(2) Wilson strips: all-spin leading mismatch, finite multi-coupling nonclosure, and global-sign asymptotics

## Integrator card

- **One-line public summary:** Independent re-derivation confirms the inherited 2D SU(2) strip series, extends the one-coupling mismatch leading coefficient to every spin, proves that no finite number of multi-loop couplings can close the strip decimation at any coupling, and derives the exact large-coupling mismatch asymptotics.
- **Exact claims and labels:**
  1. **Seed audit survives (`PROVED`, exact rational series).** An independent re-derivation of the exact strip weight `W_n(V;x)=Σ_k c_k(x)^n/(k+1)^{n-1}χ_{k/2}(V)`, `c_k(x)=(k+1)I_{k+1}(2x)/x`, reproduces every printed coefficient of the effective action `S_2=-log(W_2/W_2(I))` in the earlier strip-decimation report (`a_1..a_4`, orders through `x^16`, including the hidden cancellations at `a_3=-x^6/144+…` and `a_4=x^8/720-…`), and reproduces the earlier all-n strip-nonclosure report's spin-1 and spin-3/2 leading mismatch formulas for `n=2..6`. No erratum in those printed constants.
  2. **All-spin leading one-coupling mismatch (`PROVED`).** For every strip length `n≥2` and every spin index `k≥2` (character `χ_{k/2}`), matching the fundamental coefficient by a single-coupling Wilson weight `A exp(y χ_{1/2}(V))` fixes `y_n(x)=x^n/2^{n-1}+O(x^{n+2})` and leaves
     `q_k^{(n)}(x) − c_k(y_n)/c_0(y_n) = L_{n,k} x^{nk} + O(x^{nk+2})`,
     `L_{n,k} = 1/[(k!)^n (k+1)^{n-1}] − 1/[k! 2^{k(n-1)}] = (1/[(k!)^n (k+1)^{n-1}])[1 − (k!(k+1)/2^k)^{n-1}] < 0`,
     because `k!(k+1)>2^k` for all `k≥2`. Degrees `nk+2j+1` are absent. This extends the known `k=2,3` statements to all spins uniformly.
  3. **Finite multi-coupling nonclosure theorem (`PROVED`).** For every `n≥2` and every real (indeed complex) `x>0`, the exact strip weight is not of finite-coupling Wilson form: there exist no finite `K≥1` and coefficients `y_1,…,y_K` such that `W_{n,x}(V)/W_{n,x}(I)=exp(Σ_{m=1}^K y_m χ_{m/2}(V))` for all `V∈SU(2)`. Equivalently the exact effective action `S_{n,x}=-log(W_{n,x}/W_{n,x}(I))` has infinitely many nonzero character couplings `a_m(x)` at every `x>0`. Proof: evaluate at the symplectic rapidity `V_η` with `χ_{1/2}(V_η)=2coshη`; then `log(W_{n,x}(V_η)/W_{n,x}(I))=n x e^{η/n}+O(η)` while any finite character polynomial of highest degree `K≥1` grows as `(y_K+o(1))e^{Kη}`, and `1/n<1≤K`.
  4. **Multi-loop matching hierarchy (`PROVED`).** Matching the first `K` character coefficients by `exp(Σ_{m=1}^K y_m χ_{m/2})` leaves the first residual at `χ_{(K+1)/2}` of order `x^{n(K+1)}` with coefficient `−β_{K+1}`, where `β_k=[z^k](-log F_n(z))`, `F_n(z)=Σ_{m≥0} z^m/[(m!)^n (m+1)^{n-1}]`. Exact tables `n=2..4`, `K=1..4` are in the checks; `β_k≠0` verified for `k≤20`, `n=2..5`. For `n=2`, `F_2(z)=I_1(2√z)/√z` exactly; its nonzero zeros sit at `z=−j_{1,r}²/4` (`j_{1,1}=3.8317059702075123…`), so `−log F_2` has logarithmic branch points at radius `R=j_{1,1}²/4=3.6704926605309733…` and infinitely many `β_k` are nonzero (`PROVED`). The exact all-`k` nonvanishing for `n≥3` and every `k` for `n=2` is not claimed (only `k≤20` checked).
  5. **Global sign of the one-coupling mismatch (`PROVED` near 0 and ∞; `PROVED-CONDITIONAL` global; `NUMERICAL` middle).** Small `x`: claim 2. Large `x`: with `r_k=I_k(2x)/I_1(2x)` and the unique `y_n(x)` on `(0,∞)` solving `r_2(y_n)=r_2(x)^n`,
     `r_k(x)^n − r_k(y_n(x)) = −[n(n²−1)(k²−1)(k²−4)/192] x^{-3} + O(x^{-4}) < 0` for every `n≥2`, `k≥3` (`k=2` is identically zero by definition). For finite `x>0`, negativity is equivalent to `ρ_k(y_n(x))<ρ_k(x)` where `ρ_k(x)=log(1/r_k(x))/log(1/r_2(x))`; a sufficient condition is that `ρ_k` be strictly increasing. `ρ_k` is numerically strictly increasing on the tested grid in `[0.02,120]` for `k=3,4,5`, with limits `k−1` as `x→0+` and `(k²−1)/3` as `x→∞`; mismatches are numerically negative on `x∈[0.05,50]`, `n=2..5`, `k=3..5`. A fully analytic all-`x` monotonicity proof remains `OPEN` and is the minimal missing lemma.
  6. **2D SU(2) torus/transfer boundary audit (`PROVED` exact identity; `NUMERICAL` Bessel values).** `Z_{1×1}(β)=(e^β−I_0(β))/β=(2/β)Σ_{d≥1}I_d(β)` (weight `e^{βcosθ}`, no `e^{−β}`), with exact series `1+β/4+β²/6+5β³/192+β⁴/120+…`. It differs from the Haar single-plaquette integral `c_0(2/β I_1(β))` and from `W_1(I)=e^β`: the `1×1` torus holonomy is a commutator, not Haar-distributed. `D_n=4log S_n−log S_{2n}>0` (`S_n=Σ_d(I_d/I_1)^{n²}`) for all `β>0`, `n≥1` (since `4s^{n²}>s^{2n²}` for `s∈(0,1)`). Decimal re-evaluation reproduces `D_2(1)=0.013301271861…`, `D_2(2)=0.139592203678…`, `D_2(8)=1.825126275626…`, and returns the roots `β_2(D_2=2/137)=1.02559958534560057…`, `β_3=2.72510559700381914…`; the large-`β` slope of `D_2` is numerically `≈1.58` over `β∈[80,160]`, consistent with the inherited `3/2` coefficient. No `t=2` Borel/4D claim is made.
  7. **Scope guard.** All results are exact 2D SU(2) lattice-gauge/wilson-strip model-class statements (plus finite spin-network character algebra). They are **not** actual 4D SU(2) Wilson theorems; actual 4D existence, mass gap, `(H2)`, O4c and Wall-II remain `OPEN`.
- **Scope:** 2D SU(2) Wilson strips (`n`-plaquette chains, boundary holonomy `V`), exact effective action, multi-coupling ansatz closure, and exact 2D SU(2) torus transfer testbed. No 4D claim.
- **Constants:** `c_k=(k+1)I_{k+1}(2x)/x`; `b_k^{(n)}=c_k^n/(k+1)^{n-1}`; `L_{n,k}=1/[(k!)^n(k+1)^{n-1}]−1/[k!2^{k(n-1)}]`; examples `L_{2,2}=-1/24`, `L_{2,3}=-1/72`, `L_{2,4}=-13/5760`, `L_{2,5}=-43/172800`, `L_{3,2}=-5/288`, `L_{3,3}=-1/432`; large-`x` leading coefficients `-n(n²−1)(k²−1)(k²−4)/192`, e.g. `(n,k)=(2,3): -5/4`, `(2,4): -45/8`, `(2,5): -63/4`, `(3,3): -5`, `(4,3): -25/2`; `β_1..β_5(n=2) = -1/2, 1/24, -1/144, 1/720, -13/43200`; `F_2(z)=Σ z^m/(m!(m+1)!)=I_1(2√z)/√z`; `j_{1,1}=3.83170597020751231561…`, `R=3.6704926605309733…`; `Z_{1×1}` series `1, 1/4, 1/6, 5/192, 1/120`; `D_2(1)=0.013301271861…`, `D_2(2)=0.139592203678…`, `D_2(8)=1.825126275626…`, `β_2=1.02559958534560057…`, `β_3=2.72510559700381914…`.
- **Files:** this public report; the reproducible pure-stdlib check script and its 31 PASS / 0 FAIL log accompany the report in the archive package.
- **Opening exploited:** the earlier exact strip-decimation report and check script (exact strip weight, one-coupling mismatch `D_n`, printed effective-action coefficients), the earlier all-n strip-nonclosure report and certificate (all-`n` nonclosure, spin-3/2 leading term), the earlier 2D SU(2) torus report (2D SU(2) torus formula and `D_n` roots), and the earlier construction-RG opening map. These inherited strip constants had not been independently red-teamed, and the "multi-loop coupling" closure question was not decided beyond one-coupling nonclosure.
- **Ledger item moved:** **the 2D SU(2) strip/torus transfer-and-coupling item** (exact transfer/character series for 2D SU(2) and Wilson strips; nonclosure and multi-loop couplings) moves from `OPEN` with only one-coupling/n=2..6 leading statements to a red-teamed package: seed constants verified with no erratum; universal all-spin leading mismatch `L_{n,k}<0` proven; finite multi-coupling nonclosure theorem proven (no finite `K` closes, all `n≥2, x>0`); exact `K`-coupling matching hierarchy `(n(K+1), K+1, −β_{K+1})` computed; closed-form `F_2=I_1(2√z)/√z` and nearest log singularity at `−j_{1,1}²/4` (infinitely many nonzero `β_k`); large-`x` asymptotics proven; 2D torus `1×1`/transfer boundary checks reproduce the earlier 2D torus and strip-nonclosure constants. Remaining `OPEN` leaf: analytic all-`x` monotonicity of `ρ_k` (global sign of one-coupling mismatch for finite `x`), and every actual 4D Wilson target.

---

## 0. Opening exploited → result → ledger status change

**Opening.** The earlier strip-decimation and all-n nonclosure reports proved the exact `n`-plaquette strip weight and one-coupling nonclosure near `x=0`, with leading mismatches for spin 1 and spin 3/2 and the printed exact effective-action coefficients `a_1..a_4` for `n=2`. The earlier 2D torus and all-n nonclosure reports gave the exact 2D SU(2) torus partition function `Z_{n×m}=(2/β)^{nm}Σ_d I_d(β)^{nm}`, transfer eigenvalues, `D_n` roots and a 2D `(CB0)_X⇒(CB1)_ψ` counterexample. None of these had been independently red-teamed; the question whether adding multi-loop (higher-spin) couplings can close the strip decimation map essentially at finite order was left open.

**Result.** (i) Independent exact re-derivation confirms the earlier strip-decimation report's printed `a_1..a_4` coefficients through `x^16` and the earlier all-n strip-nonclosure report's `k=2,3` formulas; no erratum. (ii) We prove the universal leading mismatch `L_{n,k}<0` for all `n≥2`, `k≥2`. (iii) We prove finite multi-coupling nonclosure: for every `n≥2` and `x>0`, `W_{n,x}` is not `b_0 exp(Σ_{m=1}^K y_m χ_{m/2})` for any finite `K`; `S_{n,x}` has infinitely many nonzero character couplings. (iv) We compute the exact `K`-coupling matching hierarchy and the leading scaling function `F_n`; for `n=2`, `F_2=I_1(2√z)/√z`, giving the explicit log singularity radius `j_{1,1}²/4`. (v) We derive the exact large-`x` mismatch asymptotic and reduce global negativity to monotonicity of `ρ_k`, with numerical support. (vi) Exact 2D torus/transfer boundary checks reproduce the torus constants and exhibit the commutator-vs-Haar distinction.

**Ledger status change.** the 2D SU(2) strip/torus transfer-and-coupling item: the one-coupling nonclosure and multi-loop coupling sub-claims are now `PROVED` in the 2D SU(2) strip model class (all spins, all `x>0` for finite-K nonclosure); exact constants and erratum status are settled; the analytic all-`x` monotonicity proof for the one-coupling mismatch sign is named as the single `OPEN` leaf; actual 4D SU(2) Wilson H2/O4c/existence/mass gap remain `OPEN`.

---

## 1. Exact strip algebra and seed audit (`PROVED`)

Let `w_x(g)=exp(xχ_{1/2}(g))=Σ_{k≥0} c_k(x)χ_{k/2}(g)`, `c_k(x)=(k+1)I_{k+1}(2x)/x`. For an `n`-plaquette strip with outer boundary holonomy `V`, Schur orthogonality gives

`W_{n,x}(V)=Σ_{k≥0} b_k^{(n)}(x)χ_{k/2}(V)`, `b_k^{(n)}=c_k(x)^n/(k+1)^{n-1}`.

All coefficients are strictly positive for `x>0`. Normalizing `q_k^{(n)}=b_k^{(n)}/b_0^{(n)}`, the one-coupling Wilson matching solves `c_1(y_n)/c_0(y_n)=q_1^{(n)}`, i.e. `y_n(x)=x^n/2^{n-1}+O(x^{n+2})`.

**Audit A (the earlier strip-decimation report `a_k`).** Independently expanding `S_2=-log(W_2/W_2(I))` with exact SU(2) Clebsch-Gordan multiplication reproduces all the earlier strip-decimation report printed terms:
`a_1=-x²/2+x⁴/6-7x⁶/72+x⁸/15-143x¹⁰/2880+1573x¹²/40320+…`,
`a_2=x⁴/24-x⁶/24+3x⁸/80-143x¹⁰/4320+1573x¹²/53760-8411x¹⁴/322560+…`,
`a_3=-x⁶/144+x⁸/90-143x¹⁰/10800+143x¹²/10080-8411x¹⁴/580608+134827x¹⁶/9331200+…`,
`a_4=x⁸/720-13x¹⁰/4320+143x¹²/32256-3235x¹⁴/580608+19261x¹⁶/2985984+…`.
The apparent leading cancellation at `a_3` (`-q_3+q_1q_2-q_1³/3`) and `a_4` is verified exactly; no erratum.

**Audit B (the earlier all-n strip-nonclosure report leading formulas).** For `k=2`: `L_{n,2}=2^{-(2n-1)}[(2/3)^{n-1}-1]`; for `k=3`: `L_{n,3}=2^{-(3n-2)}[3^{-n}-1/3]`. Both match the direct series for `n=2..6`.

**Theorem A (all-spin leading mismatch, `PROVED`).** For all `n≥2`, `k≥2`,
`q_k^{(n)}(x)-c_k(y_n(x))/c_0(y_n(x)) = L_{n,k} x^{nk} + O(x^{nk+2})`,
`L_{n,k} = 1/[(k!)^n(k+1)^{n-1}] - 1/[k! 2^{k(n-1)}] = (1/[(k!)^n(k+1)^{n-1}])[1-(k!(k+1)/2^k)^{n-1}] < 0`.

*Proof.* `c_k/c_0 = x^k/k! + O(x^{k+2})`, so `q_k^{(n)} = x^{nk}/[(k!)^n(k+1)^{n-1}] + O(x^{nk+2})`. Wilson: `c_k(y)/c_0(y)=y^k/k!+O(y^{k+2})` and `y_n=x^n/2^{n-1}+O(x^{n+2})`, giving `x^{nk}/[k!2^{k(n-1)}]+O(x^{nk+2})`. Subtract. `k!(k+1)>2^k` for `k≥2` (base `k=2`: `6>4`; for `k≥2`, `k!≥2^{k-1}` implies `k!(k+1)≥2^{k-1}(k+1)>2^k`). Parity: `c_k` has parity `k`, `q_k^{(n)}` parity `nk`, `c_k(y_n)/c_0(y_n)` parity `nk`, so only powers `nk+2j` occur. ∎

---

## 2. Multi-loop couplings: matching hierarchy and finite-K nonclosure

**Leading scaling function.** Put `t=x^n`. The leading small-`x` term of `q_k^{(n)}` is `α_k t^k`, `α_k=1/[(k!)^n(k+1)^{n-1}]`. In `S=-log(1+Σ q_k χ_{k/2})`, at order `t^k` a product of `q_{m_i}` can contribute to `χ_{k/2}` only when `Σ m_i=k` and every Clebsch-Gordan coupling is maximal (top representation appears with multiplicity 1). Therefore the leading coefficient of the effective-action coupling `a_k(x)` is
`β_k=[z^k](-log F_n(z))`, `F_n(z)=Σ_{m≥0} z^m/[(m!)^n(m+1)^{n-1}]`.

Examples: `β_1..β_5(n=2) = -1/2, 1/24, -1/144, 1/720, -13/43200`; `n=3`: `-1/4, 5/288, -7/3456, 569/2073600, -827/20736000`; `n=4`: `-1/8, 19/3456, -31/82944, 43339/1492992000, -215857/89579520000`. Checks verify `β_k≠0` for all `1≤k≤20`, `n=2..5`.

**Special `n=2` closed form (`PROVED`).** `1+Σ_{m≥1} z^m/[(m!)²(m+1)] = Σ_{m≥0} z^m/(m!(m+1)!) = I_1(2√z)/√z`. Thus `−log F_2(z)` has logarithmic singularities at the nonzero zeros of `I_1(2√z)/√z`, namely `z=−j_{1,r}²/4` (`j_{1,1}=3.8317059702075123156…`, `R=j_{1,1}²/4=3.6704926605309733…`). Consequently infinitely many `β_k` are nonzero for `n=2` (and `|β_k|R^k k` is bounded, as verified). This proves infinitely many exact character couplings `a_k(x)≠0` for all sufficiently small `x>0` in the `n=2` strip.

**Theorem B (K-coupling matching hierarchy, `PROVED`).** For fixed `K≥1`, write the `K`-coupling Wilson ansatz `W_ansatz/b_0 = exp(Σ_{m=1}^K y_m(x)χ_{m/2})` with `y_1,…,y_K` solved recursively to match `q_1^{(n)},…,q_K^{(n)}` exactly (each `y_m` has a unique formal series). Then the first nonzero residual among `χ_{k/2}`, `k>K`, occurs at `χ_{(K+1)/2}` at order `x^{n(K+1)}` with coefficient `−β_{K+1}`. Verified table (`n,K,degree,char index,coefficient`): `(2,1,4,2,-1/24)`, `(2,2,6,3,1/144)`, `(2,3,8,4,-1/720)`, `(2,4,10,5,13/43200)`; `(3,1,6,2,-5/288)`, `(3,2,9,3,7/3456)`, `(3,3,12,4,-569/2073600)`, `(3,4,15,5,827/20736000)`; `(4,1,8,2,-19/3456)`, `(4,2,12,3,31/82944)`, `(4,3,16,4,-43339/1492992000)`, `(4,4,20,5,215857/89579520000)`.

*Proof of coefficient relation.* Since the ansatz matches `q_1..q_K` as formal series, `−log(W_strip/W_ansatz)=S_strip−S_ansatz` has no `χ_{m/2}` terms for `m≤K` and equals `a_{K+1}χ_{(K+1)/2}+\dots` at leading order; `S_ansatz=−Σ_{m≤K}y_mχ_{m/2}`. Hence the residual `q_{K+1}^{(strip)}−q_{K+1}^{(ansatz)}` starts at `−a_{K+1}^{lead}=−β_{K+1}` at order `x^{n(K+1)}`. ∎

**Theorem C (finite multi-coupling nonclosure, `PROVED`).** Fix `n≥2` and `x>0`. There is no finite `K≥1` and no `y_1,…,y_K∈C` with
`W_{n,x}(V)/W_{n,x}(I) = exp(Σ_{m=1}^K y_m χ_{m/2}(V))` for all `V∈SU(2)`.
Hence `S_{n,x}` has infinitely many nonzero character coefficients at every `x>0`.

*Proof.* Take `V_η∈SU(2)` with `χ_{1/2}(V_η)=2coshη` (rapidity `η>0`), so `χ_{m/2}(V_η)=sinh((m+1)η)/sinhη ~ e^{mη}` (`η→∞`) for `m≥1`. For `W_{n,x}`, `b_k~x^{kn}/((k!)^n(k+1)^{n-1})` and `U_k(coshη)~e^{kη}`, so
`log(W_{n,x}(V_η)/b_0) = n x e^{η/n}+O(η)`.
Indeed with `z=x^n e^η`, `Σ_k z^k/((k!)^n(k+1)^{n-1})` is dominated by `k*≈x e^{η/n}`; using `k!≥(k/e)^k`, every term is `≤exp(k log z + nk − nk log k)≤exp(n z^{1/n})`, and the sum over `k` is at most `2(k*+1)` times the maximum, so the log is `n z^{1/n}+O(log z)=n x e^{η/n}+O(η)`; a matching lower bound comes from the single term `k=⌊k*⌋`. On the other side, if the finite exponential identity holds, then as a function of `θ` (`χ_{m/2}(cosθ)=U_m(cosθ)`) both sides are entire; taking real parts along `θ=iη` forces all `y_m` real (the imaginary part of the character polynomial vanishes for all real `η>0`), and its top term `y_K U_K(coshη)~(y_K+o(1))e^{Kη}` (with `y_K≠0`; `K=0` gives a constant). Since `1/n<1≤K`, `e^{η/n}/e^{Kη}→0`, so `log(W_n/b_0)` and the polynomial cannot agree for large `η`. Contradiction. ∎

*Boundary/discussion.* The theorem is compatible with matching finitely many coefficients to arbitrary finite order as `K→∞` (Theorem B): at fixed `K` the ansatz matches `χ_{1/2},…,χ_{K/2}` exactly and fails at `χ_{(K+1)/2}`. Only at `n=1` does finite closure hold (`W_1=e^{xχ_{1/2}}`, `K=1`, `y_1=x`).

---

## 3. Global sign of one-coupling mismatch at finite `x>0`

For `r_k(x)=I_k(2x)/I_1(2x)` (`k≥2`), `r_2` is strictly increasing from `0` to `1`, so `r_2(y_n)=r_2(x)^n` has a unique solution `0<y_n(x)<x` for every `x>0`. The mismatch at spin `k/2` is `k(r_k(x)^n−r_k(y_n(x)))`.

**Large-`x` asymptotics (`PROVED` formally).** Using the standard asymptotic expansion `I_ν(2x)~(e^{2x}/√(4πx))Σ_m (−1)^m a_m(ν)(2x)^{-m}`, `a_m(ν)=∏_{j=1}^m(4ν²−(2j−1)²)/(m!8^m)`, formal expansion in `u=1/x` of `r_k(x)^n−r_k(y_n(x))` has leading term
`−n(n²−1)(k²−1)(k²−4)/192 · x^{-3} + O(x^{-4})`,
negative for every `n≥2`, `k≥3`; for `k=2` it is identically zero. Checked exactly for `n,k=2..6` (e.g. `(2,3):-5/4`, `(2,4):-45/8`, `(2,5):-63/4`, `(2,6):-35`, `(3,3):-5`, `(4,3):-25/2`).

**Monotonicity reduction (`PROVED-CONDITIONAL`).** Let `L_k(x)=−log r_k(x)>0` and `ρ_k(x)=L_k(x)/L_2(x)`. Since `L_2(y_n)=n L_2(x)`,
`r_k(x)^n<r_k(y_n(x)) ⇔ n L_k(x)>L_k(y_n(x)) ⇔ ρ_k(y_n(x))<ρ_k(x)`.
Hence if `ρ_k` is strictly increasing on `(0,∞)`, the one-coupling mismatch is strictly negative for every `x>0`. Limits: `ρ_k(0+)=k−1`, `ρ_k(∞)=(k²−1)/3` (the latter matches `a_k` large-`x` coefficient `(k²−1)/3`).

**Numerical evidence (`NUMERICAL`).** For `k=3,4,5`, `ρ_k` is strictly increasing on the sampled grid up to `x=120` (total increases `0.579, 1.761, 3.562`), limits match `2, 8/3` and `3, 5` within `0.03` at `x=1e-20` and `x=200`; mismatches `k(r_k(x)^n−r_k(y_n(x)))` are strictly negative on `x∈[0.05,50]`, `n=2..5`, `k=3,4,5` (largest value `−6.0×10^{-33}` at the smallest `x`). A fully analytic proof of `ρ_k'>0` remains `OPEN`; no all-`x` theorem is claimed beyond the neighborhood results.

---

## 4. Exact 2D SU(2) torus/transfer boundary audit

With single-plaquette weight `e^{βcosθ}` (character coefficients `a_k=2(k+1)I_{k+1}(β)/β=c_k(β/2)`), the transfer kernel has eigenvalues `a_k/(k+1)=(2/β)I_{k+1}(β)`, and

`Z_{L×M}(β)=Σ_{d≥1} [(2/β)I_d(β)]^{LM} = (2/β)^{LM} Σ_{d≥1} I_d(β)^{LM}`.

Checks:
- Exact formal identity `β(e^β−I_0(β))=2Σ_{d≥1}I_d(β)` through `β^12`, giving `Z_{1×1}=1+β/4+β²/6+5β³/192+β⁴/120+…`.
- Boundary distinction: `Z_{1×1}\ne c_0(β/2)=2I_1(β)/β` and `Z_{1×1}\ne W_1(I)=e^β`; the `1×1` torus plaquette holonomy is the commutator of the two edges, whose distribution is not Haar (at `β=1`, `Z_1=1.4522…`, `c_0=1.1303…`).
- `D_n=4log S_n−log S_{2n}>0` for all `β>0`, `n≥1`, since `S_n^4>1+4Σ s_d^{n²}>1+Σ s_d^{2n²}=S_{2n}` for `0<s_d<1`.
- Decimal 60-digit re-evaluation reproduces `D_2(1)=0.013301271861390825…`, `D_2(2)=0.139592203678360199…`, `D_2(8)=1.825126275626928765…`; bisection gives `β_2(D_2=2/137)=1.0255995853456005679…` and `β_3=2.7251055970038191422…`, matching the earlier 2D torus report's quoted `1.0255995853456`, `2.7251055970038`. Tampered root control fails.
- Numerically `[D_2(160)−D_2(80)]/log 2 = 1.5804` (approaching inherited `3/2`; `D_2(1000)` not re-evaluated at 1000 digits here).

All torus/strip results are 2D model statements and are not imported into any actual 4D SU(2) Wilson claim.

---

## 5. Reproducibility

`python3 checks.py > checks.log` (pure Python 3 stdlib, deterministic, no file reads): **31 PASS / 0 FAIL**, exit 0. Sections: A1-A3 exact strip series, seed audit, all-spin `L_{n,k}`; B1-B4 `β_k`, `F_2=I_1(2√z)/√z`, `K`-coupling hierarchy, rapidity growth sanity; C1-C2 large-`x` asymptotics, numerical mismatch/`ρ_k` grids; D1-D5 2D torus identities, `D_n` values and roots, boundary distinctions, large-`β` slope. Corruption/negative controls: tampered `a_3` coefficient rejected, tampered `β_2` root rejected, `Z_{1×1}` vs `c_0`/`W_1(I)` rejected.

**Labels summary.** `PROVED`: seed audit; all-spin `L_{n,k}<0`; finite multi-coupling nonclosure theorem; `K`-coupling hierarchy; `F_2=I_1(2√z)/√z` and infinitely many nonzero `β_k` for `n=2`; large-`x` asymptotic formula; `D_n>0`; exact `Z_{1×1}` identity. `PROVED-CONDITIONAL`: global one-coupling sign from `ρ_k` monotonicity. `NUMERICAL`: middle-range sign/`ρ_k` grid, `D_n` root values and large-`β` slope. `OPEN`: analytic all-`x` monotonicity proof; all-`k` nonvanishing of `β_k` for `n≥3`; every actual 4D SU(2) Wilson existence/mass-gap/H2/O4c/Wall-II statement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
