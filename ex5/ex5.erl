-module(ex5).
-behaviour(gen_server).

%% Client API
-export([start_link/0, get_count/1, increment/1]).
%% Callbacks
-export([init/1, handle_call/3, handle_cast/2]).

%% API Functions
start_link() ->
    gen_server:start_link(?MODULE, [], []).

get_count(Pid) -> 
    gen_server:call(Pid, get_count).  %% Synchronous

increment(Pid) -> 
    gen_server:cast(Pid, increment). %% Asynchronous

%% Callback Functions
init(_) -> 
    {ok, 0}.

%% Handle Synchronous 'call'
handle_call(get_count, _From, Count) ->
    {reply, Count, Count}.

%% Handle Asynchronous 'cast'
handle_cast(increment, Count) ->
    {noreply, Count + 1}.