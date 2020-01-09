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

handle_call({allow, Key, Limit, _WindowMs}, _From, State = #state{keys = Keys})
  when is_integer(Limit), Limit > 0 ->
    Count = maps:get(Key, Keys, 0),
    case Count < Limit of
        true ->
            Keys1 = Keys#{Key => Count + 1},
            {reply, {allow, Limit - Count - 1}, State#state{keys = Keys1}};
        false ->
            {reply, {deny, 0}, State}
    end;
handle_call({allow, _Key, _Limit, _WindowMs}, _From, State) ->
    {reply, {error, badarg}, State}.

handle_cast(_Msg, State) -> {noreply, State}.
