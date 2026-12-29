# Lean 4 algebraic core for the tuned-box transfer and trace campaign (report results)

## Scope and headline

This note packages a self-contained Lean 4 kernel-checked rational/algebraic core (`import Init` only, no Mathlib, no `sorry`, no `axiom`, no `native_decide`) plus a 51-check pure-stdlib exact-rational/outward-interval certificate for the new report algebraic results on tuned-box Wilson transfer/trace.

**Labels.** **PROVED (Lean 4 kernel; 29 audited theorems, standard axioms only)** for the finite rational/algebraic statements below; **CERTIFIED COMPUTATION (51 PASS / 0 FAIL)** for outward-interval Bessel/slice/consumer constant bridges; **OPEN** for the actual 4D SU(2) Wilson tuned-box criterion `X_N(s)<=1/8192` at a moving tuned box `(B_tun)`, `(FL_princ)`, `(P)`, Smith `E`, `(H2)`, and mass gap. No finite-slice, diagonal-class, block-class, or conditional statement is presented as an actual 4D Wilson proof.

## 1. Exact two-sided compression constant algebra

For `A=4-s^2`, `w^2=s^2+rho^2 A`, `t w=s`, `rho(1+mu)=1-mu`, `A y=2(1+t)`, the Lean file proves:

- angle-extremum square identity `(A^2+4B^2)(c^2+s^2)-(-Ac+2Bs)^2=(2Bc+As)^2` and its `c^2+s^2=1` corollary `(-Ac+2Bs)^2 <= A^2+4B^2`;
- critical-point root identities `A w^2 (2(1±s/w)/A)^2-4w^2(2(1±s/w)/A)+4rho^2=0` and discriminant identity `(4w^2)^2-4(Aw^2)(4rho^2)=16w^2s^2`;
- critical-value identity `(1+rho)A * (mu s^2 y+(1-mu)/2*(s^2y+2rho t)) = 2s(s+w)` and its division form `E(tau_+)=2s(s+w)/((1+rho)A)`;
- boundary identity `C=s^2` at `rho=s^2/(2-s^2)`, `w=2s/(2-s^2)`, and `mu=0` identity `2s(s+2)/((1+1)(4-s^2))=s/(2-s)`;
- comparison identity `(1+(1-q)^2+q(1-q)t^2)^2-(2-q)^2(q^2+t^2(1-q^2))=(1-t^2)(1-q)^2(4-q^2t^2)` and positivity corollary `1+(1-q)^2+q(1-q)t^2-(2-q)z>0` for `0<q<1`, `0<t<1`, `z>=0`, `z^2=q^2+t^2(1-q^2)` (exact algebraic heart of strict `C<Phi` in the interior branch).

The outward-interval checker verifies the identities on rational samples, `C<Phi` on interior rational pairs, boundary equality, and for the `(1,1,1)` slice at `(beta,N)=(1,4)` and `(2,4)` certifies `U_exact<U_39<delta_sharp` matching printed values `0.0915488656844<0.0916614638446<0.0917749179453` and `26.1630265177<26.1631030902<26.1631821712`.

## 2. Two-sided fixed-slice ceiling and factor audit

The Lean file proves the finite diagonal two-sided bound `m k0 sumD(rest) <= M sumKD(rest)` for diagonal pairs with `0<m<=k_i<=M`, `0<k0<=M`, `0<=d_i`, and its ratio form `1+(m/M)((d0+sumD rest)/d0-1) <= (k0 d0+sumKD rest)/(k0 d0)`; the exact sharpness witness `1+(1/3)(7/4-1)=(3+1/2+1/4)/3=5/4` and equality family `k0=M`, `k_i=m`; the rational step `23/8192 < 2815/10^6-(2815/10^6)^2/2`; and the integer factor-audit inequalities `128*32^7>63^7` (`R=14` ceiling `u^7/64>c`), `16384*32^15<63^15` (`R=15` minimal `<c`), `32^8*128<63^8` (`R=16` ceiling `2^34/63^8<c`), with exponent ordering `14/2=7 < 15/2 < 8 < 17/2`.

The exact-rational/interval checker independently certifies Bessel boxes `c0(1) in (113/100,114/100)`, `c1(1) in (271/1000,272/1000)`, `c2(1) in (443/10000,444/10000)`; `r=c1/c0 in (0.24019,0.24020)`; `Q=1+3r+6r^2+5r^3 in (2.13602683409403,2.13602683409405)`; `e^-6 in (0.00247875,0.00247876)`; `x=e^-6(Q-1)>2815/10^6`; `X_1>=x_lo-x_lo^2/2>0.00281196425972>23/8192>1/8192`; `delta in (1.22077763383770e-4,1.22077763383772e-4)`; `a_* in (9.010852311502156,9.010852311502158)`; and `q32=u^16/64<delta/e`. The general non-diagonal Weyl/min-max step and the analytic `log` monotonicity are named analytic gaps, not formalized in `Init`-only Lean.

## 3. Block-class counterexample core and consumer constants

The Lean file defines rational proxies `c0p=113/100`, `c1p=271/1000`, `c2p=443/10000`, `dmin=c1p^3`, proves `c1p^3 < c2p c0p^2`, and checks an explicit 18-state weight list (one `c0p^3`, three `c0p^2 c1p`, six `c0p c1p^2`, five `c1p^3`, three `c2p c0p^2`): length 18, all weights `>=dmin` and positive, `dmin` attained. With `K_i=3 dmin/d_i`, it proves `0<K_i<=3`, `K_i d_i=3dmin` for all 18 states, and `sumKD/(3dmin)=18>15=dim H_1`. This is the finite algebraic core of the counterexample showing the retracted exact block-class supremum `log dim H_1` is exceeded (`X_T=log18>log15`, analytic log monotonicity checked in Python). The checker bridges the rational surrogate to actual Bessel values by certifying `c_2 c_0^2 > c_1^3` via the boxes above (lower `0.0566456 >` upper `0.0200118`).

Consumer constants: Lean proves `(1708/25)(2/137)=3416/3425<1`, `(25/1708)(3416/3425)^(2^11)<1/8192`, and `(25/1708)(3416/3425)^(2^10)>1/8192` via explicit outward-rounding rational chains. Python independently verifies exact values `delta_11^max=6.686121378e-5<c` and `delta_10^max=9.892662648e-4>c` matching printed decimals; `Phi_*(271157/1e8)<2/137<Phi_*(271158/1e8)`; `Phi_*(c)=2.794252352322495e-5<2/137`; `q_c=C_*Phi_*(c)<1` with `log(1/q_c) in (6.26,6.27)`; `u^(13/5)/64<271157/1e8` (`R=26/5` works) and `u^(5/2)/64>271158/1e8` (`R=5` fails); `512c=1/16>2/137`. All Wilson-side consumer implications remain PROVED-CONDITIONAL/OPEN.

## 4. Audit and reproduction

- The Lean source imports only `Init` and has 46 theorem declarations (29 main audited theorems plus helpers). `#print axioms` reports `[propext, Classical.choice, Quot.sound]` for the 26 arithmetic theorems and no axioms for the three Nat `decide` factor inequalities; comment-stripped source has no `sorry`/`admit`/`native_decide`/`axiom`/`extern`/`implemented_by`.
- `checks.py` is pure Python 3 standard library (exact `Fraction`/outward intervals with positive-series Bessel/exp and atanh-series log), deterministic, and returns `SUMMARY 51 PASS / 0 FAIL`.
- No constant conflict was found with the source report reports; the only precision note is that a displayed chain with `=` between decimal renderings is read as strict `X_1>x-x^2/2>0.00281196425972>23c>c`.

Remaining OPEN: actual 4D SU(2) Wilson `X_N(s)<=1/8192` at a moving tuned box, `(B_tun)`, `(FL_princ)`, `(P)`, Smith `E`, `(H2)`, mass gap; general non-diagonal Weyl step; operator/multiplication sharpness; infinite-state strengthened witness; symmetry-block/quadrature tail certificates.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
