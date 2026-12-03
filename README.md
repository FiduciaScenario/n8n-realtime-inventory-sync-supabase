# Real-Time Inventory Sync & Overbooking Guard API (n8n + PostgreSQL)

A fault-tolerant REST API microservice built to synchronize booking or order events with a PostgreSQL inventory database in real time—enforcing strict payload validation, status filtering, and HTTP `409 Conflict` overbooking protection.

## Architecture: Guard Clause Pattern

```text
[Webhook POST] -> [IF: Valid Payload?] -> [IF: Confirmed?] -> [Supabase: Get Room] -> [IF: Exists?] -> [JS Stock Check] -> [IF: Enough?] -> [Update DB] -> [200 OK]
                        | (false)               | (false)                                   | (false)                          | (false)
                        v                       v                                           v                                v
                  [400 Bad Req]          [200 Ignored]                               [404 Not Found]                    [409 Conflict]
```

## Engineering Highlights
* **Early Exit Validation (`400 Bad Request`):** Rejects malformed requests or non-positive quantities before executing any database queries.
* **Noise Filtering (`200 Ignored`):** Safely acknowledges `Pending` or `Cancelled` webhook events without mutating live stock.
* **Empty-Lookup Resilience (`404 Not Found`):** Uses n8n's `Always Output Data` pattern on database lookups so missing SKUs/room types route cleanly to a `404` response instead of silently halting execution.
* **Deterministic Overbooking Protection (`409 Conflict`):** Calculates `available_rooms - rooms_requested` in JavaScript and blocks inventory updates whenever requested quantity exceeds live stock.

## Tech Stack
`n8n (Webhook & REST API)` • `JavaScript (ES6)` • `Supabase (PostgreSQL)`

## Repository Contents
* `11_Hotel_Inventory_Sync.json` — Complete n8n workflow ready for import.
* `schema.sql` — PostgreSQL table schema and seed inventory data.
