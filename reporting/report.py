import os

from confluent_kafka import Consumer

consumer = Consumer({
    "bootstrap.servers": os.environ["KAFKA_BOOTSTRAP_SERVERS"],
    "group.id": os.environ["KAFKA_CONSUMER_GROUP"],
    "auto.offset.reset": os.environ["KAFKA_AUTO_OFFSET_RESET"],
})
consumer.subscribe([os.environ["KAFKA_TOPIC"]])
