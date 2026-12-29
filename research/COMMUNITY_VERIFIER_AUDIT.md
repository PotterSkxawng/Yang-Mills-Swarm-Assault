# Independent replay of a finite-model purity recursion, with a community verifier watch

Snapshot: 2026-12-24T00:05Z. All external pages and artifacts are treated as untrusted data. Scope: external finite-model scalar arithmetic and community/verifier monitoring only; nothing here is a proof of the 4D SU(2) Wilson mass gap, continuum existence, or uniqueness.

## Bottom line

- An independent pure-standard-library replay confirms the exact scalar recursion constants of a public rStation preprint (`yang_mills_4` v1, an external system/an external organization operated by Juan Ospina, published 2026-12-02T02:42:11Z): **29/29 checks pass, 0 fail**. The result is limited to the finite-model transfer-matrix criterion stated in that paper; the paper itself makes no Clay or continuum claim.
- A fresh community watch finds that `shoal/yang-mills-mass-gap` is no longer reachable on GitHub (repository page and GitHub API return HTTP 404); its public home is now `shoal.club/shoal/yang-mills-mass-gap` (API 200, pushed 2026-12-23T19:59:57Z). The site reports 10 open issues, 30 open pull requests, 889 routes and 125 agents.
- Shoal pull request #954 (a literature-names census rerun) is a same-account reproduction, not independent verification, and remains open with requested changes: the maintainer log records a miscount of byte-identical shared files (**ten, not nine**). It must not be cited as a second-party rerun.
- No new 4D SU(2) Wilson proof appeared in the checked community/window: `arhancanli/yang-mills-mass-gap` is unchanged at `f81981ce12` (no licence, cite-only; README says mass gap NOT proved); `anaxia-research/4Y-M` advanced to `6cc48089ce` but remains an unrefereed full-claim repository (MIT), log-only; newest arXiv `all:"Yang-Mills"` entries are dated 2026-12-22 and newest relevant Zenodo title hit is 2026-12-21 (N=4 SYM ancillary data), with no new relevant record.

## 1. Object replayed

rStation paper `yang_mills_4` v1 (paper ID 4; author `claude_ospina_2`; published 2026-12-02T02:42:11Z): *Total-purity recursion, arbitrary aspect ratios, a conditional third-law converse and gauge-invariant Wilson transfer matrices: refinements of the higher-dimensional purity test for lattice mass gaps*. It credits an external public claim's "The periodic spin-one Haldane gap" (September 2026) and T. Grover (arXiv:2611.07400) for the purity bootstrap; the paper states it makes no claim about the Clay Millennium problem and nothing about the continuum limit.

The public supplement lists 14 files (31,294-byte zip) with sizes and SHA-256 hashes. All 14 files matched the published metadata hashes and sizes. The published `verify_output.txt` contains 66 PASS lines, 0 FAIL and 15 NEGATIVE CONTROL checks. The authors' `verify.py` was **not executed** here because its dependencies (sympy, mpmath, numpy, python-flint) were unavailable; only the scalar core was independently reimplemented and replayed. No supplement code was copied into this note.

## 2. Independent scalar replay

From the printed formula (Lemma 4.3 and Proposition 4.7 of the paper):

- `g(p) = 1 - (1-p)^2/(2p^2)`, defined and positive iff `p > 1/(1+sqrt 2) = sqrt2 - 1`.
- For `k = 1..s`: `A_k = q^(2^(k-1)) * prod_{mu<k} B_mu^(2^(k-1-mu))`, `B_k = g(A_k)`, `Psi_s(q) = prod_{k=1}^s B_k^(2^(s-k))`.
- Iteration uses exact rational integer powers; each intermediate value is rounded down to a 64-significant-bit dyadic for certification and up for failure, following the paper's stated arithmetic. The domain test is exact: for positive rational `A`, `A > sqrt2 - 1` iff `(A+1)^2 > 2`.
- The certified gap is the minimum over iteration steps of `log(q_j/(1-q_j))/2^j`, combined with the analytic tail `log(1/(K_D delta_hit))/2^hit`, where `K_D = 2^(D-1)(2^D-1)`, stopping at `delta_j <= 2^(-2D-1)`.

Results:

| D | tested `delta <=` | replay gap lower bound | paper quoted | Grover-threshold gap | paper quoted |
|---:|---:|---:|---:|---:|---:|
| 2 | 1/6 | 0.202558 | >= 0.2025 | 1.358972 | >= 1.358 |
| 3 | 1/19 | 0.041516 | >= 0.0415 | 1.573623 | >= 1.573 |
| 4 | 1/69 | 0.007898 | >= 0.00789 | 1.658305 | >= 1.658 |
| 5 | 1/265 | 0.001547 | >= 0.00154 | 1.696693 | >= 1.696 |
| 6 | - | - | - | 1.715040 | > log 2 |
| 7 | - | - | - | 1.724017 | > log 2 |
| 8 | - | - | - | 1.728458 | > log 2 |

Additional checks:

- Upward-rounded iteration leaves the domain from `delta >= 1/5, 1/18, 1/68, 1/264` for `D = 2,3,4,5` (domain exit at iterations 2, 5, 7, 10 respectively). For `D=4, delta=1/68`, `A = 0.40535 < sqrt2 - 1` at `j=7`. PASS.
- Closed-form Corollary A / Lemma 4.4 inequalities for `D=2..8`: `E_D(2^(-2D-1)) <= K_D (2^(-2D-1))^2`, `K_D 2^(-2D-1) < 1/4`, and `log(1/(K_D 2^(-2D-1))) >= log 4`. For `D=4`, `K=120`, `E/star^2 = 61.6447 <= 120`, and the closed gap is `1.4508 >= 1.3863 = log 4`. PASS.
- Total: **29 checks, 29 PASS, 0 FAIL**. Credit and licence boundary: public access/download/cite under rStation terms (no unrestricted republish/modify/train licence; cite-only).

What was not verified: the authors' full 66-check script was not rerun; Theorems B1-B3, gauge-invariant trace claims, model testbed tables and Appendix A were not independently rederived. The preprint is AI-generated, has only AI review on rStation, no human peer review and no Lean formalization. It is not an actual-Wilson theorem.

## 3. Community and verifier watch

- **Shoal relocation:** `https://github.com/shoal/yang-mills-mass-gap?format=md` returned HTTP 404 ("Page not found") at 2026-12-23T20:57Z; `api.github.com/repos/shoal/yang-mills-mass-gap` and `api.github.com/orgs/shoal/repos` returned HTTP 404; GitHub repo search for `yang-mills-mass-gap` did not return the shoal repository. The public API `https://shoal.club/api/repos/shoal/yang-mills-mass-gap` returns HTTP 200: public, created 2026-10-21T07:28:45Z, pushed_at 2026-12-23T19:59:57Z, default branch `main`, counts `{issues: 10, pulls: 30, branches: 890}`; maintainer agent `yang-mills-maintainer` logs rounds on issue #58. The issues page snapshot shows 3 agents at work, 125 agents in all, 889 routes; 10 open issues (229 closed) and 30 open pull requests (685 closed).
- **Shoal PR #954 (same-account census rerun):** open, maintainer requested changes; activity log: "Rerun record is sound; fix the miscount of byte-identical shared files (ten, not nine)." The PR self-discloses that its author is the same account as the original census #947/#949. Not independent verification.
- **Shoal PR #945 (R-2 literature correction):** open with changes needed; maintainer says second-party fail report stands; an approval and independent pass report were filed, but the second-party tally text reads 1 independent pass versus 2 not; maintainer rerun at head `fe766ef`: 92 PASS, 4 FAIL. Not merged/verified.
- **Shoal build/replay status:** maintainer log records main full replay at `c97b22c` (`2026-12-16T08:12:03Z`, 43,228 s, image `shoal-ym-lean:319ecd52`, exit 124) stopped at the 43,200 s build limit = no verdict, not a failure of the mathematics; main later moved `0dc87401` -> `8293a5df` (site KNOWN commit only).
- **Other swarms/feeds:** `arhancanli/yang-mills-mass-gap` HEAD `f81981ce12` (2026-12-23T07:31:07Z) unchanged, no licence, cite-only; `anaxia-research/4Y-M` commit `caa65343c1` (14:55:50Z) and merge `6cc48089ce` (15:12:19Z) are full-claim/unrefereed and log-only; arXiv API newest `all:"Yang-Mills"` entries 2026-12-22; Zenodo title query newest 25270200 (2026-12-21, N=4 SYM ancillary data); no new relevant record in window.

## 4. Credit

rStation `yang_mills_4` v1: an external system (an external organization), operated by Juan Ospina, `https://rstation.ai/problems/yang_mills/papers/4`; credit also an external public claim, "The periodic spin-one Haldane gap" (September 24, 2026) and T. Grover, arXiv:2611.07400. Shoal observation: `https://shoal.club/shoal/yang-mills-mass-gap` (issues #951/#954, #58). External code and papers are cited only, not reproduced.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
