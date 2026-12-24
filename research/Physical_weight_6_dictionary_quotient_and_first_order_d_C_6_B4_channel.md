# Physical weight-6 dictionary quotient: the first-order `d_C=6` B4 channel survives with multiplicity 889

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact finite representation computation, certified rank over two 61-bit primes plus exact character identity): the physical weight-6 gauge-invariant tensor dictionary `V6` is the quotient of the 780-dimensional ambient formal word space `V6big` by the 90-dimensional differentiated-Bianchi identity kernel, so `dim V6 = 500` and, as a `B4`-module, `V6 = Lambda^3(L2) (+) [L2 (x) J4] (+) Sym^2(L3)` with `L2 = Lambda^2 R4` (`dim 6`), `L3 = (R4 (x) L2)/Lambda^3 R4` (`dim 20`), `J4 = S_{(3,1)} R4` (`dim 45`).
  2. `PROVED`: `Hom_{B4}(Sym^m R4 (x) R4 (x) V4, V6)` for `m=0..6` equals `(0, 889, 0, 4413, 0, 12326, 0)`. The ambient control `V6big` reproduces `(0, 1373, 0, 6841, 0, 19142, 0)`.
  3. `PROVED` correction: the often-quoted multiplicity `1373` is an **ambient** overcount, not a physical-dictionary multiplicity; exactly `1373-889 = 484` ambient maps lie in the identity kernel. Order-zero `m=0` remains `0`.
  4. `PROVED-CONDITIONAL` consequence: the first-order `m=1, w=6, d_C=6` channel space in the physical dictionary is nonzero (`dim 889`); `B4` symmetry alone does not exclude it. Hence the `sigma=0, kappa<2` upgrade remains an overclaim absent extra dynamical vanishing, and the corrected first-order worst exponent remains `sigma=1`, weight-loss threshold `kappa<1` with exact `d_C<=5` subtraction.
- **Scope:** finite `B4` representation theory and exact connection-jet identity quotient only. No actual 4D `SU(2)` Wilson input, `(I1)`, `(H-OPE-ext)`, exact coincident subtraction, `(I2)`, `E`, Ward/F3, reconstruction, or mass gap is claimed; all remain `OPEN`.
- **Constants:** `dim V6big=780`, reduced evaluation ambient `590`, `dim V6=500`, kernel `dim 90` (`=6*15`), `dim J4=45`; physical Hom table `(0,889,0,4413,0,12326,0)`; ambient Hom table `(0,1373,0,6841,0,19142,0)`; `sigma=1`, `kappa<1`.
- **Files:** `REPORT.md` (this file), `checks.py` (pure Python 3 stdlib, deterministic, exact polynomial jet arithmetic and modular linear algebra), `checks.log` (machine-generated PASS/FAIL log).
- **One-line public summary:** the physical weight-6 dictionary has dimension 500 and still admits an 889-dimensional `B4`-equivariant first-order residual-frame channel, so the dimension-6 selection obstruction survives but the quoted multiplicity 1373 is corrected to 889.
- **Opening exploited:** the prior-wave adjudication of the weight-6 channel inferred a nonzero physical `m=1` channel from `Hom_{B4}(Sym^1 R4 (x) R4 (x) V4, V6big)=1373` in an ambient formal space before Bianchi/Ricci quotients, while the prior-wave order-zero selection rule proved `Hom(R4 (x) V4, V6)=0` on the ambient (valid on the quotient); for a finite group the surjection `V6big -> V6` splits, so nonzero ambient Hom does not by itself imply nonzero physical Hom.
- **Result:** exact connection-jet evaluation shows the physical dictionary is 500-dimensional, the 90-dimensional kernel kills exactly 484 of the 1373 ambient `m=1` maps, and 889 physical `m=1` maps remain nonzero.
- **Ledger change:** C14-L2 weight-6 multiplicity corrected to physical `889` (`1373` ambient only), with `m=0` still `0`; C14-L3 first-order `d_C=6` decision: no `B4` selection rule removes it, so `sigma=1`, `kappa<1` stand and the ambient-to-quotient inference gap is repaired.

---

## 1. Setup: ambient formal words versus the physical dictionary

Let `B4` be the order-384 signed permutation group on `R4`, `L2 = Lambda^2 R4` (`dim 6`), `V4 = Sym^2(L2)` (`dim 21`, the weight-4 frame/dictionary representation). Smith's dictionary `V_d` is the space of gauge-invariant local tensor polynomials of weighted order `d` evaluated at a point, with all identities among covariant letters already imposed (`sec05.tex:46-100`). In particular weight-6 fields are spanned by:

- three curvature letters: the `su(2)` cubic invariant gives `Lambda^3(L2)` (`dim 20`);
- one curvature letter times one symmetric second covariant derivative `D_mu D_nu F_rho sigma`: ambient `L2 (x) J4amb`, where `J4amb = Sym^2 R4 (x) L2` (`dim 6*60 = 360`);
- two first covariant derivatives `D F`: `L3 (x) L3` (`dim 20*20 = 400`), with `L3 = (R4 (x) L2)/Lambda^3 R4` the Bianchi-reduced first-derivative space.

Thus the ambient formal space is `V6big = Lambda^3(L2) (+) [L2 (x) J4amb] (+) [L3 (x) L3]`, of dimension `20+360+400 = 780`, the same ambient used in the prior adjudication. Every physical weight-6 gauge-invariant tensor polynomial is an image of `V6big`; the actual dictionary is the image under evaluation on smooth connections.

In `L3 (x) L3`, the gauge-invariant contraction is symmetric under exchange of the two `DF` letters, so the antisymmetric part `Lambda^2(L3)` (`dim 190`) is killed identically and evaluation factors through `Sym^2(L3)` (`dim 210`). The reduced ambient has dimension `20+360+210 = 590`.

## 2. Connection-jet evaluation map

At a point, evaluate a smooth `su(2)` connection jet `A_mu(x)` with Taylor coefficients through total derivative order 3 (420 exact jet variables; 4 components `mu`, 35 monomials of degree `<=3`, 3 adjoint components). Compute over the jet algebra, truncated only where irrelevant:

```
F_{mu nu}       = d_mu A_nu - d_nu A_mu + [A_mu, A_nu]           (degree <= 2 needed)
DF_{rho,mu nu}  = d_rho F_{mu nu} + [A_rho, F_{mu nu}]           (degree <= 1 needed)
DDF_{rho sigma,mu nu} = D_rho D_sigma F_{mu nu} + D_sigma D_rho F_{mu nu}  (constant term)
```

with `[u,v]=u x v` on `su(2) = R^3` and invariant pairing the dot product. Because these are evaluations of an actual connection, the Bianchi identity and Ricci identity hold automatically; `DF` satisfies the four linear Bianchi relations
`D_i F_{jk} - D_j F_{ik} + D_k F_{ij} = 0` for all triples `i<j<k`. Reducing the 24 raw components `d_{(mu,A)}` by these four relations gives 20 independent coordinate functions `f_alpha` (`alpha=0..19`).

The evaluation map `ev : (A-sector 20) (+) (B-sector 360) (+) (C-sector Sym^2(L3) 210) -> {functions of connection jets}` is:

- `A`: `e_a ^ e_b ^ e_c |-> eps^{abc} F_a^a F_b^b F_c^c` (determinant of the three curvature vectors);
- `B`: `(B, mu nu, A) |-> <F_B, DDF_{mu nu,A}>`;
- `C`: `(alpha,beta) |-> <f_alpha, f_beta>`.

This map is `B4`-equivariant by construction (tensor indices are signed-permuted by `B4`; the contraction is gauge-invariant). The script verifies that the induced `B4` action matrices have exactly the characters of the three summands (`Lambda^3 L2`, `L2 (x) Sym^2 R4 (x) L2`, `Sym^2 L3`) for all 384 group elements.

## 3. Theorem 1 - physical weight-6 dictionary dimension and decomposition (`PROVED`, exact finite computation)

**Theorem 1.** The kernel of `ev` on the 590-dimensional reduced ambient is a `B4`-invariant 90-dimensional subspace whose character equals `chi_{L2}*(chi_{J4amb}-chi_{J4})` (i.e. it is isomorphic as a `B4`-module to `L2 (x) R15`, where `R15 = ker(J4amb -> J4)` is the 15-dimensional differentiated-Bianchi relation module). Its vectors are graphs over the `B`-sector with lower-order `A`/`C` correction components. Consequently as a `B4`-module

```
V6 = V6big / K6  ~=  Lambda^3(L2) (+) [L2 (x) J4] (+) Sym^2(L3),
dim V6 = 20 + 6*45 + 210 = 500,
```

where `J4 = S_{(3,1)} R4` (`dim 45`) is the differentiated-Bianchi-reduced symmetric second-jet space. As an exact character identity, for every `g in B4`,

```
chi_{V6}(g) = chi_{Lambda^3 L2}(g) + chi_{L2}(g) * chi_{J4}(g) + chi_{Sym^2 L3}(g),
chi_{J4}(g) = chi_{R4}(g) * chi_{Sym^3 R4}(g) - chi_{Sym^4 R4}(g).
```

**Proof / certification.** (i) The script constructs the four independent Bianchi relations and the exact integer coordinate reduction `R` (24 x 20), verified to annihilate all four relations identically. (ii) Exact polynomial jet arithmetic evaluates the 590 basis functions at deterministic pseudo-random jets over two 61-bit primes `P1 = 2^61 - 1` and `P2 = 2305843009213692937` (Miller-Rabin prime). Incremental modular Gaussian elimination gives rank `500` at both primes (`580` samples at P1: rank reaches `500` at sample 500 and stays `500` for 80 further samples; P2 independently gives `500`). Hence kernel dimension is `590-500 = 90`. (iii) The nullspace basis is verified to annihilate 30 fresh samples mod P1; the trace of every `g in B4` on the kernel equals `chi_{L2}(g)*(chi_{J4amb}(g)-chi_{J4}(g))` exactly (all 384 elements). The kernel vectors carry nonzero `A`/`C` correction rows because differentiated-Bianchi relations express `B`-sector combinations modulo lower-order cubic-`F` and `DF^2` monomials. (iv) The computed quotient character `chi_{V6}(g)=trace(ambient,g)-trace(kernel,g)` agrees exactly with the analytic character formula above for all 384 `g in B4`; in particular `chi_{V6}(e)=500`. (v) Sampling is over exact polynomials of total degree `<=6` in 420 jet variables; by Schwartz-Zippel the chance that a nonzero relation vanishes on all samples is at most `6/P < 3e-18` per relation at each 61-bit prime, and two independent primes plus fresh-sample verification are used.

## 4. Theorem 2 - physical versus ambient `B4` channel multiplicities (`PROVED`)

Let `G_m = Sym^m R4 (x) R4 (x) V4`, the source-frame representation at Taylor order `m` in the test field `chi`, residual index `R4`, frame `V4`. By exact character averaging over the 384-element group,

```
dim Hom_{B4}(G_m, V) = (1/384) sum_{g in B4} chi_{G_m}(g) chi_V(g),
chi_{G_m}(g) = chi_{Sym^m R4}(g) * chi_{R4}(g) * chi_{V4}(g),
chi_{V4}(g) = (chi_{L2}(g)^2 + chi_{L2}(g^2))/2.
```

**Theorem 2.** For `m=0..6`:

| `m` | `0` | `1` | `2` | `3` | `4` | `5` | `6` |
|---|---:|---:|---:|---:|---:|---:|---:|
| ambient `V6big` (`dim 780`) | 0 | 1373 | 0 | 6841 | 0 | 19142 | 0 |
| **physical `V6` (`dim 500`)** | **0** | **889** | **0** | **4413** | **0** | **12326** | **0** |
| ambient minus physical | 0 | 484 | 0 | 2428 | 0 | 6816 | 0 |

The physical quotient character from Theorem 1 gives the middle row; the ambient control row reproduces the prior ambient computation exactly. The difference is the character of the identity kernel `K6`; in particular `484` of the `1373` ambient first-order maps are pure identity artifacts.

## 5. Consequence for the first-order `d_C=6` decision and ledger movement

1. **Order zero (`m=0`).** `Hom_{B4}(R4 (x) V4, V6)=0` remains exact (`0`), confirming the order-zero selection rule on the physical dictionary.
2. **First order (`m=1, w=6, d_C=6`).** The physical channel space is nonzero, of dimension `889` (not `1373`); the quotient does not kill it. Therefore `B4` symmetry alone allows a first-order weight-6 dimension-6 residual-frame channel.
3. **Errata / corrected statements.**
   - The quoted ambient multiplicity `1373` must not be presented as the physical-dictionary multiplicity; the physical value is `889`, and `1373` belongs to the formal ambient before Bianchi/Ricci quotients.
   - The prior inference "nonzero in `V6big` => nonzero in `V6`" is logically invalid in general because the finite-group surjection splits; here the conclusion survives only because the explicit quotient computation gives `889 != 0`, not because of the ambient count.
   - The claimed `sigma=0, kappa<2` upgrade based on order-zero selection fails for the full first-order source: the `m=1, w=6, d_C=6` channel is allowed at first order in the physical dictionary.
4. **Retained margin.** The exact raw-factor identity for `m=1, w=6, d_C=6` and `m=0, w=7, d_C=6` is unchanged; after exact `d_C<=5` subtraction the worst remaining power is `sigma=1` with weight-loss threshold `kappa<1` (and the endpoint/log conditions as previously established). Exact coincident subtraction of `d_C<=5` remains load-bearing.
5. **Scope.** This is a finite representation-theoretic obstruction; it does not prove the actual Wilson OPE coefficient of the `m=1, d_C=6` channel is nonzero, nor does it prove any actual-Wilson `(I1)`, `(H-OPE-ext)`, subtraction, `(I2)`, `E`, Ward/F3, reconstruction or mass-gap statement. Those remain `OPEN`.

## 6. Reproducibility

Run `python3 -u checks.py > checks.log 2>&1`. The script is pure Python 3 stdlib (`itertools`, `random`, `fractions`, `time`), deterministic, reads no external files, and uses exact integer/rational and modular arithmetic. `checks.log` records PASS/FAIL for:

- ambient `V6big` character dimensions and the `(0,1373,0,6841,0,19142,0)` control table;
- `B4` action traces on the reduced 590-dimensional ambient versus exact character formulas;
- representation property of the `L3` coordinate action on generators;
- exact Bianchi relations for evaluated `DF` fields;
- rank `500` mod `P1` (stable for 80 redundant samples) and independently mod `P2`;
- nullspace dimension `90`, annihilation of 30 fresh samples, and kernel character `chi_{L2}*(chi_{J4amb}-chi_{J4})` for all 384 `g`;
- computed `chi_{V6}` equals the analytic quotient character for all 384 `g`;
- physical Hom table `(0,889,0,4413,0,12326,0)`.

The closed-form analytic character cross-check (using only character formulas, no rank computation) is embedded in `checks.py` and independently outputs `dim V6=500` and the same physical Hom table.

## 7. External credits

Internal seed inputs: prior-wave weight-6 ambient Hom computation and order-zero `B4` selection report; channel/subtraction theorem and `(IB_eta)` endpoint analyses; Smith TeX manuscript `sec05.tex` dictionary definitions and `sec07.tex:rem:IB` (Smith, Zenodo 24094979, CC-BY-4.0) for the dictionary identity conventions. No external unlicensed material was copied or used as a proof input. No public repository files were edited; review/commit/push belongs to the permanent integrator.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
