# report - R1 Red-Team: Opening 33 (I1/I2 OPE, Ward/F3 and scalar reconstruction)

**Slot:** report · **Role:** R1 Red-Team · **Opening 33** (target: exact coincident subtraction, power-margin estimates `sigma=max(7-w,7-d)`, conditional reconstruction chain, Ward/F3 hypotheses, missing inputs)
**Labels (strict):** `QUOTE` = source text with locator; `PROVED` = complete elementary argument or exact finite identity checked here; `PROVED-CONDITIONAL` = proved from explicitly named unproved inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE` = explicit finite/abstract model or kinematic-algebraic refutation (never the actual 4D Wilson measure unless stated); `ERRATUM`; `OPEN`.

---

## 0. R1 verdict (bottom line)

1. **Actual 4D SU(2)/SU(N) Wilson status is unchanged: `(I1)`, `(I2)`, `E` (Hypothesis 10.16), Ward/F3, scalar E1, Wightman reconstruction and the mass gap remain `OPEN`.** No top-tier/a breakthrough and no actual-Wilson counterexample is claimed. All exact checks below are finite algebra/locators plus named conditional reductions.
2. **The channel power formula is independently confirmed as exact algebra:** with `s_j=aL^j`, `a=L^{-N}`, `0<=j<N`, a residual of weighted order `w` and a channel of dimension `d_C` contribute raw pairing (after dividing by `beta_N a^2/(2D)`)
   `Raw(w,d_C)=a^{w-7} sum_j s_j^{d_C-w}`,
   so for `d_C != w`, `Raw = a^{-sigma(w,d_C)} Q` with
   **`sigma(w,d_C) = max(7-w, 7-d_C) = 7 - min(w,d_C)`**,
   where `1<=Q<=L/(L-1)<=2` for `d_C<w` and `0<Q<=1/(L-1)<=1` for `d_C>w`; at `d_C=w` the sum is critical with an extra factor `N` (more generally `N^{P+1}` for a log power `P`), while `sigma=7-w` is unchanged.
3. **Threshold theorem (PROVED algebra).** After exact removal of all channels with `d_C<m`, the worst remaining exponent is `max(7-w, 7-m)`. Hence `sigma<2` for all remaining channels **iff `w>=6` and `m>=6`** (i.e. exact removal of all `d_C<=5` is load-bearing). With `m=6`, the worst channel is always `d_C=6` with `sigma=1` for every `w>=6`; `w=6` carries an extra critical log at `d_C=6`, while `w>=7` removes only that logarithm. **`w>=8` does not improve the worst exponent below `1` while `d_C=6` remains.** Unremoved `d_C=5` gives `sigma=2` (no margin) and `d_C=4` gives `sigma=3` for every `w`. The `d_C=0` constant channel formally gives `sigma=7` but vanishes in connected covariances; `d_C=1,2,3` are absent by Smith Lemma `s05:lem:low`. Thus the minimal connected subtraction set is `{d_C=4,5}` (formally `{0,4,5}` if `d_C=0` is not killed by connectedness). "Necessary" is in the generic channel power-count class; a special exact-divergence/symmetry vanishing of a low channel is not proved for `R_nu` and would not be supplied by Smith's dictionary.
4. **Weight-loss theorem with the sign repaired (`PROVED` algebra).** If a weighted pointwise `(I1')_varpi` has a floor `w_min(s_j) >= c s_j^{+kappa}` (`kappa>=0`; small weight at fine scale, so `1/w_min <= C s_j^{-kappa}`), then channels acquire `s_j^{-kappa}` and
   `sigma(w,d_C,kappa)=max(7-w, 7-d_C+kappa)` (critical log when `d_C=w+kappa`).
   After subtracting `d_C<=m`, `sigma<2` iff `w>=6` and `m>4+kappa`; for `w=7,d_C=6,m=5`, `sigma=1+kappa<2` iff **`kappa<1`**. The surviving window is `gamma in (1, 2-kappa]`, `eta in (0,1-kappa]`; at `kappa=0`, `(FT1)` still requires `eta in (0,1)`, not `eta=1`. Log losses `(log)^{-Q}` have `kappa=0` and are harmless; power losses `s_j^{kappa}` are polynomial; super-polynomial losses `exp(-c s_j^{-alpha})` give `kappa=infinity` and destroy the margin. Smith's `varpi(g_k)=exp(-c_varpi (log g_k^{-2})^{p_0})` is faster than any power of the coupling but only sub-polynomial in the cutoff (`log(1/a)`), hence power-harmless; report's negative result on the literal history weight `prod varpi(g_k)` (probability `<= C exp[-(7/4)A0 t^{p0}] = o(varpi(g_k))`) is a failure of that literal lower-bound weight, not a power-margin loss.
5. **Five red-team corrections/repairs (all with exact witnesses in `checks.py`):**
   - **E1 / `ERRATUM` (report §3.1 table row `w>=8`):** the row applies the `d_C>w` formula to `d_C=6,7`; actual `d_C<w` gives `T=beta_N a^{d_C-5}(L^p(1-a^p)/(L^p-1))` and `sigma=7-d_C`, not `beta_N a^{w-5}`, `sigma=7-w`. Witness `L=2,N=3,w=8,d=6`: actual `T/beta_N=21/128`, row value `a^{w-5}=1/512`, actual `sigma=1`, row `-1`. report's table/Cor. 6.2 is correct on the threshold.
   - **E2 / `ERRATUM` (minor constant, report §4 Cor. 6.2):** for `w>=8,d_C=6` the factor `Q=(1-a^{w-6})/(1-L^{-(w-6)})` is **not** bounded by `1/(L-1)`; it approaches `L^{w-6}/(L^{w-6}-1) <= L^2/(L^2-1) <= 4/3` (witness `L=2,w=8`: `Q=21/16>1=1/(L-1)`). report's general `Q` upper bound is right for `d_C<w`; no exponent conclusion changes.
   - **E3 / `ERRATUM` (report Thm 3.1 `Q>=1` for all `d_C!=w`):** for `d_C>w`, `Q=(1-a^{d_C-w})/(L^{d_C-w}-1) in (0,1/(L-1)]`, never `>=1` (for `L=2,N=1,w=1,d=2`: `Q=1/2`). Correct ranges are `Q>=1` for `d_C<w`, `Q<1` for `d_C>w`. No exponent change.
   - **E4 / `ERRATUM` (sign convention; report lines 40/203/308, still copied at report lines 54/164):** they write `w_min >= c s_j^{-kappa}` and `1/w_min <= C s_j^{kappa}` yet conclude `sigma=1+kappa`; those are inconsistent. The derivation of `sigma=1+kappa` requires `w_min >= c s_j^{+kappa}` (`1/w_min <= C s_j^{-kappa}`). Under the literal wrong sign one gets the *better* exponent `sigma=1-kappa` (witness `kappa=1`: `0` vs claimed `2`). report §2.3 already recorded this erratum; conclusions (`kappa<1`, `eta<=1-kappa`) stand under the corrected sign.
   - **E5 / hypothesis and quantifier repairs for `(H-OPE-ext)` / `(H-I1-ext)` and Ward/F3 chain:** `(H-OPE-ext)` must specify (i) a fixed finite extended dictionary and fixed finite channel truncation `D` independent of `a,N,volume` (`C_D` may depend on `D_ext`, not on cutoff), (ii) a smeared/distributional cell bound (not merely pointwise `|C^C_{W_w,B}(r)|`), (iii) uniform control of the exact low-channel subtraction map/lower-mixing blocks involving the dimension-7 word `W_7` and its dimension-4,5 partners (Smith's `s06:prop:refinv` explicitly says lower blocks of `Z_d(a)^{-1}` need not be uniformly bounded; report already exhibits `s_k^{d_B-d_A}` growth), and (iv) connectedness removal of `d_C=0` or its inclusion in subtraction. For the Ward/F3 chain, Theorem `s07:thm:ward` assumes the hypotheses of Theorem `thm:local-fields(ii)` **and** `(I2)`, whence `(SD),(CAL),(LF),(FT)` hold by Props `s07:prop:SD/CAL/LF/FT`; writing only `(SD),(LF)` omits `(CAL)` and the standing existence/RG hypotheses. The annulus step `s08:annulus` needs `(AN)`, which is derived in the proof of Theorem `thm:euclidean` using the gap `F4`/Hypothesis 10.16 (`E`); so scalar E1 uses `E` both for `F4`/AN and `(I2)` for `F3`, not only `F4`.
6. **External statement fidelity (report verified).** None of the an external public claim package, Cohen one-phase equivalences, humanise free-field control, Armstrong informalization, Alpoge-Sussman, Goldstein-Guevara 3D abelian Higgs, Francescato 3D SU(2), rStation, arhancanli, da Silva, Shoal issues #8/#11, KITP statements, or any other survey item supplies Smith's `(I1)`, `(I2)`, `(H-I1-ext)` or `(H-OPE-ext)`, proves or refutes the actual 4D SU(2) Wilson gap, or changes `OPEN` status. Details and credits in §6.

---

## 1. Primary-source anchors verified here (`QUOTE`, hashes in `checks.log` §0)

Smith TeX SHA-256 prefixes: `sec05.tex 8cc991e31d94564c`, `sec06.tex da0361f9cb1bcc68`, `sec07.tex 0f5cfd284ebfe28a`, `sec08.tex 6d8db1e10089f9c5`, `sec10.tex 8573025c42d6fad5`.

- `sec06.tex` `thm:short-distance`/`s06:thm:ope`: OPE `R_{AB,D}` remainder `C_{n,Psi} g(r)^n r^{-d_A-d_B}` and coefficient bound `|C^C_{AB}(r)| <= C r^{d_C-d_A-d_B}(1+|log mu r|)^{P_{AB,D}}`; Theorem `s06:thm:ope` explicitly assumes input `(I1)`, the joining-scale local-norm assertion of Remark `s06:rem:UVL` (at ~line 4763; `r^{d_C-d_A-d_B}`).
- `sec06.tex` `s06:rem:UVL` (~2852): "The averaged estimate and the tower property do not imply it: the history-weighted norm has to be produced by the density/operator representative and its scalar cavities..." `s06:thm:averaged-UVL` (~2574) is averaged only; "no joining-scale conditional insertion norm is asserted here." Lemma `s06:lem:births-all`(c) additionally uses the envelope/budget `M'^i_{k,X}` (`(H4-lf)`, `sec06.tex:2153-2155`), omitted in earlier working reports as report/234 found.
- `sec06.tex` `s06:eq:varpi` (~155): `varpi(g)=exp(-c_varpi (log g^{-2})^{p_0})`, `p_0>1`, `c_varpi<2A_0/(1+beta_0)<7A_0/4` (using `beta_0=1/7`); line ~164 gives `C exp[-2P_k/(1+beta_0)] <= varpi(g_k)`; line ~165 "Since p_0>1, varpi(g) tends to zero faster than every power of g." Lines ~604-612: large-field step-k component norm sum `<= C exp[-2P_k/(1+beta_0)] <= varpi(g_k)`.
- `sec07.tex` `s07:lem:parity-ward` (~2241): order-zero Ward source in `ker P_{<=5}` has weighted order at least `7`; first order in `chi` has weighted order at least `6` with additional factor `L^{j+1-N}`.
- `sec07.tex` `s07:rem:IB` (~2430-2468): high part is a dimension-7 word paired with a dimension-4 frame field; channels `d_C<=5` are the low parts `K_j` that `P_{<=5}` extracts; remaining channel `d_C` contributes `beta_N a^2 s_j^{d_C-7}` up to logs (`s_j^{d_C-11}` coefficient singularity integrated over cells); summed `O(beta_N a)` up to logs; "had the residual started at weighted order 6, the same count would give O(beta_N) at the lattice scale and no margin"; needed input is the OPE of `R_nu` against frame fields with coincident subtractions, equivalently a bound `C_pi a^{-sigma}(1+log(1/a))^Q` with `sigma<2` on the connected pairing of `a^4 sum_x chi(ax) a^{-7}R_nu(x)` with probe after removal of dimension-`<=5` channels, since the insertion carries `a^2`; not proved here because the dictionary of `s06:thm:ope` is closed under lower mixing and "does not contain `R_nu`", and `s06:thm:ope` itself assumes `(I1)`.
- `sec07.tex` `s07:prop:FT` (~2098): assumes `(SD)`, `(LF)`, and input `(I2)=(IB)`: `|Cov_{\mu_a}(F_pi,D_j)| <= C_{pi,eta} ||chi_{C^3}|| L^{(1+eta)(j-N)} ||I_j||_j/||chi||_\infty`, `0<=j<N`; then `(FT)` holds. `s07:def:FT` (`FT1`, line ~1988) quantifies some `eta in (0,1)`.
- `sec07.tex` `s07:thm:producer` (~1888-1910) and q_j (`line 1764`): `||I_j||_j <= C_sharp q_j L^{-2j} beta_N a^{-1}||chi||_\infty`, `||I_N||_N <= C_sharp q_N beta_N a ||chi||_\infty`; `q_j=(1+a_-j/C_0)^{kappa_6}`, increasing, `q_j>=1`, polynomial in `j`.
- `sec07.tex` `thm:ward` (~2690-2737): under hypotheses of Theorem `thm:local-fields(ii)` and input `(I2)`, "whence (SD), (CAL), (LF) and (FT) hold by Props `s07:prop:SD`, `s07:prop:CAL`, `s07:prop:LF` and `s07:prop:FT`"; yields symmetric stress tensor `T_{mu nu}=x A_{mu nu}+y delta_{mu nu}A_{mu mu}+z delta_{mu nu}S`, Ward identity on every probe of every **scalar-sector** list, conservation away from insertions, canonical normalization, nontriviality, lattice approximation; contact `K:gl(4)->End F` is `B_4`-equivariant.
- `sec08.tex` `s08:F3` (~958-966): the stress tensor `T` satisfies the Ward identity `(W_{K,Q})` on every scalar-sector list. `s08:annulus` (~422-429) assumes translation invariance and `(W_{K,Q})` and `(AN)` on lists. `s08:rem:singleT` (~1031) notes `(AN)` and the gap are used via the scalar-sector reconstruction; Theorem `thm:euclidean` (~981) assumes Hypothesis 10.16 for (ii)-(iv); proof (~1096-1105) uses `s08:F3` + `s08:annulus` for twisted identity, then scalar-sector canonical contact, then Corollary `s08:spin-form` (~478) gives `SO(4)` covariance on `C_c^infty(D_n)` and hence `S_{n,neq}`; (iii) requires extra `(SD)` on two-frame lists, Ward on frame lists and `(AN)`.
- `sec10.tex` (E1) (~194-198): assumes Hypothesis `hyp:terminal` with rate `m>0`; for `D_0` scalar sector and `F in S_{n,neq}`, Theorem `thm:euclidean(ii)` gives `O(4)` covariance. Theorem `s10:reconstruction-thm` (~446) assumes Hypothesis `hyp:terminal` with rate `m>0`, reconstructs Wightman theory on scalar-sector `H_0` for `D_0`; explicitly proves neither restriction across spatial coincidences nor sharp-time operator fields (`sec10.tex:582-583`).
- `sec05.tex` `s05:lem:low`: low gauge-invariant jet polynomials of weighted degree `<=5`: dimensions `1,2,3` vanish, degree 4 is the frame space, degree 5 is `fiveV_5` (constant `d_C=0` channel `R` is separate; see report/234 and report).

---

## 2. Exact channel power theorem and audit of `sigma=max(7-w,7-d)`

### 2.1 Exact algebra (`PROVED`, Fractions)

Let `L>=2`, `N>=1`, `a=L^{-N}`, `s_j=aL^j=L^{j-N}` for `j=0,...,N-1`. A residual `R_nu=a^w W_w+...` enters the Ward source with prefactor `beta_N a^{w-5}/(2D)` (from `beta_N/(2aD) * sum_x R_nu = beta_N a^{w-5}/(2D) * a^4 sum_x W_w`); the raw connected pairing (Smith's `a^4 sum chi a^{-7}R_nu` divided by `beta_N a^2/(2D)`) has per-step channel term `a^{w-7}s_j^{d_C-w}` (up to logs), so
```
Raw(w,d) = a^{w-7} sum_{j=0}^{N-1} s_j^{d-w}.
```
Exact closed forms (verified as Fractions for `L in {2,3,5,7,16}`, `N=1..8`, `w=1..10`, `d=0..10`; 4400 tuples + prefactors):
```
d < w (p=w-d>0):  S = a^{-p}(1-a^p)/(1-L^{-p}) = a^{d-w} L^p(1-a^p)/(L^p-1)
                  Raw = a^{d-7} (1-a^p) L^p/(L^p-1) = a^{-(7-d)} Q,
                  Q = (1-a^p)/(1-L^{-p}) in [1, L^p/(L^p-1)] subset [1, L/(L-1)] subset [1,2].
d = w:            S = N;  Raw = a^{w-7} N^{P+1} with log power P (critical); sigma = 7-w.
d > w (r=d-w>0):  S = (1-a^r)/(L^r-1);
                  Raw = a^{w-7} (1-a^r)/(L^r-1) = a^{-(7-w)} Q,
                  Q = (1-a^r)/(L^r-1) in (0, 1/(L-1)] subset (0,1].
```
Hence for `d != w`, `Raw = a^{-sigma(w,d)} Q` with
```
sigma(w,d) = max(7-w, 7-d) = 7 - min(w,d);
```
at `d=w`, `sigma=7-w` with an extra `N` (`N^{P+1}` for log power `P`; proved `sum_j (1+log(1/s_j))^P <= N(1+N log L)^P`). At `d=w`, the logarithmic factor is still `O(a^{-(7-w+eps)})` for every `eps>0`, so it does not affect `sigma<2` boundaries.

**Minor erratum E3:** report Theorem 3.1 states `Q in [1, 1/(1-L^{-|d_C-w|})]` for all `d_C != w`; this is false for `d_C>w`, where `Q=(1-a^r)/(L^r-1)<1` (witness `L=2,N=1,w=1,d=2`, `Q=1/2`). Correct split ranges are above; no exponent changes. Likewise report's `w>=8` factor bound `1/(L-1)` is wrong (E2); correct is `L^2/(L^2-1)<=4/3` for `p=w-6>=2` (witness `L=2,N=3,w=8,d=6`: `Q=21/16`).

### 2.2 Threshold and minimal subtraction (`PROVED` algebra)

With remaining channels `d>=m` (after exact removal of all `d_C<m`):
```
sigma_max(w,m) = max(7-w, 7-m) = 7 - min(w,m).
sigma_max < 2  <=>  w >= 6 and m >= 6.
```
So exact removal of all `d_C<=5` is load-bearing. Consequences:
- With `m=6` (after `d_C<=5` subtraction): worst is always `d_C=6` with `sigma=1` for every `w>=6`; `w=6` has critical raw `a^{-1}N^{P+1}` at `d=6`; `w>=7` gives raw `a^{-1}Q` with `Q<=L/(L-1)` and no critical `N`; `w>=8` remains `sigma=1` at `d=6` (unit `a^{-1}` factor, `Q<=4/3`), **not** `sigma=7-w` (E1).
- `w=5`: `d_C=6` gives `sigma=2` (no margin); `d_C=5` critical `sigma=2` with log; so `w=5` fails even after `d_C<=5` subtraction.
- `w<=4`: `sigma>=3` at `d_C>=6`.
- Unremoved `d_C=5`: `sigma=2` for every `w` (raw `a^{-2}` times `Q`, at `w=5` critical log); unremoved `d_C=4`: `sigma=3` for every `w`.
- Unremoved `d_C=0` (connected constant channel): formally `sigma=7` (`Raw=a^{-7}` for `w=7`); it vanishes in connected covariance `Cov(F_pi, c*1)=0`. For formal channel lists it must be included in subtraction (`{0,4,5}`); for connected pairings the minimal set among present low channels is `{4,5}` (since `d=1,2,3` vanish by `s05:lem:low`). report's table omits `d=0`; report/234 flagged it; report §2.1 resolves connectedly.
- **Caveat on "necessary":** the algebra proves necessity in the pure power-count class where a channel's leading coefficient is nonzero with the stated singularity. A special exact-divergence/B_4-selection-rule vanishing of `d_C=5` (or `4`) could soften the actual subtraction need; none is proved for `R_nu` (Smith's dimension-5 space has 120 invariants vs 84 divergence components, so generic `d=5` coefficients are not all divergences), and Smith's low-tower `K_j` includes total-derivative degree-5 terms anyway. The safe open hypothesis is exact identification/subtraction of all `d_C<=5` channels with the low tower.

### 2.3 `(IB)` / `(FT1)` threshold and `eta` boundary (`PROVED` algebra)

`(IB)` in `s07:prop:FT` has `gamma:=1+eta`, with `eta in (0,1)` in `(FT1)` (`s07:def:FT`). Using the producer bound `||I_j||_j <= C q_j beta_N a s_j^{-2}`, per-step contribution is `O(beta_N a s_j^{gamma-2})`. Exact geometric sums (integers `gamma-2 in {-1,0,1}` checked exactly; general via closed forms) give:
- `gamma<1`: diverges; `gamma=1`: critical `O(1)` (`a sum s_j^{-1} = a L(1-a)/(L-1)`); `1<gamma<2`: `O(a^{gamma-1})` decays; `gamma=2`: `O(a N)` (boundary of `(FT1)` since `eta=1` is excluded by `eta in (0,1)`); `gamma>2`: `O(a)`.
- Raw bound `C a^{-sigma}(log)^Q` gives lattice `a^{2-sigma}(log)^Q`; `sigma<2 <=> gamma=3-sigma>1`.
- **Boundary repair (report Thm 4.1, verified):** although `sigma=1` gives `gamma=2` exactly, the log-critical `sigma=1` bound still yields `(IB_eta)` for every `eta in (0,1)`: for `d_C=6` the per-step ratio to `s_j^{1+eta}||I_j||_j` is `<= a s_j^{-eta}(log)^P/q_j <= a^{1-eta}(1+N log L)^P` (using `q_j>=1`), and `a^{1-eta}(log 1/a)^P <= C_eta` since `eta<1`; indeed with `delta=(1-eta)/2`, `sup_{x>0} x^P e^{-delta x}=(P/(e delta))^P`, giving an extra `a^{delta}` (`NUMERICAL`/exact inequality check). `d_C=7` and `d_C>=8` are smaller. Summing `s_j^{eta-1}` gives `beta_N a^eta`. So `(IB_eta)` holds for any chosen interior `eta in (0,1)`, hence `(FT1)`; the sentence "`gamma=2` is inside" is inaccurate only at the boundary, conclusion unchanged.

---

## 3. Weight-loss exponent `kappa` and exponential vs polynomial weight losses

### 3.1 Corrected theorem (`PROVED` algebra; Fractions)

Suppose a weighted pointwise `(I1')_varpi` supplies a deterministic floor on conditioning states at scale `s_j`:
**correct sign:** `w_min(s_j) >= c s_j^{+kappa}` (`kappa>=0`), i.e. the weight may shrink like `s_j^{kappa}`, so converting weighted to unweighted costs `1/w_min <= C s_j^{-kappa}`. (Log losses `(log(1/s_j))^{-K}` are the case `kappa=0`.) Then the OPE channel term acquires `s_j^{-kappa}`:
```
Raw_kappa(w,d) = a^{w-7} sum_j s_j^{d-w-kappa}.
```
Exact closed forms with `p=d-w-kappa`: for `p<0`, `Raw=a^{-(7-d+kappa)} Q` with `Q=(1-a^{-p})/(1-L^p) in [1, ...]`; for `p>0`, `Raw=a^{-(7-w)} Q` with `Q=(1-a^p)/(L^p-1) in (0,1]`; for `p=0` critical `Raw=a^{w-7}N` with `sigma=7-w`; therefore
```
sigma(w,d,kappa) = max(7-w, 7-d+kappa)   (critical log when d=w+kappa).
```
Verified exactly as Fractions for `L=16` (so `L^{kappa}=2^k` rational), `kappa=k/4`, `k=0..8`, `N=1..4`, `w=4..8`, `d=4..9` (1080 identities).

**Threshold theorem (`PROVED` algebra):** subtracting all `d_C<=m` leaves `d>=m+1`, so
```
sigma_max(w,m,kappa) = max(7-w, 6-m+kappa);
sigma_max < 2  <=>  w >= 6 and m > 4 + kappa.
```
For `w=7,d_C=6,m=5`: `sigma=1+kappa<2 <=> kappa<1`; `kappa=1` is critical (`sigma=2`); `kappa>1` fails. One must subtract all channels with `d_C <= 5+kappa` (integer: `d_C<=5` for `kappa<1`, `d_C<=6` for `1<=kappa<2`, etc.). The `(IB_gamma)`/`(FT1)` window is
```
gamma = 3 - sigma = 2 - kappa;  gamma in (1, 2-kappa],  eta in (0, 1-kappa],
```
nonempty iff `kappa<1`. At `kappa=0` this gives `eta in (0,1]`, but `(FT1)` itself restricts to `eta in (0,1)`; the `sigma=1` log bound supplies every interior `eta<1` (§2.3).

### 3.2 `ERRATUM` E4: sign of `kappa` in report and report

report §0.4/line 203/§3.2 line 308 and report lines 54/164 write the floor as `w_min(s_j) >= c s_j^{-kappa}` with `1/w_min <= C s_j^{kappa}`, then state that the coefficient bound acquires `s_j^{-kappa}` and conclude `sigma=1+kappa`, `kappa<1` survival. That is internally inconsistent: `1/w_min <= C s_j^{+kappa}` with `s_j<1` *improves* the bound, so the correct raw exponent would be `sigma=1-kappa` (better, never fails for `kappa>0`). The consistent floor for the stated `sigma=1+kappa` is `w_min(s_j) >= c s_j^{+kappa}` (`1/w_min <= C s_j^{-kappa}`), i.e. a small weight at fine scales. Exact witnesses (`L=16,N=2,w=7,d=6`):
```
kappa=1/4: wrong-sign sigma=3/4 vs claimed 5/4
kappa=1/2: wrong-sign sigma=1/2 vs claimed 3/2
kappa=1:   wrong-sign sigma=0   vs claimed 2
kappa=3/2: wrong-sign sigma=-1/2 vs claimed 5/2
```
report §2.3 already recorded this notational erratum; it remains unpropagated in report and in the report summary line ("w_min~s_j^{-κ} ... raw a^{-(1+κ)}"). Under the corrected sign all conclusions (`sigma=1+kappa`, `kappa<1`, `eta<=1-kappa`, `d_C<=5+kappa`) are valid and match the exact tables in earlier working reports.

### 3.3 Exponential vs polynomial losses (`PROVED` algebra / model-conditional / context)

- **Log loss** `w_min >= c (log(1/s_j))^{-K}`: `kappa=0`; absorbed into `(log)^Q`; harmless for any fixed `K` and any `sigma<2` margin.
- **Polynomial loss** `w_min >= c s_j^{kappa}`: `kappa in [0,infty)`; margin survives iff `kappa<1` (for `w=7,d=6`); at `kappa=1` critical; `kappa>1` fails; integer subtraction threshold `d_C<=5+kappa`.
- **Super-polynomial / exponential loss** `w_min >= exp(-c s_j^{-alpha})` with `alpha>0` (or `exp(-c a^{-alpha})`): conversion factor `exp(c s_j^{-alpha})` grows faster than any power of `j` near `j=0` (`s_j=a`); `kappa=infinity`; no finite `sigma<2` after any finite subtraction, so the conditional chain fails without cutoff-dependent subtraction (which would violate the fixed dictionary/truncation requirement).
- **Smith's `varpi` weight (`QUOTE`/`PROVED-CONDITIONAL`):** `varpi(g_k)=exp(-c_varpi (log g_k^{-2})^{p_0})`, `p_0>1`, `c_varpi<7A_0/4` (`s06:eq:varpi`, `sec06.tex:155-166`); it is faster than every power of the coupling `g`, but in terms of the cutoff `a` with `u_k=g_k^{-2}~N log L = O(log(1/a))`, `-log varpi ~ (log log(1/a))^{p_0} = o(log(1/a))`, so it is only sub-polynomial in `a` (not a small power floor). report §0.4 proves from Smith `sec06.tex:164,604-612` that `P(large-field cell at scale k) <= C exp[-2P_k/(1+beta_0)] = C exp[-(7/4)A_0 t^{p0}] = o(varpi(g_k))` because `c_varpi<7A_0/4`, so the literal history weight `w_geo=prod varpi(g_k)` fails the required atom-mass lower bound `nu(A)>=c varpi`; any exponent `c_eff>=7A_0/4` lies below the primary large-field suppression. The extra loss factor is `exp(-delta (log u)^{p0})`, which is `kappa=0` (sub-polynomial in `log(1/a)`) and does not alter the power margin. Our source-anchor checks confirm the quoted inequalities; the conclusion is `PROVED-CONDITIONAL` on Smith's printed estimates and does not prove an actual Wilson pointwise `(I1)`.
- **Model density floor `exp(-c u_k^alpha)` (report §4, `PROVED` algebra inside model `(H-LB)`; not proved for Wilson):** at `alpha=1`, per-cell floor yields polynomial power loss `kappa` proportional to the cell count `M_eff=[2(d_A+d_B+8)/delta_0]^4`; threshold `kappa<1`; `alpha>1` fails for any fixed cell count as `N` grows; `alpha<1` gives `kappa=0` and passes. This is a conditional model analysis, not an actual-Wilson estimate.

---

## 4. Exact coincident subtraction, Ward/F3 hypotheses, and reconstruction chain (red-team repairs)

### 4.1 Exact coincident subtraction - what `(H-OPE-ext)` must say

The prior reports (earlier working reports/earlier working reports/report) state `(H-OPE-ext)` as:
- (i) OPE identity for `W_7=a^{-7}R_nu` against dimension-4 frame fields with remainder `<= C_{n,Psi} g(r)^n r^{-7-4}`;
- (ii) coefficient bounds `|C^C_{W_7,B}(r)| <= C r^{d_C-11}(log)^P`;
- (iii) channels `d_C<=5` identified with low parts `K_j` and removed by low-telescope/coincident subtraction with no leftover contact term.

Our audit finds this needs four formal repairs (all `OPEN` in Smith; none supplied by any source):
1. **Fixed finite truncation/dictionary:** `(H-OPE-ext)` must fix a finite extended dictionary `D_ext` containing `W_7`, its lower-mixing partners and frame fields, and a finite channel truncation `D` independent of `a,N,volume,r`; `C_D` may depend on `D_ext,D,probe` but not on cutoff/volume. `s06:thm:ope` is for a fixed finite dictionary, and `C_{n,Psi}` is not uniform in `D`; summing `d_C=6..D` gives `C_D beta_N a (log)^Q`. Per-channel factors like `1/(L^r-1)` do not control channel multiplicity at high dimension; no sum over `D->infinity` is proved.
2. **Smeared/distributional bound:** `(ii)` as written is pointwise in `r`. The Ward pairing uses the OPE coefficient distribution paired with smoothly varying probes over cells of side `s_j`; a derivative-of-delta contact component would invalidate the multiplication by `s_j^4`. State `(ii)` as a cell-pairing bound `|<C^C_{W_7,B}, phi>| <= C s_j^{d_C-11}(log)^P ||phi||_{C^1}` for `phi` supported at scale `s_j` (or assume `C` is a function with the stated pointwise bound plus regularity). Without this, `s_j^4 * s_j^{d_C-11}` is heuristic.
3. **Uniform control of the subtraction/lower mixing:** adding the dimension-7 word `W_7` to a dictionary with dimension-4 and dimension-5 partners produces lower-mixing blocks `Z_{C',W_7}` or `Z^{-1}` entries of size `s_k^{d_{C'}-7}` (for `d_C=4,5`: `s_k^{-3},s_k^{-2}`); Smith Proposition `s06:prop:refinv` explicitly says lower blocks of `Z_d(a)^{-1}` need not be uniformly bounded in `a` (report §1.1 already flagged this). Exact identification of the OPE coefficients with the low tower `K_j` therefore requires a *uniform two-sided* bound on the subtraction map/counterterm coefficients (or existence of a signed normal-product subtraction) so that the difference vanishes distributionally at every scale `0<=j<N` with a bound `O(s_j^{d_C-w})`, and no residual contact term survives. Coefficient bounds `(ii)` on the unsubtracted channels alone do not imply this.
4. **Connectedness / `d_C=0`:** the constant channel `d_C=0` contributes zero to connected covariances; `(H-OPE-ext)` must either state connected pairings only (so `d_C=0` is dropped) or include `d_C=0` in the subtracted low channels (`d_C<=5` includes 0). `d_C=1,2,3` vanish by `s05:lem:low`. Formal subtraction of `d_C<=5` without this leaves a `sigma=7` term if `d_C=0` is not killed.

With these repairs and the corrected `kappa` bookkeeping, the exact algebra of §2 is unchanged: `sigma_max=1` for `w=7`, `m=6`, and the per-step `(IB_eta)` for every `eta in (0,1)` follows conditional on `(H-OPE-ext)` + `(H-I1-ext)` + `(SD),(LF)` and the standing existence chain.

### 4.2 Ward/F3 hypotheses and exact conditional chain (`QUOTE`/`PROVED` logic)

Verified Smith dependency edges (all source locators in §1):
```
standing Smith existence/RG chain hypotheses (for thm:local-fields(ii))
+ (H-I1-ext): (I1) for extended dictionary incl. W_7=a^{-7}R_nu and lower-mixing partners
+ (H-OPE-ext repaired): fixed finite D_ext,D; cell-smeared coefficient bounds; exact d_C<=5
   coincident subtraction with uniformly controlled subtraction map; d_C=0 connectedness
   => sigma_max = 1 (w=7,d_C>=6) [PROVED algebra]
   => (IB_eta) for every eta in (0,1) [PROVED algebra; boundary eta=1 avoided]
   => (FT1) and (FT) [Prop s07:prop:FT, assuming (SD),(LF)]
   => Theorem s07:thm:ward (needs hypotheses of thm:local-fields(ii) + (I2); gives
      (SD),(CAL),(LF),(FT) by Props s07:prop:SD/CAL/LF/FT)
      => stress tensor T=xA+y delta D+z delta S and Ward identity on scalar-sector lists
   => F3 (s08:F3) + annulus Theorem s08:annulus (requires (AN))
   => canonical contact on scalar sector + Corollary s08:spin-form => SO(4) covariance on S_{n,neq}
   => E1_scalar (sec10 E1, Theorem thm:euclidean(ii), assuming Hypothesis hyp:terminal E)
   => Theorem s10:reconstruction-thm Wightman reconstruction on scalar sector H_0, D_0
      (assuming Hyp 10.16 E and existence chain; no sharp-time fields / spatial-coincidence restriction).
```
**Repairs/qualifications:**
- Theorem `s07:thm:ward` is stated under "hypotheses of Theorem `thm:local-fields(ii)` and input `(I2)`, that is, `(IB)` assumed in Prop `s07:prop:FT` (whence `(SD)`, `(CAL)`, `(LF)` and `(FT)` hold by Props `SD`,`CAL`,`LF`,`FT`)". Summaries that list only "(SD),(LF)" omit `(CAL)` and the standing `thm:local-fields(ii)` hypotheses; add them in any public chain statement. `(IB)` itself is `(I2)`; `(FT1)` requires `eta in (0,1)` and our log-critical bound supplies any interior `eta<1`.
- `s08:annulus` explicitly assumes `(AN)`; `(AN)` on scalar-sector lists is proved in the proof of Theorem `thm:euclidean` (lines ~1086-1094) using the gap `F4`/Hypothesis 10.16. Thus `E1_scalar` uses `E` not only "through F4" in the theorem statement but also through `(AN)` in the annulus step; plus `(I2)` via `F3`. No conclusion changes; the conditional chain must carry `E` in both places.
- `E1_scalar` is only on tests `S_{n,neq}` (vanishing to all orders on coincidence diagonals), scalar sector `D_0`; nonscalar frame E1 needs extra `(SD)` on two-frame lists, Ward identity on frame lists and `(AN)` (Theorem `thm:euclidean(iii)`), none proved. Wightman reconstruction is on `H_0` for `D_0` only, no sharp-time fields and no restriction across spatial coincidences (`sec10.tex:582-583`).
- `s07:thm:producer` uses `(LF)` and `q_j=(1+a_-j/C_0)^{kappa_6}>=1` polynomial in `j`; `q_N beta_N <=` polynomial in `N` (`beta_N <= h+2E+3/2 A_L N`); hence `||I_N||_N <= C_omega a^omega` for every `omega<1`, consistent with our `eta`-transfer proof. No hidden uniformity gap found in the `eta<1` algebra.

### 4.3 Status table

| Item | Result | Label |
|---|---|---|
| Smith `(I1)` pointwise joining-scale history-weighted local norm | Averaged UVL + tower do not imply it; requires density/operator representative and scalar cavities (`s06:rem:UVL`) | `QUOTE` / `OPEN` |
| `(I1')_good` on `Omega'_{k+1}` | Direct sum of `s06:lem:births-all`(a),(c); part (c) needs `(H4-lf)` envelope `M'`, `a'` omitted in earlier working reports (report/234) | `PROVED-CONDITIONAL` on `(H4-lf)`; good set only |
| `(I1')_av` joining-scale `L^1` | Scalar global proved via averaged UVL+Jensen+geometric sum; real localized conditional; complex chart needs holomorphy/Cauchy | `PROVED` / `PROVED-CONDITIONAL` / `PROOF SKETCH WITH GAPS` |
| Weighted pointwise `(I1')_varpi` with history weight | Model B refinement defeats coarse/geometry weights; finite atom-mass weight `nu_j` works only tautologically; literal Smith `varpi` history floor obstructed asymptotically (report) | `COUNTEREXAMPLE`/`PROVED` abstract; actual Wilson `OPEN` |
| Exact channel power | `sigma(w,d)=max(7-w,7-d)=7-min(w,d)`; raw closed forms; exact Frac checks 4400 tuples | `PROVED` algebra |
| `sigma<2` threshold after subtraction | `w>=6` and `d_C>=6` for all remaining; `d_C=6` worst `sigma=1` for all `w>=6`; unremoved `d_C=4,5` give `sigma=3,2`; connected `d_C=0` zero, formal `sigma=7` | `PROVED` algebra |
| Parity `w>=7` role | Removes only critical `d_C=6` log (`w=6` already `sigma=1` with log); `w>=8` does not lower `sigma=1` at `d_C=6` (E1) | `PROVED` algebra |
| Weight-loss `kappa` | Correct floor `w_min>=c s_j^{+kappa}`; `sigma=max(7-w,7-d+kappa)`; survives iff `kappa<1`; subtract `d_C<=5+kappa`; `eta<=1-kappa`; sign erratum E4 | `PROVED` algebra |
| `(H-I1-ext)+(H-OPE-ext)+exact d_C<=5 subtraction` | Extended dictionary + R_nu OPE + exact coincident subtraction + uniform subtraction map; not in Smith; dictionary closed lower mixing excludes R_nu; `s06:thm:ope` assumes `(I1)` | `OPEN` |
| Conditional `R_nu` channel sum / `(IB)` / `(FT1)` | `O(beta_N a log^Q)`; raw `sigma=1<2`; `(IB_eta)` for every `eta in (0,1)`; conditional on H-I1-ext+H-OPE-ext+(SD),(LF) | `PROVED-CONDITIONAL` |
| Ward/stress F3 | `thm:ward` under `thm:local-fields(ii)`+`(I2)`; F3 on scalar-sector lists; `(CAL)` etc. required | `PROVED-CONDITIONAL` on `(I2)` + existence chain; actual `OPEN` |
| Scalar E1 / Wightman reconstruction | `E+(I2)+existence chain` -> E1 scalar on `S_{n,neq}` via F3 + annulus `(AN)` + spin-form -> Wightman on `H_0`, `D_0`; nonscalar extra `(SD two-frame)/(Ward frame lists)/(AN)`; no sharp-time fields | `PROVED-CONDITIONAL`; actual `OPEN` |
| Actual Wilson `(I1)`, `(I2)`, `E`, mass gap | Unchanged | `OPEN` |

---

## 5. Integrated external survey and statement-fidelity comparison (from verified report)

**report snapshot 2026-12-23 04:20Z (97 PASS/0 FAIL checks, raw evidence in `the working archive`)** is the verified external basis; no external item below is used as a proof input.

- **an external public claim October package** (`yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, 9,477 Lean files / 9,508 blobs): Lean Wightman QFT from 4D Wilson lattice for every simple compact `G`; README/committee explicitly: **no unique infinite-volume limit, no mass gap**. KITP statements 3 (2026-11-09) and 4 (2026-11-25): formal theorem initially "a bit too weak", stronger tests passed, release "not an endorsement". Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2 mode-separated isolated rerun) and #11 (V-5 Alpoge-Sussman full build, SU(2), subsequential, one observable, no gap) closed; explicitly never say "half solved"; frozen statement is satisfied by a free field. **Relevance to Opening 33:** an external public claim's formal OPE bounds, formal conserved stress tensor/Ward identity and per-phase Wightman reconstruction live in its own construction/project definitions (different RG map, field-space encoding, dictionary, no mixed clustering/unique mixed vacuum/gap, human proof not fully understood); they do **not** prove Smith's `(I1)`, `(I2)`, `R_nu` OPE/coincident subtraction, F3 or scalar E1. A `RED FLAG` would be citing them as a discharge of Smith's named inputs.
- **Cohen, "One phase or many?"** (2026-11-27, Other Mindset; `claimed`, not replayed): in an external public claim's public hierarchy Lean proves equivalences one-phase `↔` lattice limit clusters `↔` unique heat-invariant vector `↔` character space `<=1` point; phase differences only via condensates; does not settle uniqueness or mass gap. Relevance: statement-fidelity vocabulary for uniqueness/clustering; no input to `(I1)/(I2)`/OPE/Ward/F3. Credit Alexander Ross Cohen.
- **Humanise free-field control** (`hairer/humanise-yang-mills` CC-BY-4.0, PR #339 merged 2026-11-13, axioms `[propext, Classical.choice, Quot.sound]`): proves `YangMills.jointExistence_of_freeField : YangMills.JointExistence` from a scalar generalized free field; confirms no defect in upstream Lean and shows the public existence statement is not YM-specific; does not attack `YangMills.constructed` or give a gap. Relevance: negative control for existence statement fidelity; no Opening-33 input.
- **Armstrong informalization** (`scottnarmstrong/yang-mills-informalization`, Apache-2.0, pin `3456e5e`): 8 parts/32 units/989 statements, 278-pp draft + 306-pp Gunaratnam revision; `PROOF-STATUS.md` lists estimates still to be supplied; explicitly "Not claimed: uniqueness or subsequence-independence of infinite-volume limit, clustering of full limit, a mass gap, or agreement with perturbation theory to all orders." `balaban-lean` (Apache-2.0) is reusable Lean RG infrastructure (used by Goldstein-Guevara).
- **Alpoge-Sussman** (`ethanwsussman/Yang--Mills-LLM-experiment`, pushed 2026-11-21T01:22:29Z, license **None** → cite only, do not copy): SU(2) only, subsequential, one observable (renormalized Lagrangian density), OS axioms, asymptotic freedom, optional scalar Witten reconstruction; authors say not satisfactorily vetted; no gap; more Lean promised not in commit.
- **Goldstein-Guevara 3D abelian Higgs / scalar QED3** (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2` CC-BY-4.0; Lean 4.35.0-rc2 396 files ≈194,300 lines, no sorry, standard axioms): Theorem 1.1 gives subsequential infinite-volume+continuum limit, reflection positivity, Hardy gap `m/delta_0>0`, nontrivial/non-free four-point for 3D abelian Higgs at small coupling; not 4D pure YM, does not claim uniqueness/rotation invariance/gap size/scattering. Method/Lean template only.
- **Francescato 3D SU(2) Wilson** (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0; AI-generated, unrefereed, arithmetic/implementation certificate hypotheses): transfer gap uniform in volume and unique periodic limit in dyadic windows, area law for `0<beta<=1.80`; 3D not 4D.
- **Other survey items (report verified metadata/triage):** rStation AI preprints (`#2/#4/#10/#11/#19/#20`; unrefereed, no explicit licence; strong-coupling/LSI/purity constants only); arhancanli/yang-mills-mass-gap (WIP, no licence, cite only; threshold 0.058, Lean 1/46, "mass gap NOT proved", internal AI referees only); da Silva Jr Zenodo 25508176 (MIT; seed `D_ret(L)<=0.058` for some even `L>=256`, seed OPEN; coincidental decimal 0.058 not a mathematical identification); Smith Zenodo 24094979 (CC-BY-4.0; conditional on Hyp 10.16, seed `D_N<=2/137`; no proof); One Cube/Hexagon `2610.00341v7` (CC-BY-4.0; one-box reduction; whole-tuning open); v4 six-author Preprints `10.20944/preprints202611.1282.v4` (MIT repo; v5 absent); Agience/Sessford (conditional); George Zenodo 23227070 (CC-BY-4.0; localization obstruction + purity threshold); Rémondière Zenodo 24287758 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0); Shen-Zhu-Zhu, Nissim `2510.22788`, Adhikari-Cao, Shen `2611.39042`, Piazza-Shen `2610.35286`, Misumi `2612.00849`, Meurice `2612.06189` (all not 4D weak-coupling gap); Yi Yu Zenodo 25530047 (no licence; certified SU(3) plaquette bounds at beta=6, fixed spacing, no gap); Cohen one-phase; Shoal; KITP; an external public claim-YM-20261028/20261104, QCD/chiral related work; tensor geometry (no YM bearing); full-claim flood (Wirkung, umpolungfish, Eriksson, FujoJTOP, guihao0728ster, etc.) unverified/no independent verification; Jacobsen 2506.00284 withdrawn by arXiv; PotterSkxawng/Yang-Mills-Swarm-Assault is a mirror of our public repo, not independent corroboration.
- **Bottom line external:** no external result proves or refutes 4D pure SU(2)/SU(N) Wilson `(I1)`, `(I2)`, `(E)`, Ward/F3, scalar E1, Wightman reconstruction, or mass gap; no external estimate discharges `(H-I1-ext)` or `(H-OPE-ext)`. Credit lines required by report README (Shoal issues #8/#11; an external public claim pin `319ecd5...` Apache-2.0; Alpoge-Sussman URL no licence cite-only; Goldstein-Guevara `qed3-mass-gap` Apache-2.0 + Hexagon CC-BY-4.0 + `balaban-lean` Apache-2.0; `hairer/humanise-yang-mills` CC-BY-4.0; `scottnarmstrong/yang-mills-informalization` Apache-2.0; `bharathsrivats/fisher-lorentz-formalization` Apache-2.0; `ColinBundschu/mass-gap` Apache-2.0; rStation URLs; arhancanli no licence cite-only; Yi Yu no licence cite-only; Cohen; da Silva MIT; and all report credits) are carried in this section and its cited sources.

---

## 6. Reproducibility and files

- `the working archive` (pure Python 3 stdlib, deterministic, read-only outside this directory): locators/hashes; exact channel sums/sigma theorem (4400 tuples `L in {2,3,5,7,16}`, `N<=8`, `w<=10`, `d<=10`); threshold/minimal subtraction; critical logs; gamma/eta identities (50 exact lattice identities); eta-transfer sup bound; corrected `kappa` theorem (1080 exact Fraction identities plus threshold/window and wrong-sign witnesses); errata E1-E4 exact witnesses; m=1 parity `w=6` sums. Run: `python3 the working archive > the working archive 2>&1`.
- **Result: TOTAL PASS 21061, FAIL 0** (see `checks.log`). All analytic assertions are exact finite algebra/locators or explicitly labelled conditional reductions/obstructions; no actual-Wilson proof or counterexample is claimed.
- `the working archive` (this report).

## 7. Submission status / OPEN blockers

- Public submission: see `the working archive` (written after running `the release process/submit_public.py --wave report --slot report ...`); public destination selected: `research/W37_298_OPE_WARD_REDTEAM.md` (only through the private inbox; `the public repository` untouched).
- **OPEN blockers:** Smith `(I1)` (pointwise joining-scale history-weighted local norm/density/operator-representative input); `(H-I1-ext)` extended dictionary `(I1)`; `(H-OPE-ext)` repaired residual `R_nu`-frame OPE with cell-smeared coefficient bounds, fixed finite `D_ext,D`, exact uniform `d_C<=5` coincident subtraction including connected `d_C=0`; `(I2)`=`(IB)`; scalar E1 and Wightman reconstruction remain conditional on `E` (Hypothesis 10.16) plus `(I2)` and the existence chain; full nonscalar frame E1 needs extra `(SD two-frame)`, Ward frame lists, `(AN)`; sharp-time fields and spatial-coincidence restrictions unproved; mass gap `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
