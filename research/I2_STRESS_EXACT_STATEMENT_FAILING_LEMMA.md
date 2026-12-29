# The I2 Stress-Tensor Leaf: Exact Statement, Shortest Chain, and Exact Failing Lemma

**Scope.** Four-dimensional SU(2) Wilson lattice gauge theory in the continuum/RG setting. This note freezes the exact actual-Wilson theorem needed for the stress-tensor Ward input, gives its shortest conditional proof chain, isolates the exact open analytic lemma, and records exact finite channel/representation checks. It does not prove or refute the actual-Wilson input, existence, Ward identity, Wightman reconstruction, mass gap, or the Clay problem.

## 1. Exact statement and uniformity

Let `G=SU(2)` in the fundamental representation, `L>=2` fixed, `h>=h_F` fixed, `a=L^{-N}`, `s_j=aL^j`, `0<=j<N`, and let `mu_a` be the Wilson lattice measure along the RG-selected coupling family `beta_N(h)`, with block fields `V_k`, conditional transports `T_j`, and Ward high-chain source `I_j`. Let `D_j=I_j(V_j)-(T_j I_j)(V_{j+1})` be the martingale increment of the Ward source, and let `F_pi` be any frame-list probe with profile `chi`.

The increment-birth bound is: there exist `eta in (0,1)` and, for every probe `pi`, a constant `C_{pi,eta}<infty` uniform in `j`, `N` (cutoff), lattice volume and trajectory member, such that

    |Cov_{mu_a}(F_pi, D_j)| <= C_{pi,eta} ||chi||_{C^3} L^{(1+eta)(j-N)} ||I_j||_j / ||chi||_infty .

The constant may depend on `G,rho,L,h`, the fixed RG/dictionary data, `pi`, and `eta`, but not on cutoff, volume, or `j`; `eta` is fixed independent of `N,j,chi,volume`. No numerical value of `C_{pi,eta}` or `eta` is supplied in the source.

Equivalently, with the bare Ward density split as `H_nu=H_nu^{<=5}+R_nu` (with `R_nu` of weighted order at least 7) and exact identification/subtraction of the dimension-`<=5` channels `K_j`, a post-subtraction residual-OPE bound

    |connected pairing of a^4 sum_x chi(ax) a^{-7} R_nu(x) with F_pi| <= C_pi a^{-sigma} (1+log(1/a))^Q,

with `sigma<2` and finite `Q`, uniform in cutoff/volume/member, implies the bound above with `eta>0` (threshold `sigma<2` / `1+eta>1`).

Under this input, the Ward/stress theorem produces real `x,y,z` and the dimension-4 local field

    T_{mu nu} = x A_{mu nu} + y delta_{mu nu} A_{mu mu} + z delta_{mu nu} S

of the continuum curvature frame along the common extraction, satisfying the Ward identity on every probe of every scalar-sector list with a local hyperoctahedral-equivariant index contact, conservation away from insertions, canonical normalization on flux probes, nontriviality, and lattice approximation `T_a=sum_A c'_{A,a} B_{A,a}`. Neither the terminal gap hypothesis nor the base OPE joining-scale input enters this Ward/stress path.

## 2. Shortest chain and exact reduction

The source-locked chain is

    increment-birth bound (IB)
      -> frame-transport conditions (FT1),(FT2)
      -> low telescope pairing with the three stress candidates
      -> calibrated coefficients -> Ward identity and stress tensor.

Exact geometric sums underlying the (FT1) bounds (`a=L^{-N}`, `0<eta<1`):

    sum_{j=0}^{N-1} L^{(1+eta)(j-N)} L^{-2j} a^{-1}
      = a^eta (1 - L^{(eta-1)N}) / (1 - L^{eta-1})
      <= a^eta / (1 - L^{eta-1}),

and for the counterterm sum `j=-1,...,N-1` with exponent `L^{(1+eta)(j+1-N)}` the same expression carries the exact extra factor `L^2` and endpoint `N+1`. If a total post-subtraction residual pairing is bounded by `C beta_N a^{2-sigma}(1+log(1/a))^Q` with `sigma<2`, then for any fixed `eta` with `0<eta<min(1,2-sigma)` the logarithmic factor is absorbed into `a^eta` and the (FT1) increment estimate follows. Conversely, summing the per-step increment bound yields the residual pairing bound with `sigma=2-eta<2`.

## 3. Exact failing lemma

The single open analytic lemma is the residual-frame OPE with exact coincident subtraction:

- `W_7=a^{-7} R_nu` (with its renormalized representative, lower-mixing partners, and the frame fields) lies in a fixed finite dictionary with uniform coefficient bounds `|C^C_{W_7,B}(r)| <= C r^{d_C-11}(1+|log mu r|)^P` and remainder `<= C_{n,Psi} g(r)^n r^{-11}` for every `n>=1`;
- all channels of dimension `d_C in {0,4,5}` are identified with the low parts `K_j` and removed by a uniform two-sided coincident-subtraction map, with no leftover contact;
- after subtraction the connected pairing is bounded by `C_pi a^{-sigma}(1+log(1/a))^Q` with `sigma<2` (or the per-step channel form yields a fixed `eta in (0,1)`);
- the extended joining-scale local-norm input `(I1_EXT)` and a positive receiving-atom floor `w_j >= c s_j^kappa (log(1/s_j))^K` with `kappa<2` (or the uniform scale-adaptive version) hold for the extended dictionary.

The source states explicitly that this is not proved: the OPE dictionary does not contain `R_nu`, and the OPE theorem itself assumes the base joining-scale input. The accepted sufficient cut set is `{I1_EXT, OPE_EXT, SUB, FLOOR}`; the actual-Wilson stress-tensor leaf remains open. No actual-Wilson counterexample is known or claimed.

## 4. Exact channel and representation checks

For Taylor order `m`, residual weight `w`, channel dimension `d`, floor exponent `kappa`, damping `theta`, the order-aware raw channel sum has exponent

    sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta),

critical logarithm iff `m+d=w+kappa`; the per-step tolerance is `kappa+eta <= m+d-5+theta`.

For the full parity-truncated Ward source (`m=0, w=7`; `m=1, w=6`; `m=2, w=7`; `w==d==m+1 mod 2`) after exact subtraction of `{0,4,5}`:

    sigma_fixed(kappa,theta) = max(1,kappa) - theta,
    sigma_fixed(kappa,0) = max(1,kappa),
    tolerance kappa+eta <= 2,
    eta_max = min(1, 2-max(1,kappa)),

so the fixed-`eta` threshold is `kappa<2` (window `(0,1)` for `0<=kappa<=1`; `(0,2-kappa]` closed iff the net log power is at most 0, for `1<kappa<2`), not `kappa<1` from the old order-zero single-channel count.

The actual weight-6 dictionary has dimension `500=20+270+210`; its first-order `m=1, w=6, d=6` channel multiplicity is `889` under the lattice hyperoctahedral group (`889=36+473+380` by an independent signed-orbit/Gram certificate), `234` under `SO(4)`, and `120` under `O(4)`. All are nonzero: symmetry and dictionary identities do not kill the first-order `d_C=6` channel. Removing `d_C=6` alone is power-neutral because other first-order channels at even `d>=8` retain baseline `sigma=1` and the order-zero `d=7` channel retains `sigma=kappa`; only removing the entire first-order `m=1` order lowers the exponent to `kappa` (with a critical logarithm at `kappa=0,theta=0`), while the threshold remains `kappa<2` under `eta<1`.

Sharpness in the deterministic channel model: unremoved `d_C=5` has `sigma=2` and fails every fixed `eta in (0,1)` (ratio at `j=0` is `L^{N eta}->infinity`); unremoved `d_C=4` has `sigma=3`; unremoved `d_C=0` has `sigma=7`. At the corrected critical floor `kappa=2`, the fixed-`eta` window is empty, while the cutoff-dependent choice `eta_N=1/N` makes the worst ratio uniformly bounded with exact maximal exponent `2` (constant `L^2`); for `kappa=2+delta` even positive `N`-dependent `eta_N` fails. These are finite/model algebra statements, not statements about the Wilson measure.

## 5. Deterministic verification

All exact arithmetic (`fractions.Fraction`) and source-locator checks are reproducible with a pure-standard-library deterministic script; the checks cover source locators, exact channel sums for several `L,N`, full-source thresholds/windows, low-channel necessity, the critical `kappa=2` boundary, exact geometric sums, weight-6 multiplicity arithmetic, and negative controls (`TOTAL PASS=706 FAIL=0`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
