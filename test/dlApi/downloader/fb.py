import json
import re
import requests

def generate_id(url):
    id = ''
    if url.isdigit():
        id = url
    else:
        match = re.search(r'(\d+)/?$', url)
        if match:
            id = match.group(1)
    return id

def clean_str(string):
    return json.loads('{"text": "' + string + '"}')['text']

def get_sd_link(curl_content):
    regex_rate_limit = r'browser_native_sd_url":"([^"]+)"'
    match = re.search(regex_rate_limit, curl_content)
    if match:
        return clean_str(match.group(1))
    else:
        return False

def get_hd_link(curl_content):
    regex_rate_limit = r'browser_native_hd_url":"([^"]+)"'
    match = re.search(regex_rate_limit, curl_content)
    if match:
        return clean_str(match.group(1))
    else:
        return False

def get_title(curl_content):
    title = None
    matches = re.search(r'<title>(.*?)</title>', curl_content)
    if matches:
        title = matches.group(1)
    else:
        matches = re.search(r'title id="pageTitle">(.+?)</title>', curl_content)
        if matches:
            title = matches.group(1)
    return clean_str(title)

def get_description(curl_content):
    matches = re.search(r'span class="hasCaption">(.+?)</span>', curl_content)
    if matches:
        return clean_str(matches.group(1))
    return False


def download_fb_video(url):
    msg = {}
    try:
        if not url:
            raise Exception('Please provide the URL')

        headers = {
            'sec-fetch-user': '?1',
            'sec-ch-ua-mobile': '?0',
            'sec-fetch-site': 'none',
            'sec-fetch-dest': 'document',
            'sec-fetch-mode': 'navigate',
            'cache-control': 'max-age=0',
            'authority': 'www.facebook.com',
            'upgrade-insecure-requests': '1',
            'accept-language': 'en-GB,en;q=0.9,tr-TR;q=0.8,tr;q=0.7,en-US;q=0.6',
            'sec-ch-ua': '"Google Chrome";v="89", "Chromium";v="89", ";Not A Brand";v="99"',
            'user-agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/89.0.4389.114 Safari/537.36',
            'accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.9',
            'cookie': 'sb=Rn8BYQvCEb2fpMQZjsd6L382; datr=Rn8BYbyhXgw9RlOvmsosmVNT; c_user=100003164630629; _fbp=fb.1.1629876126997.444699739; wd=1920x939; spin=r.1004812505_b.trunk_t.1638730393_s.1_v.2_; xs=28%3A8ROnP0aeVF8XcQ%3A2%3A1627488145%3A-1%3A4916%3A%3AAcWIuSjPy2mlTPuZAeA2wWzHzEDuumXI89jH8a_QIV8; fr=0jQw7hcrFdas2ZeyT.AWVpRNl_4noCEs_hb8kaZahs-jA.BhrQqa.3E.AAA.0.0.BhrQqa.AWUu879ZtCw',
        }

        redirect_check_client = requests.get(url, headers=headers)

        response = requests.get(url, headers=headers)
        data = response.text

        msg['success'] = True
        msg['id'] = generate_id(url)
        msg['title'] = get_title(data)

        sd_link = get_sd_link(data)
        if sd_link:
            msg['links'] = {'Download Low Quality': sd_link + '&dl=1'}

        hd_link = get_hd_link(data)
        if hd_link:
            if 'links' not in msg:
                msg['links'] = {}
            msg['links']['Download High Quality'] = hd_link + '&dl=1'

    except Exception as e:
        msg['success'] = False
        msg['message'] = str(e)
    print(json.dumps(msg, ensure_ascii=False, indent=4))
    return msg



