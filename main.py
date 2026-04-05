import getpass
import time
import os
import sys
from dotenv import load_dotenv
from pycolorx import Color


def progress_bar():
    for i in range(51):
        print(Color.info(f"\r🔄 Loading: [{'#'*i:<30}] {i*2}%"), end='', flush=True)
        time.sleep(0.05)
    print()


# Load .env values
load_dotenv()
progress_bar()

correct_name = os.getenv("NAME")
correct_username = os.getenv("USERNAME")
correct_password = os.getenv("PASSWORD")

failed_attempts = 0

try:
    while True:
        os.system("clear")
        os.system("fastfetch")
        print(Color.bold(Color.gradient("🔒 Secure Lock Screen\n", (255,165,0), (255,255,0))))

        username = input(Color.info("👤 Enter Username: "))
        password = getpass.getpass(Color.info("🔑 Enter Password: "))

        if username == correct_username and password == correct_password:
            os.system("clear")
            os.system("fastfetch")
            print(Color.success(f"\n✅ Access Granted! Welcome, {correct_name}"))
            break

        else:
            failed_attempts += 1
            print(Color.error("\n❌ Incorrect credentials. Access Denied."))
            print(Color.error(f"🚫 Failed Attempts: {failed_attempts}"))

            if failed_attempts >= 3:
                wait_time = failed_attempts
                for i in range(wait_time, 0, -1):
                    print(Color.warning(f"⏳ Wait: {i}s"), end="\r", flush=True)
                    time.sleep(1)
                print(" " * 30, end="\r")
            else:
                time.sleep(1)

except KeyboardInterrupt:
    print(Color.error("\n🚫 Ctrl + C is disabled. Restarting..."))
    time.sleep(2)
    os.execv(sys.executable, ['python'] + sys.argv)