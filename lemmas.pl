% Machine-checked lemmas for primesieve: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(all_prime).
lemma_name(complete).
lemma_name(ascending).

lemma(all_prime, _, Ps) :- forall(member(P, Ps), is_prime(P)).
lemma(complete, N, Ps) :- forall((between(2, N, K), is_prime(K)), memberchk(K, Ps)).
lemma(ascending, _, Ps) :- msort(Ps, Ps), sort(Ps, Ps).
is_prime(P) :- P >= 2, M is floor(sqrt(P)), \+ (between(2, M, D), P mod D =:= 0).
