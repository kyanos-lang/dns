# Getting started

## Goal

Depend on the package, encode a query, decode it, and run smoke.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Pin | Package **0.1.0** expects toolchain **Kyanos 1.0.105** |
| Import | `mod dns;` — not `std::net::dns` |
| Offline smoke | `./scripts/build_smoke.sh` prints `dns_smoke_ok` (no network) |

## Dependency

```toml
[dependencies.dns]
path = "../../../kpkgs/dns"
# or SDK/registry: share/pkgs/dns/<ver>/ when vendored
```

## First round-trip

```kya
mod dns;
import dns::encode_query;
import dns::decode_message;
import dns::TYPE_A;
import std::option::Option;

fn main() {
    match encode_query("test.local", TYPE_A, Option::Some(1232)) {
        Ok(bytes) => {
            match decode_message(bytes.as_slice()) {
                Ok(msg) => { /* msg.questions / msg.additional OPT */ }
                Err(e) => { /* e.code, e.offset, e.message */ }
            };
        }
        Err(_) => {}
    };
}
```

`Option::Some(1232)` sets an EDNS UDP payload hint on the query; `None` omits OPT.

## Smoke

```bash
./scripts/build_smoke.sh   # prints dns_smoke_ok
```

## Pitfalls

- Importing tip `std::net::dns` and expecting wire builders — wrong fence.
- Assuming encode emits compressed names — M1 encode is uncompressed only.
- Expecting network I/O from this package — codec only.

## Related

- [Messages](messages.md) · [Errors](errors.md) · [Reference](reference.md)
