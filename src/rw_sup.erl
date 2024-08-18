-module(rw_sup).
-behaviour(supervisor).

-export([start_link/1, init/1]).

start_link(Opts) ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, Opts).

init(Opts) ->
    Child = #{
        id => rate_window,
        start => {rate_window, start_link, [maps:merge(#{name => rate_window}, Opts)]},
        restart => permanent,
        shutdown => 5000,
        type => worker,
        modules => [rate_window]
    },
    {ok, {#{strategy => one_for_one, intensity => 3, period => 10}, [Child]}}.
