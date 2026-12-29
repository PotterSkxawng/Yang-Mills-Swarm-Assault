# Adversarial audit of trajectory-sharp UV transfer: actual `(DS1)` admissibility errata, corrected `eta`-band theorem, and survival of the `nu>2`/`n0` core

## Integrator card

| Field | Content |
|---|---|
| **Ledger item moved** | **C13-L4** (critical exponent `nu>2`, sharp `n0` criteria, trajectory thresholds, actual-Wilson instantiation) primary; **C13-L1** (actual-Wilson UV-OS transfer and constructive continuum proof) secondary. Status change: the inherited "sharpness in the `DS1/DS2` class" of the trajectory-sharp criterion `D'/(h-rho) <= R1` is **refuted under the actual Smith `(DS1)`** and replaced by a strictly sharper `eta`-band criterion; the `nu>2`, `nu=2` logarithmic, band-class `n0`, last-window and report results **survive**; actual-Wilson instantiation stays **OPEN**. |
| **Exact claims / labels** | `COUNTEREXAMPLE` / `ERRATUM`: the scaled witness of the inherited trajectory-sharp theorem is **not** in the actual `(DS1)(DS2)` class (it needs `|epsilon_1|=A_L/2` at a step with `g_1<gamma`, where Smith's actual `(DS1)` gives `C_1 phi(g_1) < C_1 phi(gamma) <= A_L/2` strictly). `PROVED` (exact band/DS algebra): with `eta := C_1 phi(gamma) <= A_L/2`, every admitted `(DS1)(DS2)` history ending at `h >= h_1` satisfies the `eta`-band `(A_L-eta)t-2E <= u_k-u_n <= (A_L+eta)t+2E`, floor `u_n >= h-rho_eta` with `rho_eta := max(0, 2E-A_L+eta)`, and both UV comparisons if `D_eta/(h-rho_eta) <= R1(beta)`, where `D_eta := A_L+eta+2E`. This criterion is sharp in the `eta`-relaxed class `{|epsilon_j|<=eta}` and is strictly weaker than `D'/(h-rho) <= R1`; the old criterion is **not necessary** under actual `(DS1)`. `PROVED`/`ERRATUM`: in the terminal class (`E>0`, `h>=h_1`) one has `|epsilon_j| < A_L/2` strictly at every step, so the inherited "equality-attaining" `epsilon=-A_L/2` shortfall is not compatible with `(DS1)`. `PROVED`: the literal `(0.31)` lower-half bound `u_{N-m}-h >= (A_L/4)m` for **all** `m>=1` holds in the `eta`-relaxed class iff `2E+eta <= 3A_L/4`; the worst-case `eta<=A_L/2` threshold is `E <= A_L/8` (the zero-allowance `eta=0` boundary is `3A_L/8`). `ERRATUM` (minor): the strict-improvement claim "whenever `A_L+E>0`" fails at `E=0, h=h_1`. `SURVIVES` (confirmed): `nu>2` power-sum bound and `nu=2` logarithmic divergence slope `2/A_L`; `kappa>=6` uniform rewriting; sharp `n0=ceil(8E/A_L)` in the algebraic band classes `T0/T1`; T1/T2 separations; report band-class counterexample; SU(2) rational constants. **Additional scope errata on concurrent-lane claims:** the new `h=13` sharp-`n0` witness uses `gamma=1/2`, outside Smith's printed `gamma<=e^{-10}` (repairable by scaling `S=2e8`, which preserves `r_traj=7/23` and `n0=8`); the clamped-extremal and `T1` one-step sharpness witnesses are band-class only and violate even the relaxed `|epsilon|<=A_L/2` `(DS1)(DS2)` class; the concurrent `actual-Wilson instantiation` claim is valid only as a sufficiency/conditional statement on the qualified Smith/Balaban frontier, not for sharpness. `OPEN`: exact actual-Wilson trajectory instantiation of the sharp boundary (in particular `T2` membership depends on the unsupported `STEP_INV`), actual 4D SU(2) Wilson existence/UV-OS continuum/mass gap. |
| **Scope** | Exact rational band/`DS1`/`DS2` algebra with read-only source anchors in the Smith `sec03.tex` snapshot; no actual 4D SU(2) Wilson existence, continuum-measure, E1/E4 or mass-gap theorem is claimed. |
| **Constants** | `R1(beta)=beta(2+beta)`, `R2(beta)=R1/(1+beta)^2`, at `beta=1/7`: `R1=15/49`, `R2=15/64`; `D'=3A_L/2+2E`, `rho=(2E-A_L/2)_+`; `eta=C_1 phi(gamma)<=A_L/2`, `phi(g)=g^2(1+log(1/g))^{20}`, `D_eta=A_L+eta+2E`, `rho_eta=(2E-A_L+eta)_+`; separating certificate `A_L=E=10^11`, `gamma=10^-6`, `h=1.2e12`, `C_1=10^-7`, `eta<15^20/10^19=3.32525673...e4`; old ratio `D'/(h-rho)=1/3>15/49`, new ratio `D_eta/(h-rho_eta)<=0.2727274<15/49`; `C_nu=2^{nu/2+1}/(A_L(nu-2))`. |
| **Files** | `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`python3 checks.py` -> **90 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction` arithmetic, read-only hash/anchor checks on `sec03.tex`). |
| **One-line public summary** | Smith's actual two-loop `(DS1)` allowance is smaller than the relaxed `A_L/2` bound; correcting it refutes the inherited `DS1/DS2` sharpness of `D'/(h-rho)<=R1` and yields a strictly sharper `eta`-band criterion while the `nu>2` and band-class `n0` results survive. |
| **Opening exploited** | The inherited trajectory-sharp UV-transfer theorem (`D'/(h-rho)<=R1`, advertised as sharp in the `DS1/DS2` class) and the `T0/T1/T2` phase diagram, tested against the actual Smith definitions `(DS1)` `|B_{j+1}-b_j|<=C_1 phi(g_j)` with `C_1 phi(gamma)<=A_L/2`, `(DS2)`, and the band proof in the deposited `sec03.tex`. |

---

## 1. Source facts and notation

Let `A := A_L = c_G log L > 0`, `E >= 0`, `g_j = u_j^{-1/2}`, `gamma` satisfy Smith's (3.11)-(3.12): `0 < gamma <= min(gamma_B, e^{-10})`, `4E gamma^2 <= 1`, and `C_1 phi(gamma) <= A/2` with `phi(g) = g^2 (1+log(1/g))^{20}`. The deposited snapshot `sec03.tex` (SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`, verified in `checks.log` A1) states:

- **(DS1)** `|B_{j+1}(g_0,...,g_j) - b_j| <= C_1 g_j^2 (1+log(1/g_j))^{20}` for every admitted history (`s03:eq:DS1`).
- **(DS2)** `|B_n - c_G n log L| <= E` for every `n>=0` (`s03:eq:DS2`).
- `phi'(g) = 2g(1+log(1/g))^{19}(log(1/g)-9)`, hence `phi` is strictly increasing on `(0,e^{-10}]`; therefore `(DS1)` and `(3.11)` give `|B_{j+1}-b_j| <= C_1 phi(gamma) <= A/2` along every admitted history (lines 2489-2492).
- The band proof writes `u_k - u_n = (B_n-B_k) + sum_{j=k}^{n-1}(B_{j+1}-b_j)` and bounds the second term by `(A/2)(n-k)` and the first by `(A/2)(n-k)+2E`.

**The gap in the inherited sharpness analysis.** The inherited trajectory-sharp report (§1, Theorem 1) uniformly replaces `C_1 phi(g_j)` by `A/2`, and its sharpness witness sets `|epsilon_j| = A/2` at steps where `g_j < gamma`. By the strict monotonicity of `phi` on `(0,e^{-10}]`, at every such step the actual `(DS1)` allowance is `C_1 phi(g_j) < C_1 phi(gamma) <= A/2`. Thus the witness lies in the **relaxed** class `{|epsilon_j|<=A/2}`, not in the actual `(DS1)` class. This affects the claimed sharpness/necessity of the UV-transfer threshold and the claimed equality-attaining shortfall in the last-window analysis.

## 2. Corrected `eta`-band theorem (`PROVED`, band/`DS1`/`DS2` algebra)

Put `eta := C_1 phi(gamma)`, so `0 < eta <= A/2` (or `eta=0` if `C_1=0`). For every admitted history through `N` and every `0 <= k < n <= N` with `t=n-k`:

\[
u_k-u_n=\sum_{j=k}^{n-1}\bigl(b_j+(B_{j+1}-b_j)\bigr)=(B_n-B_k)+\sum_{j=k}^{n-1}(B_{j+1}-b_j),
\]
and `(B_n-nA)-(B_k-kA) in [-2E,2E]`, while `|B_{j+1}-b_j| <= C_1 phi(g_j) <= eta`. Hence
\[
(A-\eta)t-2E\ \le\ u_k-u_n\ \le\ (A+\eta)t+2E. \tag{B_eta}
\]
Define `D_eta := A+eta+2E` and `rho_eta := max(0, 2E-A+eta)`.

**Theorem 1 (`PROVED`).** For every admitted history ending at `u_N=h >= h_1 = gamma^{-2}+2E`:
1. **Floor:** for every `0<=n<=N`, `u_n >= h - rho_eta`.
2. **Sharp transfer criterion:** if
   \[
   \frac{D_\eta}{h-\rho_\eta}\le R1(\beta), \tag{C_eta}
   \]
   then for all `0<=m<n<=N` with `t=n-m`,
   \[
   g_n\le \Bigl(1+\frac{D_\eta t}{h-\rho_\eta}\Bigr)^{1/2} g_m \le (1+\beta)\sqrt t\,g_m,
   \qquad g_m\le(1+\beta)g_n.
   \]
3. **Relation to inherited criteria:** since `eta <= A/2`, `D_eta <= D'` and `rho_eta <= rho`, with at least one strict inequality whenever `eta<A/2`; hence `(C_eta)` is strictly weaker than `D'/(h-rho)<=R1`, which is itself strictly weaker than Smith's universal `D' gamma^2<=R1` off the `E=0,h=h_1` boundary. `(C_eta)` is not necessary under the actual strictly stricter pointwise allowance `C_1 phi(g_j)` when `g_j<gamma`; it is the sharp criterion in the `eta`-relaxed class.
4. **Sharpness in the `eta`-relaxed class:** the criterion `(C_eta)` is necessary and sufficient for both comparisons over all histories satisfying `(DS2)`, `|epsilon_j|<=eta`, admissibility and `u_N=h>=h_1`. A violating history when `(C_eta)` fails is given explicitly in §4.
5. **Literal lower-half condition:** in the `eta`-relaxed class, `u_{N-m}-h >= (A/4)m` holds for every integer `m>=1` iff `2E+eta <= 3A/4`; for the uniform worst case `eta<=A/2` this is `E <= A/8` (while `eta=0` gives the zero-allowance boundary `E<=3A/8`).

**Proof.** (1) Apply `(B_eta)` on `[n,N]` for `n<N`: `u_n-h >= (A-eta)(N-n)-2E >= A-eta-2E >= -rho_eta`; for `n=N` it is trivial. (2) `(B_eta)` gives `u_m-u_n <= (A+eta)t+2E <= D_eta t` (as `t>=1` and `E>=0`) and `u_n-u_m <= rho_eta`. Since `u_m,u_n >= h-rho_eta`, the same two-line proof as in the inherited band analysis gives `g_n^2/g_m^2 = u_m/u_n <= 1+D_eta t/(h-rho_eta) <= 1+R1(beta)t <= (1+beta)^2 t` and `g_m^2/g_n^2 = u_n/u_m <= 1+rho_eta/(h-rho_eta) <= 1+R1(beta) = (1+beta)^2`, using `rho_eta <= D_eta` and `(C_eta)`. Also `h-rho_eta > 0`: if `rho_eta=0` then `h>0`; otherwise `rho_eta=2E-A+eta < 2E` because `eta<A`, so `h-rho_eta > gamma^{-2}+2E-2E = gamma^{-2}`. (3) follows from `eta<=A/2` and monotonicity of `eta -> D_eta/(h-rho_eta)`. (4)-(5) are proved by the explicit witnesses and threshold algebra in §4 and §5. ∎

**Immediate corollary (`PROVED`).** For any fixed model data with `eta=C_1 phi(gamma)<A/2`, `(C_eta)` gives a strictly better UV-transfer condition than both Smith's universal conditions and the inherited `D'/(h-rho)<=R1` condition, and its proof uses only exact band/`DS1`/`DS2` inequalities.

## 3. Counterexample to the inherited `DS1/DS2` sharpness (`COUNTEREXAMPLE` / `ERRATUM`)

The inherited report scales its all-prefix witness by `10^12/20 = 5e10` to reach the Smith small-coupling range: take
\[
A=E=10^{11},\quad \gamma=10^{-6},\quad h=1.2\times10^{12}=h_1,\quad
u=(1.4,1.4,1.05,1.2)\times10^{12},
\]
\[
b=(0,\ 3\times10^{11},\ -10^{11}),\qquad
\epsilon=(0,\ 5\times10^{10},\ -5\times10^{10}).
\]
It satisfies `4E gamma^2=2/5<=1`, `gamma <= e^{-10}` (`e^{10}<10^6`), `u_j>=gamma^{-2}=10^{12}`, `(DS2)` (`B=(0,0,3e11,2e11)` has deviations `(0,-1e11,+1e11,-1e11)` all `<=E`), the relaxed bound `|epsilon_j|<=A/2=5e10`, the band `(B_eta)` with `eta=A/2`, and fails the first comparison at `(m,n)=(1,2)`: `u_1/u_2 = 1.4/1.05 = 4/3 > 64/49 = (1+beta)^2` at `beta=1/7`.

**Actual `(DS1)` violation (`PROVED`).** At `j=1,2`, `u_j>10^{12}=\gamma^{-2}`, hence `g_j<gamma`. Since `0<g_j,g_N...<=gamma<=e^{-10}` and `phi` is strictly increasing on `(0,e^{-10}]`, `phi(g_j)<phi(gamma)`. Therefore, for **every** constant `C_1` satisfying Smith's `(3.11)` (`C_1 phi(gamma)<=A/2=5e10`),
\[
|B_{j+1}-b_j| = |\epsilon_j| = 5\times10^{10} = A/2 \ >\ C_1\phi(g_j) \qquad (j=1,2),
\]
which contradicts `(DS1)`. This does not depend on the numerical value of `C_1` (for illustration, `C_1=10^{-7}` gives `C_1 phi(gamma) < 15^{20}/10^{19} = 3.32525673...\times10^4`, using `e^{14}>10^6` and `phi(gamma)<gamma^2 15^{20}`). Hence the inherited witness is not a history satisfying the actual `(DS1)`, and the inherited claim that `D'/(h-rho)<=R1` is "sharp in the `DS1/DS2` class" is refuted.

**Old criterion is not necessary under actual `(DS1)` (`COUNTEREXAMPLE` to necessity at the same parameters).** Here
\[
D'=3.5\times10^{11},\quad \rho=1.5\times10^{11},\quad h-\rho=1.05\times10^{12},\quad
\frac{D'}{h-\rho}=\frac13>\frac{15}{49}=R1(1/7),
\]
so the inherited criterion fails. Yet `eta=C_1 phi(gamma)<3.3253e4` gives `D_eta/(h-rho_eta) <= (3e11+eta)/(1.1e12-eta) < 0.2727274 < 15/49`, so Theorem 1 guarantees both comparisons for **every** actual `(DS1)(DS2)` admitted history ending at `h=1.2e12`. The nonempty history `N=1`, `b=(A)`, `epsilon=(0)`, `u=(h+A,h)` satisfies actual `(DS1)(DS2)` and has `u_0/u_1=13/12<64/49`; moreover the whole actual-`(DS1)` trajectory exists by exact shooting under the conditional chain. Therefore `D'/(h-rho)<=R1` is not necessary in the actual class.

**Where the inherited error is:** the relaxed bound `|epsilon_j|<=A_L/2` is a consequence of `(DS1)`, not an equivalent formulation; using it for necessity/sharpness strengthens the adversary beyond the actual `(DS1)` allowance. The inherited witness remains valid for the relaxed class and for the pure band class, not for Smith's `(DS1)`.

## 4. Equality-attaining shortfall and `eta`-relaxed sharpness (`PROVED` / `ERRATUM`)

**Strict terminal allowance (`PROVED`).** Assume `E>0` and `h>=h_1`. By Theorem 1(1), for every `j<N`,
\[
u_j \ge h-\rho_\eta \ge \gamma^{-2}+2E-(2E-A+\eta) = \gamma^{-2}+A-\eta \ge \gamma^{-2}+A/2 > \gamma^{-2},
\]
and `u_N=h>=gamma^{-2}+2E>gamma^{-2}`. Thus `g_j<gamma` for **all** `0<=j<=N`, so by strict monotonicity
\[
|B_{j+1}-b_j|\le C_1\phi(g_j) < C_1\phi(\gamma)\le A/2 \qquad\text{for every }j<N.
\]
Consequently, the inherited "attained with equality" choice `epsilon_j=-A_L/2` for the last `m` steps (which is a step with `j<N`) is **impossible** under actual `(DS1)`; the claimed exact shortfall `2E-A_L m/4` is only a relaxed-class upper bound on the deficit (for `eta<A/2` the true bound gives the strictly smaller deficit `2E-(3A/4-eta)m < 2E-A m/4`). The qualitative last-window obstruction survives, because the independent witness with `epsilon_j=0` and negative `b_j` (scaled to the admitted `gamma<=e^{-10}` range) satisfies actual `(DS1)` identically. The exact sharp pointwise shortfall under `C_1 phi(g_j)<C_1 phi(gamma)` is smaller and is left as a refined `OPEN` constant; no correctness of the last-window obstruction depends on it.

**Sharpness in the `eta`-relaxed class (`PROVED`).** For any `A,E>0`, `h>=h_1`, `beta>0` with `D_eta/(h-rho_eta)>R1` and `rho_eta>0` (the case `rho_eta=0` is analogous with `N=2`), take `N=3`, `eta=A/2` (or any `eta=(2E-A+... )` in the relaxed class),
\[
B=(0,\ A-E,\ 2A+E,\ 3A-E),\qquad \epsilon=(+\eta,+\eta,-\eta),
\]
\[
u_3=h,\quad u_2=h-\rho_\eta,\quad u_1=u_2+D_\eta,\quad u_0=u_1+(A-E+\eta).
\]
Then `(DS2)` holds (`B_n-nA = (0,-E,+E,-E)`), `|epsilon_j|<=eta`, `(B_eta)` holds for all pairs, and the pair `(1,2)` has `u_1-u_2=D_eta`, `u_1/u_2=1+D_eta/(h-rho_eta)>1+R1(beta)=(1+beta)^2`, so the first comparison fails whenever `(C_eta)` fails. At the separating parameters of §3 (`A=E=1e11,h=1.2e12,eta=A/2=5e10`) this gives `u=(1.45,1.4,1.05,1.2)e12` and violating ratio `4/3>64/49`, matching the rechecked arithmetic in `checks.log` (C9-C14).

**Literal lower-half threshold (`PROVED`).** The worst-case lower bound from `(B_eta)` on the last `m` steps is `(A-eta)m-2E`. Requiring this to be at least `(A/4)m` for every integer `m>=1` is equivalent (since `3A/4-eta>0`) to
\[
2E+\eta \le \frac{3A}{4}. \tag{Lower}
\]
In the worst case `eta<=A/2` this gives `E<=A/8`; at `eta=0` it gives `E<=3A/8`. For example `A=1,E=1/8,eta=1/2` satisfies equality `2E+eta=3/4` and the lower bound holds for all `m>=1`; `E=1/8+10^-3` fails at `m=1`. In the `eta`-relaxed class `(Lower)` is necessary and sufficient for the literal lower half on all windows; under actual `(DS1)` the strict `<A/2` allowance makes the true threshold at least as large, and the exact pointwise boundary remains a refined `OPEN` constant (the inherited exact `n0=ceil(8E/A)` is the `eta=A/2` band-class formula).

## 5. Survival checks and scope adjudication for the leading `nu>2`/`n0` claims (`PROVED` / `COUNTEREXAMPLE` / `OPEN`)

All survival checks are exact rational computations in `checks.log`:

1. **Critical exponent `nu>2` survives (`PROVED`).** For `nu=4,6,8`, on the band histories `(31,51/2,29)` at `A=1,E=2`, the clamped extremal `(8,15/2,7,13/2,6,6,6,6,6)` at `A=E=1`, and `(13,25/2,12,23/2,11)` at `A=1,E=1/8`, every prefix satisfies `sum_{j<=n} g_j^nu <= g_n^nu + C_nu g_n^{nu-2}` with `C_4=4/A`, `C_6=4/A`, `C_8=16/(3A)`, and the converted uniform `nu>=6` bound using `G=max g_j`. At `nu=2`, the slope-`A/2` T2 history `u_{n-j}=h+(A/2)j` (`A=1,h=10`) has exact partial sums strictly increasing with logarithmic growth (sanity `S_32=1.880609` against `(2/A)log(1+An/(2h))`), and Smith's Proposition 4.38 gives the matching `(2/A)log(1+An/h)` upper bound; the exponent `nu=2` is the exact threshold, and `kappa=6` is the least integer giving a uniform `g_n^{kappa-6}` allowance.
2. **Sharp `n0` in the band classes `T0/T1` survives (`PROVED`), with a scope caveat.** The clamped extremal for `A=E=1,gamma=1/2,h=6,m=8` is `u=(8,15/2,7,13/2,6,6,6,6,6)`; it is in `T1` (all `u_k>=h`, band, increments `0` or `A/2`), violates `u_{N-m} >= h+(A/4)m` for `m=1,...,7`, and attains equality at `m=8`; hence `n0=ceil(8E/A)=8` cannot be lowered from the band or `T1`. **Scope caveat:** `T0/T1` are algebraic band classes, not subclasses of `(DS1)(DS2)` trajectories. The clamped extremal has `u_0-h=2`, whereas `(DS1)(DS2)` with `|epsilon_j|<=A/2` forces `u_0-h >= mA-E-mA/2=3` for `m=8`; the `T1` one-step sharpness witness `(h+D',h)` has `D'=7/2> A+E+A/2=5/2`, the first-step maximum. Thus these witnesses are valid `COUNTEREXAMPLES` for the band classes but are **not** realizable actual-`(DS1)` trajectories (checks H1-H2); their use as "actual-Wilson instantiation" would be an overclaim.
3. **T1/T2 separations and report survive (`PROVED` / `COUNTEREXAMPLE`).** `u=(18,18)` at `A=E=1,gamma=1/4,h=18` is `T1` (`D'/h=7/36<=15/49`, comparisons pass) but not `T2` (increment `0<A/2`). The report witness `u=(31,51/2,29)` at `A=1,E=2,beta=1/10,gamma=1/5,h=29` satisfies the band, admissibility, `D'/h=11/58<=21/100`, `rho/h=7/58<=21/121`, fails the repaired band-class criterion `D'/(h-rho)=11/51>21/100`, and fails the comparison at `(0,1)`: `u_0/u_1=62/51>121/100`. It is a valid band-class counterexample; it is not actual-`(DS1)` (first-step increment `D'=11/2` exceeds `A+E+A/2=5/2`).
4. **SU(2) rational constants survive (`PROVED` arithmetic).** With `3.14<pi<3.15`, `0.369531<c_G=11/(3pi^2)<0.371888`; `e^{20}>4.85e8` and `(30pi^2/539)e^{20}>2.6e8`; `0.25<A_L(2)<0.26` using rational `ln 2` bounds. These constants are valid on the conditional `T2` algebra, but **actual-Wilson `T2` membership is `OPEN`**: the conditional premise `STEP_INV` (`b_j==b=A_L`) is unsupported by Smith/Balaban source definitions (per-step `log Z^{(j)}` and `j`-indexed second variations) and is refuted in the model class by exact block-spin/second-moment computations reported in sibling lanes. Therefore no statement in this report, nor the inherited conditional `T2` sentence, instantiates actual 4D SU(2) Wilson trajectories.
5. **Concurrent-lane adjudication (new errata).** A concurrent proof-lane report independently landed the `eta`-band theorem and the actual-`(DS1)` witness erratum after this lane's claim was filed; our exact derivation and `checks.py` A-J independently confirm that theorem. Two additional adversarial findings against the concurrent sharp-`n0`/instantiation claims:
   - **`h=13` sharp-`n0` witness violates the printed `gamma` domain (`ERRATUM`, repairable).** The concurrent witness takes `A=E=1, gamma=1/2, h=13` (`gamma^{-2}=4`). Smith's choice requires `gamma<=e^{-10}≈4.54e-5`; `gamma=1/2` is outside it. Scaling `(A,E,h,u)` by `S=2e8` gives `A'=E'=2e8`, `h'=2.6e9`, `gamma'^2=1/(8e8)<e^{-20}`, `4E'gamma'^2=1`, preserves `r_traj=7/23` and `n0=ceil(8E'/A')=8`, and keeps the clamped extremal band-admissible with violations at `m=1..7` (checks I1-I2.5). So the sharp-`n0` claim survives after an explicit rescaling; the unscaled witness is not a Smith-admissible instance.
   - **Sharpness witnesses are not actual-`(DS1)(DS2)`-realizable (`SCOPE ERRATUM`).** The clamped extremal at `A=E=1,h=6,m=8` has `u_0-h=2` while relaxed `|epsilon_j|<=A/2` plus `(DS2)` forces `u_0-h>=mA-E-mA/2=3`; the `T1` one-step witness `(h+D',h)` needs `u_0-u_1=D'=7/2` while the first step allows at most `A+E+A/2=5/2` (checks H1-H2). Thus the sharpness of `n0=8` and of the `T1/T2` thresholds is valid in the algebraic band classes, not demonstrated on actual `(DS1)(DS2)` trajectories. The concurrent "actual-Wilson instantiation" label must therefore be read as sufficiency/conditional on the qualified Smith/Balaban frontier, never as sharpness or unconditional Wilson instantiation.
6. **Boundary erratum (`ERRATUM`, minor).** The inherited claim that `(C_eta)`/`(2)` is "strictly weaker than Smith's universal criterion since `h-rho >= gamma^{-2}+min(2E,A/2) > gamma^{-2}` whenever `A_L+E>0`" is false at `E=0, h=h_1=gamma^{-2}`: there `rho=0`, `h-rho=gamma^{-2}`, and `D'<=R1(h-rho)` is algebraically identical to `D' gamma^2<=R1`. The strict statement requires `E>0` (or `h>h_1`); see checks F1-F3. (The `eta<A/2` version remains strict even at `E=0`, because `D_eta<D'`.)
7. **Actual-Wilson status.** All new results are exact algebra on the `(DS1)(DS2)` band system plus read-only source anchors. No actual 4D SU(2) Wilson UV-OS continuum measure, `E` (Hypothesis 10.16), `(I1)`, `(I2)`, uniqueness or mass gap is discharged; Clay remains `OPEN`.

## 6. Reproduction

```
python3 checks.py > checks.log   # 90 PASS / 0 FAIL
```

`checks.py` is pure Python 3 standard library with exact `fractions.Fraction` arithmetic; it hashes and reads `sec03.tex` read-only for source anchors and performs every arithmetic check listed above (sections A-J in the log). No floating point is used except two explicitly labelled sanity-log comparisons in G2.2.

## 7. Credits

A. T. Smith, Zenodo 24094979 (CC-BY-4.0), including the deposited `paper_src/gen/sec03.tex` snapshot (SHA-256 verified). T. Bałaban's CMP papers are cited through the deposited Smith locators/OCR extracts only. Internal inherited claims are cited by report/theorem position rather than copied; no unlicensed material is used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
