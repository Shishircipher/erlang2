-module(tail1).
-compile(export_all).

sum_n(N) ->
    sum_n(N, 0).

sum_n(0, Acc) ->
    Acc;
sum_n(N, Acc) ->
    sum_n(N - 1, Acc + N).

%% sum(5) -> sum_n(5, 0) -> sum_n(4, 5) -> sum_n(3, 9) -> sum_n(2, 12) -> sum_n(1, 14) -> sum_n(0, 15) -> 15