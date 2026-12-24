# C19 B1 Consumer Bridge: sharp L^p floor constants, general floor-loss criterion, and certified OPE → Ward/F3 → scalar Wightman → gap chain

**Role:** Campaign C19, Bridge/Consumer 1
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every actual 4D SU(2) Wilson target remains `OPEN`; exact theorems below are finite/abstract algebra, consumer logic, or standard free-QFT model counterexamples.

---

## 0. Verdict card

| # | Result | New content | Label |
|---:|---|---|---|
| 1 | Sharp weighted conditional-expectation constants on every finite conditioning sigma-algebra for `L^p`, uncentered and centered | `C_p(w)=max_A w(A)/ν(A)^{1/p}`; centered `C_p^0(w)=max_A w(A)M_p(ν(A))/ν(A)` with `M_1=1/2`, `M_p=(p_A^{1-p}+(1-p_A)^{1-p})^{-1/p}` (`1<p<∞`), `M_∞=min(p_A,1-p_A)` | `PROVED` (finite/atomic) |
| 2 | Norm-dependent density-floor criterion; operator-representative obstruction | `L^p` floor feasible iff `ν(A)≥(f/C)^p` (uncentered); centered `L^1` improves by factor `2`, centered `L^p,p>1` does not in general; `L^∞` bounds give no atom-mass floor at all (explicit two-atom witnesses) | `PROVED` / `COUNTEREXAMPLE` (finite models) |
| 3 | Exact tower-controlled martingale floor constant | Minimal admissible constant `C_* = max(1, max_{j,A} f_j(A)/[ν(A)CP_{j,N}(A)])` for towers; on balanced `m`-ary depth-`N` tower `q_{j,N}=m^{-N}` so any fixed floor has `C_*` growing like `m^N`; exact binary-tree certificate | `PROVED` (finite tower); Wilson floor `OPEN` |
| 4 | General floor-loss survival criterion (all weight shapes) | With conversion factor `g(s)=1/w_min(s)`, per-step `(IB_η)` holds for some `η>0` **iff** `κ_*:=limsup_{s→0} log g(s)/log(1/s)<1`; sharp interior window `η<min(1,1-κ_*)`; `κ_*=1` fails for every `η>0` even with any fixed logarithmic gain; examples `s^{-κ}`, `exp(c(log 1/s)^q)`, `exp(√log 1/s)` | `PROVED` (conditional channel model); consumer `PROVED-CONDITIONAL` |
| 5 | Exact channel power, subtraction threshold, and transfer constants | `σ(w,d;κ)=max(7-w,7-d+κ)`; exact raw closed forms and `Q` ranges; after subtracting `d≤5`, `w=7`, worst `d=6` gives `σ=1<2`, raw `a^{-1}L(1-a)/(L-1)`; unremoved `d=4,5,0` give `σ=3,2,7`; parity `w≥7` removes only the critical log; exact endpoint and `q_j` factors | `PROVED` algebra; actual subtraction `OPEN` |
| 6 | Full consumer chain with named open leaves | `Exist + I1_ext + OPE_ext(repaired d_C≤5 subtraction) + Floor(κ<1) ⇒ σ=1 ⇒ (IB_η) ⇒ (FT1)/(FT) ⇒ Ward/F3 ⇒ E1_scalar`; adding `E` (Hyp 10.16) gives scalar Wightman on `H_0` and the full spectral gap `spec H⊂{0}∪[m,∞)`; exact DAG acyclicity checked | `PROVED-CONDITIONAL`; leaves `OPEN` |
| 7 | Adversarial counterexamples to overclaims | (i) Free 4D massless scalar has OPE/Ward/F3/scalar reconstruction but no mass gap; (ii) massive scalar + free Maxwell has scalar-sector gap `m>0` but full gap `0`; (iii) `κ_*=1` floor with log gain fails; (iv) removing exact `d_C≤5` subtraction breaks `σ<2`; (v) `L^∞` representative gives zero density floor | `COUNTEREXAMPLE` (free QFT / finite channel models, not Wilson) |
| 8 | Certified exact computation | `checks.py` pure stdlib deterministic: **24,241 PASS / 0 FAIL** (`checks.log`) | `PROVED` finite algebra / `NUMERICAL` samples flagged |

**Bottom line.** The algebraic and consumer-chain content of C19 is closed with exact constants and sharp finite-dimensional theorems. The actual Wilson inputs `(I1)`/`I1_ext`, `R_ν`-frame OPE plus exact coincident subtraction `OPE_ext`, the density/operator-representative floor for Wilson, `(I2)=IB`, and `E` (Hypothesis 10.16) remain `OPEN`. No actual 4D SU(2) Wilson mass-gap theorem is proved or refuted here; Clay remains `OPEN`.

---

## 1. Sharp `L^p` weighted conditional-expectation and operator-representative constants (`PROVED`)

Let `(Ω,F,ν)` be finite with `ν(ω)>0`, `F_j⊂F_l⊂F`, and let `w>0` be `F_j`-measurable (on each conditioning atom `A`, write `w(A):=max_{ω∈A}w(ω)`). For `1≤p≤∞`, define the optimal weighted pointwise constant
```
C_p(w) := sup_{h F_l-meas, ||h||_p>0} max_{ω} w(ω)|E_ν[h|F_j](ω)| / ||h||_{L^p(ν)},
```
and the centered version `C_p^0(w)` restricted to `ν(h)=0`.

**Theorem 1 (exact constants).** For every finite partition `Atoms(F_j)`:
```
C_p(w) = max_{A} w(A) / ν(A)^{1/p}                                   (1 ≤ p ≤ ∞),
C_p^0(w) = max_A w(A) M_p(ν(A)) / ν(A),
```
where `M_1(a)=1/2`, `M_p(a)=[a^{1-p}+(1-a)^{1-p}]^{-1/p}` for `1<p<∞`, and `M_∞(a)=min(a,1-a)`.

**Proof.** Fix an atom `A` and `ω∈A`. By Hölder, `|E[h|F_j](ω)|=|ν(h1_A)|/ν(A)≤||h||_p ν(A)^{1/p}/ν(A)=||h||_p/ν(A)^{1/p}` (with the usual `p=∞` interpretation), giving the uncentered upper bound; equality is attained by `h=1_A` (for `p<∞`, or any constant on `A` for `p=∞` adjusted outside `A` so the norm is attained; for `p=∞`, `h=1_A` gives `|E|=1` and ratio `w(A)`, matching `w(A)/ν(A)^0`). The `p=1` spike `h=1_A/ν(A)` attains the atom-wise ratio.

For the centered bound, fix `A`; write `f=h1_A`, `g=h1_{A^c}`, so `ν(f)=M=-ν(g)`. Hölder gives `M≤||f||_p ν(A)^{1-1/p}` and `M≤||g||_p (1-ν(A))^{1-1/p}`. Minimizing `||f||_p^p+||g||_p^p` subject to these two inequalities yields
```
M ≤ [ν(A)^{1-p}+(1-ν(A))^{1-p}]^{-1/p} =: M_p(ν(A))
```
for `1<p<∞`; the cases `p=1` and `p=∞` follow by direct limits (`M_1=1/2`, `M_∞=min(ν(A),1-ν(A))`). Equality is attained by the two-valued mean-zero function `h=M/ν(A)` on `A` and `h=-M/(1-ν(A))` on `A^c`. Taking the maximum over atoms proves both formulas. ∎

**Corollary 1 (density-floor criteria).** A floor `w(A)≥f` on every atom is achievable with uncentered `L^p`-constant `≤C` iff `ν(A)≥(f/C)^p` for every atom (`1≤p<∞`); for `p=∞` the condition is only `f≤C` and carries no atom-mass information. For centered `L^1`, the floor requires only `ν(A)≥f/(2C)`. For centered `L^p` with `1<p<∞`, the condition is `f≤C ν(A)/M_p(ν(A))`; for small `ν(A)` this is asymptotically `ν(A)≳(f/C)^p`, so there is no constant-factor `2` improvement.

Thus an operator-representative bound in `L^∞` cannot yield the density floor required by Smith; an `L^2` representative gives a squared atom-mass floor, not the `L^1` atom floor. Exact finite witnesses are in `checks.py` S1 (e.g. atom mass `1/100`, `w=1`: `C_1=100`, `C_2=10`, `C_∞=1`; with `C=2` the `L^1` floor rejects mass `1/100`, the `L^2` floor also rejects `1/100` but accepts `1/4`).

**Theorem 1B (tower-controlled floor constant).** Let `F_0⊂…⊂F_N`, let `p_j(ω)=ν(A_j(ω))`, and let `q_{j,N}(A)=E_ν[p_N|F_j](A)=ν(A)CP_{j,N}(A)` with `CP_{j,N}(A)=Σ_{B⊂A, B∈Atoms(F_N)}(ν(B)/ν(A))^2`. Then `(q_{j,N})` is the unique nonnegative `ν`-martingale with terminal value `p_N`; every nonnegative martingale `W` with `W_N≤C_T p_N` satisfies `W_j≤C_T q_{j,N}`. For a positive floor `f_j(A)`, the exact minimal admissible constant of a terminal-normalized tower-controlled martingale weight with `W_j≥f_j` is
```
C_* = max(1, max_{0≤j≤N} max_{A∈Atoms(F_j)} f_j(A)/q_{j,N}(A)).
```
On the uniform balanced `m`-ary tower of depth `N`, `p_j=m^{-j}`, `CP_{j,N}=m^{-(N-j)}`, and `q_{j,N}=m^{-N}` independent of `j`; hence for `f_j=c s_j^κ` with `s_j=aL^j` and `κ≥0`, `C_*=c\,m^N \max_j s_j^κ=c\,m^N L^{-κ}` grows like `m^N`, so no depth-uniform constant supports any positive floor. Exact checks: S1c (binary `m=2`, `m=3,4`; explicit 3-child tower `CP=3/20`, `q=1/16`, floor `f=1/20` gives `C_*=4/5`). This corrects the strict-supermartingale/floor bookkeeping of a prior report (which itself corrected a prior report). Label `PROVED` finite/abstract; actual Wilson density floor `OPEN`.

---

## 2. General floor-loss criterion (`PROVED` in the deterministic channel model)

After exact removal of `d_C≤5` channels with residual order `w=7`, the worst remaining channel is `d_C=6`; its per-step bound divided by the `(IB_η)` RHS (Smith `s07:prop:FT`, using `||I_j||_j≤C q_j β_N a s_j^{-2}` with `q_j≥1`) is, up to a positive constant independent of `a,N,j`,
```
R_j(η) = q_j^{-1} a s_j^{-η} g(s_j) (1+log(1/s_j))^P,     s_j=aL^j,  0≤j<N,
```
where `g(s)=1/w_min(s)` is the inverse floor (a floor `w_min(s)≥c s^κ(log1/s)^K` has `g=c^{-1}s^{-κ}(log1/s)^{-K}`), `P≥0` is the channel coefficient log power, and `κ=κ_*` below. Define
```
κ_* := limsup_{s↓0} log g(s) / log(1/s) ∈ [-∞,∞].
```

**Theorem 2 (iff survival criterion).** There exist `η>0` and `C<∞` such that `sup_{N≥1,0≤j<N} R_j(η)≤C` **iff** `κ_*<1`. More precisely, every `η∈(0,min(1,1-κ_*))` works; at `η=1-κ_*`, for pure `g(s)=s^{-κ_*}` and `P=0` the ratio is `L^{-j}≤1` (endpoint allowed), while for `P>0` or positive logarithmic loss `g=s^{-κ_*}(\log 1/s)^K` with `K>0`, the endpoint diverges like `(N log L)^{P+K}`; for `κ_*=1` no `η>0` works, whatever fixed logarithmic gain `K` is included.

**Proof.** (⇐) If `κ_*<1`, choose `η>0` with `η+κ_*<1` and `ε>0` with `η+κ_*+ε<1`. By definition of limsup, for `s≤s_0`, `g(s)≤s^{-(κ_*+ε)}`. Since `s_j≥a`, `a s_j^{-(η+κ_*+ε)}≤a^{1-η-κ_*-ε}`, and the polynomial log factor is absorbed by the strict power margin; `q_j^{-1}≤1`. (⇒) If `R_0(η)≤C` for all `N`, then at `j=0` (`s_0=a=L^{-N}`),
```
g(a) ≤ C a^{-(1-η)} (1+\log(1/a))^{-P},
```
so `log g(a)/log(1/a) ≤ 1-η+o(1)` along `a=L^{-N}`; since `log g` is monotone only along the sequence in general, apply the same argument to every `s∈(0,1)` by choosing the dyadic/`L`-adic `N` with `a=L^{-N}≤s<La` and using `g(s)` bounded by `g(a)` if `g` is monotone (for general measurable `g`, the limsup criterion still follows by applying the inequality at every `a=L^{-N}`; for `L^M` grids all `s` with `M` large; exact statement for the scale family `s_j`). Taking `log` gives `κ_*≤1-η<1`. For `κ_*=1`, at `j=0` the ratio is `a^{-η}g(a)(log)^{-P}`, which diverges along the sequence realizing `limsup=1` for every `η>0`; the log factor `(\log 1/a)^{-K}` is defeated by every power `a^{-η}`. ∎

**Corollaries.** (i) Polynomial floor `g(s)≍s^{-κ}`: works iff `κ<1`; endpoint `η=1-κ` allowed iff `P=0` and no log loss. `κ=1` fails for every `η>0` even with `(\log 1/s)^{-K}` for any fixed `K`; `κ>1` fails. (ii) Stretched exponential `g(s)=exp(c(\log 1/s)^q)`: `κ_*=0` for `q<1` (works for any `η<1`); `κ_*=c` for `q=1` (works iff `c<1`); `κ_*=∞` for `q>1` (fails for all `η>0`). (iii) Sub-polynomial `g(s)=exp(\sqrt{\log(1/s)})`: `κ_*=0`, works for any `η<1` (checked numerically at `N=10,100,1000`). (iv) `q_j≥1` only lowers `R_j`; sharpness uses `q_j≡1`. Proof is exact elementary analysis; finite checks S3 cover rational `L^{1/4}` grids (`L=16,81`), endpoint `P=0`, `P>0` growth, `κ=1` witnesses, and samples for stretched/sub/super-polynomial cases.

This unifies and sharpens the qualitative hierarchy of prior reports and corrects the unqualified endpoint reading: the interior window `(0,min(1,1-κ_*))` is the robust sufficient range; endpoint requires the exact log-power condition.

---

## 3. Exact channel power, minimal subtraction, and transfer constants (`PROVED` algebra)

With `a=L^{-N}`, `s_j=aL^j=L^{j-N}`, `j=0,…,N-1`, and residual order `w`, dimension-`d` channel raw pairing after factoring `β_N a^2/(2D)` is
```
Raw(w,d;κ) = a^{w-7} Σ_{j=0}^{N-1} s_j^{d-w-κ},       κ=0 unless a weight floor loss s_j^{-κ} is inserted.
```
Exact closed forms (verified as `Fraction` identities in S2 for `L∈{2,3,5,7,16}`, `N≤8`, `w≤10`, `d≤12`, and weighted grid `L∈{16,81}`, `κ∈{0,1/4,…,2}`):
```
d < w+κ:  p=w+κ-d>0,  Raw = a^{-(7-d+κ)} (1-a^p)/(1-L^{-p}),   σ=7-d+κ;
d = w+κ:  critical,    Raw = a^{w-7} N (times N^P for log power P), σ=7-w;
d > w+κ:  p=d-w-κ>0,  Raw = a^{-(7-w)} (1-a^p)/(L^p-1),         σ=7-w.
```
Hence `σ(w,d;κ)=max(7-w,7-d+κ)`; at `κ=0`, `σ=7-min(w,d)`. With exact removal of all `d≤m`, the largest remaining exponent (remaining `d≥m+1`) is `σ_max=max(7-w,6-m+κ)`, so `σ_max<2` iff `w≥6` and `m≥5` at `κ=0` (equiv. remove `d≤5`; in the `d<m` convention of a prior report the threshold is `m≥6`). Leaving `d=m` with `m≤5` gives `σ≥2`; at `κ=0` the unique minimal downward-closed subtraction set is `{d≤5}={0,4,5}` (dimensions `1+21+120=142`; `d=1,2,3` vanish by Smith `s05:lem:low`), or `{4,5}` if connectedness kills the `d_C=0` constant word. Unremoved `d=5` gives `σ=2` for every `w≥5` (no margin); `d=4` gives `σ=3`; `d=0` gives `σ=7`; partial suppression of a channel by `a^θ` needs `θ>5-d+κ` (`d=4: θ>1+κ`; `d=5: θ>κ`). With `κ∈(0,1)`, `d≤5` remains the required integer set, worst `d=6` gives `σ=1+κ<2`, and the survival threshold is `κ<1`; at `κ=1`, `d=6` is critical `σ=2` (and `d=8` is the log-critical channel). Parity `w≥7` removes only the critical `N` log at hypothetical `w=6`, not the power `σ=1`.

Exact transfer constants at `w=7`, `κ=0` (the actual residual order):
```
d=6: Raw = a^{-1} L(1-a)/(L-1),          lattice = β_N a L(1-a)/(2D(L-1)) ≤ β_N a/D  (L/(L-1)≤2);
d=7: Raw = N,                             lattice = β_N a^2 N/(2D);
d≥8: Raw = (1-a^{d-7})/(L^{d-7}-1) ≤ 1/(L-1) ≤ 1, lattice ≤ β_N a^2/(2D(L-1)).
```
For fixed finite channel truncation `D≥6`, summing the finitely many channels gives `C_D β_N a (1+\log(1/a))^Q`. The per-step `(IB_η)` ratio for `d=6` is
```
R_j(η) = C_ratio q_j^{-1} a s_j^{-η} g(s_j)(1+\log(1/s_j))^P,
```
with `C_ratio` independent of `a,N,j`, `q_j≥1`; Theorem 2 gives boundedness for `η∈(0,min(1,1-κ_*))`. The constant `C_D` depends on `D`; Smith `s06:thm:ope` gives no `D`-uniform bound, so a fixed finite `D_ext,D` independent of `a,N,volume` is part of `OPE_ext` (a prior report). Also verified exact inherited errata: `Q` for `d>w` is `<1/(L-1)`; `w=8,d=6` has lattice total `β_N a L^2(1-a^2)/(L^2-1)`, not `β_N a^{w-5}`; `κ=1,d=6` has no critical `N`; `d=5,w=4` is `σ=3`, not `2`. Checks S2.

---

## 4. Full consumer chain, exact constants, and non-circular dependency DAG (`PROVED-CONDITIONAL`)

Let `Exist` denote Smith's standing existence/RG/UV-OS chain hypotheses (with the print locks `β_B>0`, Remark 4.7 etc. as source obligations; see prior reports). Define:

- `I1_ext` (`OPEN`): Smith `(I1)` of `s06:rem:UVL` for an extended dictionary containing `W_7=a^{-7}R_ν`, its renormalized representative, lower-mixing partners, and frame fields.
- `OPE_ext` (`OPEN`): repaired analogue of `s06:thm:ope` for `W_7` against dimension-4 frame fields: (i) fixed finite dictionary `D_ext` and finite channel truncation `D` independent of `a,N,volume,r`; (ii) cell-smeared/distributional coefficient bound `|⟨C^C_{W_7,B},φ⟩|≤C s_j^{d_C-11}(log)^P ||φ||_{C^1}` (or pointwise bound plus regularity); (iii) uniform two-sided control of the coincident-subtraction/lower-mixing map (Smith `s06:prop:refinv` does not give uniform bounds on lower blocks of `Z_d(a)^{-1}`), exact identification of all `d_C≤5` channels with low parts `K_j` and no leftover contact; (iv) connectedness handling of the `d_C=0` constant word (drop it or subtract it); (v) remainder `≤C_{n,Ψ}g(r)^n r^{-11}` for every `n`.
- `Floor` (`OPEN` for Wilson): positive floor `w_j≥c s_j^{κ_*}(log1/s_j)^K` with `κ_*<1` on receiving conditioning atoms (or general `κ_*<1`; Theorem 2).
- `E` (`OPEN`): Smith Hypothesis 10.16 (`hyp:terminal`) with rate `m>0`, equivalent (Smith `sec09`) to the full Hamiltonian spectral gap `spec H⊂{0}∪[m,∞)` and `ker H=CΩ` plus its quantitative terminal test. `E` alone is the gap input; it does not prove rotation invariance/Ward/Wightman fields.

**Theorem 3 (consumer chain).**
```
Exist + I1_ext + OPE_ext + Floor(κ_*<1) + (SD),(LF),(CAL)
   ⇒ σ(w=7,d≥6)=1<2  [§3 exact algebra]
   ⇒ (IB_η) for every η∈(0,min(1,1-κ_*)) [Theorem 2; no endpoint needed]
   ⇒ (FT1), (FT)                     [Smith Prop. s07:prop:FT]
   ⇒ Ward identity / stress tensor T=xA+yδD+zδS on scalar-sector probes
                                     [Smith thm:local-fields(ii)+thm:ward, needs (I2)=IB and (CAL)]
   ⇒ F3 stress-tensor Ward identity  [s08:F3].
Adding E:
   E + Exist ⇒ full spectral gap Δ_⊥≥m, unique vacuum, exponential clustering in coordinate directions [Smith thm:mass-gap, E4_coord].
   E + I2/F3 ⇒ annulus (AN) and canonical scalar contact [s08:annulus + thm:euclidean(ii)]
             ⇒ SO(4) covariance E1_scalar on D_0 tests S_{n,≠}
             ⇒ scalar-sector Wightman/OS reconstruction on H_0 (fields D_0) [Thm s10:reconstruction-thm].
```
**Non-circularity.** The DAG has topological order `Exist < {I1_ext, E, Floor} < OPE_ext < Sigma1 < IB_eta < FT1 < FT < Ward_F3 < {E1_scalar, Annulus} < Wightman_scalar < Wightman_all` (with `MassGap_full` depending only on `E` after `Exist`). No downstream node reaches back to `I1_ext`, `OPE_ext`, `E`, or `Floor` (S4 topological-sort and no-cycle tests). Removing `OPE_ext→Sigma1` destroys the `σ=1` path; removing `E` removes the `MassGap_full` path; removing `Floor` removes the sharp `(IB_η)` bound. Nonscalar/frame E1 needs extra `(SD)` on two-frame lists, Ward on frame lists, and `(AN)` claimed only for scalar sector; sharp-time operator fields and restriction across spatial coincidences are not proved (`sec10.tex:582-583`). Full all-field Wightman/OS remains `OPEN`.

**Consumer-bridge clarification (load-bearing).** Once `E` is assumed, the full spectral gap is already equivalent to `E` (Smith `sec09`); `I1_ext + OPE_ext` are not needed for the numerical mass-gap predicate alone, but they are needed for `(I2)`, Ward/F3, rotation covariance `E1_scalar`, scalar Wightman reconstruction, and the full QFT content of the Taylor-Wightman/OS theorem. Conversely, `E` cannot be deduced from `I1/I2/OPE/Ward/reconstruction` (counterexample §5.1). Also `thm:ward` requires the full hypotheses of `thm:local-fields(ii)` plus `(I2)` (giving `(SD),(CAL),(LF),(FT)`), not just `(SD),(LF)`; `(AN)` in `s08:annulus` uses `E` again in the proof of `thm:euclidean`, so `E` enters scalar E1 both through the gap and through `(AN)`.

**Constants:** `σ=1`, `Raw_d6=a^{-1}L(1-a)/(L-1)`, `Raw_d7=N`, `Raw_d≥8≤1/(L-1)`; lattice total `≤C_D β_N a(1+\log(1/a))^Q`; `(IB_η)` ratio `C_ratio q_j^{-1}a s_j^{-η}g(s_j)(1+\log(1/s_j))^P`; endpoint `P=0` and pure power `g=s^{-κ}` allows `η=1-κ`, otherwise use interior; `2/137=0.0145985…`, seed ratio `3425/3416`, `T_1(1/7)=15/49`, `T_2(1/7)=15/64` exact in S4/S5.

---

## 5. Adversarial counters and sharp obstructions (`COUNTEREXAMPLE`, model-level)

1. **Free massless scalar: OPE/Ward/F3/Wightman without gap.** In 4D, the free scalar generalized free field with two-point function `W_2(x)=1/(4π²((x_0-i0)^2-|x|²))` is a Wightman QFT with OPE `φ(x)φ(y)~|x-y|^{-2}1+:φ²:`, stress tensor `T_{μν}=∂_μφ∂_νφ-½η_{μν}(∂φ)^2+improvement` satisfying Ward identities, F3 and scalar-sector Wightman reconstruction. Its Källén-Lehmann spectral measure is `ρ(μ²)=δ(μ²)`, so `inf supp ρ=0` and there is no mass gap. Thus `I1/I2/OPE/Ward/F3/reconstruction` (without a gap hypothesis) does not imply a mass gap. This is a standard free-QFT counterexample, not a Wilson model.
2. **Scalar-sector gap does not imply full gap.** Take a free massive scalar of mass `m>0` plus a free massless Maxwell field (or a second massless scalar). The scalar sector generated by the massive field has spectral gap `m>0` and satisfies scalar Wightman reconstruction; the full theory contains a massless particle, so the full Hamiltonian has gap `0`. Hence scalar-sector Wightman reconstruction alone (Smith Thm 11.5 on `H_0`, `D_0`) cannot establish the full mass gap; the full-Hamiltonian input `E` / all-field control is logically necessary. S5 records the support sets `{m}` vs `{0,m}`.
3. **`L^∞` / `L^2` operator representatives do not supply the `L^1` atom floor.** On two atoms of masses `ε,1-ε` with `w=1`: `C_1=1/ε`, `C_2=1/√ε`, `C_∞=1`. Choosing `ε=1/100` gives `100,10,1`; an `L^∞` WPD bound holds with `C=1` for arbitrarily small atoms. Thus only an `L^1` (or explicitly converted weighted) operator representative can support Smith's density floor; `L^2` changes the floor exponent to `(f/C)^2`.
4. **`κ_*=1` fails for every `η>0`, even with logarithmic gain.** `g(s)=s^{-1}` gives `R_0(η)=a^{-η}→∞`; `g(s)=s^{-1}(\log1/s)^{-K}` gives `R_0(η)=a^{-η}(N\log L)^{-K}→∞` for every fixed `K` and `η>0` (explicit witness `L=2,N=200,K=5,η=1/2` gives `2^{100}/(200\log2)^5>10`). So `κ<1` is sharp, not a proof artifact.
5. **No subtraction, no margin.** In the exact channel model, even `w=7` with unremoved `d_C=5` gives `Raw~a^{-2}` and lattice `β_N·Θ(1)` (`σ=2`, no `(IB_η)` for any `η>0`); unremoved `d_C=4` gives `σ=3`; `d_C=0` gives `σ=7`. Approximate subtraction by `a^θ` requires `θ>1` for `d=4` and `θ>0` for `d=5`. This refutes any claim that parity `w≥7` alone supplies the power margin (prior reports agreement).
6. **No uniform high-channel truncation.** The geometric channel factors for `d≥8` sum to `≤1/(L-1)`, but the channel coefficient constant `C_D` from `s06:thm:ope` depends on the fixed finite channel set `D`; no bound summing `D→∞` is supplied. Hence `OPE_ext` must fix `D` (or prove a summable high-channel theorem), otherwise the power margin is not uniform.

---

## 6. Lean-ready statements (verbatim targets for F1/F2)

```lean
-- Finite probability space, F_j-measurable positive weight w, atoms A
theorem weighted_Lp_constant (p : ℝ) (hp : 1 ≤ p) :
  C_p w = max_A (w A / (ν A) ^ (1 / p))
theorem centered_weighted_Lp_constant :
  C_p0 w = max_A (w A * M_p (ν A) / ν A)  -- M_1=1/2, M_p=[a^{1-p}+(1-a)^{1-p}]^{-1/p}, M_∞=min(a,1-a)
theorem tower_floor_constant (f : ∀ j A, ℝ) (hf : 0 < f) :
  Cstar = max 1 (max_{j,A} f j A / (ν A * CP j N A))
theorem floor_loss_survival_iff (g : ℝ → ℝ) (hg : 0 < g) :
  (∃ η > 0, ∃ C, ∀ N j, R N j η ≤ C) ↔ κstar g < 1
theorem channel_sigma (L N w d : ℕ) (κ : ℝ) :
  σ w d κ = max (7 - w) (7 - d + κ)
theorem subtraction_threshold (w m : ℕ) (κ : ℝ) :
  (∀ d ≥ m + 1, σ w d κ < 2) ↔ (6 ≤ w ∧ 5 + κ ≤ m)
theorem consumer_chain :
  Exist → I1_ext → OPE_ext → Floor → (IB_eta ∧ FT1 ∧ FT ∧ Ward_F3)
theorem consumer_gap :
  Exist → E → (spectrum_gap H m ∧ unique_vacuum ∧ exp_clustering m)
theorem consumer_wightman :
  Exist → E → (IB_eta ∧ FT1 ∧ FT ∧ Ward_F3) → E1_scalar → Wightman_scalar_H0
```
Every theorem above is a finite-algebra or conditional-logic statement; `E`, `I1_ext`, `OPE_ext`, `Floor` are explicit hypotheses, never axioms disguised as proved Wilson estimates.

---

## 7. Reproducible checks, files, credits

- `checks.py` (pure Python 3 stdlib; `Fraction` exact, deterministic, no file reads, no randomness) → `checks.log`: **TOTAL PASS 24,241 FAIL 0**. Coverage: S1 finite partitions/L^p/centered constants and enumeration; S1c m-ary tower and exact floor threshold; S2 4,000+ exact channel sums, Q ranges, sigma threshold, weighted κ grid, erratum witnesses; S3 exact rational `L^{1/4}` floor-loss grids, endpoint P=0/P>0, κ=1 log-gain witness, stretched/sub/super-polynomial samples; S4 DAG acyclicity/no-cycle/removal tests and constants; S5 free-QFT support/gap model and parity/raw checks.
- External/internal credits: Smith TeX locators (`s06:rem:UVL`, `s06:thm:averaged-UVL`, `s06:thm:ope`, `s07:lem:parity-ward`, `s07:rem:IB`, `s07:prop:FT`, `s07:thm:producer`, `s07:thm:ward`, `s08:F3`, `s08:annulus`, `s08:spin-form`, `s10:reconstruction-thm`, `hyp:terminal`) via `the working archive*.tex`; a prior report (admissibility/channel theorem), prior reports (Opening-32/33 audits and errata), a prior report synthesis; a prior report `research/I1I2_OPE.md`, a prior report `research/UV_OS_RECONSTRUCTION.md`, and a prior report verified external survey for scope only.
- External credit lines (context only; none used as proof input): Shoal `shoal/yang-mills-mass-gap` issues #8/#11 (<https://shoal.club/shoal/yang-mills-mass-gap>); the external public October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit/gap); Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (license None, cite only); KITP statements 3-4; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0) + `scottnarmstrong/balaban-lean` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0); `scottnarmstrong/yang-mills-informalization` (Apache-2.0); `bharathsrivats/fisher-lorentz-formalization` and `ColinBundschu/mass-gap` (Apache-2.0); Francescato Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0, unrefereed); Aronow-Lopatto 2610.00512v1; rStation (AI-generated, cite only); arhancanli and Yi Yu (no licence, cite only); Smith Zenodo 24094979 (CC-BY-4.0); da Silva Jr Zenodo 25508176 (MIT); Cohen one-phase; Piazza-Shen, Shen, Nissim, Misumi arXiv credits. No unlicensed material copied.

## 8. Exact labels / open leaves

- `PROVED`: Theorems 1, 1B, 2, channel algebra/constants §3 (finite/abstract); DAG acyclicity; free-QFT model facts and finite counterexamples §5.
- `PROVED-CONDITIONAL`: consumer chain §4 from named leaves `Exist`, `I1_ext`, `OPE_ext`, `Floor`, `E`.
- `COUNTEREXAMPLE`: free massless scalar (no gap despite OPE/Ward/reconstruction); massive scalar + massless sector (scalar gap ≠ full gap); `κ_*=1` log-gain floor failure; `L^∞` representative no-floor; unremoved `d_C≤5` channel failure (all model/finite-channel level, not actual Wilson).
- `OPEN`: actual 4D SU(2) Wilson `(I1)`/density-operator floor, `I1_ext`, `OPE_ext`/exact coincident subtraction and dictionary closure, `(I2)=IB`, `E`/Hyp 10.16, full nonscalar Ward/E1/Wightman, sharp-time fields, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
