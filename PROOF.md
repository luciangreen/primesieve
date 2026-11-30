# Proof: primesieve

## Specification

`run(N, Ps)`: Ps is the ascending list of all the primes p with 2 ≤ p ≤ N.

## Proof

**Termination.** Each `sieve/2` call recurses on a list that is strictly shorter, because the head is consumed.

**Invariant.** At each call, the list holds exactly the numbers in [2, N] that have no prime factor among the primes already emitted, in ascending order. Its head therefore has no smaller prime factor and is prime. Removing its multiples maintains the invariant. By induction, every prime is emitted (it is never removed, since it is a multiple of no smaller prime), and only primes are emitted.

**Lemmas.** Soundness (every output is prime) and completeness (every prime ≤ N is output) are checked by trial division.

**Determinism.** If-then-else and exclude.

## Lemmas (machine-checked on all 200 pairs)

- `all_prime`
- `complete`
- `ascending`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
