% List tasks.

% 3.1. trim(L1, L2): убирает первый и последний элемент списка L1.
trim([_|Tail], L2) :-
    append(L2, [_], Tail).

% 3.2. first_last(L1, L2): меняет местами первый и последний элемент списка L1.
first_last([First|Tail], [Last|MiddleWithFirst]) :-
    append(Middle, [Last], Tail),
    append(Middle, [First], MiddleWithFirst).

% 3.3. total(List, N): N это результат произведения всех чисел списка List, если список пуст, то N = 1.
total([], 1).
total([Head|Tail], N) :-
    total(Tail, TailProduct),
    N is Head * TailProduct.

% 3.4. place(X, L, R): вставляет X в список L в каждую возможную позицию списка.
place(X, L, [X|L]).
place(X, [Head|Tail], [Head|Result]) :-
    place(X, Tail, Result).

% 3.5. double(L, LL): дублирует каждый элемент списка L в список LL, если список L пуст, то LL тоже пуст.
double([], []).
double([Head|Tail], [Head, Head|Result]) :-
    double(Tail, Result).

% 3.6. split(L1, L2, L3): разбивает список L1 на чётный L2 и нечётный L3 списки чисел, идущие в обратном порядке.
split(L1, L2, L3) :-
    split(L1, [], [], L2, L3). 
split([], Evens, Odds, Evens, Odds).
split([Head|Tail], EvensRe, OddsRe, L2, L3) :-
    0 is Head mod 2,
    split(Tail, [Head|EvensRe], OddsRe, L2, L3).
split([Head|Tail], EvensRe, OddsRe, L2, L3) :-
    1 is Head mod 2,
    split(Tail, EvensRe, [Head|OddsRe], L2, L3).

% 3.7. repeat3(L1, L2): меняет первый и последний элементы списка L1 и повторяет их 3 раза.
repeat3([First|Tail], L2) :-
    append(Middle, [Last], Tail),
    append([Last, Last, Last], Middle, Start),
    append(Start, [First, First, First], L2).

% 3.8. combi(L1, L2, L3): помещает элементы списка L2 между элементами L1, если L1 пуст, то выдаём L2 и наоборот, если в L1 остался 1 элемент, то пишем его в начало результата и дописываем L2.
combi([], L2, L2).
combi(L1, [], L1).
combi([X], L2, [X|L2]).
combi([Head1|Tail1], [Head2|Tail2], [Head1,Head2|Result]) :-
    combi(Tail1, Tail2, Result).
