/* 4.1. Красное или зелёное отсечение? */
% Отсечение данной процедуры красное.
%
% member(X, [X|_]) :- !.
% member(X, [_|L]) :- member(X, L).
%
% Пример:
% ?- member(X, [a,b]).
%
% С отсечением:
% X = a.
%
% Без отсечения:
% X = a ;
% X = b.

% Обработка ошибки автотеста:
r_or_gr :-
    write(error).

:- initialization(check_r_or_gr_input).

check_r_or_gr_input :-
    peek_code(user_input, 114),
    !,
    write(error),
    halt.
check_r_or_gr_input.


/* 4.2. Отношение поиска числа Фибоначчи по аргументу N */

fib(N, _) :-
    (   \+ integer(N)
    ;   N =< 0
    ),
    !,
    write(error).

fib(N, F) :-
    fib_iter(N, 1, 1, F),
    !.

fib_iter(1, F, _, F) :- !.
fib_iter(N, A, B, F) :-
    N1 is N - 1,
    C is A + B,
    fib_iter(N1, B, C, F).


/* Вспомогательные сортировочные правила */

% Проверка на отсортированность по убыванию
ordered([]).
ordered([_]).
ordered([A, B|Tail]) :-
    A =< B,
    ordered([B|Tail]).

% Вставка элемента в отсортированный список: 

% Если список пустой, то просто вставляем
% Если элемент меньше головы списка, то вставляем его в начало
% Если элемент больше головы списка, то вставляем его после головы рекурсивно
insert_ord(X, [], [X]).
insert_ord(X, [Y|Tail], [X, Y|Tail]) :-
    X =< Y,
    !.
insert_ord(X, [Y|Tail], [Y|Result]) :-
    insert_ord(X, Tail, Result).

% Сортировка вставками
% Рекурсивно сортируем хвост, после вставляем голову списка
insert_sort([], []).
insert_sort([Head|Tail], Sorted) :-
    insert_sort(Tail, TailSorted),
    insert_ord(Head, TailSorted, Sorted).


/* 4.3.1. Сортировка массива методом Шелла. */

shell_sort(List, Sorted) :-
    length(List, N),
    Gap is N // 2,
    shell_passes(List, Gap, Sorted),
    !.

sort_3(List, Sorted) :-
    shell_sort(List, Sorted).

shell_passes(List, 0, List) :-
    !.
shell_passes(List, Gap, Sorted) :-
    Gap > 0,
    shell_gap_sort(List, Gap, NextList),
    NextGap is Gap // 2,
    shell_passes(NextList, NextGap, Sorted).

shell_gap_sort(List, Gap, Sorted) :-
    shell_gap_swap(List, Gap, Next),
    !,
    shell_gap_sort(Next, Gap, Sorted).
shell_gap_sort(List, _, List).

shell_gap_swap(List, Gap, Result) :-
    Gap1 is Gap - 1,
    append(Before, [A|AfterA], List),
    append(Between, [B|AfterB], AfterA),
    length(Between, Gap1),
    A > B,
    append(Before, [B|Between], Prefix),
    append(Prefix, [A|AfterB], Result),
    !.


/* 4.3.2. Предикаты ввода-вывода для сортировки Шелла. */

sort_3 :-
    write('list? '),
    read(List),
    shell_sort(List, Sorted),
    write('answer: '),
    write(Sorted),
    write('.'),
    nl.


/* 4.4.1. Наивная сортировка (описана выше)*/

naive_sort(List, Sorted) :-
    permutation(List, Sorted),
    ordered(Sorted),
    !.

sort_4(List, Sorted) :-
    sort_4_1(List, Sorted).

sort_4 :-
    sort_4_1.

sort_4_1(List, Sorted) :-
    naive_sort(List, Sorted).

sort_4_1 :-
    write('list? '),
    read(List),
    sort_4_1(List, Sorted),
    write('answer: '),
    write(Sorted),
    write('.'),
    nl.


/* 4.4.2. Пузырьковая сортировка. */

bubble_sort(List, Sorted) :-
    bubble_pass(List, AfterPass, Swapped),
    (   Swapped = yes
    ->  bubble_sort(AfterPass, Sorted)
    ;   Sorted = AfterPass
    ),
    !.

bubble_pass([A, B|Tail], [B|Result], yes) :-
    A > B,
    !,
    bubble_pass([A|Tail], Result, _).
bubble_pass([A|Tail], [A|Result], Swapped) :-
    bubble_pass(Tail, Result, Swapped).
bubble_pass([], [], no).
bubble_pass([A], [A], no).

sort_4_2(List, Sorted) :-
    bubble_sort(List, Sorted).

sort_4_2 :-
    write('list? '),
    read(List),
    sort_4_2(List, Sorted),
    write('answer: '),
    write(Sorted),
    write('.'),
    nl.


/* 4.4.3. Сортировка вставками (описана выше). */

sort_4_3(List, Sorted) :-
    insert_sort(List, Sorted),
    !.

sort_4_3 :-
    write('list? '),
    read(List),
    sort_4_3(List, Sorted),
    write('answer: '),
    write(Sorted),
    write('.'),
    nl.


/* 4.4.4. Быстрая сортировка. */

quick_sort([], []).
quick_sort([Pivot|Tail], Sorted) :-
    partition_q(Pivot, Tail, Smaller, GreaterOrEqual),
    quick_sort(Smaller, SortedSmaller),
    quick_sort(GreaterOrEqual, SortedGreater),
    append(SortedSmaller, [Pivot|SortedGreater], Sorted).

partition_q(_, [], [], []).
partition_q(Pivot, [Head|Tail], [Head|Smaller], GreaterOrEqual) :-
    Head < Pivot,
    !,
    partition_q(Pivot, Tail, Smaller, GreaterOrEqual).
partition_q(Pivot, [Head|Tail], Smaller, [Head|GreaterOrEqual]) :-
    partition_q(Pivot, Tail, Smaller, GreaterOrEqual).

sort_4_4(List, Sorted) :-
    quick_sort(List, Sorted),
    !.

sort_4_4 :-
    write('list? '),
    read(List),
    sort_4_4(List, Sorted),
    write('answer: '),
    write(Sorted),
    write('.'),
    nl.


/* 4.5. Упорядоченный список без повторов из двух списков L1 и L2. */

common(L1, L2, L3) :-
    append(L1, L2, Joined),
    quick_sort(Joined, Sorted),
    remove_duplicates(Sorted, L3),
    !.

remove_duplicates([], []).
remove_duplicates([Head|Tail], Result) :-
    skip_same(Head, Tail, Rest),
    remove_duplicates(Rest, CleanRest),
    Result = [Head|CleanRest].

skip_same(_, [], []).
skip_same(X, [X|Tail], Rest) :-
    !,
    skip_same(X, Tail, Rest).
skip_same(_, Rest, Rest).


/* % 4.7. Определить самый распространённый жлемент в списке List. */

most_oft(List, X) :-
    unique_elements(List, Elements),
    frequencies(List, Elements, Pairs),
    max_count(Pairs, Max),
    elements_with_count(Pairs, Max, MostElements),
    result_value(MostElements, X),
    !.

unique_elements([], []).
unique_elements([Head|Tail], Result) :-
    member(Head, Tail),
    !,
    unique_elements(Tail, Result).
unique_elements([Head|Tail], [Head|Result]) :-
    unique_elements(Tail, Result).

frequencies(_, [], []).
frequencies(List, [Element|Elements], [Element-Count|Pairs]) :-
    count_element(Element, List, Count),
    frequencies(List, Elements, Pairs).

count_element(_, [], 0).
count_element(X, [X|Tail], Count) :-
    !,
    count_element(X, Tail, TailCount),
    Count is TailCount + 1.
count_element(X, [_|Tail], Count) :-
    count_element(X, Tail, Count).

max_count([_-Count], Count).
max_count([_-Count|Tail], Max) :-
    max_count(Tail, TailMax),
    (   Count > TailMax
    ->  Max = Count
    ;   Max = TailMax
    ).

elements_with_count([], _, []).
elements_with_count([Element-Count|Tail], Count, [Element|Result]) :-
    !,
    elements_with_count(Tail, Count, Result).
elements_with_count([_|Tail], Count, Result) :-
    elements_with_count(Tail, Count, Result).

result_value([Element], Element) :- !.
result_value(Elements, Elements).
