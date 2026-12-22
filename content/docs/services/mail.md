---
title: Mail
weight: 2
---

These services run on the [Mail](../sites/mail.md) server.

| Service | Purpose | URL |
| --- | --- | --- |
| [Mailcow](https://mailcow.email) | Mail server with webmail, calendar and contacts (SOGo) | <https://mail.muehlbachler.io> |
| [SimpleLogin](https://simplelogin.io) | Mail aliases that hide the real address | <https://aliases.email.muehlbachler.io> |
| [ntfy](https://ntfy.sh) | Push notifications for alerts and the smart home | <https://notify.infrastructure.muehlbachler.io> |

## Mail Flow

Mailcow receives mail directly. Outgoing mail is relayed through [DuoCircle](https://www.duocircle.com), so delivery does not depend on the reputation of a single server address.

SimpleLogin receives mail for the alias domains and forwards it through Mailcow to the real mailbox.

## Mail Security

| Standard | Setting |
| --- | --- |
| SPF and DKIM | Set for all mail domains |
| DMARC | `reject` |
| DANE | TLSA records for the mail server, protected by DNSSEC |
| MTA-STS | `muehlbachler.io`, `muehlbachler.xyz` and the alias domains, in mode `testing`; `enforce` is planned |
| TLS reporting | Same domains as MTA-STS, reports go to an external service |

## References

- [muehlbachler-mail-services-infrastructure](https://github.com/muhlba91/muehlbachler-mail-services-infrastructure): server and all mail services
