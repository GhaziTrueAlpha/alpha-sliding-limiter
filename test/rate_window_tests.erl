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
