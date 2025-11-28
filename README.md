Extremely basic server I made to test out the Erlang Inets application.

### Running

Needs Erlang/OTP.

Compile the .erl files. For example, in erl do `c(server), c(esi_mod).`

Run the server in erl with `server:start().`

Now you can go to `localhost/8080/esi/esi_mod/main`

Stop the server in erl with `server ! stop.`
