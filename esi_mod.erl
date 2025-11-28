-module(esi_mod).
-export([main/3, style/3]).

main(SessionID, _Env, _Input) ->
    case file:read_file("content/index.html") of
        {ok, Bin} ->
            mod_esi:deliver(SessionID, "status: 200 OK\r\nContent-Type: text/html\r\n\r\n"),
            mod_esi:deliver(SessionID, Bin);
        {error, _} ->
            mod_esi:deliver(SessionID, "status: 500 Internal Server Error\r\n\r\n")
    end.

style(SessionID, _Env, _Input) ->
    case file:read_file("content/styles.css") of
        {ok, Bin} ->
            mod_esi:deliver(SessionID, "status: 200 OK\r\nContent-Type: text/css\r\n\r\n"),
            mod_esi:deliver(SessionID, Bin);
        {error, _} ->
            mod_esi:deliver(SessionID, "status: 500 Internal Server Error\r\n\r\n")
    end.