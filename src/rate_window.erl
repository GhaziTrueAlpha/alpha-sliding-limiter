-module(rate_window).
-behaviour(gen_server).

-export([start_link/0, start_link/1, allow/4]).
-export([init/1, handle_call/3, handle_cast/2]).

-record(state, {keys = #{}}).

start_link() -> start_link(#{}).
start_link(_Opts) -> gen_server:start_link(?MODULE, #{}, []).

allow(Server, Key, Limit, WindowMs) ->
    gen_server:call(Server, {allow, Key, Limit, WindowMs}).

init(_Opts) ->
    {ok, #state{}}.

handle_call({allow, Key, Limit, WindowMs}, _From, State = #state{keys = Keys})
  when is_integer(Limit), Limit > 0, is_integer(WindowMs), WindowMs > 0 ->
    Now = erlang:monotonic_time(millisecond),
    Timestamps = maps:get(Key, Keys, []),
    Active = [T || T <- Timestamps, T > Now - WindowMs],
    case length(Active) < Limit of
        true ->
            Keys1 = Keys#{Key => [Now | Active]},
            {reply, {allow, Limit - length(Active) - 1}, State#state{keys = Keys1}};
        false ->
            Oldest = lists:last(Active),
            RetryAfter = Oldest + WindowMs - Now,
            Keys1 = Keys#{Key => Active},
            {reply, {deny, RetryAfter}, State#state{keys = Keys1}}
    end;
handle_call({allow, _Key, _Limit, _WindowMs}, _From, State) ->
    {reply, {error, badarg}, State}.

handle_cast(_Msg, State) -> {noreply, State}.
