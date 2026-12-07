-module(rate_window_tests).
-include_lib("eunit/include/eunit.hrl").

start_with_clock(Clock, SweepMs) ->
    rate_window:start_link(#{clock => fun() -> counters:get(Clock, 1) end, sweep_ms => SweepMs}).

allow_until_limit_test() ->
    Clock = counters:new(1, []),
    counters:put(Clock, 1, 1000),
    {ok, Pid} = start_with_clock(Clock, 60000),
    ?assertEqual({allow, 2}, rate_window:allow(Pid, <<"ip1">>, 3, 1000)),
    ?assertEqual({allow, 1}, rate_window:allow(Pid, <<"ip1">>, 3, 1000)),
    ?assertEqual({allow, 0}, rate_window:allow(Pid, <<"ip1">>, 3, 1000)),
    ?assertEqual({deny, 1000}, rate_window:allow(Pid, <<"ip1">>, 3, 1000)),
    gen_server:stop(Pid).

sliding_window_expiry_test() ->
    Clock = counters:new(1, []),
    counters:put(Clock, 1, 0),
    {ok, Pid} = start_with_clock(Clock, 60000),
    ?assertEqual({allow, 2}, rate_window:allow(Pid, k, 3, 1000)),
    counters:put(Clock, 1, 400),
    ?assertEqual({allow, 1}, rate_window:allow(Pid, k, 3, 1000)),
    counters:put(Clock, 1, 800),
    ?assertEqual({allow, 0}, rate_window:allow(Pid, k, 3, 1000)),
    counters:put(Clock, 1, 1000),
    ?assertEqual({allow, 0}, rate_window:allow(Pid, k, 3, 1000)),
    counters:put(Clock, 1, 1100),
    ?assertEqual({deny, 300}, rate_window:allow(Pid, k, 3, 1000)),
    gen_server:stop(Pid).

per_key_delete_and_gc_test() ->
    Clock = counters:new(1, []),
    counters:put(Clock, 1, 500),
    {ok, Pid} = start_with_clock(Clock, 60000),
    ?assertEqual({allow, 0}, rate_window:allow(Pid, <<"a">>, 1, 1000)),
    ?assertMatch({deny, _}, rate_window:allow(Pid, <<"a">>, 1, 1000)),
    ?assertEqual({allow, 0}, rate_window:allow(Pid, <<"b">>, 1, 1000)),
    ok = rate_window:delete(Pid, <<"a">>),
    ?assertEqual({allow, 0}, rate_window:allow(Pid, <<"a">>, 1, 1000)),
    ?assertEqual({error, badarg}, rate_window:allow(Pid, k, 0, 1000)),
    ?assertEqual({error, badarg}, rate_window:allow(Pid, k, 5, -1)),
    ?assertEqual({error, unknown_call}, gen_server:call(Pid, nonsense)),
    counters:put(Clock, 1, 5000),
    ok = rate_window:gc(Pid),
    ?assertEqual(#{}, rate_window:snapshot(Pid)),
    gen_server:stop(Pid).

sweep_timer_and_supervisor_test() ->
    Clock = counters:new(1, []),
    counters:put(Clock, 1, 1000),
    {ok, Pid} = start_with_clock(Clock, 20),
    ?assertEqual({allow, 0}, rate_window:allow(Pid, k, 1, 100)),
    counters:put(Clock, 1, 5000),
    timer:sleep(60),
    ?assertEqual(#{}, rate_window:snapshot(Pid)),
    gen_server:stop(Pid),
    {ok, Sup} = rw_sup:start_link(#{clock => fun() -> 0 end}),
    ?assertEqual({allow, 0}, rate_window:allow(rate_window, key, 1, 1000)),
    unlink(Sup),
    ok = gen_server:stop(Sup).
