#!/usr/bin/env python3
"""One-off debug helper: provision a single brand-new SUPI, start it, wait, report status."""
import random
import secrets
import subprocess
import sys
import time

sys.path.insert(0, "scripts")
import ue_docker_ctl as ctl

seq = int(sys.argv[1])
supi = f"001010000000{seq:03d}"
key = secrets.token_hex(16).upper()
opc = secrets.token_hex(16).upper()
imei = "".join(str(random.randint(0, 9)) for _ in range(15))
imeisv = "".join(str(random.randint(0, 9)) for _ in range(16))
print(f"SUPI={supi} KEY={key} OPC={opc}")

subprocess.run(["docker", "exec", "amf", "/open5gs/misc/db/open5gs-dbctl", "remove", supi],
               stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
subprocess.run(["docker", "exec", "amf", "/open5gs/misc/db/open5gs-dbctl", "add", supi, key, opc], check=True)

row = dict(supi=supi, key=key, opc=opc, imei=imei, imeisv=imeisv, ip=f"172.22.0.{180 + (seq % 50)}")
name = ctl.start_ue(row, "/home/baadalvm/5g-ue-anomaly-fingerprinting/mountdirs/single",
                    "/home/baadalvm/5g_lab/docker_open5gs/.env")
print("started", name)

time.sleep(15)
subprocess.run(["docker", "logs", name])
print("=== addr ===")
subprocess.run(["docker", "exec", name, "ip", "-br", "addr"])
