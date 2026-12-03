Sync protobuf modules

```sh
sh -c 'nix-shell --command "python -m grpc_tools.protoc -I . --python_out=. --grpc_python_out=. $@"' -- comm.proto
```

Run theater

```sh
sh -c 'nix-shell --command "python $@"' -- server.py
sh -c 'nix-shell --command "python $@"' -- test.py
```
