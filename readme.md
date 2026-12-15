# dns

Pure-Kya **DNS wire codec**. Independent of `std::net::dns` (OS resolver
stub). Prefer for host lookups; use this package for RFC 1035 encode/decode,
compression **decode**, and EDNS(0) OPT. **No** UDP/53 client, DoH/DoT, or C
shim. Encode writes **uncompressed** names (M1).

| | |
|---|---|
| Package | **`dns` 0.1.1** |
| Requires Kyanos | **1.0.105** |
| Docs | [docs/index.md](docs/index.md) |

## Documentation

Guides: [docs/index.md](docs/index.md). **API** tab (signatures + doc comments)
is generated from source so it cannot drift:

```bash
./scripts/docs-api.sh   # needs kyanos + kdocs on PATH (or KYANOS_BIN / KYANOS_DOCS)
# open dist/index.html
```

## Usage

```toml
[dependencies.dns]
version = "0.1.1"
```

```bash
kyanos pkg add dns@0.1.1
```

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
                Ok(msg) => { /* msg.questions / additional OPT */ }
                Err(e) => { /* e.code, e.offset, e.message */ }
            };
        }
        Err(_) => {}
    };
}
```

## Smoke

```bash
./scripts/build_smoke.sh   # prints dns_smoke_ok
```

Offline only — fixtures ported from `runtime_dns.c` selftests (no network).

Catalogue: [Packages](https://kyanoslang.org/packages).
