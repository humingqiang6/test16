% Prolog predicate to check if a number is even
% even(X) succeeds if X is an integer and is even

even(X) :-
    integer(X),          % Ensure X is an integer
    X mod 2 =:= 0.       % Check if remainder when divided by 2 is 0