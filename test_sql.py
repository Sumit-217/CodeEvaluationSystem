import socket
with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as s:
    s.settimeout(2)
    try:
        s.connect(('127.0.0.1', 3306))
        with open('sql_status.txt', 'w') as f:
            f.write("SUCCESS: Port 3306 is open. MySQL is accepting connections.")
    except Exception as e:
        with open('sql_status.txt', 'w') as f:
            f.write("FAILED: Port 3306 is closed. MySQL is likely not running. Error: " + str(e))
