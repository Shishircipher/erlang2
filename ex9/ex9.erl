-module(ex9).
-export([start/0, listener/0]).

start() ->
    Pid2 = spawn(?MODULE, listener, []),
    Pid2 ! {self(), "Hello from Process 1"},
    receive
        {Pid2, Ack} ->
            io:format("Process 1 received: ~p~n", [Ack])
    end.

listener() ->
    receive
        {From, Message} ->
            io:format("Process 2 received: ~p~n", [Message]),
            From ! {self(), "ACK: message received"}
    end.
