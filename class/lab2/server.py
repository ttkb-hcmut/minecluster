import grpc, sys, time, threading
from concurrent import futures
# start generated
import comm_pb2, comm_pb2_grpc
# end generated

reports = {}

def killer(reports, name : str):
  while reports[name]['hp'] > 0:
    time.sleep(1)
    reports[name]['hp'] = reports[name]['hp'] - 1
    print(reports)
  del reports[name]
  print(reports)

class GreeterServicer(comm_pb2_grpc.GreeterServicer):
  def SayHello(self, request, context):
    msg = f"Hello, {(request.name+'i')=}"
    return comm_pb2.HelloReply(msg=msg)

  def LotsOfReplies(self, request, context):
    name = request.name or "unknown"
    for i in range(5):
      yield comm_pb2.HelloReply(msg=f"{i=} Introduce {(name+'i')=}")
      time.sleep(0.3)

  def Report(self, req, context):
    for request in req:
      if request.name in reports:
        reports[request.name]['status'] = request.status
        reports[request.name]['hp'] = 5
      else:
        t = threading.Thread(target=killer, args=(reports,request.name))
        stat = {}
        reports[request.name] = { 'status' : request.status, 'hp' : 5, 'stat' : stat }
        t.start()
      reports[request.name]['stat'][request.key] = request.value
      print(reports)
      yield comm_pb2.Command(literal=f"print('test ok {request.name}')")

def serve():
  serving = grpc.server(futures.ThreadPoolExecutor(max_workers=10))
  comm_pb2_grpc.add_GreeterServicer_to_server(GreeterServicer(), serving)
  serving.add_insecure_port("[::]:50051")
  serving.start()
  print("listening on :50051", file=sys.stderr)
  try: serving.wait_for_termination()
  except KeyboardInterrupt: print(file=sys.stderr)

if __name__.__eq__('__main__'): serve()
