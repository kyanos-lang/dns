# EDNS(0)

## Goal

Attach and inspect OPT pseudo-RRs (RFC 6891) for UDP payload and DO bit.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| First-class OPT | `TYPE_OPT` / `OptRdata` — not stuffed into `Unknown` |
| Helpers | `opt_rr`, `opt_rr_with_options`, `edns_udp_payload`, `edns_do_bit` |
| DO flag | `EDNS_FLAG_DO` |
| Query convenience | `encode_query(..., Option::Some(udp_payload))` can emit OPT |

## How to

```kya
import dns::opt_rr;
import dns::edns_udp_payload;
import dns::edns_do_bit;
import dns::encode_query;
import dns::TYPE_A;
import std::option::Option;

let opt = opt_rr(1232, 0, false)?;  // udp size, ext RCODE bits, DO
let payload = edns_udp_payload(&opt);
let do_set = edns_do_bit(&opt);

let q = encode_query("example.test", TYPE_A, Option::Some(1232))?;
```

Use `opt_rr_with_options` when attaching `EdnsOption` TLVs.

## Pitfalls

- Treating OPT like a normal answer RR in application logic.
- Expecting DoH/DoT framing — EDNS here is wire OPT only, not HTTPS DNS.
- Forgetting that tip std lookups do not expose these builders.

## Related

- [Messages](messages.md) · [Names and resource records](names-and-rr.md)
