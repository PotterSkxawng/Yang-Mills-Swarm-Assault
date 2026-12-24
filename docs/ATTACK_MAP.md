# Attack map

This page maps the mathematical structure of the archive. The goal is to solve the whole
Clay problem: prove existence of a non-trivial four-dimensional quantum Yang-Mills theory
for every compact simple gauge group and prove a positive mass gap. The map connects 1009
curated reports, 20 numbered open problems, 51 primary-source claims, and 172 Lean source
files into one view of the attack. It separates the open targets, the proved reductions
that connect them, the testbeds and obstructions that constrain a proof, and the routes
that are closed. For labels and precedence, see [Evidence policy](EVIDENCE_POLICY.md). For
corrections, see [Errata](../ERRATA.md).

## Top-level decomposition

The Clay problem asks for a non-trivial four-dimensional quantum Yang-Mills theory for every
compact simple gauge group, with Wightman or Osterwalder-Schrader properties and a positive
mass gap. In this archive the work splits into an existence chain and two mass-gap targets.

```mermaid
flowchart TD
    Q["Clay problem<br/>existence + mass gap for every compact simple group"] --> X["Existence chain"]
    Q --> G["Mass-gap side"]
    G --> A["Target A: principal-box spectral estimate"]
    G --> B["Target B: diagonal block averaging (H2)"]
    X --> X1["Audited Balaban inputs"]
    X --> X2["One-loop and two-loop chain, literal L10"]
    X --> X3["UV transfer, OS reconstruction, (I1)/(I2)"]
    A --> A1["Exact spectral form X(s) = log(1 + sum exp(-s E_j))"]
    A --> A2["Smith-Wilson identity and trace/flux criteria"]
    A --> A3["Open: uniform Wilson trace or continuum limit"]
    B --> B1["Schur, SDPI, averaged split algebra"]
    B --> B2["Gaussian, Ising, and U(1) testbeds"]
    B --> B3["Open: Wilson BL / X_avg and intermediate laws"]
    X1 --> XP["Printed input package with explicit residual obligations"]
    X2 --> XP
    X3 --> XP
    XT["Full constructive continuum limit"] --> DONE["Complete Clay proof"]
    A3 --> DONE
    B3 --> DONE
    XP --> DONE
    classDef open fill:#eef2ff,stroke:#3730a3,color:#111827;
    classDef target fill:#fff7ed,stroke:#c2410c,color:#111827;
    classDef goal fill:#ecfdf5,stroke:#047857,color:#111827;
    class A,B,X target;
    class A3,B3,XP,XT open;
    class DONE goal;
```

The two mass-gap targets are independent in the archive. No proved implication closes either
one from the other for the actual Wilson measure. The existence chain is separate as well:
proving existence would not supply the uniform mass-gap estimate, and a mass-gap estimate
does not supply the continuum construction.

## Target A: principal-box spectral estimate

The finite-volume transfer trace has the exact spectral form

`X(s) = log(1 + sum_j exp(-s E_j))`

for a finite-volume transfer spectrum. The threshold `X(s) <= 1/8192` is equivalent to a
uniform gap-density-trace condition with explicit constants. The Smith-Wilson identity
relates the Smith defect to a Wilson defect at rescaled coupling and fixed physical side.
Together with the trace, twist, flux, and zero-flux criteria, this reduces the mass-gap
estimate to a single finite-box weak-coupling bound, or to a continuum spectral limit at
one principal box.

| Component | Status | Primary reports |
| --- | --- | --- |
| Exact finite-N spectral reconstruction | Proved | [PRINCIPAL_BOX_ATTACK.md](../research/PRINCIPAL_BOX_ATTACK.md), [RENORMALIZED_SPECTRUM.md](../research/RENORMALIZED_SPECTRUM.md) |
| Mixed-aspect comparison and sharp threshold | Proved | [MAC_REFEREE.md](../research/MAC_REFEREE.md), [THRESHOLDS.md](../research/THRESHOLDS.md) |
| Smith-Wilson identity and dyadic reduction | Proved | [SMITH_AUDIT.md](../research/SMITH_AUDIT.md), [THRESHOLDS.md](../research/THRESHOLDS.md) |
| Finite-volume trace, twist, and flux criteria | Proved reductions | [FVC_THEOREM.md](../research/FVC_THEOREM.md), [FVC_VERIFY.md](../research/FVC_VERIFY.md), [TWIST_FVC_BRIDGE.md](../research/TWIST_FVC_BRIDGE.md), [ZERO_FLUX_TRACE.md](../research/ZERO_FLUX_TRACE.md) |
| Positivity and multi-mode bounds | Proved inequalities | [TRACE_POSITIVITY.md](../research/TRACE_POSITIVITY.md) |
| Continuum Hamiltonian and spectral limit | Conditional / open | [RENORMALIZED_SPECTRUM.md](../research/RENORMALIZED_SPECTRUM.md), [PRINCIPAL_BOX_ATTACK.md](../research/PRINCIPAL_BOX_ATTACK.md) |
| Uniform Wilson bound at the crossover | Open | [OPEN_PROBLEMS.md](../OPEN_PROBLEMS.md) items 1 to 5 |

The obstacle is quantitative, not definitional. Controlled strong-coupling estimates stop
near inverse coupling `0.36`, while the weak-coupling tuning runs to inverse coupling of order
`10^8`. The remaining input is a finite-box bound or continuum spectral control at the
crossover, where free gluons, constant holonomies, and flux sectors all contribute.

## Target B: diagonal block averaging (H2)

The block-averaging route asks for a two-block Dirichlet-form inequality with uniform
constant `C_A` and a summable product of the `C_B` factors along every intermediate law of
a dyadic tower. The base-scale hypothesis `(H1)` is supplied on the diagonal tower by a
proved block-propagation estimate. The missing input is the uniform split inequality
`(H2)`, including all intermediate non-Wilson laws.

| Component | Status | Primary reports |
| --- | --- | --- |
| Exact Schur and SDPI reductions | Proved algebra | [H2_SECOND_MOMENT.md](../research/H2_SECOND_MOMENT.md), [SDPI_GRAM_CLOSE.md](../research/SDPI_GRAM_CLOSE.md), [SDPI_VERIFY.md](../research/SDPI_VERIFY.md) |
| Averaged split theorem and operator form | Proved conditional | [XAVG_RP.md](../research/XAVG_RP.md), [BL_SCALING.md](../research/BL_SCALING.md) |
| Boundary-layer scaling and sharpness | Partial; p=1 sharp | [BL_SCALING.md](../research/BL_SCALING.md), [M2_COHERENCE.md](../research/M2_COHERENCE.md) |
| Gaussian, Ising, and compact U(1) testbeds | Proved obstructions or exact data | [GAUSSIAN_4D_ALLCHAOS.md](../research/GAUSSIAN_4D_ALLCHAOS.md), [MAXWELL_ALIAS_TWOLOOP.md](../research/MAXWELL_ALIAS_TWOLOOP.md), [U1_FAILURE_THEOREM.md](../research/U1_FAILURE_THEOREM.md), [U1_FAILURE_MODE.md](../research/U1_FAILURE_MODE.md) |
| Separation and repaired no-go results | Proved in stated classes | [NOGO_REPAIRED.md](../research/NOGO_REPAIRED.md), [SEPARATION_THEOREMS.md](../research/SEPARATION_THEOREMS.md), [WALLS_BRIDGE_ATTACK.md](../research/WALLS_BRIDGE_ATTACK.md) |
| Wilson boundary-layer and all-function bounds | Open | [OPEN_PROBLEMS.md](../OPEN_PROBLEMS.md) items 6 to 10 |

Three facts shape the open target. Generic reflection positivity, density-ratio, or
coarse-product arguments admit explicit counterexamples. Compact U(1) satisfies diagonal
positivity at strong coupling but fails the fine block inequality. Actual blocked laws are
not Wilson and not Gaussian, so the uniform bounds must hold across every intermediate law.

## Existence chain and L10

The existence side follows the Smith one-loop construction and its printed Balaban inputs.
The archive audits which steps are printed, which are conditional, and which remain open.
Literal L10 asks for uniform control of the second-order one-step remainder, the local
cancellation package, history-uniform two-loop coefficient behavior, and a tail bound.

| Component | Status | Primary reports |
| --- | --- | --- |
| Balaban input audit | Printed statements checked | [BALABAN_INPUT_VERIFY.md](../research/BALABAN_INPUT_VERIFY.md) |
| Smith sections and one-loop chain | Audited conditional chain | [SMITH_AUDIT.md](../research/SMITH_AUDIT.md), [SMITH_SECTIONS7_11.md](../research/SMITH_SECTIONS7_11.md) |
| Literal L10 and two-loop flow | Open | [L10_LITERAL.md](../research/L10_LITERAL.md), [L10_TWOLOOP.md](../research/L10_TWOLOOP.md), [L10_RECONCILIATION.md](../research/L10_RECONCILIATION.md) |
| Volume barrier and exact RG tail | Sharp obstruction; exact RG condition open | [VOLUME_BARRIER_LEMMA.md](../research/VOLUME_BARRIER_LEMMA.md) |
| UV transfer and OS reconstruction | Open `(I1)/(I2)` and reconstruction steps | [UV_OS_RECONSTRUCTION.md](../research/UV_OS_RECONSTRUCTION.md) |

## Closed routes and sharp counterexamples

A closed route stays visible so later work does not repeat it. The table lists the main
obstructions and the statement class in which each applies.

| Route | Obstruction | Where it applies |
| --- | --- | --- |
| Abelian diagonal block positivity | Compact U(1) satisfies diagonal positivity at strong coupling but fails the fine block inequality | Abelian testbed; not a Wilson counterexample |
| Full dual-character block inequality | Parity 2-cocycle sectors violate the full inequality | Dual-character formulation |
| Pure-link gauge separation | A gauge-invariant pure-link model satisfies diagonal block and local bounds while its Smith defect is `45 log 2` | Constrained class; shows the need for a Wilson trace bridge |
| Reflection-positivity-only bounds | Reflection-positive Gaussian laws violate the boundary-layer norm and fixed-constant `eps_X` bounds | Abstract positive-transfer class |
| Density-ratio bounds | Reference-Haar entropy and chi-square certificates pay cube volume | Fixed-reference comparison |
| Straight-path massless Maxwell | `C_A^min ~ L^2` and `C_B^infinity > 1` | Free Gaussian first-chaos testbed |
| Chessboard and infrared bounds | Gap-blind at weak coupling; strong-coupling windows stop near `0.36` | Cluster-expansion routes |
| Local Borel support | A `t = 2` logarithmic branch sits below `c_* = 3 pi^2 / 11` | Local all-fundamental graph terms |
| `S1_5` as a target | Strictly stronger than the defect estimate; not equivalent | Retired target |
| Factor-7 flux-gap bound | Not a consequence of the defect estimate in general | Withdrawn in [ERRATA.md](../ERRATA.md) |

## Evidence flow

Every statement in the archive moves through the same record structure. Reports carry
explicit labels and hypotheses; the summary records consolidate the map; errata take
precedence when a later audit changes a statement.

```mermaid
flowchart LR
    L["Primary sources and ledger"] --> R["Research reports<br/>definitions, proofs, counterexamples, computations"]
    R --> E["Evidence labels and hypotheses"]
    E --> S["Status, Results, Open problems"]
    E --> C["Consolidated review"]
    A["Audits and corrections"] --> X["Errata precedence"]
    X --> R
    X --> S
    R --> F["Lean deterministic cores"]
    F --> V["Axiom and statement-fidelity audits"]
    V --> S
    classDef source fill:#f8fafc,stroke:#475569,color:#111827;
    classDef record fill:#eef2ff,stroke:#3730a3,color:#111827;
    classDef audit fill:#fff7ed,stroke:#c2410c,color:#111827;
    class L,R,F source;
    class E,S,C record;
    class A,X,V audit;
```

The diagram shows precedence: corrections in [Errata](../ERRATA.md) override older wording
in reports and summaries. Reports in `research/` are working documents with local labels.
The consolidated review and the Lean fidelity audit record independent checks.

## Open inputs at a glance

The numbered list in [Open problems](../OPEN_PROBLEMS.md) is canonical. The compact version
below shows the four missing blocks that control the current attack surface.

1. **Uniform principal-box spectrum.** A fixed-box Wilson trace bound or the equivalent
   continuum spectral limit at the crossover.
2. **Uniform block averaging.** Wilson boundary-layer, averaged exterior, and SDPI bounds,
   including every intermediate law.
3. **Constructive existence chain.** Literal L10, local cancellation, history-uniform
   coefficients, volume-uniform remainders, UV transfer, and OS reconstruction.
4. **No-go frontier.** A gauge-invariant UV-wing covariance witness, Borel cancellation, or
   a sharp bridge between the mass-gap and block targets.

## See also

- [Repository architecture](ARCHITECTURE.md) for the evidence flow and file layout.
- [Evidence policy](EVIDENCE_POLICY.md) for the label vocabulary and precedence rules.
- [Reading paths](READING_PATHS.md) for role-based routes through the archive.
- [Research index](../research/INDEX.md) for the full report list.
- [Status](../STATUS.md), [Results](../RESULTS.md), [Open problems](../OPEN_PROBLEMS.md), and [Errata](../ERRATA.md).
