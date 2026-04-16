-module(ex9).
-export([start/0, send_message/2]).

start() ->
    spawn(?MODULE, send_message, [self(), "Hello"]).

send_message(Pid, Message) ->
    Pid ! {self(), Message},
    receive
        {Pid, Reply} ->
            io:format("Received reply: ~p~n", [Reply])
    end.