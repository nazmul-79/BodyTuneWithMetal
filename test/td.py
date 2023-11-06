import requests

# link = "https://v16m-default.akamaized.net/cc469d25e141465e4b6466b5e5e92cda/652bd76e/video/tos/maliva/tos-maliva-ve-0068c799-us/oI9IAfMQsolyHJKkOer8IyDVynAWbUAOjhCeAk/?a=0&ch=0&cr=0&dr=0&lr=all&cd=0%7C0%7C0%7C0&cv=1&br=1616&bt=808&bti=OUBzOTg7QGo0NzZAL3AjLTAzYCM1NTNg&cs=0&ds=6&ft=iJOG.y7oZzv0PD1PYA5xg9wlmCMrBEeC~&mime_type=video_mp4&qs=0&rc=OGU1ZzdkNWRpNTwzaTw5N0BpMzprNDM6ZmlvbjMzZzczNEAwYTUzMGMvNTQxYjRfYjJiYSM2cW5fcjQwc2BgLS1kMS9zcw%3D%3D&l=20231015060620BD7C2A43F62687D66836&btag=e000a0000"

# # create response object 
# r = requests.get(link, stream = True)
# file_name = "/Users/bcldevice8/Desktop/tdtest.mp4"

# # download started 
# with open(file_name, 'wb') as f: 
#     for chunk in r.iter_content(chunk_size = 1024*1024): 
#         if chunk: 
#             f.write(chunk) 

# print("done")


def igdownload(url, headers={"User-Agent":"Mozilla"}):
    req=requests.get(url, params={"__a":1}, headers=headers)
    if ('graphql' in req.text):
        # print(req.json())
        with open("file.txt", "w") as f:
            f.write(req.text)
        # media=req.json()["graphql"]["shortcode_media"]
        # if media.get("is_video"):
        #     return {"status": True,"result":[{"type":"video", "url":media["video_url"]}]}
        # elif media.get("edge_sidecar_to_children"): #multiple media
        #     med={"status":True, "result":[]}
        #     for i in media["edge_sidecar_to_children"]["edges"]:
        #         med["result"].append( {"type":"video","url":i["node"]["video_url"]} if i["node"]["is_video"] else {"type":"image","url":i["node"]["display_resources"][-1]["src"]})
        #     return med
        # else: #1 media
        #     return {"status":True,"result":[{"type":"image","url":media["display_resources"][-1]["src"]}]}
    else:
        return {"status":False}


p = igdownload("https://www.instagram.com/p/CyYsdKPMU5C/?igshid=MzRlODBiNWFlZA==")
print(p)