import grpc, sys, threading, argparse, time, subprocess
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

def test_report(name : str):
  sh = subprocess.run("hostname", shell=True, capture_output=True, text=True)
  hostname = sh.stdout.strip()
  while True:
    sh = subprocess.run("free | awk '/^Mem:/ { printf(\"%.2f\\n\", $3/$2 * 100) }'", shell=True, capture_output=True, text=True)
    yield comm_pb2.ReportPart(name=name, status="STATUS_OK", hostname=hostname, key="memory-usage", type="int", value=sh.stdout.strip())
    sh = subprocess.run("top -bn1 | grep \"Cpu(s)\" | awk '{print 100 - $8}'", shell=True, capture_output=True, text=True)
    yield comm_pb2.ReportPart(name=name, status="STATUS_OK", hostname=hostname, key="cpu-usage", type="int", value=sh.stdout.strip())
    # sh = subprocess.run("iostat -d -k 1 2 | awk 'NR>7 {read+=$3} END {print read}'", shell=True, capture_output=True, text=True)
    # if sh.returncode != 0: raise OSError("failed to run iostat")
    # yield comm_pb2.ReportPart(name=name, status="STATUS_OK", hostname=hostname, key="read-out", type="int", value=sh.stdout.strip())
    # sh = subprocess.run("iostat -d -k 1 2 | awk 'NR>7 {write+=$4} END {print write}'", shell=True, capture_output=True, text=True)
    # yield comm_pb2.ReportPart(name=name, status="STATUS_OK", hostname=hostname, key="write-out", type="int", value=sh.stdout.strip())
    # sh = subprocess.run("ifstat tailscale0 1 1 | awk 'NR>2 {print $1}'", shell=True, capture_output=True, text=True)
    # yield comm_pb2.ReportPart(name=name, status="STATUS_OK", hostname=hostname, key="read-in", type="int", value=sh.stdout.strip())
    time.sleep(1)

def test_streaming(stub):
  try:
    stream = stub.LotsOfReplies(comm_pb2.HelloRequest(name="Mi"), timeout=3.0)
    for it in stream: print(f"Recv {it.msg=}", file=sys.stderr)
  except grpc.RpcError as e: print(f"Failed {e.code()=} {e.details()=}", file=sys.stderr)
  else: print("Okay", file=sys.stderr)

def test_command(self, name : str):
  cmd = self.literal
  print(f"{name}> {cmd}")
  exec(cmd)

def main(args):
  print("calling to :50051", file=sys.stderr)
  with grpc.insecure_channel(f"{args.host}:50051") as chan:
    stub = comm_pb2_grpc.GreeterStub(chan)
    try:
      for it in stub.Report(test_report(args.name)):
        test_command(it, args.name)
    except KeyboardInterrupt: print(file=sys.stderr)

def arguments():
  args = argparse.ArgumentParser()
  args.add_argument('name')
  args.add_argument('host',default = "localhost")
  return args.parse_args()

if __name__.__eq__('__main__'): main(arguments())
