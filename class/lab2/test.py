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

def test_report(stub, name):
  try:
    res = stub.Report(comm_pb2.ReportContent(name=name, status="STATUS_OK"), timeout=2.0)
  except grpc.RpcError as e:
    print(f"Failed to report {e.code()=} {e.details()=}", file=sys.stderr)

def test_streaming(stub):
  try:
    stream = stub.LotsOfReplies(comm_pb2.HelloRequest(name="Mi"), timeout=3.0)
    for it in stream:
      print(f"Recv {it.msg=}", file=sys.stderr)
  except grpc.RpcError as e:
    print(f"Failed {e.code()=} {e.details()=}", file=sys.stderr)
  else:
    print("Okay", file=sys.stderr)

def test_command(stub, name):
  try:
    from_server = stub.Delegate(comm_pb2.DelegateInit(metaName=name))
    for it in from_server:
      cmd = it.literal
      print(f"{name}> {cmd}")
      exec(cmd)
  except grpc.RpcError as e:
    print(f"Failed to evaluate remote command {e.code()=} {e.details()=}", file=sys.stderr)

def main():
  args = argparse.ArgumentParser()
  args.add_argument('name')
  args = args.parse_args()
  print("calling to :50051", file=sys.stderr)
  with grpc.insecure_channel("localhost:50051") as chan:
    stub = comm_pb2_grpc.GreeterStub(chan)
    t = threading.Thread(target=test_command, args=(stub,args.name))
    t.start()
    try:
      while True:
        test_report(stub, args.name)
        time.sleep(0.3)
    except KeyboardInterrupt: print(file=sys.stderr)
    # test_unary(stub)
    # test_streaming(stub)

if __name__.__eq__('__main__'): main()
