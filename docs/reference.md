# Reference cheat sheet

## Package

| Field | Value |
| :--- | :--- |
| Import name | `dns` |
| Source | [github.com/kyanos-lang/dns](https://github.com/kyanos-lang/dns) |
| Version | **0.1.1** (`version()`) |
| Toolchain | **Kyanos 1.0.105** |
| Entry | `src/lib.kya` |

## Public exports

| Area | Symbols |
| :--- | :--- |
| Message | `Message`, `message_empty`, `encode_message`, `decode_message`, `encode_query`, `FLAG_RD` |
| Header | `Header`, `header_new`, `encode_header`, `decode_header`, `header_to_bytes` |
| Name | `encode_name`, `decode_name`, `MAX_LABEL_LEN`, `MAX_NAME_LEN` |
| RR | `Question`, `Rr`, `Rdata`, `MxRdata`, `OptRdata`, `UnknownRdata`, `EdnsOption`, encode/decode helpers, `rdata_*` |
| Types | `TYPE_A` / `AAAA` / `MX` / `CNAME` / `TXT` / `NS` / `OPT`, `CLASS_IN` |
| EDNS | `opt_rr`, `opt_rr_with_options`, `edns_udp_payload`, `edns_do_bit`, `EDNS_FLAG_DO` |
| Errors | `DnsWireError`, `describe`, `err_*`, `ERR_*` |
| Modules | `error`, `header`, `name`, `rr`, `edns`, `message` |

## Smoke

| Path | Role |
| :--- | :--- |
| `scripts/build_smoke.sh` | Offline fixtures → `dns_smoke_ok` |

## Related docs in this tree

[Index](index.md) · [Overview](overview.md) · [Getting started](getting-started.md) ·
[Messages](messages.md) · [Names and RR](names-and-rr.md) · [EDNS(0)](edns.md) ·
[Errors](errors.md)
