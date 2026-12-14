# Overview and fence

## Goal

Choose this package when you need a pure-Kya DNS **wire codec**, not an OS
name lookup.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Dual-home | Tip `std::net::dns` = OS stub lookups; this package = packet encode/decode |
| Specs | RFC 1035 messages; RFC 6891 EDNS(0) OPT |
| Typed errors | Every fallible call returns `Result<T, DnsWireError>` |
| No transport | No UDP/53 client, DoH, DoT, or C shim |
| Compression | **Decode** supports pointers; **encode** writes uncompressed names (M1) |

## Topology

```text
Application host lookup (A/AAAA/MX/…)
        |
        +-- tip std::net::dns  (OS resolver)
        |
Packet builders / offline fixtures / EDNS tooling
        |
        +-- kpkgs/dns  (this package) --> Header / Name / RR / Message / OPT
```

## Fence vs tip std

| Surface | Where |
| :--- | :--- |
| OS A/AAAA/MX/… lookup | tip `std::net::dns` |
| Wire encode/decode, compression decode, EDNS(0) OPT | **this package (0.1.0)** |
| DoH/DoT / UDP client | out of scope (follow-on) |

## When to use

- Building or parsing DNS messages in tests, proxies, or custom resolvers you own.
- Attaching EDNS(0) OPT (UDP payload, DO bit) without inventing tip std APIs.
- Offline fixtures ported from tip `runtime_dns.c` selftests (no network).

## When not to use

- Ordinary `lookup_a` / `lookup_mx` style resolution → tip `std::net::dns`.
- Expecting tip std to re-export this codec — it will not (**KYANOS-595**).
- Needing a shipped UDP/53 or DoH client in this package — not present yet.

## Related

- [Getting started](getting-started.md) · [Messages](messages.md) · [EDNS(0)](edns.md)
