-module(server).
-export([start/0, run_server/0]).

start() ->
  register(server, spawn(server, run_server, [])).

run_server() ->
  ok = inets:start(),
  {ok, Pid} = inets:start(httpd, [
    {port, 8080},
    {server_name, "ultra_simple_server"},
    {server_root, "."},
    {document_root, "./content"},
    {bind_address, "localhost"},
    {modules, [mod_esi]},
    {erl_script_alias, {"/esi", [esi_mod]}}
  ]),
  receive
    stop ->
      inets:stop(httpd, Pid),
      inets:stop(),
      ok
  end.