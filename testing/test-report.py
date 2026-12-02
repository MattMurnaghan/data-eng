"""
This script is for producing bet events for testing.

Inputs:
    "init"
    "dupe, n, bet_id, payload" where n = number of duplicates

Outputs:


Usage:

"""
from locale import currency

from confluent_kafka import Producer

class BetEventManager:

    def __init__(self, bootstrap_servers: str, topic: str):
        self.bootstrap_servers = bootstrap_servers
        self.topic = topic

    def build_settlement(self, bet_id: str, event_id: str,payout_cents: int):
        return {
            "event_id": event_id,
            "bet_id": bet_id,
            "event_type": "bet_settled",
            "payout_cents": payout_cents,
            "currency": "EUR"
        }
        # grab first word from kwargs and evaluate
        # if its dupe, check next argument for n number of duplications, then the bet ID and payload. fall back to default payload and check for an available id if not supplied
