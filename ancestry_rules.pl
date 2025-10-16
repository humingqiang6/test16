% 定义父母关系
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系：如果X是Y的父母，且Y是Z的父母，则X是Z的祖父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义孙子/孙女关系：如果X是Y的祖父母，则Y是X的孙子/孙女
grandchild(Z, X) :- grandparent(X, Z).

% 定义祖父关系（仅男性）
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% 定义祖母关系（仅女性）
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% 定义性别
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 辅助规则：显示祖孙关系
show_grandparent(X, Z) :- 
    grandparent(X, Z), 
    write(X), write(' is a grandparent of '), write(Z), nl.

show_grandchild(X, Z) :- 
    grandchild(X, Z), 
    write(X), write(' is a grandchild of '), write(Z), nl.