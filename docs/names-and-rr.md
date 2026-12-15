# Names and resource records

## Goal

Encode/decode DNS names and typed resource records / questions.

## Invariants

| Invariant | Meaning |
| :--- | :--- |
| Name limits | `MAX_LABEL_LEN`, `MAX_NAME_LEN` |
| Compression | `decode_name` follows pointers; `encode_name` writes uncompressed labels |
| Class | `CLASS_IN` for Internet |
| Typed RDATA | A, AAAA, MX, CNAME, TXT first-class; else `Unknown` |
| OPT | First-class for EDNS (see [EDNS(0)](edns.md)) |

## Names

```kya
import dns::encode_name;
import dns::decode_name;

let wire = encode_name("www.example.test")?;
let (name, next) = decode_name(packet, offset)?;
```

## Questions and RRs

| API | Role |
| :--- | :--- |
| `encode_question` / `decode_question` | Question section |
| `encode_rr` / `decode_rr` | Resource records |
| `rdata_a` / `rdata_cname` / `rdata_mx` / `rdata_txt` | Typed RDATA helpers |
| Types | `TYPE_A`, `TYPE_AAAA`, `TYPE_MX`, `TYPE_CNAME`, `TYPE_TXT`, `TYPE_NS`, `TYPE_OPT` |

Structs of note: `Question`, `Rr`, `Rdata`, `MxRdata`, `OptRdata`, `UnknownRdata`, `EdnsOption`.

## Pitfalls

- Bad compression pointers → `ERR_BAD_POINTER` (loop / OOB).
- Oversized labels/names → `ERR_BAD_NAME`.
- Assuming every RR decodes to a typed variant — unknown types land in `Unknown`.

## Related

- [Messages](messages.md) · [EDNS(0)](edns.md) · [Errors](errors.md)
