# dns — DNS wire codec for Kyanos

Package source of truth for integrating **`dns`** (**0.1.1**): pure-Kya
**RFC 1035** message encode/decode, name compression **decode**, and
**EDNS(0)** OPT (RFC 6891).

Aimed at Kyanos **developers**, **programmers**, and **architects** who build
or inspect DNS packets offline.

This package is **independent of** `std::net::dns` (OS resolver stub —
Unix `res_nquery` / Win `DnsQuery_W`). Prefer for host lookups; use **this
package** for packet codecs. Requires toolchain **Kyanos 1.0.105**. **No**
UDP/53 client, DoH/DoT, or C shim in this cut. Encode writes **uncompressed**
names (compression is decode-only in M1).

## What you will be able to do

- Encode a query (optional EDNS UDP payload) and decode a message round-trip.
- Work with typed RDATA for A, AAAA, MX, CNAME, TXT; other types as `Unknown`.
- Build first-class OPT records for EDNS(0) (UDP size, DO bit, options).
- Map failures to typed `DnsWireError` (`code`, `offset`, `message`).

## Contents

- [Overview and fence](overview.md)
- [Getting started](getting-started.md)
- [Messages](messages.md)
- [Names and resource records](names-and-rr.md)
- [EDNS(0)](edns.md)
- [Errors](errors.md)
- [Reference](reference.md)
- [API](api/index.md) — generated Markdown from `///` / `//!` (`scripts/docs-api.sh`)

## Related reading

| Need | Go here |
| :--- | :--- |
| Package stub / pins | [../readme.md](../readme.md) |
| Tip OS resolver | Toolchain [std::net::dns](https://kyanoslang.org/docs/std/dns.html) |
| Full UTS #46 IDNA | Sibling package [`idna`](https://github.com/kyanos-lang/idna) |
| Registry catalogue | [Packages](https://kyanoslang.org/packages) |
