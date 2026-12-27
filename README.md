# Kafka Playground -iGaming

The purpose of this project is to create a streamlit application that allows users to create and update bet events via a streamlit form and view statistics on the various services that feed the dashboard.

The end goal will be to create:

1. A dashboard overview which shows overall service health
2. Health dashboard linking to industry standard tools for investigation:
- Kafbat-UI for Kafka 
- pgAdmin 4 for Postgres
- Promethus and Grafana for visual metrics regarding system health
3. A kafka view which shows number of brokers, topics, partitions, messages and additional relevant stats
4. Database view which shows number of databases, users, databasse health, indexes and their fragmentatiion, tables and anything else relevant
5. A Player dashboard that shows simulated player activity in real team streamed from Kafka
6. A python service for simulating real world players so that streaming services and dashboard can be observed working together.
7. A playbook of incidents that can be run on the service that emulate real world production risks to test my skills with SQL, Kafka and Python.

## Table of contents

- [Project Layout](#project-layout)
  - [Structure](#structure)
- [Setup](#setup)
- [Services](#services)
  - [Reporting](#reporting)

# Project Layout

```
.
├── docker-compose.yml    # Starts the Kafka and reporting containers
├── .env                  # Shared lab settings
├── reporting/
│   ├── dashboard.py      # Streamlit entrypoint
│   ├── app_pages/        # Bet lookup and event submission
│   └── report.py         # Kafka consumer
└── testing/
    └── test-report.py    # Test event producer
```

## Structure

- Root
  - docker-compose for container setup
  - .env for shared variables to configure services
  - docker-compose.override for dev environment setup
- reporting
  - streamlit pages and controls
- testing
  - unit and integration tests for the project
- simulation
  - files and scripts to simulate live player behaviour and trigage events

# Setup
From the repository root, render the Compose configuration with the shared Kafka settings:

```bash
docker compose config
```

Run Compose commands from the repository root so Compose picks up `docker-compose.yml` and `.env`. The checked-in `.env` contains the lab defaults.

# Services
Each service runs inside a docker container setup and configured by `docker-compose.yml`. `docker-compose.override.yml` sets the configuration to local deployment in dev mode for running on a test machine.

| Service | Purpose | Development address |
| --- | --- | --- |
| `kafka-main-service` | Kafka broker for bet events | `kafka-main-service:9092` inside Compose |
| `reporting-service` | Development container for the Streamlit dashboard | `http://127.0.0.1:8080` once Streamlit starts |
| `postgres` | PostgreSQL database for viewings historical data on players and events | `127.0.0.1:5432` from the host |
|Simulation|Simulates player behaviour in realtime and triage events|tbd|

# Reporting

A streamlit dashboard serves the dashboard and reports on service health and player behaviour. It runs inside a docker container called `reporting-service`. The container is running on the official python:3.14-slim image.

This image contains the bare essentials to run a python service from a container, so things like the python binaries, package managers etc.

Bet events and simulated player behaviour will be shown on a page called player overview and will consume messages from the **bet-events** topic.

it provides a realtime view for player behaviour as well as a historical record fed by the sql-lite database.
