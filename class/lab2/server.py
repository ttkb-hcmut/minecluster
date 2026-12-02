#!/usr/bin/env -S sh -c 'nix-shell --command "python $@"' --
import grpc, sys, time
from concurrent import futures
# start generated
import comm_pb2, comm_pb2_grpc
# end generated

class GreeterServicer(comm_pb2_grpc.GreeterServicer):
  def SayHello(self, request, context):
    msg = f"Hello, {(request.name+'i')=}"
    return comm_pb2.HelloReply(msg=msg)

  def LotsOfReplies(self, request, context):
    name = request.name or "unknown"
    for i in range(5):
      yield comm_pb2.HelloReply(msg=f"{i=} Introduce {(name+'i')=}")
      time.sleep(0.3)

def serve():
  serving = grpc.server(futures.ThreadPoolExecutor(max_workers=10))
  comm_pb2_grpc.add_GreeterServicer_to_server(GreeterServicer(), serving)
  serving.add_insecure_port("[::]:50051")
  serving.start()
  print("listening on :50051", file=sys.stderr)
  try: serving.wait_for_termination()
  except KeyboardInterrupt: pass

if __name__.__eq__('__main__'): serve()
