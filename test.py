from TikTokApi import TikTokApi
import asyncio
import os

# get your own ms_token from your cookies on tiktok.com
ms_token = "hyR7VywNppb0vnANPlv1tFfBSvMyq35QKXNVUyOjMG26IR6R2o2XqoyzZLLQtn5Q5wFXkkLGctGj6bG2iEpBqNUHlPGMfcWMv1cNG8Sz2vP2s63_gTEQQ8XnZsDmq2gHS9jlGYALB-Nx2Miq"
# ms_token = os.environ.get("ms_token", None)


async def trending_videos():
    async with TikTokApi() as api:
        await api.create_sessions(ms_tokens=[ms_token], num_sessions=1, sleep_after=3)
        async for video in api.trending.videos(count=30):
            print(video)
            print(video.as_dict)

if __name__ == "__main__":
    asyncio.run(trending_videos())
