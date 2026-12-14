# Errors

## Goal

Interpret `DnsWireError` from encode/decode failures.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Shape | `DnsWireError { code, offset, message }` |
| Offset | Byte index when known; **`-1`** = not applicable |
| Result | Fallible APIs return `Result<T, DnsWireError>` |
| Describe | `describe(&e)` summarises the error |

## Codes

| `code` | Constant | Meaning |
| ---: | :--- | :--- |
| 1 | `ERR_TRUNCATED` | Packet ended mid-field |
| 2 | `ERR_BAD_POINTER` | Compression pointer loop / OOB |
| 3 | `ERR_BAD_NAME` | Label/name length or form |
| 4 | `ERR_BAD_RDATA` | RDATA length / shape |
| 5 | `ERR_ARG` | Caller argument |

Helpers: `err_truncated`, `err_bad_pointer`, `err_bad_name`, `err_bad_rdata`, `err_arg`, `dns_error`.

## Pitfalls

- Matching only on `message` text — prefer `code` constants.
- Ignoring `offset` when debugging truncated fixtures.
- Confusing tip `DnsError` (OS resolver) with `DnsWireError` (this package).

## Related

- [Getting started](getting-started.md) · [Messages](messages.md)
