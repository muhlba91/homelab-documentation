---
title: Smart Home
weight: 7
---

[Home Assistant](https://www.home-assistant.io) controls the home in Vienna. It runs in the cluster in Vienna, so automations continue without an internet connection as long as they do not use a cloud service.

## Devices

| Area | Devices or Connection |
| --- | --- |
| Lights, switches and sensors | Z-Wave |
| Plugs and climate sensors | Wi-Fi (Shelly, ESPHome) |
| Shutters | Hella ONYX, with an [integration](https://github.com/muhlba91/onyx-homeassistant-integration) written for it |
| Climate | Air conditioning and humidifier |
| Energy | Solar inverter, smart meter and UPS |
| Weather | Local weather station |
| Appliances and media | Vacuum, household appliances, projector and audio |

## Components

- **[Z-Wave JS UI](https://github.com/zwave-js/zwave-js-ui):** connects the Z-Wave network
- **[EMQX](https://www.emqx.com):** MQTT broker between Home Assistant and devices or bridges
- **Bridges:** translate devices without MQTT support, such as the weather station
- **InfluxDB:** keeps long-term data for Grafana

A voice satellite and a generated dashboard for tablets and phones are the main interfaces.

## Configuration

The configuration is in Git. The main branch is deployed every night and at every start: the configuration is built and checked first, and Home Assistant restarts only when a change needs it.

## References

- [homelab-home-assistant-configuration](https://github.com/muhlba91/homelab-home-assistant-configuration): configuration and dashboard
- [homelab-esphome-firmware](https://github.com/muhlba91/homelab-esphome-firmware): firmware for ESP devices
