/* 1. База данных отрезков с фактами предикатов*/
seg(1, point(1, 11), point(14, 11)).
seg(2, point(2, 4), point(13, 4)).
seg(3, point(2, 2), point(9, 2)).
seg(4, point(3, 1), point(3, 10)).
seg(5, point(7, 10), point(13, 10)).
seg(6, point(8, 0), point(8, 13)).
seg(7, point(10, 3), point(10, 12)).
seg(8, point(11, 3), point(11, 13)).
seg(9, point(12, 2), point(12, 12)).


/* 1. Горизонтальные и вертикальные отрезки */
/* X1 \= X2- защита от случая, если бы точки совпали, тогда это была бы точка */
horiz(N) :-
    seg(N, point(X1, Y), point(X2, Y)),
    X1 \= X2. 

vertical(N) :-
    seg(N, point(X, Y1), point(X, Y2)),
    Y1 \= Y2.


/* Вспомогательные правила */
/* Длина отрезка */
seg_len(N, L) :-
    seg(N, point(X1, Y1), point(X2, Y2)),
    DX is X2 - X1,
    DY is Y2 - Y1,
    AX is abs(DX),
    AY is abs(DY),
    L is AX + AY.

/* Проверка попадания в интервал */
between_inclusive(A, B, X) :-
    Min is min(A, B),
    Max is max(A, B),
    X >= Min,
    X =< Max.

/* Представление отрезков в удобном виде */
horiz_seg(N, X1, X2, Y) :-
    horiz(N),
    seg(N, point(X1, Y), point(X2, Y)).

vertical_seg(N, X, Y1, Y2) :-
    vertical(N),
    seg(N, point(X, Y1), point(X, Y2)).


/* 2. Пересечение отрезков */
/* N- вертикальный, а M- горизонтальный */
cross(N, M, point(X, Y), NL, ML) :-
    vertical_seg(N, X, Y1, Y2),
    horiz_seg(M, X1, X2, Y),
    between_inclusive(Y1, Y2, Y),
    between_inclusive(X1, X2, X),
    seg_len(N, NL),
    seg_len(M, ML).


/* 3. Периметр и площадь прямоугольников */
per_sq(A, B, C, D, P, S) :-
    vertical_seg(A, XA, _, _),
    vertical_seg(C, XC, _, _),
    A < C,
    XA < XC,
    horiz_seg(B, _, _, YB),
    horiz_seg(D, _, _, YD),
    B \= D,
    YB > YD,
    cross(A, B, point(XA, YB), _, _),
    cross(A, D, point(XA, YD), _, _),
    cross(C, B, point(XC, YB), _, _),
    cross(C, D, point(XC, YD), _, _),
    Width is XC - XA,
    Height is YB - YD,
    P is 2 * (Width + Height),
    S is Width * Height.
