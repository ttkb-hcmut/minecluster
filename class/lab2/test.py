import grpc, sys, threading, argparse, time
# start generated
import comm_pb2, comm_pb2_grpc
# end generated

def test_unary(stub):
  try:
    res = stub.SayHello(comm_pb2.HelloRequest(name="Nh"), timeout=2.0)
    print(f"Recv {res.msg=}", file=sys.stderr)
  except grpc.RpcError as e:
    print(f"Failed {e.code()=} {e.details()=}", file=sys.stderr)
  else:
    print("Okay", file=sys.stderr)

def test_report(name):
  while True:
    re = comm_pb2.ReportContent(name=name, status="STATUS_OK")
    yield re
    time.sleep(1)

def test_streaming(stub):
  try:
    stream = stub.LotsOfReplies(comm_pb2.HelloRequest(name="Mi"), timeout=3.0)
    for it in stream: print(f"Recv {it.msg=}", file=sys.stderr)
  except grpc.RpcError as e: print(f"Failed {e.code()=} {e.details()=}", file=sys.stderr)
  else: print("Okay", file=sys.stderr)

def test_command(it, name):
  cmd = it.literal
  print(f"{name}> {cmd}")
  exec(cmd)

def main():
  args = argparse.ArgumentParser()
  args.add_argument('name')
  args.add_argument('host',default = "localhost")
  args = args.parse_args()
  print("calling to :50051", file=sys.stderr)
  with grpc.insecure_channel(f"{args.host}:50051") as chan:
    stub = comm_pb2_grpc.GreeterStub(chan)
    try:
      for it in stub.Report(test_report(args.name)):
        test_command(it, args.name)
    except KeyboardInterrupt: print(file=sys.stderr)
    # test_unary(stub)
    # test_streaming(stub)

if __name__.__eq__('__main__'): main()
