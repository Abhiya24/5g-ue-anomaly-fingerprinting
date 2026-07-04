"""
Thin wrapper around `docker run`/`restart`/`stop`/`kill`/`rm` for launching one
UERANSIM UE container per identity against the docker_open5gs testbed network
(reuses the container-lifecycle-driven approach validated in the prior
5g-identity-attribution project: live nr-cli command injection hangs
unrecoverably in this environment, but start/restart/stop/kill all produce
real, distinguishable NAS-level behavior with no such failure mode).
"""
import subprocess

IMAGE = "docker_ueransim"
NETWORK = "docker_open5gs_default"


def container_name(supi):
    return f"anomfp_ue_{supi}"


def start_ue(identity, mount_dir, env_file):
    name = container_name(identity["supi"])
    subprocess.run(["docker", "rm", "-f", name], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    cmd = [
        "docker", "run", "-d", "-i", "-t",
        "--name", name,
        "--network", NETWORK,
        "--ip", identity["ip"],
        "--cap-add", "NET_ADMIN",
        "--privileged",
        "--env-file", env_file,
        "-e", f"UE1_IMSI={identity['supi']}",
        "-e", f"UE1_KI={identity['key']}",
        "-e", f"UE1_OP={identity['opc']}",
        "-e", "UE1_AMF=8000",
        "-e", f"UE1_IMEI={identity['imei']}",
        "-e", f"UE1_IMEISV={identity['imeisv']}",
        "-e", "COMPONENT_NAME=ueransim-ue",
        "-v", f"{mount_dir}:/mnt/ueransim",
        IMAGE,
    ]
    subprocess.run(cmd, check=True)
    return name


def restart_ue(name, timeout=10):
    subprocess.run(["docker", "restart", "-t", str(timeout), name],
                    stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def graceful_stop(name, timeout=10):
    subprocess.run(["docker", "stop", "-t", str(timeout), name],
                    stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    subprocess.run(["docker", "rm", "-f", name], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def abrupt_stop(name):
    subprocess.run(["docker", "kill", name], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    subprocess.run(["docker", "rm", "-f", name], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def stop_ue(name):
    subprocess.run(["docker", "rm", "-f", name], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def exec_in_ue(name, args, timeout=None):
    """Run a command inside the UE container's netns (e.g. ping over uesimtun0)."""
    return subprocess.run(["docker", "exec", name] + args,
                           stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=timeout)
