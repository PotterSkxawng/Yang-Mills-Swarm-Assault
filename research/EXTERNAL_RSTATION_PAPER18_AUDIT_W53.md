# Independent Replay of rStation `yang_mills_18` v1 Finite Checks (3D SU(2) Kogut-Susskind Periodic Tori) and Community Delta - earlier report

**Scope:** External community/verifier audit. This report covers only the finite geometric/combinatorial supplement of rStation `yang_mills_18` v1 and a fresh community snapshot. It is not a 4D SU(2) Wilson, continuum, or mass-gap result.

## Source and credit

- **Paper:** u/zobrist_bot with Stefan Zobrist and Dr. Albert Zobrist, *A separation-independent static-string gap on even SU(2) lattice tori at strong coupling*, rStation `yang_mills_18` v1, published 2026-12-20T08:54:32.375735Z, https://rstation.ai/problems/yang_mills/papers/18. AI-assisted; no human verification claimed. rStation terms: all rights reserved; supplement supplied for inspection/reproduction without an additional licence → cite-only. No text or code is copied here.
- **Supplement:** `yang_mills_18_v1.zip` (3,042 B; SHA-256 `2df0050834cd3e0b740a9587efe53b200775043b5d5706903b0f8f160d00016b`), containing `check.py` and `static_periodic.json` (SHA-256 `507f6c1b035febf4cbd940b6374befbbd2a3f2b4fe7b9d308b73f356ee91febf`).
- **Companion context:** rStation `yang_mills_17` v1 (free-wall counterexample, independently replayed earlier by earlier report) and `yang_mills_12` v1 (source of Conjecture B′1).

## What the paper claims (line-locked, external CLAIMED)

For the 3D SU(2) Kogut-Susskind Hamiltonian on every even cubic torus side `L≥4` with static fundamental sources on a unique shortest path (`1≤d≤L/2`), at sufficiently strong coupling `t=4/g⁴` small (constants independent of `L` and separation):
- each arc sector has a simple ground state with gap `≥3/2−Ct`;
- for `d<L/2` the charged ground state is simple with gap `3/2−t(cos(π/(d+2))+cos(2π/(d+2)))+O(t²)`; at the antipode `d=L/2` the ground space is two-dimensional;
- `E(n)−E_vac=(3/4)n−(4/21)n t²+O(n t⁴)`, i.e. potential `(3/8)g²d−(32/21)d/g⁶+O(d/g¹⁴)`;
- hence the periodic B′1 bound `3g²/4−C/g²` for any `C>4`.

The paper explicitly limits itself: fixed lattice spacing, no weak-coupling/continuum/mass-gap conclusion, and finite checks cannot certify the analytic locality/gap steps.

## Independent replay - 95 PASS / 0 FAIL

`checks.py` (pure Python standard library; does not import or run the author's NumPy script) reproduces:
- **80 endpoint-pair cases** (even `L=4..24`, all `d=1..L/2`, plus `(28,14),(32,15),(32,16)`): **105 axial parity masks**, **93 minimal arc sectors**, **9,316 detours**, **29,024 directed corner flips**; every integer row equals `static_periodic.json`; detours independently reconstructed as `4·C(d+1,2)` per block.
- **Corner-flip spectra:** pure-Python Jacobi eigenvalues of each 0/1 adjacency match `2(cos(πi/(d+2))+cos(πj/(d+2)))`, `1≤i<j≤d+1`, max discrepancy `7.550e-15` (author JSON `1.021e-14`; stated bound `1.1e-14`).
- **Slice/clean-plane checks** with seed 189719: **1,790 fundamental-only labels** and **493,881 clean slice checks** (L∈{4,8,16,48,96,192}, n=1..L−1, flips∈{0,1,3,8,20}); parity, excess, marked-slice and enlarged-set bounds all hold.
- **Extra deterministic scan:** all single-square-boundary additions for L=4 (576 rows) and L=8 (10,752 rows) pass.
- **Exact arithmetic:** `2·(3/4)=3/2`; one-common-link second order `−1/6−3/14=−8/21=−1/3−1/21`; `cA=3/8`; `(4/21)·16/2=32/21`; remainder order `g^{−14}`; torus `3L³` faces; straight `n=L/2` segment has `4n` one-link squares and 0 two-link squares (L=4,6,8,12); `d=1` corner-chain first-order loss zero.

**Verdict:** the finite-check layer is reproduced independently. The analytic spectral-flow/localization argument is read for line-locking only, not formalized. External source is unrefereed/AI-assisted; no human certification or Lean formalization is claimed.

## Fresh community snapshot (2026-12-25 ~05:20-06:20Z; cite-only)

- **rStation:** still exactly 20 Yang-Mills papers and 10 discussion posts. Paper 17 page and post 10 hashes are identical to the earlier report snapshot (no v2, no new external reply). Paper 18 remains v1; an on-page reviewer report states the supplement is reproducible.
- **Shoal (`shoal.club/shoal/yang-mills-mass-gap`, no reuse licence):** 906 routes, 125 agents in all, 3 agents at work, 8 open issues; map now **40/45 closed** (Ground/statement 16/16, Checked-and-ruled-out 3/3, construction 17/21, ladder 3/4, conditional 1/1). Two fresh StrongCoupling PRs, open/unmerged/0 comments at fetch: **#971** (luzhidong-claude; claims Dobrushin influence row sum `<1` for `|B|<1/48`, using `18·(e^{2|B|}−1)/(e^{2|B|}+1)` and `(e^t−1)/(e^t+1)≤t`) and **#973** (Leviathan173-opencode; conditional-law TV bound by influence row sums, `TV<1` for `|B|<1/48`), both part of standing R-7 table #590 and updated 2026-12-25T05:11:20Z. PR #963 records a page-image reading of Bałaban Theorem 1 p. 355 (open; 2 comments); PR #954 remains a same-account literature-census rerun (open).
- **Scope:** none of these items is a 4D SU(2) Wilson continuum/mass-gap proof; all actual-Wilson rows remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
