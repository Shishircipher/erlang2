-module(spawn_ex1).
-compile(export_all).

child_logic() ->
    timer:sleep(1000),
    exit(kaboom). %% Manually crashing the process

%% --- TEST 1: spawn ---
test_spawn() ->
    io:format("Parent (~p) spawning child...~n", [self()]),
    spawn(?MODULE, child_logic, []),
    timer:sleep(2000),
    io:format("Parent (~p) is still alive after child crash!~n", [self()]).

%% --- TEST 2: spawn_link ---
test_spawn_link() ->
    io:format("Parent (~p) spawn_linking child...~n", [self()]),
    spawn_link(?MODULE, child_logic, []),
    timer:sleep(2000),
    %% This line will NEVER be reached because the parent dies when the child does
    io:format("Parent is still alive? (This won't print)~n").