# primesieve

Sieve of Eratosthenes

Lists all the primes ≤ N using the sieve of Eratosthenes, in a functional style: take the head, remove its multiples, repeat.

Based on: Prolog Performance Doctor, mnns

## Usage

```prolog
?- consult('primesieve.pl').

?- run(0, Out).
Out = [].

?- run(1, Out).
Out = [].

?- run(2, Out).
Out = [2].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `primesieve.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
