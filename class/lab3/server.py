import sys, etcd3 # etcd3 version 0.12.0

def bot(): return bot()

def recv(respond_to):
  for e in respond_to.events:
    key = e.key.decode('utf-8')
    node_id = e.key.decode('utf-8').split('/')[-1]
    if isinstance(e, etcd3.events.PutEvent):
      value = e.value.decode('utf-8')
    elif isinstance(e, etcd3.events.DeleteEvent):
      pass
    else: pass

def main(
    cls,
    host='etcd-0', port=2379, prefix='/monitor/heartbeat/'
):
  wchng = cls(host=host, port=port).add_watch_prefix_callback(prefix, recv)
  try: bot()
  except KeyboardInterrupt:
    etcd.cancel_watch(wchng)
    print(file=sys.stderr)

if '__main__'.__eq__(__name__): main(etcd.client)
