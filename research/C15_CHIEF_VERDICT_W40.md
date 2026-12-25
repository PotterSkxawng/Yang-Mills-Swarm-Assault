# Dilation defect, (UPT), (CB0)/(CB1), and positive towers: scope-tagged verdict and report advances

## Summary

This note states the scope-tagged verdict on the dilation-defect route to the fixed-box seed bound `E`, and records three new abstract/conditional results: a certified sharp direct-`E` cutoff for the repaired polymer-tail bridge, an exact Gaussian-model separator showing that all positive-exponent residual bounds do not imply the bounded-response bound, and a log-defect-to-`E` bridge with sharp CB1 margin allocation and a two-wall consumer graph.

**Scope.** Every decided statement below is exact operator/sequence algebra, exact finite-group algebra, conditional consumer algebra, or an explicit Gaussian test model. No actual 4D SU(2) Wilson bound `(R_p)` (`p<4`), log-defect bound `(L_b^D)` (`b>1`), `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, seed `E`, H2 input, mass gap, or Clay claim is proved or refuted; all actual-Wilson targets remain open. No breakthrough claim is made is made.

## 1. Baseline operator core and obstructions

On a dyadic ray `S_j=q^j S_0`, the dilation-defect operator is `(T_q rho)_j=q^4 rho_j-rho_{j+1}`. With defect envelope `|delta_j|<=C eps_j S_j^4`, the canonical solution obeys `|rho_j|/S_j^4 <= (C/q^4) H(eps)`, where `H(eps)=sup_j sum_{m>=0} eps_{j+m}`; on a finite horizon `J` the sharp factor is `(J+1)/q^4`. Power weights give exact forward/inverse constants `16+2^p` and `1/(16-2^p)` for `q=2` (`17,18,20,24` and `1/15,1/14,1/12,1/8`); log weights have threshold `b>1` with exact norm `zeta(b)/q^4`. The weighted-ray map `T f=16 f_j-f_{j+1}` is classified four ways: bijective iff `K(w)<inf`; the other branches are injective non-surjective, surjective non-injective (`sup_j P_j/a_j<inf`), and neither. The cross-weight norm is `q^-4 zeta(b)` iff `b>=a+1` and infinity otherwise.

Consequences in the abstract class:

- Pointwise defect saving at `p=4` is insufficient: the positive non-uniformity tower `S_K=3^K`, `J_K=K+1`, `eps=1/(K+2)` has defect ratio `1/(K+2)->0` everywhere and residual ratio exactly `1/16` at every critical side, violating every `(R_p)` with `p<4` and every log-improved bound. The exact defect criterion is dyadic summability `H(eps)<inf`.
- The literal chain `(UPT)=>(R_0)=>E` fails at the second arrow: `Z_r(S)=exp(c)` with any `c>2/2055` has zero residual and all `(R_p)` with `C_p=0`, yet `D=15c>2/137` fails `E`. The repaired arrows are `(UPT)=>(R_0)` and `(UPT)=>E` separately, conditional on `(UPT)`.
- Positive coexistence towers (`S_K=3^K`, response `R=1-log cosh1=0.566219...`) defeat every power weight and every uniformly decaying weight, but not every admissible weight: `w(2^j3^k)=3^{4k}8^j` has `K(w)=1/8` and tower ratio exactly 1. The endpoint tower `S_s=3^{s^2}`, `x_s=3^{-s}` shows `cap_{p>0}(R_p)` does not imply `(R_0)`. The sharp two-state `(R_4^D)` constant is `C_D^*=11.3249103441...` (numerical bracket), not 32.
- Finite-box `(CB0)` never implies `(R_0)` (prime-coordinate family: zero defect on any prescribed finite box list but unit defect at a prime-coordinate side). `(CB1)` requires a summed budget below the sharp `psi`-form threshold `theta+C<=g(x)=2x-eps_c`, `x=1/8192`, `eps_c=log(1+(e^x-1)^2)=1.4902980201734588...e-8`; the non-sharp threshold `1/4097` has exact slack `g(x)-1/4097=1/(4096*4097)-eps_c=4.46871162...e-8`, while the displayed symmetric `X`-form budget `<1/4097` alone is insufficient. The restricted-flat cyclic phase boundary is exact: `1027<q<1028` for `q=1/(e^{2/2055}-1)`, `D(1027)=15 log(1028/1027)>2/137>D(1028)=15 log(1029/1028)`.

## 2. Certified sharp direct-`E` cutoff

In the abstract positive-partition class with the Kotecky-Preiss envelope `|G_M|<=K(a,theta) M^4 e^{-aM/4}`, the finite-size defect bound is
`|D_N| <= 16 K M^4 e^{-aM/4} + K(2M)^4 e^{-a(2M)/4} = 4096 lambda psi(x)`,
where `lambda=K(a,theta)/a^4`, `x=aM/4`, and `psi(x)=x^4 e^{-x}(1+e^{-x})`. The finite-size coefficient `16(1+e^{-x})` satisfies `16(1+e^{-x})<=17` iff `x>=4 ln 2`; at `x=1/2` it lies in `(25.7,25.8)`, refuting a uniform constant 17.

`psi` has a unique global maximizer `x_m in (3.92395,3.92396)` with `psi_max in [4.777967872499139,4.778016578369050]`. Put `lambda_c=1/(280576 psi_max) in [7.45936448078e-7,7.45944052040e-7]` and `lambda_4=1/(280576 psi(4)) in [7.46457402628e-7,7.46457402628e-7]`. For `lambda>lambda_4`, let `x_E(lambda)` be the unique root in `[4,inf)` of
`psi(x)=1/(280576 lambda)`, `280576=137*2048`.
Then `|D_N|<=2/137` holds whenever `x_N>=x_E(lambda)`, with integer cutoff `K_0=max(N_0, ceil((1/ln L) ln(4 x_E(lambda)/(a l0))))`. This is exact/optimal for the inherited envelope: the positive canonical finite-support family with `F_N=0`, `G_N(M_N)=+K M_N^4 e^{-aM_N/4}`, `G_N(2M_N)=-K(2M_N)^4 e^{-a(2M_N)/4}` attains `4096 lambda psi(x_N)` and violates `E` for `4<=x_N<x_E(lambda)`. If `lambda<=lambda_c` the envelope bound holds for all `x>0` with no cutoff; if `lambda_c<lambda<lambda_4` the larger root lies in `(x_m,4)`. The exact response supremum is `sup_{M>=2} M^4 e^{-aM/4}=(16/a)^4 e^{-4}` for `0<a<=8` and `16 e^{-a/2}` for `a>=8`.

Certified rational-interval calculations verify 12 root brackets, the critical-window certificates, the response supremum, and the oracle-split separations (28 certificates; 44 corruption mutations rejected). At `lambda=1`, `x_E(1)=25.499186038...`, giving exact integer cutoff improvements of one depth in sample `(L,a,l0)` cases. The result is conditional on the inherited envelope; actual Wilson `(UPT)`, `(R_0)`, and `E` remain open.

## 3. Gaussian-model endpoint separator

For depth `r>=1` and integer side `S>=1` with `N=S^4`, set `lambda_r=1+3^{-r^2}`, `beta_r=log lambda_r`, `alpha_r=(lambda_r-1)^2/lambda_r`. The massive Dirichlet nearest-neighbour Gaussian chain has exact determinant `det L_N=sinh((N+1)beta_r)/sinh beta_r`, exact pressure `F_r=1/2 log(2pi)-beta_r/2`, and exact canonical excess
`G_r(S)=1/2 log[(1-e^{-2 beta_r})/(1-e^{-2(S^4+1)beta_r})]`, with `G_r=o(S^4)`. For `x_K=3^{-4K}`:

- `(R_p)` holds for every `p>0`: `|G_N(S)-G_K(S)|<=C_p S^p x_K` with `C_p<=(2^{1+p/2}/p)3^{16/p}` for `0<p<4` and `C_p<=162` for `p>=4`;
- `(R_0)` fails at `S_K=3^{ceil(K^2/4)}`: `D_K(S_K)>=1/10` for every K (limits `0.4192803192...` for even K and `1.9944920232...` for odd K), so the residual critical exponent is `p_*=0`, not attained; tower collapse gives the same for the defect bound, with direct increments `>4.9`.

This closes the Gaussian part of the abstract separator programme: Gaussianity, positivity, exact pressure, analyticity and finite correlation length at each depth do not supply the missing uniform response at `p=0`. The model is a one-dimensional chain of `S^4` sites, not a four-dimensional gauge or Wilson measure.

## 4. Log-defect bridge, CB1 margin allocation, consumer graph

**Log-defect bridge.** Let `w_b(S)=S^4/[log_2(2S)]^b`, `x_k=L^{-gamma k}`, and assume `(L_b^D)`: `|D_N(S)-D_K(S)|<=C_D w_b(S)x_K` for all `N>=K>=1`. Then every fixed-box `D_N(S)` converges to `D_inf(S)` with `|D_N(S)-D_inf(S)|<=C_D w_b(S)x_N`. If `|D_inf(l0)|<2/137` and `eps=2/137-|D_inf(l0)|`, every `K_0>=ceil((1/gamma)log_L(C_D w_b(l0)/eps))` satisfies `|D_N(l0)|<=2/137` for all `N>=K_0`, hence `E`; equivalently `|D_N(l0)|<=|D_{K_0}(l0)|+C_D w_b(l0)x_{K_0}`. The cutoff is sharp, the two-sided margin is necessary (one-sided `D_inf<2/137` fails for `log Z_r=-3/2055`, giving `D=-3/137`), and `(L_b^D)` alone does not imply `E` (constant `log Z_r=1/10` gives `D=3/2`). The power-weight handoff is subsumed with exact conversion constant `c_p^*(b)=1` for `b<=(4-p)ln2` and `2^{4-p} e^{-b}[b/((4-p)ln2)]^b` otherwise.

**CB1 margin allocation.** With `X_c<=x-delta` and budget `C>=0`, the one-box bound `X_f<=x` holds iff `delta>x` or `0<=delta<=x` and `2delta-C>=eps_c`. For fixed `C`, `delta_min(C)=(C+eps_c)/2`; the minimum total reserve `delta+C` is `eps_c/2=7.451490100867...e-9`, attained only at `(delta,C)=(eps_c/2,0)`, four times below the symmetric reserve `2eps_c`. The old bare-budget edge `CB1+budget<1/4097` is false: `eps_*=C=10^{-9}<eps_c` with `X_c<=x-eps_*` satisfies the old budget yet `theta+C=2x-10^{-9}>g(x)`.

**Consumer graph.** The typed two-wall hypergraph has 68 nodes and 45 hyperedges; its condensation is acyclic with exactly two nontrivial SCC pairs `{R0,R0D}` and `{RP_SUB4,RPD_SUB4}`. `(L_b^D)` plus the reference margin reaches `E`; `(L_b^D)` alone reaches neither `E` nor `(R_0)`; `CB0` reaches `E` via terminal landing; `CB1` with the sharp `psi`-form reaches the one-box bound only. No C15 output reaches block-averaging Wall-II inputs (`H2_diag`, `SDPI`, coherence, fibre, `BP_loc`, continuum gap), orthogonal branches, or a Clay target without an independent continuum-gap input. Route separations `TRS2 =/> AR0_2BOX`, `AR0_2BOX =/> REF`, `(L_b^D)=/>E`, and `GAP_ONLY =/> ONEBOX_X` are proved by explicit models. Three missing bridge lemmas remain open.

## 5. Reproducibility and final status

All exact calculations are pure Python 3 standard-library, deterministic checks re-deriving constants from definitions: operator tables and envelope identities, tower and endpoint witnesses, the constant-family and one-sided counterexamples, `psi` root isolation and envelope coefficients, coexistence `R` and refuting weight `K(w)=1/8`, two-state bracket, exact rational `1027/1028` margins, finite-box CB0 prime-coordinate model, CB1 budgets and `eps_c` brackets, and accepted cross-checks. All logged checks pass (319 chief checks, 28 certificates + 44 rejected mutations, 432 Gaussian checks, 143 bridge/graph checks; zero failures).

**Final status:** the abstract operator core, positive-tower obstructions, finite-box/CB1 separations, 1027/1028 boundary, sharp direct-`E` threshold, Gaussian separator, and log-defect bridge are decided with exact constants in their true scope. Actual 4D SU(2) Wilson `(R_p)` (`p<4`), `(L_b^D)` (`b>1`), `(UPT)`, `(R_0)`, `(CB0)/(CB1)/(UCA)`, `E`, Wall-II inputs, mass gap and Clay remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
