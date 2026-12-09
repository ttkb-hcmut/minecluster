import time
import json
import etcd3

etcd = etcd3.client(host='', port=2379)
CONFIG_KEY = '/config/monitor'
value, _ = etcd.get(CONFIG_KEY)

def watch(respond_to):
  global config_value
  for e in respond_to.events:
    ()

def main():
