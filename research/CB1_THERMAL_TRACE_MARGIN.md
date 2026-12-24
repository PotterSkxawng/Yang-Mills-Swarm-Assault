# report - X3 Red-Team: sharp B°/M° transfer inequality and the exact CB1 thermal-trace margin threshold

**Slot:** report (Campaign C20 X3 Adversarial/Red-Team) · **Wave:** report
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
All statements below are exact facts about positive trace-class transfer operators, box free-energy errors, and abstract positive partition-function / positive-transfer systems. **Nothing here is a counterexample to, or a proof of, the actual 4D SU(2) Wilson measure. Actual-Wilson `(B°)`/`(B_tun)`, `(M°)`, `(CB0)`, `(CB1)`, `(UPT)`, `(R_p)` (`p<4`), seed `E`, and the mass gap remain `OPEN`.**

---

## 0. Verdict

1. **Sharp B°/M° transfer envelope (`PROVED`).** For any positive trace-class transfer operator on a spatial torus, with normalized excited eigenvalues `r_i∈[0,1]`, `X(T)=log(1+Σ_i r_i^T)` and `ψ(T)=2X(T)−X(2T)` (`i≥1`, simple top eigenvalue normalized to `1`; the formulas also hold with multiplicity by counting all non-top eigenvalues), one has exactly
   \[
   g(X(T))\le \psi(T)\le 2X(T),\qquad
   g(u):=2u-\log\!\bigl(1+(e^u-1)^2\bigr).
   \tag{0.1}
   \]
   `g` is strictly increasing on `[0,\log 2]`. Both bounds are sharp: `ψ↓g(X)` for a rank-one excited spectrum (one nonzero `r_i`), and `ψ↑2X` in the many-equal-tiny-eigenvalue limit (`q=Σr_i^{2T}→0` at fixed `s=Σr_i^T`).
2. **Same-box conversion constant (`PROVED`; numerically certified).** `ψ≤1/4097` implies `X≤x_M:=g^{-1}(1/4097)=1.2204796621…×10^{-4}<1/8192=1.220703125×10^{-4}`, with exact margin `x−x_M=2.2346286…×10^{-8}`. This sharpens the conservative Lemma-35 same-box implication `ψ≤1/4097⇒X≤1/8192` (which uses `2x−3x²` instead of `2x−x²+O(x^4)`). Conversely **B° does not imply M° at the same box**: for `X=1/8192` attained by `N` equal excited weights, `ψ→2X=1/4096>1/4097`; at `N=100`, `ψ−1/4097=5.9441×10^{-8}>0`.
3. **Exact CB1 thermal-trace threshold (`PROVED` / `COUNTEREXAMPLE` in abstract positive-transfer class).** Write `x:=1/8192` and
   \[
   \varepsilon_c:=2x-g(x)=\log\!\bigl(1+(e^{1/8192}-1)^2\bigr)
   =1.4902980201734588\ldots\times10^{-8}
   \quad(\text{certified bracket }(1.4902980,1.4902981)\times10^{-8}).
   \tag{0.2}
   \]
   For a one-step/multi-step approximate RG with terminal coarse datum `X_c≤x−δ` and summed box free-energy comparison errors `C:=Σ_r(2ε_{r,1}+ε_{r,2})`, the fine thermal trace satisfies `X_f≤x` whenever
   \[
   2\delta-C\ \ge\ \varepsilon_c.
   \tag{0.3}
   \]
   Conversely, if `2δ-C<ε_c` (and `δ≥0`), there is an explicit abstract positive-transfer/positive-partition counterexample with terminal `X_c=x−δ`, box errors `2ε_1+ε_2≤C`, and final `X_f>x`. In the symmetric budget of the displayed `(CB1)` (`X_c≤x−ε_*`, `C≤ε_*`), the threshold is exactly `ε_*≥ε_c`; for every `0≤ε_*<ε_c` the displayed `(CB1)` implication fails. Concrete certified instances: `ε_*=5×10^{-9}` gives final `X_f−x=4.9521×10^{-9}>0`; `ε_*=10^{-8}` gives `X_f−x=2.4518×10^{-9}>0`; both with `2ε_1+ε_2=ε_*` and `|ψ_f−ψ_c|=ε_*`.
4. **Why:** the exact box-log telescope of RG_CROSSOVER Theorem 2 controls `|ψ_f−ψ_c|=|2ΔX_1−ΔX_2|`, not `|ΔX_1|`. Since `X_1` and `X_2=X(2T)` are constrained by `0≤X_2−X_2^{(0)}≤log(1+(e^{X_1}-1)^2)` (sharp near `X_1=x`), a budget just below `ε_c` can hide an increase `ΔX_1>ε_*` behind a positive `ΔX_2=2ΔX_1−ε_*≤ε_c`. The bulk `λ_1` shift cancels from `ψ` and can be chosen so `ε_2=0`, `ε_1=ε_*/2` (minimum box cost `|Δψ|=ε_*`).
5. **Repaired CB1 hypotheses (`PROVED-CONDITIONAL`).** Either:
   - **(CB1-ψ):** require terminal `ψ_{T_0}(Ã_K)≤1/4097−C` (or `≤x_M` margin `C`) and box-error budget `C<1/4097`; then `ψ_f≤1/4097` and (0.1) yields `X_f≤x_M<1/8192` (no third error needed).
   - **(CB1-X sharp):** keep terminal thermal-trace form `X_c≤x−δ` and impose `2δ−C≥ε_c`; equivalently with `δ=C=ε_*`, require `ε_*≥1.4902981×10^{-8}`.
   - Or add an explicit `log λ_1(S)`/free-energy-density comparison error term to the telescope and budget; box free-energy errors alone do not control `X`.
   **CB0 versus CB1:** exact RG (`W_r≡0`) supplies exact transfer-spectrum scaling `X_f=X_c`, not merely equality of the two finite-box logs. The displayed `(CB1)` at `ε_*=0` (zero box errors, `C=0`) is strictly weaker: a nonzero residual can leave both box logs unchanged while changing `λ_1` and `X` (`X_f>x`, `X_c=x`), so `(CB0)` is not literally the `W_r≡0` specialization of the `X`-budget `(CB1)` without this distinction.
6. **Tower stress test (`PROVED` abstract comparison).** The report single-orbit coexistence tower has bounded `G_r`, hence for every fixed logarithmic weight `w^{(b)}_j=16^j/(j+1)^b` (`b≥0`) both weighted residual and defect bounds hold with `b`-dependent constant `C_b` (because `min_{j≥0}w^{(b)}_j>0`), while `(R_p)` fails for every `p<4` and every `K(w)<∞` weight. Thus logarithmic endpoint bounds (even arbitrarily high log power) do not replace subquartic `(R_p)` or `(UPT)` control; they are compatible with first-order coexistence at fixed log weight. Conversely the report positive log tower shows a same-weight log defect bound can fail the same-weight log residual bound. The separation between the two positive towers is exact and confirms that `(UPT)`/unique-phase mixing, not a log gain, is the load-bearing hypothesis.
7. **Actual-Wilson status.** Everything above is positive-transfer/operator algebra, finite rational/Decimal certification, or an abstract positive-transfer counterexample. Actual 4D SU(2) Wilson `(CB0)/(CB1)/(UPT)`, `(R_p)` (`p<4`), `(B°)`/`(B_tun)`, seed `E`, and mass gap remain `OPEN`.

---

## 1. Sharp positive-transfer envelope (Proof of (0.1))

Let `T≥1` and let `R=T_A(S)/λ_1(S,A)` be the normalized positive trace-class transfer operator on the spatial torus, with eigenvalues `1=r_0≥r_1≥r_2≥…≥0` (if the top eigenvalue has multiplicity `>1`, include the additional `r_i=1` in the sums below; in the regime `X≤1/8192` multiplicity is `1` since `X≥log m` for multiplicity `m≥2`). Put
\[
s:=\sum_{i\ge1}r_i^T=e^{X(T)}-1,\qquad
q:=\sum_{i\ge1}r_i^{2T}.
\]
Then `q≥0`, and by positivity of the cross terms `s^2=q+2Σ_{i<j}(r_ir_j)^T≥q`, so `0≤q≤s²`. Also
\[
X(T)=\log(1+s),\qquad X(2T)=\log(1+q),\qquad
\psi(T)=2\log(1+s)-\log(1+q).
\]
For fixed `X` (fixed `s`), `ψ` decreases in `q`, hence
\[
2X-\log(1+s^2)\ \le\ \psi(T)\ \le\ 2X,
\]
which is (0.1). Equality on the left holds iff `q=s²`, i.e. a single nonzero excited eigenvalue; the right value is approached when `q→0` at fixed `s` (split `s` into `N` equal excited weights `r_i^T=s/N`, giving `q=s²/N→0`). The derivative
\[
g'(u)=2-\frac{2(e^u-1)e^u}{1+(e^u-1)^2}
=\frac{2(1-(e^u-1))}{1+(e^u-1)^2}
=\frac{2(2-e^u)}{1+(e^u-1)^2}>0\quad(0\le u\le1)
\]
shows `g` is strictly increasing on `[0,1]`, in particular on `[0,\log2]`. ∎

### 1.1 Same-box conversion constants (`PROVED`, certified in `checks.py`)

- **M°⇒B° sharp.** With `x=1/8192`, `g(x)=2x−ε_c=2.4412572201979827×10^{-4}`, while `1/4097=2.4408103490358799×10^{-4}`; thus `g(x)−1/4097=4.4687116×10^{-8}>0`, so `g^{-1}(1/4097)<x`. Solving `g(x_M)=1/4097` gives `x_M=1.2204796621…×10^{-4}`, margin `x−x_M=2.2346286…×10^{-8}`; hence `ψ≤1/4097⇒X≤x_M<1/8192` (a strict improvement of the `2x−3x²` Lemma-35 slack).
- **B°⇏M° same-box.** Take `s=e^x−1` and `N` equal excited eigenvalues `r_i^T=s/N`. Then `X=x` exactly and `ψ=2x−log(1+s²/N)→2x=1/4096>1/4097`. At `N=100`, exact Decimal evaluation gives `ψ=2.4414047597…×10^{-4}>1/4097` by `5.9441×10^{-8}`. Thus B° at the threshold box cannot be converted to M° at the same box; the larger-box shift in `B_ALONG_TUNING` §2.1 is genuinely needed.

### 1.2 Why the naive `ψ≤1/4096−ε` conversion is not enough

At `X=x`, `g(x)=2x−ε_c` is `ε_c` below `2x=1/4096`. Thus the maximal `X` compatible with `ψ≤1/4096−ε` is `X=g^{-1}(1/4096−ε)`, which exceeds `x` exactly when `ε<ε_c`; write `X−x≈(ε_c−ε)/2`. This is the source of the CB1 threshold in §2. The older Lemma-35 inequality `2x−3x²>1/4097` loses a factor `3` in `ε_c` (`3x²≈4.4703×10^{-8}` versus `ε_c≈1.4903×10^{-8}`), which is why it cannot detect the small-margin failure.

---

## 2. Exact CB1 thermal-trace threshold and counterexample

### 2.1 The box-log telescope controls `ψ`, not `X`

In the notation of RG_CROSSOVER Theorem 2, at each scale `r` the box comparison errors are
\[
\varepsilon_{r,1}:=|\log Z_{\Lambda_1}(\tilde A_{r+1}+W_r)-\log Z_{\Lambda_1}(\tilde A_{r+1})|,
\qquad
\varepsilon_{r,2}:=|\log Z_{\Lambda_2}(\tilde A_{r+1}+W_r)-\log Z_{\Lambda_2}(\tilde A_{r+1})|,
\]
where `Λ_1=(2T)^3×T`, `Λ_2=(2T)^4` at that scale. Theorem 2 gives
\[
|\psi_f-\psi_c|\ \le\ C:=\sum_{r=0}^{K-1}(2\varepsilon_{r,1}+\varepsilon_{r,2}).
\tag{2.1}
\]
For `X`, the corresponding component difference at one scale is
\[
\Delta\log Z_{\Lambda_1}=T\Delta\log\lambda_1+\Delta X_1,\qquad
\Delta\log Z_{\Lambda_2}=2T\Delta\log\lambda_1+\Delta X_2,
\]
so `Δψ=2ΔX_1−ΔX_2` and the (unknown) `λ_1` shift cancels. The box errors `ε_{r,1},ε_{r,2}` bound the LHS `ΔlogZ` terms, but by choosing `λ_1` they can be made as small as `|Δψ|` (at `a:=TΔlogλ_1=−ΔX_2/2`: `ΔlogZ_{Λ_2}=0`, `ΔlogZ_{Λ_1}=Δψ/2`, cost `2ε_1+ε_2=|Δψ|`). They do **not** bound `ΔX_1` when `ΔX_2=2ΔX_1−Δψ` is positive.

### 2.2 Sufficiency of (0.3) (`PROVED`)

Assume terminal `X_c≤x−δ` and (2.1) with budget `C`. Since `ψ_c≤2X_c≤2x−2δ` by (0.1),
\[
\psi_f\le \psi_c+C\le 2x-(2\delta-C)\le 2x-\varepsilon_c=g(x)
\]
when `2δ−C≥ε_c`. Since `g(X_f)≤ψ_f` by (0.1) and `g` is strictly increasing, `g(X_f)≤g(x)⇒X_f≤x`. ∎

### 2.3 Necessity/sharpness: counterexample for `2δ−C<ε_c` (`COUNTEREXAMPLE`, abstract positive-transfer/partition class)

Assume `δ≥0` and `2δ−C<ε_c` (for `δ<0` the terminal bound `X_c≤x−δ` is `≥x` and the claim fails trivially with zero residual). Fix a fixed temporal size `T` (take `T=1`; the transfer spectrum can be realized by a diagonal positive PSTS-type transfer operator on the spatial box `(2T)^3`). We exhibit two positive transfer spectra `A_c` (terminal coarse reference) and `A_f` (fine action after residual `W`) whose box free-energy comparison errors satisfy the budget, while `X_f>x`.

1. **Terminal many-tiny spectrum.** Choose `N` large and set the `N` excited weights to `r_i^T=s_c/N` with `s_c=e^{x-\delta}-1`. Then
   `X_c=log(1+s_c)=x−δ`,
   `X_c(2T)=log(1+s_c^2/N)=:η→0` as `N→∞`, so `ψ_c=2(x−δ)−η→2(x−δ)`.
   This saturates the upper envelope `ψ_c≤2X_c`.
2. **Final rank-one-excited spectrum.** Choose a single excited weight `y_f=r^T>0` with `X_f:=log(1+y_f)=x+Δ`, `Δ>0` small. Its minimal `ψ` at this `X_f` is
   \[
   \psi_f=g(x+\Delta)=2(x+\Delta)-\log\!\bigl(1+(e^{x+\Delta}-1)^2\bigr).
   \]
   At `Δ=0`, `ψ_f=g(x)=2x−ε_c<2x−2δ+C` by hypothesis `2δ−C<ε_c`. By continuity, choose `Δ>0` small so that still `g(x+\Delta)≤2x−2δ+C`; then for `N` large (`η>0` small),
   \[
   \Delta\psi:=\psi_f-\psi_c\le 2x-2\delta+C-\bigl(2(x-\delta)-\eta\bigr)=C+\eta.
   \]
   Adjust `C` down by `η` (or choose `ε_1=Δψ/2≤C`) so the final budget obeys `2ε_1+ε_2≤C`.
3. **Box free-energy errors.** Set the top-eigenvalue shift `a:=TΔlogλ_1=−ΔX_2/2`, where `ΔX_2:=X_f(2T)−X_c(2T)=log(1+y_f^2)−η` (for rank-one final, `y_f=e^{x+\Delta}-1`). Then
   `ΔlogZ_{Λ_2}=2a+ΔX_2=0` (`ε_2=0`) and
   `ΔlogZ_{Λ_1}=a+ΔX_1=−ΔX_2/2+ΔX_1=Δψ/2`, so `ε_1=|Δψ|/2` and
   \[
   2\varepsilon_1+\varepsilon_2=|\Delta\psi|\le C.
   \]
   All hypotheses of the box-error budget hold, yet `X_f=x+Δ>x`. ∎

**Symmetric special case `δ=C=ε_*`.** Condition (0.3) is `ε_*≥ε_c`. For every `0≤ε_*<ε_c`, the construction gives terminal `X_c=x−ε_*≤x−ε_*`, box budget `2ε_1+ε_2=ε_*` (with `ε_2=0`, `ε_1=ε_*/2`), and final `X_f=x+Δ>x`. At `ε_*=0`, both box log differences vanish (`ε_1=ε_2=0`) yet `X_f>x`: the residual changes the subleading transfer spectrum and `λ_1` with zero effect on the two finite box logs. This is why `C=0` in the box-log sense does not imply exact block equality (`W_r=0`), and why `(CB0)` cannot be identified with the `ε_*=0` specialization of the displayed `(CB1)`.

**Certified numeric instances (`checks.py`, Decimal 90-digit, exact rational brackets for `ε_c`):**

| `ε_*` | terminal `X_c=x−ε_*` | terminal `ψ_c` (N=10^14) | final `X_f−x` | `ψ_f−ψ_c` | box cost `2ε_1+ε_2` |
|---:|---:|---:|---:|---:|---:|
| `5×10^{-9}` | `x−5e-9` | `(computed)` | `4.9520947×10^{-9}` | `5.0000000×10^{-9}` | `5.0000000×10^{-9}` |
| `1×10^{-8}` | `x−1e-8` | `(computed)` | `2.4517894×10^{-9}` | `1.0000000×10^{-8}` | `1.0000000×10^{-8}` |
| `1.49×10^{-8}` | `x−1.49e-8` | `(computed)` | `1.4902828×10^{-12}` | `1.4900000×10^{-8}` | `1.4900000×10^{-8}` |

At `ε_*=1.5×10^{-8}>ε_c` the sufficient condition `ε_*≥ε_c` holds and the construction has no positive `Δ` (the equation `g(x+Δ)=2x−2δ+C` has only `Δ≤0`). The exact `ε_c` bracket is `1.490297×10^{-8}<ε_c<1.490299×10^{-8}`, refined to `1.4902980×10^{-8}<ε_c<1.4902981×10^{-8}` by exact `Fraction` Taylor bounds in `checks.py`.

### 2.4 Repaired CB1 statements

Replace or augment `(CB1)` in RG_CROSSOVER §5 by either:

> **(CB1-ψ) Sharp thermal-purity comparison.** Let `Ã_r` be reference actions with residuals `W_r`, box errors `ε_{r,i}` on the two `(2T)^3×T`, `(2T)^4` boxes at each scale, and sum `C:=Σ_r(2ε_{r,1}+ε_{r,2})`. Assume the terminal `Ã_K` lies in the strong-coupling class and satisfies `ψ_{T_0}(Ã_K)≤1/4097−C` (equivalently `ψ≤g(x_M)−C` with `g(x_M)=1/4097`). Then `ψ_f≤1/4097`, so `X_f≤x_M<1/8192` and the pinned `(B°)`/`E` chain closes as before. `PROVED-CONDITIONAL` on the terminal strong-coupling/`ψ` input; actual Wilson `OPEN`.

> **(CB1-X sharp, if stated in `X`).** Terminal `X_c≤x−δ` and box-error budget `C` imply `X_f≤x` provided `2δ−C≥ε_c≈1.4902981×10^{-8}`. In particular, with `δ=C=ε_*` one must require `ε_*≥ε_c`; alternatively add a `T log λ_1`/free-energy-density comparison error `ε_{r,3}` to the budget and telescope `X` directly. Without one of these, the displayed `(CB1)` inequality is false in the abstract positive-transfer class. `PROVED`; sharp.

For `(CB0)` (exact pushforward, `W_r≡0`), the exact scaling Lemma 1.2 of RG_CROSSOVER gives `X_f=X_c` without any budget; Terminal `X_c≤x` suffices. `(CB0)` therefore remains sufficient conditionally on its terminal strong-coupling/landing hypothesis (`PROVED-CONDITIONAL`, actual Wilson `OPEN`), but it is not the `W_r≡0` special case of the box-error `(CB1)` at `ε_*=0` unless exact block equality is retained.

---

## 3. Positive-tower stress test: logarithmic endpoint bounds do not exclude coexistence

The report logarithmic endpoint target `(R_b)`/`(D_b)` for `w^{(b)}(S)=S^4/(\log_2 S)^b` is weaker than subquartic `(R_p)`/`(R_p^D)` in a precise sense: it is satisfied by the report single-orbit coexistence tower that violates **every** `p<4` and every `K(w)<∞` weight bound.

**Proposition (`PROVED`, abstract positive-partition class).** Let `L=2`, `a=2`, `υ=1/10`, `S_0=1`, `j_r=ceil(19r/40)`, `R_r=2^{j_r}`, `w_r=R_r^{-4}` and
\[
\log Z_r(S)=F_0S^4+\log\bigl(2\cosh(w_rS^4)\bigr),\qquad
G_r(S)=\log(1+e^{-2w_rS^4})\in(0,\log2).
\]
Then for every fixed `b≥0` there is `C_b<∞` such that on the dyadic orbit `S=2^j`:
\[
|\rho_{N,K}(2^j)|\le C_b\,\frac{16^j}{(j+1)^b},\qquad
|(D_N-D_K)(2^j)|\le C_b'\,\frac{16^j}{(j+1)^b}
\quad\text{for all }N\ge K,\ j\ge0.
\tag{3.1}
\]
Indeed `|ρ_{N,K}|≤log2` and `|D_N−D_K|=|Tρ|≤16log2+log2=17log2`, while `m_b:=\min_{j≥0}16^j/(j+1)^b>0` (the function tends to `+∞` as `j→∞`; the minimum is at `j≈b/\ln16` if below `1`), so `C_b=\log2/m_b`, `C_b'=17\log2/m_b`. Yet by report Theorem 4, `(R_p)` and `(R_p^D)` fail for every `p<4` and every weight with `K(w)<∞` on the same orbit.

**Consequence.** The report log-weight `(R_b)` target (even `b>1` with one-log residual loss) does not rule out coexistence and does not supply a substitute for `(R_p)`/`(UPT)`; in particular, at fixed `b` the report coexistence tower satisfies `(R_b)` and `(D_b)` (with `b`-dependent constants) while violating `(R_0)`. Conversely, the report positive log tower shows a same-weight `(D_b)` bound can fail `(R_b)`; the two towers therefore separate “log-weighted boundedness” from both subquartic decay and same-weight log control. This sharpens the campaign conclusion that unique-phase/polymer `(UPT)` control (or a genuine subquartic defect bound plus independent seed) is load-bearing; logarithmic endpoint weight alone is not.

---

## 4. Consumer/bridge audit

| Edge | Current status | Red-team finding / needed fix |
|---|---|---|
| `(B°)` ↔ `(M°)` same box | `QUOTE`/`PROVED` v4 Lemma 35 (`M°⇒B°`); reverse needs larger box | `PROVED`: sharp same-box envelope (0.1); `M°⇒X≤x_M<x` (margin `2.2346e-8`); `B°⇏M°` at same box (`ψ_many−1/4097>0`). Larger-box shift remains necessary for reverse. |
| `(CB0)⇒(B_tun)⇒E` | `PROVED-CONDITIONAL` on terminal landing | Unchanged; exact RG `W=0` gives spectrum equality, no budget error. Actual `(CB0)` `OPEN`. |
| Displayed `(CB1)` (`X` terminal, box-error sum `≤ε_*`) | Claimed sufficient in RG_CROSSOVER §5 | **False for `0≤ε_*<ε_c≈1.4902981e-8`** in abstract positive-transfer class (`COUNTEREXAMPLE` §2.3); true for `ε_*≥ε_c` or under `(CB1-X sharp)` `2δ−C≥ε_c`. |
| `(CB1-ψ)` with terminal `ψ≤1/4097−C` | `PROVED-CONDITIONAL` on terminal `ψ` estimate | Clean repair: box-log telescope controls `ψ` directly; gives `X_f≤x_M<1/8192`. Actual Wilson terminal `ψ` remains `OPEN`. |
| report log-weight endpoint `(R_b)`/`(D_b)` | `PROVED` abstract tower/operator results | Necessary sharpness of one-log loss remains; but log weights do not exclude report coexistence tower and cannot replace subquartic/`(UPT)` (Prop. §3). |
| Actual 4D SU(2) Wilson `(B_tun)`, `(CB0)`, `(CB1)`, `(UPT)`, `(R_p)` (`p<4`), `E`, gap | **OPEN** | No actual-Wilson input supplied or refuted; all counterexamples are abstract positive-transfer/positive-partition. |

---

## 5. Reproducibility

From this slot directory:
```sh
python3 checks.py > checks.log
```
`checks.py` is pure Python 3 stdlib (`fractions`, `decimal`, `sys`), deterministic, reads no files, **36 PASS / 0 FAIL**. It verifies:
- exact `Fraction` Taylor enclosures `1.490297e-8<ε_c<1.490299e-8` and refined `1.4902980e-8<ε_c<1.4902981e-8`;
- exact `g(x)>1/4097` and margin `>4.4687e-8`; sharp `ε_c<3x²`;
- exact rational bracket `x_M=1.2204796621…e-4<x` and margin `x−x_M≈2.2346286e-8`;
- 90-digit Decimal CB1 counterexamples at `ε_*=5e-9,1e-8,1.49e-8` verifying terminal `X=x−ε_*`, final `X>x`, `|ψ_f−ψ_c|≤ε_*`, and box cost `2ε_1+ε_2≤ε_*`;
- B°⇏M° same-box many-eigenvalue witness at `N=100`;
- threshold comparison `ε_c<1.5e-8`.

No shared files, other slots, or public repository files were edited. No external unlicensed material was copied. Actual 4D SU(2) Wilson status: **OPEN**; no breakthrough claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
