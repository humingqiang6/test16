% База фактов Prolog о семье

% Предикаты: parent(Parent, Child), male(Person), female(Person)

% Определение полов
male(zeus).
male(cronus).
male(poseidon).
male(hades).
male(jason).
male(tom).
male(mark).

female(hera).
female(rhea).
female(artemis).
female(apollo).
female(helen).
female(liz).
female(susan).

% Отношения отцовства
parent(cronus, zeus).
parent(cronus, hera).
parent(cronus, poseidon).
parent(cronus, hades).
parent(zeus, artemis).
parent(zeus, apollo).
parent(zeus, jason).
parent(tom, jason).
parent(tom, helen).
parent(mark, tom).
parent(mark, liz).
parent(susan, tom).
parent(susan, liz).