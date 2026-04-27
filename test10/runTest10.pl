:- consult('code.pl').

print_horiz :-
    forall(horiz(N), writeln(N)).

print_vertical :-
    forall(vertical(N), writeln(N)).

print_cross :-
    forall(
        cross(N, M, point(X, Y), NL, ML),
        format('N=~w, M=~w, X=~w, Y=~w, NL=~w, ML=~w~n', [N, M, X, Y, NL, ML])
    ).

print_rectangles :-
    forall(
        per_sq(A, B, C, D, P, S),
        format('A=~w, B=~w, C=~w, D=~w, P=~w, S=~w~n', [A, B, C, D, P, S])
    ).

run_all :-
    writeln('horiz:'),
    print_horiz,
    writeln('vertical:'),
    print_vertical,
    writeln('cross:'),
    print_cross,
    writeln('per_sq:'),
    print_rectangles.

main :-
    read(Command),
    (   Command = horiz
    ->  print_horiz
    ;   Command = vertical
    ->  print_vertical
    ;   Command = cross
    ->  print_cross
    ;   Command = rect
    ->  print_rectangles
    ;   Command = all
    ->  run_all
    ;   writeln(error)
    ),
    halt.

:- initialization(main, main).
