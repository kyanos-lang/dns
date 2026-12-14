# Messages

## Goal

Encode and decode full DNS messages, including convenience query builders.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Entry | `encode_message` / `decode_message` / `encode_query` |
| Header | Separate `encode_header` / `decode_header` / `header_new` |
| Flag helper | `FLAG_RD` for recursion desired on queries |
| Empty shell | `message_empty()` starts a blank `Message` |

## How to

```kya
import dns::encode_query;
import dns::encode_message;
import dns::decode_message;
import dns::message_empty;
import dns::TYPE_A;
import std::option::Option;

let bytes = encode_query("example.test", TYPE_A, Option::None())?;
let msg = decode_message(bytes.as_slice())?;
// msg.questions, msg.answers, msg.authority, msg.additional
```

| API | Role |
| :--- | :--- |
| `encode_query(name, type, edns_udp)` | Build a standard query (+ optional OPT) |
| `encode_message` / `decode_message` | Full message codec |
| `encode_header` / `decode_header` | 12-byte header only |
| `message_empty` | Blank `Message` for manual fill |

## Pitfalls

- Truncated packets → `ERR_TRUNCATED` with `offset` when known.
- Hand-building sections without matching header counts.
- Treating decode success as “authoritative answer from the network” — this is a codec, not a resolver.

## Related

- [Names and resource records](names-and-rr.md) · [EDNS(0)](edns.md)
