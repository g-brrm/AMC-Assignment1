# Data Model: Campus Connect Demo

The app has no persistence or external data contract. These small in-memory
records make the hardcoded sample data readable without introducing a service
layer.

## Conversation

Represents one row in the sample Messages list.

| Field | Type | Required | Rules |
|---|---|---:|---|
| `name` | `String` | yes | Non-empty display name |
| `initials` | `String` | yes | One or two readable initials |
| `preview` | `String` | yes | Short message preview; may wrap or truncate in the row |
| `time` | `String` | yes | Human-readable local sample timestamp |
| `avatarColor` | `Color` | yes | Local Material-compatible color; no network image required |

## Profile

Represents the single sample user shown on the Profile screen.

| Field | Type | Required | Rules |
|---|---|---:|---|
| `name` | `String` | yes | Non-empty full name |
| `email` | `String` | yes | Display-only sample email address |
| `initials` | `String` | yes | Readable fallback avatar initials |
| `bio` | `String` | yes | Multi-line biography that must wrap within the available width |
| `avatarColor` | `Color` | yes | Local Material-compatible color |

## Navigation Destination

The drawer displays three fixed destinations: Home, Messages, and Profile. A
destination is a UI label/icon pairing, not persisted state. Selecting Messages
or Profile pushes a route; selecting Home closes the drawer and leaves the user
at the root screen.
