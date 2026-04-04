import requests
import time
from datetime import datetime
from zoneinfo import ZoneInfo

url = "https://cc13.hkuspace.hku.hk/cgi-bin/adcheck.php"

hi = datetime.now(ZoneInfo("Asia/Hong_Kong")).strftime('%Y-%m-%d %H:%M:%S %Z')

headers = {
    "User-Agent": "Mozilla/5.0 (X11; Linux x86_64; rv:147.0) Gecko/20100101 Firefox/147.0",
    "Content-Type": "application/x-www-form-urlencoded",
    "Referer": "https://cc13.hkuspace.hku.hk/cgi-bin/input.php",
    "Origin": "https://cc13.hkuspace.hku.hk",
}

cookies = {
    "login": "Your SID Here",
    "PHPSESSID": "Your cookies here",
}

data = {
    "dcseid1": "CCEN4005",
    "acseid1": "CCEN4005",
    "aclsid1": "CL<Number>",
    "dcseid2": "",
    "acseid2": "",
    "aclsid2": "",
    "dcseid3": "",
    "acseid3": "",
    "aclsid3": "",
    "dcseid4": "",
    "acseid4": "",
    "aclsid4": "",
    "B1": "Submit",
    "blank": "2",
}

FAILED_MSG = "Quota for <This class> is full. Please try another class."

trytry = 0

while True:
    r = requests.post(url, headers=headers, cookies=cookies, data=data)
    body = r.text

    if FAILED_MSG in body:
        trytry += 1
        print(f"[FAILED] quota full {trytry}, {hi}")
    else:
        print("[OK?] response changed")

    time.sleep(5)
