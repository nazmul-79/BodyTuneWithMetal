#!/usr/bin/env python
import pika


def publish_msg(roomID, msg):
    connection = pika.BlockingConnection(pika.ConnectionParameters('localhost'))
    channel = connection.channel()
    channel.queue_declare(queue=roomID)
    channel.basic_publish(exchange='',
                        routing_key=roomID,
                        body=msg)
    print(" [x] Sent ", roomID, msg)
    connection.close()