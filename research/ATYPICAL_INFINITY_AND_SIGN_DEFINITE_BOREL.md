# Atypical values at infinity on legal Wilson tori, U(1) cube non-tameness, and sign-definite finite-support `t=2` Borel logs

**Theme:** exact series / Borel analytic structure / legal-torus singularities
**Labels:** `PROVED`, `COUNTEREXAMPLE`, `OPEN`. All results below are finite-lattice exact algebra, pushforward geometry, or formal Bessel series. No actual 4D SU(2) Wilson existence, `(H2)`, or mass-gap theorem is claimed; those remain `OPEN`.

## 0. Summary

1. **Every complex action value is atypical at infinity on every SU(2) Wilson torus `L>=2` (hence every legal `L>=8` torus), gauge-invariantly (`PROVED`).** For each `a in C`, an explicit diagonal `SL(2,C)` link family has `A(U(t))=a` identically and an unbounded gauge-invariant Wilson loop `2cosh(Lt)->infinity`. This settles the legal-torus "atypical values at infinity / pinch at `2`" question affirmatively for all of `C`: complex-saddle/atypical-value enumeration alone cannot exclude `t=2`.
2. **U(1) 3-cube constraint toy: every `a in C` is atypical at infinity (`PROVED` / `COUNTEREXAMPLE` to finite-critical-value-only reasoning).** The finite complex critical set is `{0,3,4,6+-2sqrt2,8,9,12}` (no `2`), yet an explicit escaping angle sequence realizes every `a in C`, including `2`.
3. **Sign-definite `t=2` logarithmic Borel coefficients (`PROVED` formal algebra).** Every nonconstant monomial in normalized Bessel ratios `R_j=S_{2j+1}/S_1` has strictly negative first nonzero `t=2` log coefficient: `-2/pi` per half-integer-spin factor, or `-8j(j+1)/pi` per integer-spin factor when all spins are integer. Hence every finite nonconstant polynomial in the `R_j` with nonnegative coefficients has a genuine `t=2` logarithmic branch with negative first coefficient; no leading-log cancellation occurs among positive graph amplitudes.
4. `checks.py` -> `checks.log`: **68 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic.

## 1. Theorem 1 - all complex values are atypical at infinity on legal SU(2) Wilson tori

Let `T_L=(Z/LZ)^4`, `L>=2`, link fields `U_mu(x) in SL(2,C)`, and Wilson action
`A(U)=sum_p (1 - (1/2) tr U_p)`, `U_p=U_mu(x) U_nu(x+mu) U_mu(x+nu)^(-1) U_nu(x)^(-1)`.
Fix `a in C` and choose `lambda in C*` with `lambda+lambda^(-1)=2-a/3` (nonzero roots exist since the product is `1`). Let `x_0=0`, set
`U_0(x)=diag(e^t,e^{-t})` for all `x`; `U_1(x_0)=diag(lambda,lambda^(-1))`; all other links `I`.
All links are diagonal and commute. Exactly six plaquettes contain the defect link `(x_0,1)` (two in each plane `(0,1),(1,2),(1,3)`), each with trace `lambda+lambda^(-1)`; every other plaquette has holonomy `I`. Hence
`A(U(t))=6(1 - (1/2)(lambda+lambda^(-1)))=6(1-(1/2)(2-a/3))=a`.
The direction-0 Wilson loop has gauge-invariant trace `tr(U_0^L)=e^{Lt}+e^{-Lt}=2cosh(Lt)->infinity`. Thus the gauge orbits escape every compact subset of `SL(2,C)^E/gauge` with constant action `a`.

**Theorem 1 (`PROVED`).** On every `T_L`, `L>=2` (including every legal `L>=8` torus), the set of atypical values at infinity of the complexified SU(2) Wilson action on the gauge quotient is all of `C`. For `a=2`, `lambda=e^{i theta}` with `cos theta=2/3` (equivalently `(2+i sqrt5)/3`) gives an `SU(2)` defect and action exactly `2` at `t=0`; complexifying the flat background holonomy produces the escaping action-2 family. Exact rational/quadratic checks are in `checks.py` section A (plaquette enumeration `L=2,3,4`, `Q(sqrt(-5))` arithmetic for `lambda+lambda^(-1)=4/3`, Wilson-trace growth on `L=8`).

**Scope.** This concerns the noncompact complexification `SL(2,C)^E/gauge`, not the compact unitary integration cycle. It does not produce a physical positive-ray Borel singularity at `t=2` (a complex/atypical value at infinity is not unitary-slice Stokes data). It is a no-go for excluding `t=2` by finite complex critical-value/atypical-value enumeration: legal-torus `t=2` cancellation must be proved on the unitary slice/thimbles or after a proper compactification.

## 2. Theorem 2 - U(1) 3-cube toy: all complex values atypical at infinity

For angles `phi_1,...,phi_6 in C/2piZ` with `sum phi_i=0 mod 2pi` and `A=sum(1-cos phi_i)`, the finite complex critical set is `V_cube={0,3,4,6-2sqrt2,6+2sqrt2,8,9,12}` (`2 notin V_cube`).

**Theorem 2 (`PROVED`).** For every `a in C`, choose `x in C`, `y in C` with `cos y=(6-a)/2`, and set
`(phi_1,...,phi_6)=(x+it, pi-x-it, y, -y, 0, pi)`.
Then `sum phi_i=2pi`, `cos(x+it)+cos(pi-x-it)=0`, and `A=6-2cos y=a`, while `|phi_1|,|phi_2|->infinity` as `t->infinity`. In particular `a=2` (`cos y=2`, `y=+-i arcosh 2`) is atypical at infinity even though `2 notin V_cube`. So the finite critical-value audit of the noncompact complexified constraint torus has no global Borel consequence (`COUNTEREXAMPLE` to finite-critical-value-only exclusion).

## 3. Theorem 3 - sign-definite `t=2` log coefficients for positive finite-support expansions

With `z=1/beta`, `S_nu(z)=sum b_k^(nu) z^k`, `b_k^(nu)=(nu+1/2)_k(1/2-nu)_k/(k! 2^k)`, `B S_nu(t)={}_2F_1(nu+1/2,1/2-nu;1;t/2)`. Let `u=1-t/2`, `B f(t)=sum_{N>=0} A_N(f) u^N log u + analytic`, and `R_j=S_{2j+1}/S_1` (`j in (1/2)Z_{>=0}`, `R_0=1`). Then
`A_n(S_nu)=C_nu (nu+1/2)_n(1/2-nu)_n/(n!)^2`, `C_nu=(-1)^{nu+1}/pi`.

**Lemma (`PROVED`).** (i) `A_0(R_j)=-2/pi` for half-integer `j`, and `0` for integer `j`. (ii) For integer `j>=1`, `A_1(R_j)=-8j(j+1)/pi`. (iii) For normalized formal series `f,g`, `A_0(fg)=A_0(f)+A_0(g)`; if `A_0(f)=A_0(g)=0` then `A_1(fg)=A_1(f)+A_1(g)`.

*Proof.* (i) is the difference of hypergeometric constants `C_{2j+1}-C_1`. (ii) From the Borel product rule, with `S_{2j+1}=R_j S_1`, `A_1(S_{2j+1})=A_1(R_j)+A_1(S_1)+2 A_0(S_1) [z]R_j`; here `A_0(S_1)=1/pi`, `[z]R_j=-2j(j+1)`, and for odd `2j+1`, `A_1(S_{2j+1})-A_1(S_1)=(1-(2j+1)^2)/pi=-4j(j+1)/pi`, giving `-8j(j+1)/pi`. (iii) is the order-0,1 specialization of the Borel convolution product rule. ∎

**Theorem 3 (`PROVED`).** For any nonconstant monomial `M=prod_{j>0} R_j^{m_j}`: if some `m_j>0` has half-integer `j`, then `A_0(M)=-(2/pi) sum_{half} m_j<0`; otherwise all `j` are integers and `A_0(M)=0`, `A_1(M)=-(8/pi) sum m_j j(j+1)<0`. Hence every nonconstant monomial has strictly negative first nonzero `t=2` log coefficient, and every finite nonconstant polynomial `P=sum c_M M` with `c_M>=0` has a genuine `t=2` logarithmic branch with strictly negative first coefficient. In particular positive all-fundamental graph polynomials `sum c_A R_{1/2}^A` with `c_A>0` cannot cancel their leading `t=2` log.

Signed combinations can cancel finitely many orders (for example `5R_{1/2}-6R_{3/2}+R_{5/2}` cancels `A_0,A_1` but has nonzero `A_2,A_3`), so positivity is load-bearing. The theorem concerns finite-support formal Bessel algebra and does not decide the nonuniform full all-area/all-spin resummation.

## 4. Constants audited

Exact `Fraction` checks: `beta^16 = -4103867/11415217766400 + 161/2717908992 = -3427667/11415217766400`; area-16 amplitude sum `7160/32768+3136/8192+6272/2048=15007/4096`; area-16 `C_log` numerator `2*16*240112=7683584`; cumulative bulk numerator `-8350288`, adding mixed cost-16 `-22272` gives `-8372560` (over `pi`); `c_*=3pi^2/11=2.6917102912>2`; `2 notin V_cube`. No `beta^18`/area-18 coefficient is claimed.

## 5. Consequences for legal-torus `t=2` and H2

- Legal-torus finite critical value `A_C=2` for non-`{0,pi}` real/complex configurations: `OPEN`.
- **Atypical values at infinity at `2`: `PROVED` yes; all of `C` is atypical on every `L>=2` torus** (and for the U(1) cube toy).
- Physical unitary-slice real critical value/Stokes weight at `2`: `OPEN` (the exact action-2 real saddle lives on non-legal `(2,2,1,1)`; its legal replicated lift has action `>=128`).
- Legal-torus H2 Borel `t=2` cancellation/persistence remains `OPEN` and conditional on zero-mode separation, real-slice/no-other-singularity, and uniform Stokes/all-`f` bounds.
- **No-go:** because atypical values at infinity equal `C` on legal tori, any proof of `t=2` cancellation must control the real/unitary physical slice or a proper compactification, not merely finite complex critical values. Nothing here closes or refutes actual 4D SU(2) Wilson `(H2)` or the mass gap.

## 6. Reproduction

`checks.py` -> `checks.log`: 68 PASS / 0 FAIL; run `python3 checks.py` in this report's working directory. All arithmetic is pure-stdlib exact `Fraction`/`Q(sqrt(-5))` plus deterministic complex checks of the explicit U(1) identities. Prior report work on legal-torus channel exclusions, the U(1) cube finite critical set, exact Bessel log-coefficient tables, and `beta^16`/area-16/`C_log` data is used as credited internal context; no external theorem is a premise and no unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
