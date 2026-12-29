# Rotated-anisotropic four-field Gaussian local RP/PSTS separator for the tuned-box criterion

**Scope:** model-class transfer systems only. This card makes no claim about actual 4D SU(2) Wilson lattice gauge theory; all actual-Wilson and Clay-level targets remain open.

## Result

Let `c = 1/8192`, `N >= 2`, and consider four real Gaussian fields `phi^(1),...,phi^(4)` on a 4D torus with sides `n = (n_1,n_2,n_3,n_4)`, all `n_mu >= 3`. Field `mu` has nearest-neighbour quadratic couplings `c_{mu,nu} = N^2` when `nu = mu` and `c_{mu,nu} = 1` otherwise, plus mass term `1/2`. With `V(n)=prod n_mu` and per-site normalization `b_N = (1/2) log((4N^2+13)/(2pi))`, the partition function is

`Z(n) = prod_{mu=1}^4 prod_{k in dual torus} sqrt(q_max / q_mu(k))`,  `q_mu(k) = 1 + sum_nu 4 c_{mu,nu} sin^2(pi j_nu / n_nu)`,  `q_max = 4N^2+13`.

Then `1 <= q_mu(k) <= q_max`, so `Z(n) >= 1`; and a permutation of the four side lengths permutes the four fields, so `Z(pi n) = Z(n)` for every permutation `pi`. For every spatial torus `s` there is an explicit symmetric positive trace-class (hence Hilbert-Schmidt) Mehler transfer operator `T_s` with `Z(s,M) = Tr T_s^M` for all `M >= 3`. The model is local and reflection-positive, has strictly positive transfer kernels, a simple top eigenvalue (unique vacuum), and genuine nearest-neighbour coupling in all three spatial directions; all four fields are coupled in time, so there are no static spectator fields.

Its normalized transfer spectrum gives second eigenvalue ratio `r_1 = exp(-omega_{4,0})` with `omega_{4,0} = arccosh(1 + 1/(2N^2))`, so the physical gap is `-N log r_1 = N omega_{4,0} in [1/2, 1]` uniformly in `N` and the torus.

## Failure of the tuned-box criterion

The tuned-box criterion `(B_tun)` asks: there exist `t0 > 0` and `N0` such that for every `N >= N0` there is an integer `T0` with `3 <= T0 <= N t0` and `X_{N,T0} = log Tr R_{N,T0}^{T0} <= c`. Here `R` is the normalized transfer operator on spatial torus `(2T)^3`.

For this family, `X_{N,T} >= X^(4)_{N,T}`, where field 4 is the anisotropic Gaussian studied previously (`N^2` time coupling, `1` spatial couplings). For every fixed `t0 > 0`, with `q(t0) = -log(1 - e^{-4 t0})` and

`N0(t0) = max(24, ceil(3/t0), floor(4 (c/q(t0))^{1/3}) + 1)`,

every `N >= N0(t0)` and every integer `3 <= T <= N t0` satisfies `X_{N,T} > c`: Case A (`T <= N/8`) gives `X >= (2T)^3 log 2 >= 216 log 2 > 108 > c`; Case B (`N/8 < T <= N t0`) gives `X > (N/4)^3 q(t0) > c`. In particular `N0(1) = 24`, and at `T = 3`, `X_{N,3} >= 216 e^{-6} > 8/27 > c` for every `N >= 2`. Hence `(B_tun)` fails for every `t0 > 0`.

The interacting non-factorized variant adds a four-field symmetric on-site interaction of strength `1/(384 N^5)`; Loewner interlacing keeps the uniform gap and yields `X_{N,T} > 71 > c` on every tuned box for all `t0 > 0`.

## What this does and does not settle

- It refutes the literal local reflection-positive PSTS tuned-box implication (local reflection positivity, strict positivity, unique vacuum, PSTS permutation/transfer axioms, uniform physical gap, genuine spatial coupling) in the model class.
- The construction factorizes over four Gaussian species; each field is individually anisotropic. It does not address a strengthened single-field, per-field-isotropic, irreducible or non-Gaussian interacting frontier.
- For a single-field hypercubic-isotropic finite-range reflection-positive Gaussian chain, reflection positivity forces the precision symbol to be ultralocal or nearest-neighbour; these models satisfy `(B_tun)` with explicit uniform constants `t0(gamma) = ceil((4/gamma)(2^20 - 1)) + 1`.
- The exact missing quantitative hypothesis for a forcing theorem is a uniform low-energy spectral-density/heat-trace envelope (or uniform propagation velocity / dynamical mixing): the separators have `M_{N,T}(E)` of order `N^3` at bounded physical energy `E`.
- All actual 4D SU(2) Wilson statements and Clay-level targets remain open.

## Verification

Exact rational and interval certificates: separator hypotheses and `(B_tun)` constants, 39 and 56 checks passing; interacting stability, 43 checks; single-field Gaussian and finite-range closure, 38 and 52 checks; certified rational testbeds, 58 and 62 checks. Independent clean-room replay: 83 checks with 12 dependency pins, 23 anchors, and 13/13 corruption controls detected. Hostile audits and red-team checks: 63, 51, 61 and 57 checks. All numbers are deterministic exact-arithmetic certificates; model-class scope only.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
