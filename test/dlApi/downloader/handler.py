import json
import publisher
import fb


def handle_request(request_body):
    try:
        json_body = json.loads(request_body)
        print('json-request', json_body)
        roomID = json_body['submissionRoom']
        platform = json_body['submission']['platform']
        url = json_body['submission']['url']
        msg = None
        if platform == 'facebook':
            msg = handle_facebook_download(url=url)
        publisher.publish_msg(roomID=roomID, msg=json.dumps(msg))
    except Exception as e:
        print('exception', e)


def handle_facebook_download(url):
    msg = fb.download_fb_video(url=url)
    return msg