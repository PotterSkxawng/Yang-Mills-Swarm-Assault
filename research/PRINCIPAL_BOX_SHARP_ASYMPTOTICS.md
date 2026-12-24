# earlier report - Sharp subleading asymptotics, exact convergence exponents, and UV-tightness separators for the exact principal-box limit benchmarks (2D Z_q, U(1), SU(2))

## Integrator card

- **Slot / campaign:** earlier report, Campaign C02, Exploitation Lead - Computation (L2).
- **Ledger item moved:** **C02-L7** (primary: exact 2D U(1)/SU(2)/finite-group principal-box limits and UV-tightness exponents; sharpened constants and separators for the actual-Wilson transfer). Supporting: C02-L1/C02-L6 (exact finite-N convergence exponents/constants for the benchmark spectral levels).
- **Opening / seed exploited:** earlier report Theorem 3 and its certified `N=128` `Z_q` error table (the theorem states `O(N^{-2\delta_q})` with the literally undefined placeholder `\delta_q=\min_{g>1}(a_g/a_1-1/2?)`), earlier report section 4 / earlier report section 5.1 2D SU(2) `O(N^{-4})` table, earlier report Theorem 5.1 2D U(1) critical scaling, earlier report tightness exponent `t_U`/`h_+`, earlier report T2 quantitative finite-grid propagation.
- **Exact claims/labels:**
  1. **Theorem 1** (`PROVED`): complete exact large-`N` expansion of every `Z_q` principal-box excited level `E_m^{(N,s)}` (`q>=2`, all `m`), with exact closed forms for `q=2,3,4`, exact `N^{-2}` coefficient `-4\sigma^2 s(1-\cos^2(2\pi m/q))` for `q>=5` outside one exceptional class, exact `N^{-4}` coefficient `(32/3)\sigma^3 s` for the exceptional `m=q/2` (even `q>=6`), and sharp convergence order classification: order 2 except `q=2`, `q=4`, and `m=q/2` (even `q>=6`), which have order 4. Erratum: the seed placeholder `\delta_q` is ill-defined; its literal value `1/2` would predict the false rate `O(N^{-1})`.
  2. **Theorem 2** (`PROVED`): 2D U(1) exact subleading expansion `E_k^{(N,s)}=s\gamma k^2+\frac{s\gamma^2k^2}{2N^2}+\frac{s\gamma^3k^2(13-2k^2)}{24N^4}+O_k(N^{-6})`; nonzero `N^{-2}` limit proves the exponent 2 is sharp.
  3. **Theorem 3** (`PROVED`): 2D SU(2) tuned benchmark: exact tuning inversion `1/\beta_N=\frac{2\sigma}{3N^2}-\frac{2\sigma^2}{9N^4}+\frac{\sigma^3}{9N^6}+O(N^{-8})`, exact identity `E_{1/2}^{(N,s)}=2\sigma s` for every `N` (not only numerically), identically vanishing `N^{-2}` term for every level, and exact `N^{-4}` coefficient `-\frac{2\sigma^3s(d^2-1)(d^2-4)}{81}` (`d=2j+1>=3`); sharp order 4.
  4. **Proposition 4** (`PROVED`): exact atom-counting functions and tightness exponents: `t_U=h_+=0` for all three exact critical families; counting exponents `1/2` with exact constants `2/\sqrt{s\gamma}` (U(1)) and `\sqrt{3/(2\sigma s)}` (SU(2)), versus finite constant `q-1` (Z_q), versus `t_U=h_+=c>0` for the UV-tail gauge counterexample.
- **Scope:** all new theorems are exact reduced-model/testbed statements (2D finite-group `Z_q`, 2D U(1), 2D SU(2) Wilson principal boxes) or abstract UV-tightness bookkeeping. **Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, `t_U`, `h_+` remain `OPEN`.** No toy-to-Wilson overclaim; no actual-Wilson counterexample is constructed.
- **Constants:** `c=1/8192`; `\delta=e^c-1=1.2207776338377108\times10^{-4}`; `a_*=\log(1/\delta)=9.010852311502157`; `2D SU(2) X_\infty=0.131211355967372`, `s_*=2.122598950805` at `\sigma=1`; `2D U(1) s_*=3.1151243141` at `\gamma=1`; `Z_q` leading coefficients exactly as in Theorem 1; numerical `N=128` max errors reproduce the seed table `4.97e-9, 1.83e-4, 9.93e-9, 2.20e-4, 1.83e-4, 2.32e-4, 2.44e-4` (`q=2..8`).
- **Files:** `the working archive report/CLAIM.md`, `the working archive report/REPORT.md`, `the working archive report/checks.py`, `the working archive report/checks.log` (`SUMMARY PASS=438 FAIL=0`, 0.75 s user, pure Python 3 stdlib, deterministic, reads no files).
- **One-line public summary:** Exact second-order asymptotics, sharp convergence exponents, and UV-tightness/atom-counting separators for the solvable 2D Z_q, U(1), and SU(2) principal-box limit benchmarks, repairing an undefined exponent in the finite-group theorem.
- **Opening exploited -> result -> ledger change:** undefined `\delta_q` placeholder plus numerical seed error table -> Theorem 1 exact expansion/classification (all errors explained by exact leading coefficients) -> C02-L7 sharpened from a qualitative `O(N^{-2\delta_q})` statement to exact constants and sharp orders for every `(q,m)`, plus exact U(1)/SU(2) subleading constants and exact counting/tightness exponents; actual-Wilson status unchanged (`OPEN`).

---

## 1. Setting and inherited definitions

All definitions are quoted from the accepted principal-box dictionary (earlier report, earlier report/035/039, earlier report/038/044/047/048):

- **2D `Z_q` Wilson principal box (`q>=2`).** Plaquette weight `w_\beta(g)=e^{\beta\cos(2\pi g/q)}` on `G=Z_q`; spatial cycle length `L=2Ns`, time extent `T=Ns`, one-step Fourier eigenvalues
  `\lambda_m(\beta)=\sum_{g=0}^{q-1}e^{\beta\cos(2\pi g/q)}e^{-2\pi i mg/q}=e^\beta\sum_{g=0}^{q-1} z^{r_g}\omega^{-mg}`,
  with `a_g=1-\cos(2\pi g/q)`, `a_1:=a_1(q)=1-\cos(2\pi/q)`, `z=e^{-a_1\beta}`, `r_g=a_g/a_1`, `\omega=e^{2\pi i/q}`. Tuning `z=\sigma/N^2` (equivalently `\beta_N=a_1^{-1}\log(N^2/\sigma)`) and
  `E_m^{(N,s)}:=-N\log r_m=-2N^2s\log\frac{\lambda_m(\beta_N)}{\lambda_0(\beta_N)}`, `m=1,\dots,q-1`.
  Seed limit: `E_m^\infty=4\sigma s(1-\cos(2\pi m/q))` (`q>=3`), `E_1^\infty=4\sigma s` (`q=2`). The neutral sector `m=0` has only the vacuum.
- **2D U(1) Wilson principal box.** Normalized eigenvalues `\lambda_k=[I_k(\beta_N)/I_0(\beta_N)]^{2Ns}` (`k\in Z`, multiplicity 2 for `k>=1`), energies `E_k^{(N,s)}=-2N^2s\log(I_k(\beta_N)/I_0(\beta_N))`; critical scaling `\beta_N=N^2/\gamma`, `\gamma>0`; limit `E_k^\infty=s\gamma k^2`.
- **2D SU(2) Wilson principal box.** One state per spin `j\in\frac12 Z_{\ge0}`, `d=2j+1\ge1`, normalized eigenvalue ratio `(I_{2j+1}(\beta_N)/I_1(\beta_N))^{2Ns}`; energies
  `E_j^{(N,s)}=-2N^2s\log(I_{2j+1}(\beta_N)/I_1(\beta_N))`, with principal tuning `N^2[-\log(I_2(\beta_N)/I_1(\beta_N))]=\sigma>0`. Limit `E_j^\infty=(8\sigma s/3)j(j+1)=(2\sigma s/3)(d^2-1)`.
- `t_U:=\inf\{t>0:\sup_N L_N(t)<\infty\}`, `h_+:=\limsup_{R\to\infty}R^{-1}\log\sup_N\mu_N([0,R])` (earlier report Theorem 3.1).

**Labels.** `PROVED` = exact proof and/or exact algebra, with independent pure-stdlib checks; `NUMERICAL` = floating/Decimal table; `COUNTEREXAMPLE` = explicit abstract or reduced-model family; `OPEN` = actual 4D SU(2) Wilson. No result below is a 4D SU(2) Wilson theorem.

---

## 2. Theorem 1: exact `Z_q` subleading asymptotics and sharp exponent classification

**Theorem 1 (`PROVED`).** Fix `q>=2`, `\sigma,s>0`, `z=\sigma/N^2`, `\beta_N=a_1^{-1}\log(N^2/\sigma)`, and `c_m=\cos(2\pi m/q)`.

**(a) Exact closed forms.**
- `q=2`: `E_1^{(N,s)}=-2N^2s\log\frac{1-z}{1+z}=4\sigma s+\frac{4}{3}\sigma^3s\,N^{-4}+\frac{4}{5}\sigma^5s\,N^{-8}+O(N^{-12})`.
- `q=3`: `E_1^{(N,s)}=E_2^{(N,s)}=-2N^2s\log\frac{1-z}{1+2z}=6\sigma s-3\sigma^2s\,N^{-2}+6\sigma^3s\,N^{-4}-\frac{15}{2}\sigma^4s\,N^{-6}+O(N^{-8})`.
- `q=4`: `E_1^{(N,s)}=E_3^{(N,s)}=-2N^2s\log\frac{1-z}{1+z}=4\sigma s+\frac{4}{3}\sigma^3s\,N^{-4}+O(N^{-8})`,
  `E_2^{(N,s)}=2E_1^{(N,s)}=8\sigma s+\frac{8}{3}\sigma^3s\,N^{-4}+O(N^{-8})`.

**(b) General `q>=5`.** Put `r_q:=a_2/a_1=2+2\cos(2\pi/q)=4\cos^2(\pi/q)>2`. For every `m=1,\dots,q-1`,
`E_m^{(N,s)}=4\sigma s(1-c_m)-\frac{4\sigma^2s(1-c_m^2)}{N^2}+O\!\left(N^{-\min(2(r_q-1),\,4)}\right)`.
Consequently:
- If `c_m^2\ne1` (equivalently `m\ne q/2` when `q` is even), then
  `\lim_{N\to\infty}N^2\bigl(E_m^{(N,s)}-E_m^\infty\bigr)=-4\sigma^2s(1-c_m^2)\ne0`,
  so the convergence exponent is **exactly 2** with that exact coefficient (the `N^{-2}` term combines the quadratic log term `2z^2(1-c_m^2)`; note the sign is negative because `E=-2N^2s\log(\lambda_m/\lambda_0)`).
- If `q` is even and `m=q/2` (`c_m=-1`, so the `N^{-2}` coefficient vanishes), then for `q>=6`
  `E_{q/2}^{(N,s)}=8\sigma s+\frac{32}{3}\sigma^3s\,N^{-4}+O(N^{-4-\epsilon_q})` with `\epsilon_q=2` (`q=6`) and `\epsilon_q=2r_q-6>0` (`q>=8` even).
- There are no exceptional cases other than `q=2`, `q=4`, and `(q even>=6, m=q/2)`: every other pair `(q,m)` has sharp order **2**. All exceptional cases have sharp order **4**.

**Proof.**
- `q=2`: `\lambda_0/e^\beta=1+z`, `\lambda_1/e^\beta=1-z` (the terms `g=1` and `g=q-1` coincide, so there is a single `z` term, not two); `\log\frac{1-z}{1+z}=-2\sum_{j\ge0}z^{2j+1}/(2j+1)`, and `z=\sigma/N^2` gives the printed series after multiplying by `-2N^2s`.
- `q=3`: `\lambda_0/e^\beta=1+2z`, `\lambda_1/e^\beta=\lambda_2/e^\beta=1+z(\omega^{-1}+\omega^{-2})=1-z`; expanding `\log(1-z)-\log(1+2z)=-3z+\frac32z^2-3z^3+\frac{15}{4}z^4-\dots` and multiplying by `-2N^2s` gives the printed series.
- `q=4`: with `\omega=i`, `a_1=1`, `z=e^{-\beta}`, `\lambda_0/e^\beta=1+2z+z^2=(1+z)^2`, `\lambda_1/e^\beta=\lambda_3/e^\beta=1-z^2=(1-z)(1+z)`, `\lambda_2/e^\beta=1-2z+z^2=(1-z)^2`; hence `\lambda_1/\lambda_0=(1-z)/(1+z)`, `\lambda_2/\lambda_0=((1-z)/(1+z))^2`, and the `q=2` series applies (with `E_2=2E_1`).
- `q>=5`: for `g=2,\dots,q-2`, `r_g=a_g/a_1>=r_2=r_q>2` (since `1-\cos\theta` increases on `[0,\pi]` and `r_g=r_{q-g}`). Write
  `\lambda_m/e^\beta=1+2zc_m+S_m`, `S_m=\sum_{g=2}^{q-2}z^{r_g}\omega^{-mg}=O(z^{r_q})`.
  Then `\log(1+2zc_m+S_m)-\log(1+2z+S_0)`
  `=2z(c_m-1)+2z^2(1-c_m^2)+(S_m-S_0)+O(z^3)+O(z^{1+r_q})`
  `=2z(c_m-1)+2z^2(1-c_m^2)+O(z^{r_q})+O(z^3)`.
  Multiply by `-2N^2s=-2sN^2` with `z=\sigma/N^2`: leading `-2sN^2\cdot2z(c_m-1)=4\sigma s(1-c_m)`; next `-2sN^2\cdot2z^2(1-c_m^2)=-4\sigma^2s(1-c_m^2)N^{-2}`; remainder `O(N^2z^{r_q})+O(N^2z^3)=O(N^{-2(r_q-1)})+O(N^{-4})`.
  For `c_m=-1` (even `q`, `m=q/2`): the `z^2` term vanishes, and for `q>=8` use `S_m=O(z^{r_q})=o(z^3)`, `S_0=o(z^3)`: `\log(1-2z)-\log(1+2z)=-4z-\frac{16}{3}z^3+O(z^5)`, so `E=8\sigma s+\frac{32}{3}\sigma^3sN^{-4}+O(N^{-4-\epsilon_q})` with `\epsilon_q=\min(2,2r_q-6)>0`. For `q=6`, `r_2=3` so `S_3,S_0` contribute at `z^3`; direct exact evaluation gives `\lambda_3/e^\beta=1-2z+2z^3-z^4`, `\lambda_0/e^\beta=1+2z+2z^3+z^4`, and `\log(\lambda_3/\lambda_0)=-4z-\frac{16}{3}z^3+6z^4+O(z^5)`, giving the same `+\frac{32}{3}\sigma^3sN^{-4}` coefficient with `\epsilon_6=2`. Sharpness of each stated order follows because the corresponding displayed leading coefficient is nonzero. `\square`

**Erratum to the seed theorem (line-locked).** The seed report earlier report Theorem 3 states the `Z_q` error as `O(N^{-2\delta_q})` with `\delta_q=\min_{g>1}(a_g/a_1-1/2?)` (a literal `?` placeholder). The expression is not well-defined: if `g` ranges over `1,\dots,q-1`, then `g=q-1` gives `a_g/a_1=1` for every `q`, so the minimum equals `1` and `\delta_q=1/2`, predicting an `O(N^{-1})` error, which is false. If `g` is intended to range over interior indices `2,\dots,q-2`, the set is empty at `q=3` and the minimum is `r_q=2+2\cos(2\pi/q)`, not a constant. Theorem 1 replaces this with an exact, well-defined expansion: no `\delta_q` is needed; the true worst-case rate is `O(N^{-2})`, sharp for `q=3` and generic `(q,m)`, and improves to `N^{-4}` in the listed exceptional cases. The seed's `N=128` max-error table is exactly reproduced by the leading coefficients of Theorem 1 (`q=2..8`: computed `4.967054e-9, 1.830831e-4, 9.934107e-9, 2.197105e-4, 1.830657e-4, 2.320292e-4, 2.441202e-4` versus seed `4.97e-9, 1.83e-4, 9.93e-9, 2.20e-4, 1.83e-4, 2.32e-4, 2.44e-4`).

---

## 3. Theorem 2: exact 2D U(1) subleading asymptotics

**Theorem 2 (`PROVED`).** Fix `\gamma>0`, `s>0`, `\beta_N=N^2/\gamma`, and an integer `k>=1`. Then as `N\to\infty`, in the scaling of earlier report Theorem 5.1,
`E_k^{(N,s)}=-2N^2s\log\frac{I_k(\beta_N)}{I_0(\beta_N)}=s\gamma k^2+\frac{s\gamma^2k^2}{2N^2}+\frac{s\gamma^3k^2(13-2k^2)}{24N^4}+O_k(N^{-6})`.
Hence
`\lim_{N\to\infty}N^2\bigl(E_k^{(N,s)}-s\gamma k^2\bigr)=\frac{s\gamma^2k^2}{2}>0` and
`\lim_{N\to\infty}N^4\Bigl(E_k^{(N,s)}-s\gamma k^2-\frac{s\gamma^2k^2}{2N^2}\Bigr)=\frac{s\gamma^3k^2(13-2k^2)}{24}`.
The convergence exponent is **exactly 2** for every fixed `k>=1`.

**Proof.** The standard Olver/DLMF large-argument expansion for fixed order `\nu` (derivable from the positive scaled series `e^{-x}I_\nu(x)=\sum_{j\ge0}(x/2)^{2j+\nu}/(j!(j+\nu)!)` or the integral representation) gives, with `\mu=4\nu^2`,
`\log I_\nu(x)=x-\frac12\log(2\pi x)-\frac{\mu-1}{8x}-\frac{\mu-1}{16x^2}+\frac{(\mu-1)(\mu-25)}{384x^3}+O_\nu(x^{-4})`.
(The coefficients follow from `a_1=(\mu-1)/8`, `a_2=(\mu-1)(\mu-9)/128`, `a_3=(\mu-1)(\mu-9)(\mu-25)/3072` in `I_\nu(x)\sim e^x/\sqrt{2\pi x}\sum(-1)^j a_j x^{-j}`; the `x^{-2}` and `x^{-3}` log coefficients are `-(\mu-1)/16` and `(\mu-1)(\mu-25)/384`, checked on `\nu=0` against `\log(1+\frac1{8x}+\frac9{128x^2}+\frac{225}{3072x^3})`.) Subtracting `\nu=0` (`\mu=0`) gives
`\log\frac{I_k(x)}{I_0(x)}=-\frac{k^2}{2x}-\frac{k^2}{4x^2}+\frac{k^2(2k^2-13)}{48x^3}+O_k(x^{-4})`.
Substitute `x=\beta_N=N^2/\gamma` and multiply by `-2N^2s`: the `x^{-1}` term gives `s\gamma k^2`, the `x^{-2}` term gives `s\gamma^2k^2/(2N^2)`, and the `x^{-3}` term gives `-2N^2s\cdot k^2(2k^2-13)\gamma^3/(48N^6)=\frac{s\gamma^3k^2(13-2k^2)}{24N^4}`. Remainder `O(N^2\cdot x^{-4})=O_k(N^{-6})`. Positivity of the `N^{-2}` limit gives sharpness. `\square`

---

## 4. Theorem 3: exact 2D SU(2) tuned subleading asymptotics

**Theorem 3 (`PROVED`).** Let `\sigma,s>0` and let `\beta_N\to\infty` be the unique solution of the principal tuning `N^2[-\log(I_2(\beta_N)/I_1(\beta_N))]=\sigma`. Put `w_N=1/\beta_N` and `s_0=\sigma/N^2`.
1. `w_N=\frac23s_0-\frac29s_0^2+\frac19s_0^3+O(s_0^4)`, i.e. `\frac1{\beta_N}=\frac{2\sigma}{3N^2}-\frac{2\sigma^2}{9N^4}+\frac{\sigma^3}{9N^6}+O(N^{-8})`.
2. The `j=\frac12` level satisfies the exact identity `E_{1/2}^{(N,s)}=-2N^2s\log(I_2(\beta_N)/I_1(\beta_N))=2\sigma s` for every `N`.
3. For every `d=2j+1>=3` (`j>=1`), with `\Delta=d^2-1=4j(j+1)`,
   `E_j^{(N,s)}=-2N^2s\log\frac{I_d(\beta_N)}{I_1(\beta_N)}=\frac{2\sigma s}{3}(d^2-1)-\frac{2\sigma^3s(d^2-1)(d^2-4)}{81N^4}+O_d(N^{-6})`.
   Thus the `N^{-2}` correction vanishes identically for every level. The convergence exponent is **exactly 4** for every `d>=3` (the `N^{-4}` coefficient is nonzero), and `E_{1/2}^{(N,s)}` has no corrections at all.

**Proof.** From the same Bessel expansion as in Theorem 2, for `d>=2`,
`\log\frac{I_d(x)}{I_1(x)}=-\frac{\Delta}{2x}-\frac{\Delta}{4x^2}+\frac{\Delta(2d^2-11)}{48x^3}+O_d(x^{-4})`, `\Delta=d^2-1`.
(Indeed the `x^{-3}` coefficient difference is `[(4d^2-1)(4d^2-25)-3\cdot(-21)]/384=(d^2-1)(2d^2-11)/48`.) For `d=2` this is `-\frac{3}{2x}-\frac{3}{4x^2}-\frac{3}{16x^3}+O(x^{-4})`; setting it equal to `-s_0` and inverting `s_0=\frac32w+\frac34w^2+\frac{3}{16}w^3+O(w^4)` yields the stated `w_N` series (verified coefficient-by-coefficient by exact `Fraction` algebra in `checks.py` section S5). For general `d>=2`, substitute `w_N=1/\beta_N`:
`E_j^{(N,s)}/(2N^2s)=\Delta\bigl[\frac12w+\frac14w^2-\frac{2d^2-11}{48}w^3+O_d(w^4)\bigr]`.
Using the inverted series, the coefficient of `s_0^2` is `-\frac19+\frac19=0` identically, and the coefficient of `s_0^3` is `\frac1{18}-\frac{2}{27}-\frac{2d^2-11}{162}=-(d^2-4)/81`. Therefore
`E_j^{(N,s)}=2N^2s\Delta\bigl[\frac{s_0}{3}-\frac{d^2-4}{81}s_0^3+O(s_0^4)\bigr]=\frac{2\sigma s\Delta}{3}-\frac{2\sigma^3s\Delta(d^2-4)}{81N^4}+O_d(N^{-6})`.
For `d=2`, `\Delta=3` and the exact definition of the tuning gives (2); equivalently `d^2-4=0` kills the `N^{-4}` term (and all higher terms by the exact identity). `\square`

**Remark (seed check).** The seed report's table `E(1): 5.329234, 5.333088, 5.333318, 5.333332` and `E(3/2): 9.981626, 9.998898, 9.999932, 9.999996` at `N=4,8,16,32` matches our independent Decimal computation to better than `1.2\times10^{-6}`, and the `N^{-4}` scaled values converge to `-80/81=-0.987654...`, `-40/9=-4.444444...`, `-1008/81=-12.444444...` for `d=3,4,5` with residual ratios `1/4` per doubling (Table S5). Seed `\beta_4=24.494210` also matches.

---

## 5. Proposition 4: UV-tightness exponents, atom counting, and separators

Let `N(R):=\mu([0,R])` be the atom-counting function of the continuum limit spectrum for each exact critical benchmark.

**Proposition 4 (`PROVED`).**
1. **2D `Z_q`:** exactly `q-1` excited atoms total (one in each nonzero charge sector, none in the neutral sector); `N_{Z_q}(R)=q-1` for `R>=max_m E_m^\infty`; hence `N_{Z_q}(R)/\sqrt R\to0`, `h_+=0`, `t_U=0`.
2. **2D U(1):** `E_k=s\gamma k^2` with multiplicity `2` for each `k>=1`; `N_{U(1)}(R)=2\lfloor\sqrt{R/(s\gamma)}\rfloor` and `\lim_{R\to\infty}N_{U(1)}(R)/\sqrt R=2/\sqrt{s\gamma}`; `h_+=0`, `t_U=0`.
3. **2D SU(2):** `E_d=(2\sigma s/3)(d^2-1)` one atom per `d>=2`; `N_{SU(2)}(R)=\lfloor\sqrt{1+3R/(2\sigma s)}\rfloor-1` and `\lim_{R\to\infty}N_{SU(2)}(R)/\sqrt R=\sqrt{3/(2\sigma s)}`; `h_+=0`, `t_U=0`.

**Proof and scope.**
- `Z_q`: the limit has `q-1` atoms by Theorem 3 of earlier report (re-proved structurally in Theorem 1 above); bounded counting implies `h_+\le\lim R^{-1}\log(q-1)=0`. `(U)`/finite trace convergence at every `t>0` gives `t_U=\inf\{t>0:\sup_N L_N(t)<\infty\}=0` because the set contains all `t>0` (finite rank, bounded levels).
- U(1)/SU(2): the stated limit spectra are Theorem 5.1 of earlier report and section 5.1 of earlier report; for large `R` the counting functions are as displayed. `R^{-1}\log(C\sqrt R)\to0` gives `h_+\le0`, hence `h_+=0`; uniform trace boundedness at every `t>0` (Bessel ratio bounds, earlier report Theorem 5.1; earlier report section 4) gives `t_U=0`.
- **Separator.** For the UV-tail gauge counterexample family of earlier report (Theorems 4.1-4.2), `t_U=h_+=c\in(0,1)` and traces diverge for every `0<t<c`; for all exact critical Wilson-type benchmarks above, `t_U=h_+=0` and atom counting is finite (`Z_q`) or `\asymp\sqrt R` (`U(1)`, `SU(2)`). Thus `(t_U,h_+)` and the atom-counting exponent separate exact critical benchmark behavior from the UV-tail obstruction class. They do not decide the actual 4D SU(2) Wilson transfer: along the principal tuning `t_U`, `h_+`, `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E` all remain **`OPEN`**.

**Numerical consistency (Section S6 in `checks.log`).** Exact counts at square energies (`2k` at `R=k^2` for U(1)); `|N_{U(1)}(R)-2\sqrt{R/(s\gamma)}|\le2` and `|N_{SU(2)}(R)-\sqrt{3R/(2\sigma s)}|\le2` over `R=10^2,10^4,10^6`; finite-`N` U(1) counts at `N=16,32` differ from limit counts by at most `4` over `R=10,50,100`; `R^{-1}\log N(R)<0.01` at `R=10^6` for all three families.

---

## 6. Independent verification (`checks.py` -> `checks.log`)

Run from `the working archive report/`: `python3 checks.py > checks.log` (pure Python 3 stdlib: `math`, `cmath`, `fractions`, `decimal`; deterministic; reads no files; no network). Result: **`SUMMARY PASS=438 FAIL=0`**, `ALL CHECKS PASSED (438)`, 0.75 s user / 3.7 s wall.

- **S0 (constants):** exact `c=2^{-13}`; Decimal `\delta=e^c-1=0.00012207776338377108`, `a_*=\log(1/\delta)=9.010852311502157`; `\log2>c` and `\log2/c\approx5678.3`; pinning margins `(32/63)^8/64<c` and `((32/63)^{15/2})/64<c` via exact `Fraction` squares; `C_*D_*=3416/3425`; `\log(3425/3416)=0.0026311958...`; 2D SU(2) `X_\infty(1)=0.131211355967372` and `s_*=2.122598950805`; 2D U(1) `s_*=3.1151243141` residual `<1e-9`.
- **S1 (exact `Z_q` ratios):** `Fraction` verification at `z=1/5,7/100,3/17` of `q=2`: `(1-z)/(1+z)`; `q=3`: `(1-z)/(1+2z)`; `q=4`: `(1-z^2)/(1+z)^2=(1-z)/(1+z)`, `(1-2z+z^2)/(1+z)^2=((1-z)/(1+z))^2`, `m=3` equals `m=1`.
- **S2 (exact formal series):** `Fraction` power-series of `-2s/t\log((1-\sigma t)/(1+a\sigma t))` reproduces every coefficient in Theorem 1(a) for two independent rational `(\sigma,s)` pairs, including the vanishing `N^{-2}` coefficient for `q=2,4`.
- **S3 (Decimal `Z_q` energies):** `Decimal` trig (`prec=85`) and exact algebraic sums; checks closed forms `q=2,3,4` to `<1e-60` at `N=32,128`; checks `N^p(E-E^\infty)\to` the Theorem 1 coefficient for all `q=2..10`, all `m` at `N=128,256,512` (relative error `<3%`; at `N=512` representative values: `q=2: 1.333333` vs `4/3`; `q=3: -2.999977` vs `-3`; `q=4,m=2: 2.666667` vs `8/3`; `q=5,m=1: -3.614773` vs `-3.618034`; `q=6,m=3: 10.666621` vs `32/3`; `q=8,m=4: 10.666666` vs `32/3`; `q=10,m=5: 10.666667` vs `32/3`); empirical exponent `p_eff` between `N=128` and `N=256` lies in `[1.85,2.2]` for order-2 pairs and `[3.7,4.5]` for order-4 pairs; leading signs match. Reproduces the seed `N=128` max-error table (Section 2).
- **S4 (Decimal U(1)):** single-pass scaled Bessel series `e^{-\beta}I_k(\beta)` at `prec=85`; Bessel ratio bound `I_k/I_0\le e^{-k^2/(2(\beta+k))}` verified for `\beta\in\{0.5,1,2,5,10,20\}`, `k=1..4`; `N^2(E_k-E_k^\infty)\to s\gamma^2k^2/2` and `N^4(E_k-E_k^\infty-\frac{s\gamma^2k^2}{2N^2})\to s\gamma^3k^2(13-2k^2)/24` verified for `\gamma\in\{1,2,0.5\}`, `s\in\{1,0.5,2\}`, `k=1,2,3`, `N\in\{8,16,32,48\}` with monotone approach; seed `E_1` values at `N=8,16,32` reproduced to `<5\times10^{-7}`. Sample (`\gamma=s=1,E_1`): `N=16: 1.0019601561`, `N^2(E-1)=0.50179997`; `N=32: 1.0004887189`, `0.50044819`; `N=48: 1.0002171003`, `0.50019905`; `N^4` scaled: `0.46079262, 0.45894479, 0.45860482 \to 11/24=0.45833333...`.
- **S5 (Decimal SU(2)):** exact `Fraction` formal-series certificate of Theorem 3 coefficients for `d=2..6`; Decimal Newton solve of the tuning equation (derivative `A_k'=(A_{k-1}+A_{k+1})/2-A_k` for `A_k=e^{-\beta}I_k(\beta)`) with residual `<1e-55`; exact identity `E_{1/2}=2\sigma s` to `<1e-55` at `N=4,8,16,32`; `\beta_N` expansion limits checked (`N^4` and `N^6` terms); `N^4(E_j-E_j^\infty)` approaches `-80/81, -40/9, -1008/81` for `d=3,4,5` with residual ratios `1/4` per doubling (`N=32`: `-0.98861895, -4.44878132, -12.45657340`); seed `E(1),E(3/2)` table and `\beta_4=24.494210` reproduced.
- **S6 (counting/tightness):** all Proposition 4 numeric checks (see Section 5).

---

## 7. Ledger impact, erratum, and remaining OPEN items

| Ledger item | Change | Label | Scope |
|---|---|---|---|
| C02-L7 | Exact second-order asymptotics and sharp convergence orders for every `Z_q` level, 2D U(1), 2D SU(2); erratum replacing undefined `\delta_q`; exact atom-counting constants and `t_U=h_+=0` for all three critical benchmarks; UV-tail separator `(t_U,h_+)` | `PROVED` (exact algebra/analysis) + `NUMERICAL` tables | reduced models only; actual 4D SU(2) Wilson `(CTL)/(P)/(FV-LIM)/(RG-LIM)/(B_tun)/E` and `t_U/h_+` remain `OPEN` |
| C02-L1 | Exact finite-`N` convergence rates/constants for exact benchmark levels (input for quantitative error control; no actual-Wilson claim) | `PROVED`/`NUMERICAL` | benchmarks only |
| C02-L6 | Exact subleading error constants usable in certified single-time bounds for benchmarks; no threshold decision for actual Wilson | `PROVED` | benchmarks only |
| Seed erratum | earlier report Theorem 3 `\delta_q=\min_{g>1}(a_g/a_1-1/2?)` is ill-defined; literal reading gives false `O(N^{-1})`; replaced by Theorem 1 | erratum accepted by proof + exact checks | seed theorem repair |

**What remains OPEN (unchanged).** Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, `t_U`, `h_+`, and the mass gap. None of the constants above transfers to actual 4D Wilson: the reduced-model exponents differ across models (`N^{-2}` versus `N^{-4}` versus unknown for 4D) and are not universal; they are separators and benchmarks.

**Credits (no new external data).** Internal lineage: earlier report (`CONTINUUM_HAM`), earlier report (`CTL_LIMIT`), earlier report (`CTL_RG`), earlier report/033/035/036/039, earlier report (Z_q theorem, 2D SU(2) table, tightness propagation), earlier report (U(1) theta benchmark, Bessel bounds, `t_U`/`h_+` theorems, UV-tail counterexamples), earlier report (floor/errata), earlier report (T1-T5, grid bounds), earlier report (Theorem AP, consumer constants). Standard external mathematics used only as textbook asymptotics: Olver/DLMF large-argument expansion of `I_\nu` (no unlicensed material copied; no new external source). All calculations are reproducible pure stdlib.

**Reproducibility.** From `the working archive report/`: `python3 checks.py > checks.log` produces `SUMMARY PASS=438 FAIL=0`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
