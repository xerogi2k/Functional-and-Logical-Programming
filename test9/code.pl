/* Предикаты (факты) для родства и пола, чтобы определить правила son, sister, grandma */
% Family database.

parent(bill, joe).
parent(sue, joe).

parent(bill, ann).
parent(sue, ann).

parent(joe, tammy).

parent(paul, jim).
parent(mary, jim).

parent(ann, bob).
parent(jim, bob).

male(bill).
male(paul).
male(joe).
male(jim).
male(bob).

female(sue).
female(mary).
female(ann).
female(tammy).

/* Правила son, grandma, grandson, sister, aunt, sibling, cousin */
% son(X): X это сын если X - мужчина и имеет хотя бы одного родителя.
son(X) :-
    male(X),
    parent(_, X).

% grandma(X, Y): X это бабушка для Y, если X - женщина, X - родитель Z, Z - родитель Y.
grandma(X, Y) :-
    female(X),
    parent(X, Z),
    parent(Z, Y).

% grandson(X, Y): X это внук для Y, если X - мужчина, Y — родитель Z, Z — родитель X.
grandson(X, Y) :-
    male(X),
    parent(Y, Z),
    parent(Z, X).

% sister(X, Y): Y это сестра для X, если Y - женщина, у X и Y хотя бы один общий родитель.
% Такой порядок нужен для соответствия с заданием: sister(joe, X) даст X = ann.
sister(X, Y) :-
    female(Y),
    common_parents(X, Y, [_|_]),
    X \= Y.

% aunt(X, Y): X — тетя Y, если P — родитель Y, X — сестра P.
aunt(X, Y) :-
    parent(P, Y),
    sister(P, X).

% sibling(X, Y): X и Y должня иметь хотя бы одного общего родителя.
sibling(X, Y) :-
    common_parents(X, Y, [_|_]),
    X \= Y.

% common_parents(X, Y, Parents): Найти общего родителя, setof - собери все значения P, удовлетворяющие условию, в отсортированный список без дубликатов.
common_parents(X, Y, Parents) :-
    setof(P, (parent(P, X), parent(P, Y)), Parents).

% cousin(X, Y): X и Y двоюродные, если PX — родитель X, PY — родитель Y, PX и PY — брат/сестра.
cousin(X, Y) :-
    parent(PX, X),
    parent(PY, Y),
    sibling(PX, PY),
    X \= Y.

/* Предикаты (факты) для хобби, чтобы определить правила four_hobbies, same_hobbies */
% Hobbies database.

likes(ellen, reading).

likes(john, computers).
likes(john, badminton).
likes(john, photo).
likes(john, reading).

likes(leonard, badminton).

likes(eric, swimming).
likes(eric, badminton).
likes(eric, chess).
likes(eric, game).

likes(paul, swimming).

% four_hobbies(X): X имеет четыре хобби, если можно собрать список всех его хобби и длина этого списка равна 4.
four_hobbies(X) :-
    setof(Hobby, likes(X, Hobby), Hobbies),
    length(Hobbies, 4).

% same_hobbies(X, Y): X и Y имеют общее хобби, если существует такое Hobby, которое нравится и X, и Y.
same_hobbies(X, Y) :-
    likes(X, Hobby),
    likes(Y, Hobby),
    X \= Y.