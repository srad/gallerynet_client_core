# gallerynet_client_core

Offline-first sync engine for [GalleryNet](https://github.com/srad/GalleryNet) clients: an ordered
server event log replayed into a local SQLite store, a durable mutation outbox, and the generated API
client. Shared by the GalleryNet mobile app and the desktop client.

This is **not** a general-purpose sync library — it speaks one server's protocol. It is published so
the GalleryNet apps can depend on one implementation instead of each carrying a copy.

## What's in it

| Area | What it does |
| --- | --- |
| `features/sync` | `SyncOrchestrator`, `DeltaReplay`, `SyncRepository`, `MutationOutbox`, `OutboxFlusher` |
| `core/network` | `ApiClient` (Dio), `MobileWebSocketClient`, pure URL builders |
| `core/db` | Drift-backed `LocalStore` (+ an in-memory implementation for tests) |
| `core/storage` | Preferences and secure-token storage |
| `features/*/data` | Repositories: auth, library/media, offline, people, shares, visual search |
| `features/backup` | Managed sync-folder scanning, upload records, tombstones |
| `lib/testing.dart` | Test doubles for all of the above |

## Design notes

**Server-authoritative sync.** `sync_events.id` is a global ordering; each device holds a cursor and
runs `fetch → apply → ACK`. A cursor advances only after the events are durably applied, and each
event applies in its own transaction so one un-appliable event cannot wedge the drain. WebSockets are
a wake-up signal, never the source of truth.

**Writes are local-first.** Mutations apply optimistically to the local store, then go to the server;
on network failure they queue in the outbox and retry in FIFO order, with a stable `command_id` for
idempotency. A permanent 4xx is dead-lettered rather than retried forever.

**Named arguments on identifier pairs.** Methods taking two same-type identifiers
(`mergePeople(sourceId:targetId:)`, `assignFace(faceId:personId:)`) use named parameters so a swapped
call cannot compile. This is not stylistic: the same two ids were once accepted in opposite orders by
two layers of this codebase.

## Testing

`lib/testing.dart` exports the fakes, so consumers do not reimplement them:

```dart
import 'package:gallerynet_client_core/testing.dart';

final repo = FakeMediaRepository(items: [buildMedia(id: 'm1')]);
```

It also exports the builders (`testSession`, `buildMedia`, `buildBootstrap`) used to construct
fixtures. Being in `lib/` rather than `test/` is deliberate — a package's own `test/` directory is
invisible to consumers.

`InMemoryLocalStore` is a real alternative `LocalStore` implementation rather than a test double, so
it ships with the library and is imported from its own path:

```dart
import 'package:gallerynet_client_core/core/db/in_memory_local_store.dart';

final store = InMemoryLocalStore();
```

## Note on `lib/src`

`lib/src` is the **generated** OpenAPI client, vendored rather than kept as a separate path package
because `dart pub publish` cannot publish a package with a `path:` dependency. Do not hand-edit it —
regenerate with `mobile/scripts/gen_api.ps1` (or `.sh`) from the GalleryNet repo, which rewrites the
whole tree and restores its scoped analyzer config.

`gallerynet_api.dart` re-exports it under a stable name.

## Status

Pre-1.0 and changing with the apps that use it. The API is not stable yet; pin an exact version.

## License

PolyForm Noncommercial 1.0.0 — see [LICENSE](LICENSE). Commercial use requires a separate license.
