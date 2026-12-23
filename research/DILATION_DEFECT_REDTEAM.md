# report - R1 Red-Team: Opening 31 (p=0/p<4 dilation defect and endpoint saturation)

**Slot:** report (R1 Red-Team, Opening 31) · **Date:** 2026-12-23
**Labels used strictly:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All counterexamples are abstract positive-partition/two-state models or gauge-class conditionals; **nothing here proves a new statement about the actual 4D SU(2) Wilson measure**.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** No uniform `p=0`/`p<4` residual or defect bound, no `(T_p)`, no terminal landing `(CB0)/(CB1)`, no `(UPT)`, no fixed-box seed `E`, no mass gap. No breakthrough claim is made. None of the red-team repairs below supplies an actual-Wilson analytic input; they sharpen the exact algebra and fix overstatements in internal report reports.

2. **Confirmed core (`PROVED`):** the exact dilation-defect inverse, sharp constants `16+2^p` and `1/(16-2^p)` for `p<4`, `p=4` kernel `span{S^4}` / log resonance / one-log loss, canonical `(R_p)↔(R_p^D)` equivalence, critical positive tower non-closure, coexistence saturation, and exact-orbit cancellation are independently re-derived/checked (exact rational identities in `checks.log` §1). No contradiction with the public `DILATION_DEFECT_INVERSE.md` (report).

3. **ERROR found and repaired (report §1 Specializations).** an earlier working report states that for monomial weights `w_p(S)=S^p`, `T` is "not surjective for `p≥4`". This is **false for `p>4`**: on `X_p` (`p>4`), `T` is **surjective and non-injective**, with explicit forward solution and quotient norm `≤1/(2^p−16)` (`PROVED`; exact checks incl. sharp limit). `p=4` is the unique non-surjective monomial case (range obstruction `G=S^4`). Completing the classification: on any doubling-closed side class and positive `w`, `T:X_w→X_w` is bijective **iff** `K(w)<∞`; injectivity iff `inf_j w(2^jS)/16^j=0` on every orbit. A uniform-tail lemma repairs the `F_N→F` step in report Theorem 1(a), with sharp rate `K(w)(1−1/(16K(w)))^N`.

4. **ERROR found and repaired (report §4.1 vs §0 item 5 parenthetical `D_N(S)∈[0,1]`).** The displayed critical tower `log I_N(S)=Σ_{40m<N} (1/16)1_{S=3^{19m}}` has `D_N(3^{19m}/2)=−1/16`, so it does **not** satisfy `D_N∈[0,1]`. Extending the profile to the full dyadic rays `{2^j3^{19m}:j∈Z}` (`j≤0`) repairs this: the repaired tower has `D_N(S)∈{0,1}` everywhere, canonical `o(S^4)` thermodynamic limit, `(R_4)` with sharp `C=1/16`, `(R_4^D)` with `C=1`, unit defect at `S_K=3^{19t}`, and the same violations of every `(R_p)`, `p<4`, and of every log-improved endpoint bound. Exact checks `checks.log` §4.

5. **Quantifier repair (report §3 `K_η` table).** The thresholds `K_η=3,6,9,14` (`p=1,2,3,4`, `α=2,C=1,η=1/4`, `L=3`) are thresholds on continuous sides `S_K`; all give non-integral torus sides (`3^{57/10}`, `3^{133/20}`). For integral `S_K=3^{19K/(10p)}` one needs `10|K, 20|K, 30|K, 40|K` respectively; first admissible thresholds are `K=10,20,30,40`, certified with a rational bracket `1584962500/10^9<log_2 3<1584962501/10^9`.

6. **New exact object (`PROVED` abstract positive-partition tower; `PROVED-CONDITIONAL` local-gauge interpretation): exact two-state coexistence tower.**
   Put `x_r:=L^{-(a−υ)r}` (at `a=2,υ=1/10,L=3`: `x_r=3^{-19r/10}`) and
   `Z_r(S):=2 cosh(x_r S^4)`, `F_r:=x_r`, `G_r(S):=log(2cosh(x_rS^4))−x_rS^4=log(1+e^{-2x_rS^4})`.
   Then `Z_r(S)=e^{F_rS^4}Z_r`-canonical with `F_r` the exact thermodynamic pressure (`G_r/S^4→0`), positive for all `S,r`, and for every `N≥K≥1`, all `S≥0`:
   - `|G_N(S)−G_K(S)| ≤ S^4 x_K` (since `y↦log(1+e^{-2y})` is `1`-Lipschitz; `(R_4)` constant `1`, sharp as `S↓0` with ratio `→1−x_N/x_K`);
   - `|(D_N−D_K)(S)|=|16ρ(S)−ρ(2S)| ≤ 32 S^4 x_K` (`(R_4^D)` constant `32`);
   - at `S_K=L^{(s−1)K}`, with `s=s_max(4)=59/40` and `N=K+10m`, `y_K=1`, `y_N=3^{-19m}`, so `ρ_{N,K}(S_K)→log2−log(2cosh1)+1 = 1−log cosh1 = 0.5662191695…` (exact decimal value; `N=K+10` gives `0.566219168657…`), whereas `S_K^p x_K=3^{-19(4−p)K/40}→0` for every `p<4`. Hence **every `(R_p)`, `p<4`, fails** and every log-improved endpoint bound fails; only `(R_4)`, `(R_4^D)`, positivity, canonical thermodynamic normalization, and bounded finite-size excess survive.
   This upgrades the report/247 single-scale coexistence saturation to a full `(N,K)` tower in the exact two-state class (local first-order gauge interpretation via report Prop. 2 two-phase asymptotics, conditional on its `O(e^{-σM^3})` error and first-order inputs; **not SU(2)**).

7. **`(UPT)` bridge audit (repair/qualification, `PROOF SKETCH`/`OPEN`).** The formal implication `(UPT)⇒(R_0)&E` in report is valid (wrapping-polymer Lipschitz response absorbs `M^4e^{-κM}` and `||W_{N,K}||_*`). However, as defined it demands a uniform Kotecký-Preiss class for the **bare** tuned Wilson action `A_K^W` at `β_K(h)≥e^{20}/2` on all tori `M=SL^K`; this is incompatible with the known strong-coupling/polymer domain (`β_K` grows without bound; report §3.2 itself notes this). So `(UPT)` is not a realistic "correct bridge": it is at least as strong as terminal landing, and any constructive route must instead land the *renormalized/terminal* action in a uniform unique-phase polymer class (or prove a free-energy-level `(T_p)`). No circular proof is produced; all of `(UPT),(CB0),(CB1),(R_p)` remain `OPEN` for Wilson.

8. **External comparator:** rStation #11's forced-Hessian window `β_W<9/56≈0.160714` follows arithmetically from `K_inv=N/2+N/(2d−1)−4dN|β|` at `N=2,d=4` in its convention (`9/7−8β_W>0`); it is a fixed-spacing strong-coupling LSI statement, far below the internal `β_W≤0.3626` strong-coupling frontier and with no finite-size defect/residual or weight criterion. Balaban/Smith constants remain volume-exponential (`C_B≥C e^{32E_*S^4}`), supplying no `K(w)` or `p<4` input. rStation is AI-generated/unrefereed/no explicit licence: cite URLs only, no copying. Credit report survey.

---

## 1. Weighted criterion `K(w)`: repairs and complete classification (`PROVED`)

Setup as in report: `𝒮⊂[1,∞)` closed under `S↦2S`, `w:𝒮→(0,∞)`, `X_w={F:‖F‖_w:=sup_S|F(S)|/w(S)<∞}`, `K_S(w):=16^{-1}Σ_{i≥0}w(2^iS)/(16^iw(S))`, `K(w):=sup_S K_S(w)`. `T F(S)=16F(S)−F(2S)`.

### 1.1 Uniform-tail lemma (repairs report Theorem 1(a) proof)

For fixed `S`, write `b_j:=w(2^jS)/16^j` and `B_j:=Σ_{l≥j}b_l`; then `K_{2^jS}(w)=16^{-1}B_j/b_j`. If `K(w)<∞`, put `C:=16K(w)`. Then for every `j≥0`, `B_j≤C b_j=C(B_j−B_{j+1})`, so
\[
B_{j+1}\le\Bigl(1-\frac1C\Bigr)B_j,\qquad
\frac1{w(2^jS)}\sum_{i\ge N}\frac{w(2^{i+j}S)}{16^{i+1}}
=\frac1{16}\frac{B_{j+N}}{b_j}\le K(w)\Bigl(1-\frac1{16K(w)}\Bigr)^N .
\]
Thus the series tails are **uniformly summable** on `𝒮`, and `F_N(S)=Σ_{i<N}16^{-(i+1)}G(2^iS)` converges to `F=T^{-1}G` in `X_w`. The rate is exact for `w(S)=S^p` (`p<4`) and constant `w`: `1−1/(16K(w))=2^p/16` (resp. `1/16`), with exact finite tail identities verified in `checks.log` §2. Also `K(w)<∞⇒b_j→0`, so `w=o(S^4)` automatically.

### 1.2 Complete injectivity/surjectivity/bijectivity classification

- `T` injective on `X_w` **iff** `inf_{j≥0}b_j(S)=0` for every doubling orbit `S` (i.e. no nonzero `cS^4` lies in `X_w`). Proof: `TF=0⇒F(2^jS)=16^jF(S)`, so `|F(S)|≤‖F‖_w b_j(S)/b_0(S)`; if `inf b=0`, this vanishes along a subsequence; if `inf b=c>0`, `S^4∈X_w` is in the kernel.
- If `T` is injective and `K(w)=∞`, then `T` is not surjective. Split:
  (a) `w=o(S^4)` (`b_j→0`): for `G=w`, any solution must be the telescoping limit, giving `F(S)=w(S)K_S(w)` if all `K_S<∞`, with `‖F‖_w=K(w)=∞`; or divergence if some `K_S=∞`.
  (b) `limsup_{j→∞}b_j>0`: since `inf b=0`, choose `j_n→∞` with `b_{j_n}→0`; then `B_{j_n}→∞` (infinitely many large `b_l` earlier), and the unique solution of `TF=w` has `F_j/w_j=[c−B_j/16]/b_j`, unbounded for every fixed `c`.
- Consequently, **for every positive `w` on a doubling-closed class, `T:X_w→X_w` is bijective iff `K(w)<∞`.** (report proved the `⇐` and the `o(S^4)` `⇒ not surjective` case; the non-`o(S^4)` injective case and the `p>4` surjectivity were missing.)

### 1.3 Counterexample to report's "not surjective for `p≥4`"

For `w_p(S)=S^p` on `{2^jS_0:j≥0}` or `[1,∞)`:
- `p>4`: define `F_0=0`, `F_j=-Σ_{l=0}^{j−1}16^{j−1−l}G_l`; then `TF=G` and
  `|F_j|≤‖G‖_p Σ_{l<j}16^{j−1−l}2^{pl}=(2^{pj}−16^j)‖G‖_p/(2^p−16)≤2^{pj}‖G‖_p/(2^p−16)`.
  So `T:X_p→X_p` is **surjective** with quotient norm `≤1/(2^p−16)` (sharp as `G_l=2^{pl}`, ratio `1−(16/2^p)^j↑`), while `ker T=span{S^4}` (non-injective). Exact `Fraction` checks for `p=5,6` in `checks.log` §2.
- `p=4`: `G=S^4` has forward solution ratio `−j/16→∞`; not surjective (and non-injective).
- `w` with alternating `b_{2k}=1`, `b_{2k+1}=4^{-(k+1)}`: `inf b=0`, `limsup b>0`, `w≠o(S^4)`, `K(w)=∞`; `T` injective (no kernel element) but not surjective (`G=w` forward ratio at odd `j=15` is `−34133.25…`, growing). Exact rational checks in `checks.log` §2.
- `K(w)<∞` with finite spike example: choose `b_0=1,b_1=ε,b_2=1,b_j=ε2^{-(j−2)}` (`j≥3`); then `sup_j B_j/b_j<∞` so `K(w)<∞`, while `lim b_j=0`; `T` bijective. This shows finite early spikes are compatible with `K(w)<∞`; only the asymptotic tail matters.

---

## 2. `p=4` log shift and endpoint: verification and repairs

- **Log-shift law (`PROVED`, confirmed):** with `w_α(S)=S^4/(1+\log_2S)^α`, `α>0`, `K(w_α)=∞`; for `G∈X_{w_α}`, `α>1`, `|(T^{-1}G)(S)|≤‖G‖_{w_α}(S^4/16)[(1+ℓ)^{-α}+(1+ℓ)^{1-α}/(α-1)]`, so a defect bound `C S^4x_K/(1+ℓ)^α` yields canonical residual `O(S^4x_K(1+ℓ)^{-(α-1)})` - exactly one log lost, sharp for `G=w_α`. Verified algebraically; no repair needed.
- **Critical-line log closure (`PROVED-CONDITIONAL`, confirmed):** any `α>0` log-improved bound closes `s=s_max(p)`; at `s>s_max(p)` the exponential `L^{[p(s-1)-(a-υ)]K}` beats every fixed log gain. The only repair is the integrality of `S_K` for the numerical `K_η` table:

  | `p` | formal `K_η` (real `S_K`) | `gap·K/p` at formal `K_η` | integrality condition | first admissible `K` | certified bound at admissible `K` |
  |---:|---:|---:|---|---:|---:|
  | 1 | 3 | 57/10 | `10|K` | 10 | ≤0.018593 < 1/4 |
  | 2 | 6 | 57/10 | `20|K` | 20 | ≤0.020659 < 1/4 |
  | 3 | 9 | 57/10 | `30|K` | 30 | ≤0.024791 < 1/4 |
  | 4 | 14 | 133/20 | `40|K` | 40 | ≤0.033054 < 1/4 |

  (`checks.log` §3; `α=2,C=1,η=1/4,L=3`, rational `log_2 3` bracket.)
- **Critical tower repair (`PROVED`/`COUNTEREXAMPLE` abstract positive class):** The report tower violates `D_N∈[0,1]`: `D_N(3^{19m}/2)=−1/16`. Define instead on the pairwise disjoint orbits `O_m={2^j3^{19m}:j∈Z}` (`3^{19m}` are not doubling-related by unique factorization):
  \[
  \log I_N(S)=\sum_{m\ge0,\;40m<N}\frac1{16}16^j\quad\text{for }S=2^j3^{19m},\ j\le0,\qquad 0\ \text{otherwise}.
  \]
  Then `D_N(2^j3^{19m})∈{0,1}` (equals `1` iff `j=0,40m<N`), `F_N=0`, `G_N=o(S^4)`, and for `K=40t`, `x_K=3^{-76t}`, `S_K=3^{19t}`: `(R_4)` with `C=1/16` on all `j≤0`, `(R_4^D)` with `C=1`, `ρ(S_K)=1/16`, `D_N(S_K)−D_K(S_K)=1` for every `N>K`, all `p<4` ratios `=(1/16)3^{19(4−p)t}` (p=3,t=1: `1162261467/16`), and log-improved ratio `≥(1/16)(1+19t\log_2 3)^2` (`>5.6×10^5` at `t=100`). Exact `Fraction` checks `checks.log` §4.

---

## 3. Exact two-state coexistence tower (`PROVED` abstract; `PROVED-CONDITIONAL` gauge interpretation)

Let `x_r:=L^{-(a−υ)r}` (`r≥1`), `s=s_max(4)=1+(a−υ)/4`, `S_K=L^{(s−1)K}` so `S_K^4x_K=1`, and define for all `S>0`:
\[
Z_r(S):=2\cosh(x_rS^4),\quad F_r:=x_r,\quad
G_r(S):=\log Z_r(S)-F_rS^4=\log(1+e^{-2x_rS^4}).
\]
**Properties (`PROVED`, exact algebra + 80-digit decimal log constants):**
1. Positivity `Z_r>0`; fixed-`r` thermodynamic pressure `F_r` with `log Z_r(S)=F_rS^4+G_r(S)` and `G_r(S)/S^4→0` as `S→∞`; canonical residual `ρ_{N,K}=G_N−G_K`.
2. Since `G(y)=log(1+e^{-2y})` has `G'(y)∈(−1,0)`, `|G(y_1)−G(y_2)|≤|y_1−y_2|`. With `y_r(S)=x_rS^4` and `x_N≤x_K`,
   `|ρ_{N,K}(S)|≤(x_K−x_N)S^4≤S^4x_K` for all `S` ⇒ **`(R_4)` with `C_4=1`** (ratio `→1−x_N/x_K` as `S↓0`).
3. Triangle bound `|16ρ(S)−ρ(2S)|≤16S^4x_K+16S^4x_K=32S^4x_K` ⇒ **`(R_4^D)` with `C_D=32`** (grid max ratio `10.03`, exact bound `32`; `checks.log` §5).
4. At `S_K=L^{(s−1)K}` and `N=K+10m`: `x_K S_K^4=1`, `x_N S_K^4=L^{-(a−υ)10m}=3^{-19m}`, so
   `ρ_{N,K}(S_K)=log(1+e^{-2·3^{-19m}})−log(1+e^{-2})→log2−log(1+e^{-2}) = 1−log cosh1 = 0.566219169516…`. Meanwhile for `p<4`, `S_K^p x_K=3^{-19(4−p)K/40}→0`, so **every `(R_p)`, `p<4`, fails** (ratio at `K=40,N=50`,`p=3` is `≈6.58×10^8`; `p=2` `7.65×10^{17}`; `p=1` `8.89×10^{26}`; `p=0` `1.03×10^{36}`). Log-improved endpoint bounds fail similarly (`ratio∼(1+\log_2S_K)^2→∞`).
5. **Scope:** this is an exact family of positive partition functions in the two-state universality class (`log Z=pressure·volume+log(2cosh y)`); it is **not** a local lattice gauge partition function. Via report Prop. 2's two-phase asymptotics (conditional on first-order gauge inputs, Kotecký-Shlosman Potts gauge / Z2 gauge / low-T Ising; error `O(e^{-σM^3})`), the identical leading response is realized in local reflection-positive gauge models with `K`-dependent local coupling shifts `δ_K∝M_K^{-4}`. It proves that positivity, canonical thermodynamic normalization, bounded/positive finite-size excess, `(R_4)` and `(R_4^D)` do **not** imply any `(R_p)` with `p<4`; a genuinely sub-quartic input is indispensable.

---

## 4. `(UPT)` bridge, circularity, and external comparators

- **`(UPT)⇒(R_0)&E` (`PROVED-CONDITIONAL`/`PROOF SKETCH`):** valid as a formal implication: wrapping-polymer Lipschitz response gives `|G_{K,W_{N,K}}−G_K|≤C M^4e^{-κM}‖W_{N,K}‖_*≤C' x_K` uniformly in `S` (absorbing `M^4e^{-κM}`), and the reference KP expansion gives fixed-box `D_K(ℓ_0)` decay. **Quantifier/circularity repair:** the hypothesis as written requires the bare tuned Wilson action `A_K^W` at `β_K(h)≥e^{20}/2` to lie in a `K`-uniform polymer class on all tori `M=SL^K`; this is outside the strong-coupling domain and is not supplied by any known estimate (report §3.2). A realistic bridge should apply uniform polymer control to a **renormalized terminal action** and separately control the comparison to `A_K^W`; as stated `(UPT)` is at least as strong as terminal landing, so proving `(R_0)` through it is not progress on `E`. All actual-Wilson targets remain `OPEN`.
- **External comparison:** rStation #11's `β_W<9/56≈0.160714` is simple arithmetic from `K_inv=N/2+N/(2d−1)−4dN|β|` (`N=2,d=4`, convention `4|β|=β_W`: `9/7−8β_W>0`; exact `checks.log` §6). It is a fixed-spacing strong-coupling LSI window, unrelated to finite-size dilation-defect weights `K(w)`; no rStation or Balaban/Smith estimate supplies `K(w)<∞` for a power/log weight or a `p<4` residual. Balaban 1984-88/Smith Prop. 4.32 constants are volume-exponential and cannot imply any finite `p`/log-gain bound on growing boxes. External unlicensed/AI-generated sources credited in report report; no files copied.

---

## 5. Status ledger and reproducibility

| Item | Status | Locator |
|---|---|---|
| Exact dilation algebra, sharp `p<4` constants, `p=4` kernel/log shift, canonical equivalence, exact-orbit | `PROVED` (confirmed/rederived) | `checks.log` §1; report/247/248/249/250 |
| Uniform-tail lemma `B_{j+1}≤(1−1/(16K))B_j`; `F_N→F` in `X_w`; exact rate `K(w)(1−1/(16K(w)))^N` | `PROVED` (repair) | §1.1; `checks.log` §2 |
| Complete classification: bijective iff `K(w)<∞`; injective iff `inf_j b_j=0` per orbit; nonexamples | `PROVED` | §1.2; `checks.log` §2 |
| `p>4` monomial `T:X_p→X_p` surjective, kernel `span{S^4}`, quotient norm `1/(2^p−16)`; `p=4` non-surjective | `PROVED`; **corrects report §1 Specializations** | §1.3; `checks.log` §2 |
| report critical tower negative defect `D_N(3^{19m}/2)=−1/16`; repaired dyadic-ray tower `D_N∈{0,1}`, all sharp bounds/violations | `PROVED` / `COUNTEREXAMPLE` abstract | §2; `checks.log` §4 |
| `K_η=3,6,9,14` non-integral torus sides; admissible `10,20,30,40` | `PROVED` arithmetic (repair) | §2 table; `checks.log` §3 |
| Exact two-state coexistence tower `Z_r=2cosh(x_rS^4)`: positive, canonical, `(R_4)` C=1, `(R_4^D)` C=32, all `(R_p)` `p<4` and log bounds fail | `PROVED` abstract; local-gauge `PROVED-CONDITIONAL` | §3; `checks.log` §5 |
| `(UPT)` formal implication valid; bare-action `(UPT)` incompatible with strong-coupling domain; repair to renormalized terminal action | `PROOF SKETCH`/`OPEN` | §4 |
| Actual-Wilson `(R_p)` `p<4`, `(T_p)`, `(CB0)/(CB1)`, `(UPT)`, seed `E`, mass gap | **`OPEN`** | all sections; no claim |
| top-tier/a breakthrough | none | red-team only |

**Reproduce:** from `[redacted]/yang-mills`:
```sh
python3 the working archive
```
Pure Python 3 stdlib, deterministic, no file reads; output also written to `the working archive`; final line `SUMMARY: PASS=229 FAIL=0`. No shared files, other slots, or `the public repository` edited.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
