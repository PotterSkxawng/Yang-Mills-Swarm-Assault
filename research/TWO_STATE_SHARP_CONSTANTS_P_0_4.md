# Sharp two-state coexistence constants at every exponent p∈[0,4]: monotonicity, certified brackets, and a 70-digit print erratum

## Summary

Consider the abstract positive two-state family depending on a parameter `x_r>0` decreasing to `0`,
\[
Z_r(S)=\exp\bigl((F_0+x_r)S^4\bigr)\,2\cosh(x_rS^4),
\]
with true pressure `F_r=F_0+2x_r` and canonical excess `G_r(S)=\log(1+e^{-2x_rS^4})`. Put `g(y)=\log(1+e^{-2y})`, `y=x_KS^4`, `c=x_N/x_K∈(0,1)`, residual `ρ_{N,K}=G_N-G_K=g(cy)-g(y)`, and `q=2` dilation defect `D_r(S)=16G_r(S)-G_r(2S)`, so `D_N-D_K=16[g(cy)-g(y)]-[g(16cy)-g(16y)]`.

1. **Exact sharp constants (`PROVED`, abstract positive-partition class).** For every `p∈[0,4]`,
   \[
   \sup_{N>K,\,S>0}\frac{|\rho_{N,K}(S)|}{S^p x_K}=R_p^*\,x_K^{-(1-p/4)},\qquad
   \sup_{N>K,\,S>0}\frac{|D_N(S)-D_K(S)|}{S^p x_K}=D_p^*\,x_K^{-(1-p/4)},
   \]
   where
   \[
   R_p^*=\sup_{y>0}\frac{N_0(y)}{y^{p/4}},\qquad N_0(y)=y-\log\cosh y,
   \]
   \[
   D_p^*=\sup_{y>0}\frac{N_D(y)}{y^{p/4}},\qquad N_D(y)=\log\cosh(16y)-16\log\cosh y.
   \]
   The functions `phi_0(y)=yN_0'(y)/N_0(y)` and `phi_D(y)=yN_D'(y)/N_D(y)` are strictly decreasing on `(0,∞)`. Hence:
   - for `p=1,2,3` (`R`) and `p=1,2,3,4` (`D`), the supremum is attained at a unique interior maximizer solving `phi_0(y)=p/4` or `phi_D(y)=p/4`;
   - `R_4^*=1` exactly (boundary limit `y→0+`, not attained), and `R_0^*=\log2`, `D_0^*=15\log2` (limits `y→∞`, not attained).
2. **Certified values (`PROVED` structure; rigorous rational-interval enclosures with `NUMERICAL` decimal displays).** An independent pure-standard-library computation gives width-`≤10^{-55}` brackets (54 unambiguous decimal digits) and a separate 100-digit decimal cross-check:

   | p | `R_p^*` (residual) | `D_p^*` (defect) |
   |---:|---|---|
   | 0 | `log2 = 0.693147180559945309417232121458176568075500…` | `15log2 = 10.397207708399179641258481821872648521132502…` |
   | 1 | `0.582961663581213226415711938949674983445829…` | `8.694034329872853420909040866976726475465998…` |
   | 2 | `0.569834192922906524421889387067874208587820…` | `8.381064040565749923777317351028278414387820…` |
   | 3 | `0.640794844008589575669316918083433756020977…` | `9.081851486845215270145669675910981828849651…` |
   | 4 | `1` exactly | `11.324910344148058720438888557257163717118284…` |

   Unique interior maximizers `y*`: residual `1.4091666885304302707032476773061507766…` (`p=1`), `0.8496904873579253772062202361726476304…` (`p=2`), `0.4324213985504328031783733403272204717…` (`p=3`); defect `1.4604992279985677735137316773929247840…` (`p=1`), `0.9232237779613556751898366219651578112…` (`p=2`), `0.5598184752069479224267361756576136574…` (`p=3`), `0.3008181520898990279027115847489571870…` (`p=4`).
3. **Sharpening of earlier envelopes.** Earlier work gave `R_4^*=1`, the non-sharp bounds `Delta x_K^{-(1-p/4)}≤sup≤(\log2)^{1-p/4}x_K^{-(1-p/4)}` for the residual (`Delta=1-\log\cosh1`), the lower bound `N_D(1)=J+\log(1+e^{-32})` for the defect, and a numerical bracket for `D_4^*`. The identities above replace these by exact equalities in terms of `R_p^*`, `D_p^*` for every `p∈[0,4]`; at `p=1,2,3`, `R_p^*` lies strictly between the old lower and upper bounds, and `D_p^*` lies strictly above `N_D(1)` for `p=1,2,3,4`.
4. **Erratum to an earlier printed 70-digit value.** A prior computation printed `C_D^*=D_4^*=11.32491034414805872043888855725707963283267152917250036362314902340894`. The certified true value begins `11.3249103441480587204388885572571637171182840512039714162…`; the printed digits first differ at the 31st decimal place and lie strictly below the true maximum by `8.4084285612…×10^{-32}`. The corresponding printed maximizer `0.3008181520898990868…` is right of the true maximizer `0.3008181520898990279…` by `5.89×10^{-17}`. Earlier 16-17 digit quotes and coarse inequality brackets remain correct; only the 70-digit accuracy claim fails.

**Scope.** All results concern the abstract two-state positive-partition family and exact one-variable analysis/certified arithmetic. No actual four-dimensional `SU(2)` Wilson lattice estimate is proved: actual-Wilson residual/defect bounds, `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, seed `E`, and the mass gap remain **`OPEN`**. No Clay or tier claim is made.

---

## 1. Reduction to one-variable maximizations

Write `y_r=x_rS^4` and `g(y)=\log(1+e^{-2y})`. Since `\log(2\cosh t)=t+\log(1+e^{-2t})`,
\[
\log Z_r(S)=(F_0+2x_r)S^4+g(y_r),
\]
so `F_r=F_0+2x_r`, `G_r(S)=g(y_r)`, and `D_r(S)=16g(y_r)-g(16y_r)`. For `N>K`, with `c=x_N/x_K∈(0,1)` and `y=x_KS^4>0`,
\[
\rho_{N,K}=g(cy)-g(y),\qquad D_N-D_K=H(cy)-H(y),\quad H(t):=16g(t)-g(16t).
\]
Because `g'(t)=-2/(e^{2t}+1)∈(-1,0)` is strictly increasing:
- `c↦ρ(c,y)` and `c↦H(cy)-H(y)` are strictly decreasing, so their suprema over `c∈(0,1)` are the limits `c→0+`: `N_0(y)=\log2-g(y)` and `N_D(y)=H(0)-H(y)=15\log2-16g(y)+g(16y)`.
- Since `c=x_N/x_K→0` as `N→∞` and `g,H` are continuous at `0`, for each fixed `y>0` the supremum over `N>K` equals `N_0(y)` respectively `N_D(y)` (monotone limits).
- Using `S^p x_K=(y/x_K)^{p/4}x_K=y^{p/4}x_K^{1-p/4}` gives the displayed identities for `R_p^*`, `D_p^*`.

Using `g(y)=\log2-y+\log\cosh y`,
\[
N_0(y)=y-\log\cosh y,\quad N_0'(y)=1-\tanh y=\frac{2}{e^{2y}+1}=:h(y),
\]
\[
N_D(y)=\log\cosh(16y)-16\log\cosh y,\quad N_D'(y)=16(\tanh16y-\tanh y)=\frac{16\sinh(15y)}{\cosh16y\cosh y}>0.
\]
Limits: `N_0(y)~y` and `N_D(y)~120y^2` as `y↓0`; `N_0→\log2` and `N_D→15\log2` as `y→∞`. For any `alpha`, `d/dy\log(N_*/y^alpha)=(phi_*-alpha)/y`, so strict decrease of `phi_*` gives unimodality.

---

## 2. Proof that `phi_0` strictly decreases

Since `N_0(y)=∫_0^y h(t)dt`, substituting `t=yv` yields
\[
\phi_0(y)=\frac{h(y)}{\int_0^1h(yv)\,dv}=\left(\int_0^1Q_v(y)\,dv\right)^{-1},\qquad Q_v(y)=\frac{h(yv)}{h(y)}.
\]
With `q(y):=-(\log h)'(y)=2e^{2y}/(e^{2y}+1)=2/(1+e^{-2y})`, positive and strictly increasing,
\[
\frac{d}{dy}\log Q_v(y)=v\frac{h'(yv)}{h(yv)}-\frac{h'(y)}{h(y)}=q(y)-v\,q(yv).
\]
For `v∈(0,1)`, `0<yv<y` gives `q(y)>q(yv)>v q(yv)`. Thus every `Q_v` is strictly increasing, the integral is strictly increasing, and `phi_0` is strictly decreasing. Limits: `phi_0(0^+)=1`, `phi_0(∞)=0`. ∎

---

## 3. Proof that `phi_D` strictly decreases

Put `F(y)=N_D'(y)=16\sinh(15y)/(\cosh16y\cosh y)>0`. Since `N_D(y)=∫_0^yF(t)dt`,
\[
\phi_D(y)=\frac{yF(y)}{\int_0^yF(t)\,dt}=\left(\int_0^1R_v(y)\,dv\right)^{-1},\qquad R_v(y)=\frac{F(vy)}{F(y)}.
\]
Let `h_F(y):=y(\log F)'(y)`. If `h_F` is strictly decreasing, then for every `v∈(0,1)`,
\[
\frac{d}{dy}\log R_v(y)=\frac{h_F(vy)-h_F(y)}{y}>0,
\]
so each `R_v`, hence `phi_D`, strictly decreases.

Now `(\log F)'(y)=15\coth(15y)-16\tanh(16y)-\tanh y`, so
\[
h_F(y)=15y\coth(15y)-16y\tanh(16y)-y\tanh y.
\]
Define `A(x)=\coth x-x{\rm csch}^2x` and `B(x)=\tanh x+x{\rm sech}^2x`. Then
\[
h_F'(y)=15A(15y)-16B(16y)-B(y).
\]
**Lemma.** For all `x>0`: (i) `A(x)<\min(x,1)`; (ii) `B(z)>z` for `0<z≤1`; (iii) `B(z)>1` for `z≥1`.

*Proof.* (i) `A(x)<x` is equivalent to `\sinh x\cosh x-x<x\sinh^2x`, i.e. `\tanh x<x`, true. Also `A(x)>0` because `\sinh x\cosh x=\tfrac12\sinh(2x)>x`, and `A'(x)=2{\rm csch}^2x(x\coth x-1)>0` (since `x\coth x>1`); with `lim_{x→∞}A(x)=1`, this gives `A(x)<1`.
(ii) `B(z)-z=\tanh z(1-z\tanh z)>0` for `0<z≤1` since `\tanh z<z` implies `z\tanh z<z^2≤1`.
(iii) `B'(z)=2{\rm sech}^2z(1-z\tanh z)`. The function `z\tanh z` strictly increases from `0` to `∞`, with unique critical point `z_0>1` solving `z_0\tanh z_0=1`. `B` increases on `(0,z_0)` and decreases on `(z_0,∞)` to `lim_{z→∞}B=1`. For `1≤z≤z_0`, `B(z)≥B(1)=1+\tanh1(1-\tanh1)>1`; for `z≥z_0`, `B(z)>1` strictly at finite `z`. ∎

Fix `y>0`, put `x=15y`, `z=16y`. If `z≤1`, then `16B(z)>16z=256y` while `15A(x)<15x=225y`; if `z≥1`, then `16B(z)>16>15>15A(x)`. In both cases `15A(15y)<16B(16y)`. Since `B(y)>0`, `h_F'(y)<0` for all `y>0`. Finally `N_D(y)=120y^2+O(y^4)`, `N_D'(y)=240y+O(y^3)` give `phi_D(0^+)=2`; `N_D(∞)=15\log2` and `yN_D'(y)→0` give `phi_D(∞)=0`. ∎

---

## 4. Certified computation

An accompanying deterministic pure-Python-standard-library script performs fresh outward-rounded fixed-point interval arithmetic at scale `10^{80}`: positive atanh series for `\log2`, Taylor/Lagrange enclosures for `e^{-z}`, atanh series with explicit tail for `\log(1+t)`, integer square-root enclosures for fractional powers `y^{1/4},y^{1/2},y^{3/4}`, and signed bisection certificates on `[0.25,1.5]` for each equation `phi_*(y)=p/4`. It returns width-`≤10^{-55}` brackets for every `R_p^*`, `D_p^*` and maximizer, verifies all old lower/upper comparisons, performs an independent 100-digit decimal bisection cross-check, certifies the 70-digit erratum gap `>10^{-32}`, and includes corruption/negative controls (shifted brackets, reversed endpoints, invalid intervals). Output: `65 PASS / 0 FAIL`.

*Public note; all actual four-dimensional SU(2) Wilson targets remain `OPEN`.*

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
