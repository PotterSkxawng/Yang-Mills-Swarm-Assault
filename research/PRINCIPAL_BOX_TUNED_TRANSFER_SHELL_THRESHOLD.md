# Principal-box tuned transfer threshold: exact quantifiers, integer-valued shell majorants, and continuum reduction

## Summary

For the 4D SU(2) Wilson transfer operator on principal boxes, this note states the tuned-box threshold `X_N(s)<=1/8192` with exact quantifiers and uniformity, corrects the sharp Laplace-Stieltjes shell-majorant theorem to its integer-valued (staircase) form, strengthens the fixed-profile shell obstruction to a no-finite-valued-uniform-majorant theorem, proves saturation of the master multiplicity inequality, and reduces the principal-box criterion to a continuum spectral limit `(P_s)` with explicit gap/counting thresholds. Actual 4D SU(2) Wilson principal-box threshold remains open; all exact theorems are finite-box/abstract algebra or conditional on `(P_s)`.

## 1. Exact target statement and quantifiers

Let `c=1/8192`, `delta=e^c-1=1.220777633837710765...e-4`, `a_*=log(1/delta)=9.010852311502157306...`, `c_1=11/(3pi^2)`, and `ell(beta)=beta/c_1-(51/121)log(1+beta/4)`. For fixed `h`, the asymptotic-freedom tuning class consists of sequences `beta_N->infinity` with `ell(beta_N)=log N+C(h)+o(1)`.

For fixed `s>0`, set `T_N=floor(Ns)`, `s_N=T_N/N->s`, spatial torus side `2T_N`, and let `R_{N,s}` be the normalized positive trace-class Wilson transfer operator with eigenvalues `1=r_0>=r_1>=...>=0`. Then
`X_N(s)=log Tr R_{N,s}^{T_N}=log(1+theta_N)`, `theta_N=sum_{j>=1} r_j^{T_N}`, `q_{T,N}=-T_N log r_1`, `M_{eff,N}=sum_{j>=1}(r_j/r_1)^{T_N}`, and
`X_N(s)<=c <=> theta_N<=delta <=> q_{T,N}-log M_{eff,N}>=a_*`.

The pinned tuned-box assertion is: for every tuning sequence there exist `s>0` and `N_0` with `X_N(s)<=c` for all `N>=N_0`. The moving-box form allows, for each `N`, an integer `T_0<=N t_0`; the two forms are equivalent up to a fixed rescaling (`T_0=15t_0` suffices via the quoted comparison inequality). Because shifting `C(h)` rescales the admissible physical scale `s`, the quantifier is `forall tuning exists s(tuning)`, uniform over `N` at fixed tuning. The exact negation of the pinned assertion is: for every tuning, every `s>0` and every `N_0`, there exists `N>=N_0` with `X_N(s)>c`. A ceiling sequence at one fixed `s` is strictly weaker than refuting the tuned-box assertion; refutation requires failure at every `s>0`. At an exact threshold boundary `X_cont(s)=c`, floor and ceiling conventions give opposite verdicts, so strict margins or explicit floors are required.

## 2. Integer-valued staircase shell majorant (corrected)

Let `G(u)=#{j>=1: -log(r_j/r_1) N <= u}` be the excited-state counting function (`u_j=-N log(r_j/r_1)`), integer-valued, nondecreasing, right-continuous, `G(0)=0`. With `s_N=T/N`, `m_1=G(0)` multiplicity of `r_1`, and `M_eff=sum_{j>=1}(r_j/r_1)^T`, energy-shell duality gives exactly `M_eff = m_1 + s_N int_0^infinity e^{-s_N u} G(u) du`.

For any nondecreasing right-continuous `H:(0,infinity)->[0,infinity)` with the required integrability,
`sup{ M_eff : G<=H } = m_1 + s_N int_0^infinity e^{-s_N u} floor(H(u)) du`,
not the continuous integral `m_1+s_N int e^{-s_N u}H du`. The supremum is attained by `G=floor(H)` iff `H(0+)<1`, and is approached but not attained when `H(0+)>=1`. The exact deficit is `Delta(H)=s_N int e^{-s_N u}{H(u)}du in [0,1)`. For example `H(u)=u/(2(1+u))` satisfies `0<H<1/2`, so `G<=H` forces `G=0` and `M_eff=m_1`, while the continuous integral is positive; hence the continuous-`H` sharpness clause fails for real-valued `H`.

For polynomial majorants `G(u)<=C+A u^p`, the exact supremum is `m_1+C+A Gamma(p+1)s_N^{-p}-Delta_{p,A,C}` with `Delta in (0,1)`; it is attained for `C=0` by atoms `u_j=(j/A)^{1/p}` (and for `C<1` generally), approached for `C>=1`. The exponential analogue `C+A(e^{gamma u}-1)` loses an analogous `Delta^{(e)} in (0,1)`. At `p=1,A=1000,C=0,m_1=1,s=1`, `M_eff=1+1/(e^{1/1000}-1)=1000.500083333...` (deficit `0.499916666...`), and ratios `M_eff/(1+A)` at `A=10,100,1000` are `0.955303,0.995058,0.999501`.

## 3. Strengthened shell obstruction and exact tail criterion

For the abstract uniform-pass sequence with `T_M=N_M=M`, `r_1=1/2` simple, and `R_M=2^{floor(M/2)}` extra eigenvalues `(1/2)(1-1/M^2)`, one has `theta_M=2^{-M}(1+R_M(1-1/M^2)^M)`, `q_T=M log 2`, and a jump of `G_M` of size `R_M` at `u_M=-M log(1-1/M^2) in (0,1/(M-1))`. At `M=32,40,48,64`, `theta_M=1.479e-5,9.301e-7,5.838e-8,2.292e-10<delta` and `d_B=11.12,13.89,16.66,22.20`. Since `u_M->0` and `R_M->infinity`, `sup_M G_M(u)=+infinity` at every `u>0`. Hence no finite-valued shell majorant of any growth can dominate this sequence; the obstruction is pointwise finiteness/uniformity, not polynomial/exponential growth. Conversely, on any tail the pointwise supremum `H^*(u)=sup_{N>=N_0}G_N(u)`, when finite and integrable, is the minimal uniform majorant, and the staircase bound gives an exact necessary-and-sufficient tail criterion for the shell method.

## 4. Saturation of the master multiplicity inequality

For every `rho>0` there is an abstract uniform-pass sequence with `q_T->infinity` and `M_eff/(delta e^{q_T}) -> e^{-rho}`: take `r_1=1/2`, `R_M=floor(delta e^{-rho}2^M)-1` extra eigenvalues `(1/2)(1-1/M^2)`. Then `d_B->a_*+rho` and `M_eff/(delta 2^M)->e^{-rho}`. Thus no universal factor `e^{-rho}` improvement of `M_eff<=delta e^{q_T}` exists; exceeding it requires genuine Wilson-specific multiplicity information. At `M=240,rho=1/2`, `d_B-a_*=0.5041667` and the ratio is `0.6040087` versus `e^{-1/2}=0.6065307`.

## 5. Principal-box continuum threshold, quantitative closure, separator, floors

Define `(P_s)`: there is a positive self-adjoint operator `H^{(s)}` with compact resolvent (spectrum `0=E_0<=E_1<=...->infinity`, finite multiplicities) and a labeling such that `E_j^{(N,s)}=-N log r_j(N,s)->E_j(s)` for every fixed `j`, with uniform tail tightness `lim_K limsup_N sum_{j>K} e^{-s_N E_j^{(N,s)}}=0`. Then `X_N(s)->X_cont(s)=log(1+sum_{j>=1}e^{-sE_j(s)})`. This `(P_s)` is open for actual Wilson.

Conditional on `(P_s)` for all `s`: if `X_cont(s)<c` for some `s`, then the tuned-box assertion holds at that pinned `s`; if `X_cont(s)>c` for all `s`, the moving-box assertion is false (using the quoted rescaling comparison). If `N_s(E):=#{j>=1:E_j(s)<=E}<=C(E/m)^p` uniformly for `s>=s_0`, then `sum_{j>=1}e^{-sE_j(s)}<=C Gamma(p+1)(s m)^{-p}`, so any `s>=s_0` with this bound `<delta` gives `X_cont(s)<c` and the tuned-box assertion. With `C=1,m=1`, exact sufficient thresholds are `s=8192` (`p=1`), `s=128` (`p=2`), `s=37` (`p=3`); `s=8191,127,36` fail the bound. With exponential counting `N_s(E)=0` for `E<m` and `N_s(E)<=C e^{qE}` for `E>=m`, the bound is `C s e^{-(s-q)m}/(s-q)`; for `C=1,q=1,m=1`, `s=11` gives `4.994e-5<delta` while `s=10` gives `1.371e-4>delta`.

A two-level abstract separator `R_N=diag(1,e^{-a_N/N})` shows fixed-time trace limits cannot decide the tuned-box threshold: for every fixed `t`, `Tr R_N^t=1+e^{-a_N t/N}->2` both for `a_N=1/log(e+N)` (which gives `theta_N(s)->1` and `X_N(s)->log2>c` for every `s>0`, failing the criterion) and for `a_N=20` (which gives `theta_N=e^{-20}<delta` at `s=1`, passing). For `a_N=log N`, `theta_N(s)->0` for every `s>0`. At the exact boundary `a s_0=a_*` with `a=9`, the floor convention gives `X_N(s_0)>c` while the ceiling convention gives `X_N(s_0)<=c` (`9*1001/1000<a_*<9*1002/1000`).

## 6. Scope and verification

All statements in §§2-5 are exact finite-box/abstract positive-transfer results or conditional on `(P_s)`; none is an unconditional actual 4D SU(2) Wilson theorem. The actual-Wilson tuned/principal-box threshold, the uniform shell majorant lemma, Smith `E`, and the mass gap remain open. Deterministic pure-standard-library checks (69 PASS / 0 FAIL, exit 0) verify constants, the staircase theorem, the counterexample, the obstruction sequence values, saturation, threshold arithmetic, the separator, boundary floors, and tampering controls.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
