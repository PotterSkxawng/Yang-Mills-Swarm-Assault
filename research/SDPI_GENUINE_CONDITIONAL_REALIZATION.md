# Genuine finite conditional-expectation realization of scalar SDPI blocks and intermediate-law tower separators

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | **`PROVED` (exact finite-dimensional algebra):** every rational triple `(alpha>0, beta0>0, kappa in (0,1))` is realized as the scalar SDPI Riesz block of an explicit finite probability space with a coarse map and conditional-expectation cube-resampling operators; the invariants satisfy `beta=beta0/(1-kappa)` and `delta^2=alpha*beta*kappa` and attain the exact scalar Gram frontier with zero slack. **`PROVED` (no-go corollary):** no universal scalar bound for genuine conditional-expectation SDPI forms that depends only on `(alpha,beta0,kappa)` can improve the sharp scalar frontier, the sharp closure `C_B*`, or the `n^{-1}`/`n^{-2}` threshold constants. **`PROVED` (tower transfer):** the two rational intermediate-law counterexample towers of the prior summability report are realizable rung-wise by genuine finite conditional-expectation SDPI systems, so the strict hierarchy `power-law (M1)+(M2) (strictly stronger than) summability (strictly stronger than) termwise decay` holds inside the genuine finite SDPI class. **`OPEN`:** actual 4D SU(2) Wilson intermediate laws and `(M1)-(M4)`, all-tori `(H1)`, diagonal-limit/regularity/nontriviality. |
| Scope | Abstract finite conditional-expectation SDPI forms in the exact Riesz/quadratic-form sense (`E=c0<f,(I-K')f>_mu`, `B=c0<Cg,(I-K)Cg>_nu`, `A=||(I-Pi)f||^2`). The realizing space is a 3-atom space with unequal coarse fibres `1+2` and synthetic two-point fine cubes; it is **not** a 4D lattice torus, not a gauge Gibbs measure, and not Wilson. No actual 4D SU(2) Wilson estimate, mass-gap theorem, or Clay claim is made. |
| Constants | Closed-form realizing model: `p1=1/M`, `p0=p2=(1-p1)/2`, `delta=4M/(M+1)^2`; `w=kappa/[1-delta(1-kappa)]`; `a0=w*delta`, `d0=(1-delta)/[1-delta(1-kappa)]`, `c0^2=kappa^2(1-delta)delta/[1-delta(1-kappa)]^2`; `lambda=1/[alpha*d0*(1-kappa)]`; `tc=1-beta0*a0`. Sample scalar extremizer `(alpha,beta0,kappa)=(1,11/10,1/10)`: `M=5`, `delta=5/9`, `w=1/5`, `tc=79/90`, `lambda=5/4`, realized `beta=11/9`. |
| Files | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, no file reads), `checks.log` (`SUMMARY PASS=378 FAIL=0 TOTAL=378`). |
| One-line public summary | Every scalar SDPI block and both intermediate-law separator towers are realized exactly by genuine finite conditional-expectation models, proving the sharp scalar constants are sharp in the genuine class and closing any genuine-SDPI scalar improvement route; actual Wilson inputs remain open. |
| Opening exploited | Prior sharp-chain and finite-level reports (sharp cross-leakage `delta^2<=alpha*beta*kappa`, scalar attainer `(alpha,beta0,kappa)=(1,11/10,1/10)` with `beta=11/9`, exact Gram frontier, `C_B*` closure, `n^{-2}` branch and Corollary 102 consumer constants) combined with the prior intermediate-law summability report (exact scalar-block summability criterion and convergent/divergent rational counterexample towers) and the exact finite-probability SDPI Riesz-operator formulation of the SDPI-H2 setup. The missing step was measure-class: the summability towers used free scalar `2x2` blocks, so their status inside genuine conditional-expectation SDPI forms was unproved. |
| Ledger item moved | **C07-L6** moves from "abstract scalar-block characterization; genuine conditional-expectation realization unproved" to "`PROVED` exact genuine finite conditional-expectation realization of every rational scalar SDPI block and of both separator towers; realizeability boundary is the full positive orthant `alpha>0, beta0>0, 0<kappa<1`; scalar sharpness transfers to the genuine class." **C07-L2** sharpness class strengthened from abstract positive blocks to genuine finite SDPI blocks; **C07-L7** testbed scope separated; actual-Wilson `(M1)-(M4)+(H1)+A'` remain `OPEN`. |

---

## 0. Opening exploited -> result -> ledger status change

**Opening.** The prior summability report replaced level-uniform `(M1)+(M2)+(M4)` on intermediate non-Wilson laws by an exact summability criterion `prod_j G_j < infinity  <=>  sum_j [(beta0_j-1)+kappa_j/(1-kappa_j)] < infinity`, and built two explicit rational scalar-block towers: a convergent tower violating every power-law `(M1)`/`(M2)`, and a divergent tower with termwise decay `kappa_j -> 0`. Each rung was a scalar positive block `T=[[A,C],[C*,D]]` with `T_A=diag(0,1)`, `T_B=diag(B_c,0)` and independently prescribed `(A,C,D,B_c)`. Those blocks satisfied the abstract three-norm identities but were not shown to come from actual conditional expectations on a probability space; a natural objection was that genuine SDPI forms might satisfy extra constraints excluding them.

**Result.**
1. **Realization theorem (`PROVED`).** Every rational scalar triple `(alpha>0, beta0>0, kappa in (0,1))` is exactly realized by a genuine finite conditional-expectation SDPI model on a 3-atom probability space, with explicit rational positive weights, rational cube multiplicities, and closed-form constants (Section 2-3).
2. **No-go corollary (`PROVED`).** Because the realizing family fills the full positive scalar invariant domain and attains the exact Gram frontier with zero slack, no universal inequality valid for all genuine conditional-expectation SDPI scalar blocks can improve `beta(C_A)=beta0/(1-kappa)*(1+alpha*kappa/(C_A-alpha))`, the sharp closure `C_B*`, or the exact-product thresholds. Any genuine improvement must use structure beyond the form axioms (for example actual lattice/Wilson geometry) (Section 4).
3. **Tower realizability (`PROVED`).** The two rational counterexample towers of the prior summability report are realized rung-wise by genuine finite SDPI systems; the exact summability characterization and both strict separations therefore hold in the genuine finite conditional-expectation class, not merely for abstract matrices (Section 5).
4. **Scope.** The realizing space has 3 atoms, coarse fibres of unequal sizes `1+2`, and synthetic fine cubes of size 2; it is a finite SDPI form model, not a 4D lattice torus or Wilson measure. Actual intermediate Wilson laws and `(M1)-(M4)` remain `OPEN` (Section 6).

**Ledger change.** C07-L6 moves to a proved genuine-class realization and separator verdict; C07-L2 sharpness class strengthened; C07-L7 testbed scope line-locked; no actual-Wilson status changes.

---

## 1. Genuine conditional-expectation SDPI setup

Let `(X, mu)` be a finite probability space, `c: X -> Y` a map, `nu = c_* mu`, `(Cf)(y)=E_mu[f | c(X)=y]`, `(Jg)(x)=g(c(x))`, `Pi = J C` (orthogonal projection onto coarse functions `H_c`), and `H_v = H_c^\perp` inside `L^2_0(mu)`. Given nonnegative weights on fine cubes `V` (subsets of `X`) and coarse cubes `T` (subsets of `Y`), define the averaged conditional-expectation (cube-resampling) operators

`K' = average_V P_V`,  `(P_V f)(x) = (1/mu(V)) sum_{z in V} mu_z f(z)` for `x in V`, and `= f(x)` for `x not in V`,

and analogously `K` on `L^2_0(nu)` from coarse cubes. For a prefactor `c0>0` define the forms

`E(f) = c0 <f, (I-K') f>_mu`,  `A(f) = ||(I-Pi) f||^2_mu`,  `B(g) = c0 <Cg, (I-K) Cg>_nu`.

On `L^2_0(mu)` let `T, T_A, T_B` be the Riesz operators of `E, A, B`: `T = c0(I-K')`, `T_A = I-Pi`, `T_B = c0 C^*(I-K) C`. In the orthogonal decomposition `H_c + H_v` write `T = [[A_T, C_T],[C_T^*, D_T]]` and `B_c = T_B|_{H_c}`. The exact SDPI/Gram invariants are

`alpha = ||T^{-1/2} T_A T^{-1/2}||`,  `beta = ||T^{-1/2} T_B T^{-1/2}||`,  `beta0 = ||A_T^{-1/2} B_c A_T^{-1/2}||`,

`kappa = ||A_T^{-1/2} C_T D_T^{-1} C_T^* A_T^{-1/2}||`,  `delta^2 = ||T_A T^{-1} T_B^{1/2}||^2`.

Every object below is an exact finite-dimensional instance of these formulas; the weights on cubes are rational, and multiplying by a common denominator turns each weighted average into an unweighted average over an integer multiset of cubes.

---

## 2. Three-atom block lemma (`PROVED`)

Take `X={0,1,2}`, `mu_0=p0`, `mu_1=p1`, `mu_2=p2` positive and summing to 1, and let `c(0)=A`, `c(1)=c(2)=B`, so `Y={A,B}` and `nu=(p0, p1+p2)`. Then `dim L^2_0(mu)=2`, `dim H_c=1`, `dim H_v=1`. Put

`ec = (p1+p2, -p0, -p0)`,  `ev = (0, p2, -p1)`.

They are orthogonal for `<f,g>_mu = sum p_i f_i g_i` and span `H_c` and `H_v` respectively. Normalize them in the usual way; matrix entries below are taken in the orthonormal basis `(e_c, e_v)`.

Let `P_{01}` be the fine-cube projection for `V={0,1}` (constant on `{0,1}`, arbitrary at `2`) and `P_{12}` for `V={1,2}`. Direct calculation gives:

- `P_{12} = e_c e_c^*`, i.e. matrix entries `(a_{12}, d_{12}, c_{12}^2) = (1,0,0)`;
- `P_{01}` has matrix entries `(a, d, c1^2)` with

`a = p0 p2 / [(p1+p2)(p0+p1)]`,  `d = p1 / [(p1+p2)(p0+p1)]`,  `c1^2 = a d`,  and the exact identity `a + d = 1`.

Now specialize to the symmetric rational weights `p1 = 1/M`, `p0 = p2 = (1-p1)/2`, `M >= 2` integer. Then

`delta := d = 4M/(M+1)^2`,  `a = 1-delta`,  `c1^2 = delta(1-delta)`.

Let `K' = w P_{01} + (1-w) P_{12}` with `0<w<1` (keep `w` rational; as a cube average use `Nf = lcm(den(w), den(1-w))` fine cubes, `w*Nf` copies of `{0,1}` and `(1-w)*Nf` copies of `{1,2}`). Then `T0 := I-K'` has block entries

`a0 = w*delta`,  `d0 = 1 - w*delta`,  `c0^2 = w^2 delta(1-delta)`.

Hence

`kappa = c0^2/(a0 d0) = w(1-delta)/(1 - w delta)`.

Given any rational `kappa in (0,1)`, solving this equation gives

`w = kappa / [1 - delta(1-kappa)]`,  which satisfies `kappa < w < 1` for every `delta in (0,1)`.

Substituting gives the closed forms

`a0 = kappa*delta / [1 - delta(1-kappa)]`,

`d0 = (1-delta) / [1 - delta(1-kappa)]`,

`c0^2 = kappa^2 (1-delta) delta / [1 - delta(1-kappa)]^2`,

`a0 d0 - c0^2 = kappa delta (1-delta)(1-kappa) / [1 - delta(1-kappa)]^2 > 0`.

On the coarse side `Y={A,B}`, a singleton coarse cube `{A}` or `{B}` gives `P=identity` on `L^2_0(nu)`, while the full cube `Y` gives `P=0` on `L^2_0(nu)`. Taking weight `tc in [0,1)` on singleton cubes and `1-tc` on `Y` gives `K = tc * I` on `H_c`, so `I-K = (1-tc) I` there and `B_c = lambda(1-tc)` on the one-dimensional `H_c` (after the prefactor below).

**Lemma 2.1 (`PROVED`).** For every rational `M>=2`, `w in (0,1)` rational and `tc in [0,1)` rational, the 3-atom data above is a genuine finite conditional-expectation SDPI system; its normalized block `T0` has the displayed entries, and its invariants before choosing the prefactor and `tc` are `kappa = c0^2/(a0 d0)`, `alpha0 = a0/(a0 d0-c0^2) = 1/[d0(1-kappa)]`, and `beta0 = (1-tc)/a0`.

---

## 3. Realization theorem (`PROVED`)

**Theorem 3.1 (full scalar SDPI realization).** Let `alpha>0`, `beta0>0`, `0<kappa<1` be rational. Then there exists an explicit finite probability space with coarse map and rational cube-resampling averages whose genuine SDPI Riesz block has

`alpha = alpha`,  `beta0 = beta0`,  `kappa = kappa`,  `beta = beta0/(1-kappa)`,  `delta^2 = alpha*beta*kappa`.

**Construction and proof.** Let `den = 1 - kappa + beta0*kappa > 0`, choose integer `M = floor(4*den)+1` (so `M>4/den`), and set `p1=1/M`, `p0=p2=(1-p1)/2`, `delta = 4M/(M+1)^2`. Then `delta < 4/M < 1/den = 1/(1-kappa+beta0*kappa)`, hence

`a0 = kappa*delta/[1-delta(1-kappa)] < 1/beta0`.

Check: `a0 < 1/beta0` is equivalent to `beta0*kappa*delta < 1-delta(1-kappa)`, i.e. `delta(1-kappa+beta0*kappa) < 1`, which is exactly `delta < 1/den`.

Define `w = kappa/[1-delta(1-kappa)]` and `tc = 1 - beta0*a0`; then `0<w<1` and `0 <= tc < 1` (with `tc>0` because `a0<1/beta0`). Let `K' = w P_{01} + (1-w) P_{12}` and `K = tc I` on `H_c` as in Section 2. Set the prefactor

`lambda = 1/[alpha * d0 * (1-kappa)] > 0`.

Then `T = lambda (I-K')`, and `T_A = I-Pi`, `T_B = lambda(1-tc) Pi` (supported on `H_c`). In the orthonormal basis `(ec,ev)`:

`T = [[A_T, C_T],[C_T^*, D_T]] = lambda [[a0, c0],[c0, d0]]` (sign of the off-diagonal is immaterial), with `det(T) = lambda^2 a0 d0 (1-kappa)`. Therefore:

- `alpha = A_T / det(T) = lambda a0 / [lambda^2 a0 d0(1-kappa)] = 1/[lambda d0(1-kappa)] = alpha`;
- `kappa = |C_T|^2/(A_T D_T) = c0^2/(a0 d0) = kappa`;
- `beta0 = ||A_T^{-1/2} B_c A_T^{-1/2}|| = lambda(1-tc)/(lambda a0) = (1-tc)/a0 = beta0`;
- `beta = ||T^{-1/2} T_B T^{-1/2}|| = lambda(1-tc)*D_T/det(T) = (1-tc)d0/[a0 d0(1-kappa)] = beta0/(1-kappa)`;
- `delta^2 = ||T_A T^{-1} T_B^{1/2}||^2 = lambda(1-tc) * |C_T|^2 / det(T)^2 = alpha*beta*kappa`.

All entries, weights, multiplicities, `lambda` and `tc` are rational; multiplying the fine and coarse averages by their denominators turns them into equal-weight averages over integer multisets of cubes. This proves the theorem. In the exact generic-formula notation, `beta0` is `beta_0` and `alpha` is the SDPI `alpha`; no measure-specific assumption beyond the displayed finite probability space is used. ∎

**Sample (`checks.py` S0).** For `(alpha,beta0,kappa)=(1,11/10,1/10)` the construction gives `M=5`, `p=(2/5,1/5,2/5)`, `delta=5/9`, `w=1/5`, `a0=1/9`, `d0=8/9`, `tc=79/90`, `lambda=5/4`, and realized `beta=11/9`, matching the sharp rational scalar extremizer of the prior sharp-chain report. The other certified samples cover `(7/3,10000,99/100)`, `(1/100,1/100,1/2)` and boundary-`kappa` values `1/1000`, `999/1000`.

---

## 4. No-go corollary for genuine-SDPI scalar improvements (`PROVED`)

For a scalar block (`dim H_c=dim H_v=1`) the exact Gram generalized eigen frontier is

`C_B^*(C_A) = beta + delta^2/(C_A-alpha) = beta0/(1-kappa) * (1 + alpha*kappa/(C_A-alpha))`  for `C_A>alpha`.

(Indeed `T-T_A/C_A >0` iff `C_A>alpha`, and the scalar Schur complement gives `B_c/(A_T - C_T^2/(D_T-1/C_A)) = beta + delta^2/(C_A-alpha)`.) The realization theorem produces a genuine finite SDPI block attaining this value exactly for every rational `(alpha,beta0,kappa,C_A)` with `C_A>alpha`.

**Corollary 4.1 (no-go).** Any universal inequality for genuine finite conditional-expectation SDPI scalar blocks that is stated solely in terms of `(alpha,beta0,kappa,C_A)` (or bounded only by the three-norm hypotheses `alpha<=u0`, `beta0<=1+K0/n`, `kappa<=K1/n^p`) must be at least the displayed scalar frontier. Because rational triples are realized with zero slack and rationals are dense, no universal strict improvement of

- the sharp closure `C_B*(n)=(1+K0/n)(1+rK1/(n-K1))` (or the `n^{-2}` version `C_B**(n)`),
- the boundary threshold equations and certified values `K_1^{*,ex}`, `K_1**`,
- or the exact-product optimizer constants

can follow from the SDPI Riesz/conditional-expectation axioms alone in the scalar class. Such an improvement would have to use additional structure beyond the three scalar invariants (e.g., genuine non-scalar operator geometry or actual Wilson lattice estimates). Non-scalar blocks may still have the strict gap already recorded (`beta=2<8/3=beta0/(1-kappa)` on the standard 4x4 rational example); this corollary concerns universal scalar sharpness.

---

## 5. The intermediate-law counterexample towers are genuine (`PROVED`)

Apply Theorem 3.1 rung by rung to the two rational towers of the prior summability report.

**Convergent power-law-violating tower (Theorem 2 of that report).** For `j>=1`, take `alpha_j=1`, `beta0_j = 1 + B/(j+1)^2` (`B=1/2`), `kappa_j = 1/((j+1)^2+1)`, with dyadic `n_j=2^j n_0=2^{j+1}` and `r=2`. Each rung has a genuine 3-atom SDPI realization by Theorem 3.1. Its exact scalar frontier at `u=2` equals

`G_j = beta0_j (1 + r*kappa_j/(1-kappa_j)) = (1 + 1/[2(j+1)^2])(1 + 2/(j+1)^2)`.

The prior proof of the power-law divergences `n_j(beta0_j-1) -> infinity`, `n_j^p kappa_j -> infinity` for every `p>0`, of the uniform product bound `Gamma < exp(129/80) = 5.0153339...`, and of the resulting Corollary-102 rate `>= 0.099694...` uses only these scalar frontiers, so it now applies to genuine finite SDPI systems rung-wise.

**Divergent termwise-decay tower (Theorem 3 of that report).** Partition `j>=1` into blocks `ell^2 <= j < (ell+1)^2` of length `2*ell+1`, and set `alpha_j=1`, `beta0_j=1`, `kappa_j=1/(ell^2+1)` on block `ell`. Each rung is again a genuine finite SDPI system by Theorem 3.1, with exact frontier `G_j = 1 + 2/ell^2` at `u=2`. The prior divergence proof uses only `G_j = 1 + 2/ell^2`, `kappa_j -> 0`, and the fixed-`u` frontier lower estimate `F_{r_U}(kappa) >= 1 + r_U kappa`; all are identities/lower bounds for the realized scalar blocks. Hence the product diverges at least as `exp(2 H_L)` in the genuine class as well, and no fixed positive Corollary-102 rate survives for every fixed `C_A`.

**Consequence for C07-L6/L7.** The exact hierarchy

`power-law uniform (M1)+(M2)` (strictly stronger than) `summability sum_j[(beta0_j-1)+kappa_j/(1-kappa_j)] < infinity` (strictly stronger than) `termwise decay kappa_j -> 0`

is realized entirely by genuine finite conditional-expectation SDPI blocks (rung-wise sequences), not merely by abstract 2x2 positive matrices. The realization is rung-wise: each rung is a separate finite probability model indexed by the level; no single 4D lattice torus, Gibbs measure, or Wilson measure is constructed.

---

## 6. Scope and ledger adjudication

| Ledger item | Status after this note | Reason |
|---|---|---|
| C07-L6: SDPI for intermediate non-Wilson block laws and uniformity (M4) | `PROVED` abstract + genuine finite conditional-expectation realization; actual-Wilson M4 `OPEN` | Theorem 3.1 realizes every rational scalar SDPI block; Corollary 4.1 gives the no-go for scalar three-norm improvements; Section 5 embeds both prior separator towers rung-wise in genuine finite SDPI systems. Actual 4D SU(2) Wilson intermediate laws remain unconstructed and `(M4)` remains `OPEN`. |
| C07-L2: sharpness class | Sharpness strengthened | `C_B*`/optimizer/threshold sharpness now holds in genuine finite conditional-expectation SDPI forms, not only abstract positive blocks; actual Wilson instantiation `OPEN`. |
| C07-L7: testbeds / no toy-to-Wilson leak | Scope line-locked | Realizing spaces are 3-atom finite models with synthetic cubes and rational cube weights; explicitly not 4D lattice/Wilson. No toy-to-Wilson promotion. |
| C07-L1/L3/L4/L5/L8 | unchanged | Actual-Wilson `(M1)-(M4)`, `(H1)` all tori, A' diagonal-limit/regularity/nontriviality and mass gap remain `OPEN`; no optimizer/DAG lane duplicated here. |

---

## 7. Reproducibility, credit, labels

- `checks.py` is pure Python 3 standard library (`fractions`, `math.lcm`), deterministic, reads no files, and uses exact `Fraction` arithmetic throughout. Running `python3 checks.py > checks.log` records **`SUMMARY PASS=378 FAIL=0 TOTAL=378`**.
- Check sections: **S0** raw 3-atom basis/orthogonality, projection idempotence/self-adjointness, closed-form block entries, positivity, exact invariants `alpha, beta0, kappa, beta, delta^2`, exact generalized eigen frontier and Loewner determinant signs at `u=2,3,5/2` for five sample triples; **S1** rung-wise realization of the convergent tower for `j=1..12` with exact `G_j` and power-law checks; **S2** rung-wise realization of the divergent tower for `ell=1..5` (levels `1..35`), exact `1+2/ell^2` frontier and divergence inequality; **S3** 48-point rational grid no-slack frontier identity and boundary-`kappa` cases; **S4** negative/corruption controls (invalid parameters rejected, doubled `lambda` detected by `alpha`, shifted `tc` detected by `beta0`); **S5** inherited non-scalar strict Schur gap `beta=2<8/3`.
- Credit: prior sharp-chain reports (cross-leakage, scalar attainer, Gram frontier, sharp closure, exact-product optimizer, `n^{-2}` thresholds), the prior intermediate-law summability report (tower definitions, power-law and divergence estimates), and the SDPI-H2 finite-probability Riesz-operator formulation. All code and derivations here are original pure-stdlib work; no external or unlicensed material was copied.
- Labels: `PROVED` - Theorems 2.1/3.1, Corollary 4.1, Section 5 tower transfer, all exact rational identities and inequalities in `checks.log`; `OPEN` - actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)` all tori, diagonal-limit/regularity/nontriviality, mass gap, Clay. No finite-model result is presented as an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
