-module(rate_window).
-behaviour(gen_server).

-export([start_link/0, start_link/1, allow/4, delete/2, gc/1, snapshot/1, stop/1]).
-export([init/1, handle_call/3, handle_cast/2]).

-record(state, {keys = #{}, clock}).

start_link() -> start_link(#{}).
start_link(Opts) when is_map(Opts) -> gen_server:start_link(?MODULE, Opts, []).

allow(Server, Key, Limit, WindowMs) -> gen_server:call(Server, {allow, Key, Limit, WindowMs}).
delete(Server, Key) -> gen_server:call(Server, {delete, Key}).
gc(Server) -> gen_server:call(Server, gc).
snapshot(Server) -> gen_server:call(Server, snapshot).
stop(Server) -> gen_server:stop(Server).

init(Opts) ->
    Clock = maps:get(clock, Opts, fun() -> erlang:monotonic_time(millisecond) end),
    {ok, #state{clock = Clock}}.

handle_call({allow, Key, Limit, WindowMs}, _From, State = #state{keys = Keys, clock = Clock})
  when is_integer(Limit), Limit > 0, is_integer(WindowMs), WindowMs > 0 ->
    Now = Clock(),
    {Timestamps, _OldWindow} = maps:get(Key, Keys, {[], WindowMs}),
    Active = prune(Timestamps, Now - WindowMs),
    case length(Active) < Limit of
        true ->
            Keys1 = Keys#{Key => {[Now | Active], WindowMs}},
            {reply, {allow, Limit - length(Active) - 1}, State#state{keys = Keys1}};
        false ->
            Oldest = lists:last(Active),
            Keys1 = Keys#{Key => {Active, WindowMs}},
            {reply, {deny, Oldest + WindowMs - Now}, State#state{keys = Keys1}}
    end;
handle_call({allow, _Key, _Limit, _WindowMs}, _From, State) ->
    {reply, {error, badarg}, State};
handle_call({delete, Key}, _From, State = #state{keys = Keys}) ->
    {reply, ok, State#state{keys = maps:remove(Key, Keys)}};
handle_call(gc, _From, State) ->
    {reply, ok, do_gc(State)};
handle_call(snapshot, _From, State = #state{keys = Keys}) ->
    Reply = maps:map(fun(_Key, {Timestamps, _WindowMs}) -> length(Timestamps) end, Keys),
    {reply, Reply, State}.

handle_cast(_Msg, State) -> {noreply, State}.

prune(Timestamps, Cutoff) ->
    [T || T <- Timestamps, T > Cutoff].

do_gc(State = #state{keys = Keys, clock = Clock}) ->
    Now = Clock(),
    Kept = maps:fold(fun(Key, {Timestamps, WindowMs}, Acc) ->
        Active = prune(Timestamps, Now - WindowMs),
        case Active of
            [] -> Acc;
            _ -> Acc#{Key => {Active, WindowMs}}
        end
    end, #{}, Keys),
    State#state{keys = Kept}.
