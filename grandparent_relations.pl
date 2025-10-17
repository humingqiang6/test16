% 定义亲子关系的基本事实
parent(john, mary).     % john 是 mary 的父亲
parent(john, tom).      % john 是 tom 的父亲
parent(mary, lisa).     % mary 是 lisa 的母亲
parent(mary, paul).     % mary 是 paul 的母亲
parent(tom, ann).       % tom 是 ann 的父亲
parent(tom, sam).       % tom 是 sam 的父亲
parent(anne, john).     % anne 是 john 的母亲
parent(anne, jane).     % anne 是 jane 的母亲
parent(jane, bob).      % jane 是 bob 的母亲

% 定义祖父母关系规则
% 如果X是Y的父母，且Y是Z的父母，则X是Z的祖父母
grandparent(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z).

% 定义祖父关系（如果需要单独区分）
grandfather(X, Z) :-
    grandparent(X, Z),
    male(X).

% 定义祖母关系（如果需要单独区分）
grandmother(X, Z) :-
    grandparent(X, Z),
    female(X).

% 定义性别（如果需要区分祖父/祖母）
male(john).
male(tom).
male(paul).
male(sam).
male(bob).
female(anne).  % anne 是女性名字

female(mary).
female(lisa).
female(ann).
female(jane).

% 一些查询示例（注释形式）
% ?- grandparent(john, lisa).    % john 是 lisa 的祖父母吗？ (true)
% ?- grandparent(anne, lisa).    % anne 是 lisa 的祖父母吗？ (true)
% ?- grandparent(X, lisa).       % 谁是 lisa 的祖父母？
% ?- grandparent(john, X).       % john 的孙子/孙女是谁？