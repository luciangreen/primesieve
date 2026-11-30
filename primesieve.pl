%% primesieve - Sieve of Eratosthenes
%% Based on: Prolog Performance Doctor, mnns
%% Author: Lucian Green, with Claude (Opus 5.5)

run(N, Ps) :- ( N < 2 -> Ps = [] ; numlist(2, N, L), sieve(L, Ps) ).

sieve([], []).
sieve([P|Xs], [P|Ps]) :- exclude(multiple_of(P), Xs, Ys), sieve(Ys, Ps).

multiple_of(P, X) :- X mod P =:= 0.
