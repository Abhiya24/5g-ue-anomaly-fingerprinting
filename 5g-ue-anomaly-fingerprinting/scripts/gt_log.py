import csv
import os
import threading

_lock = threading.Lock()


def log_event(path, ts, supi, role, group_id, event):
    with _lock:
        is_new = not os.path.exists(path)
        with open(path, "a", newline="") as f:
            w = csv.writer(f)
            if is_new:
                w.writerow(["ts", "supi", "role", "group_id", "event"])
            w.writerow([ts, supi, role, group_id, event])
