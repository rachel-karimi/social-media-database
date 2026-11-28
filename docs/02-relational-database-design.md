# 02 — Relational database design

## Conceptual model

![Conceptual ERD](../diagrams/erd.svg)

## Logical schema

[Detailed relational model](../diagrams/relational-model.svg) · [Data dictionary](data-dictionary.md)

The revised schema contains 23 tables. A conceptual ERD is translated into relations as follows: one-to-many associations are represented by foreign keys; many-to-many associations use junction tables; typed content uses shared identifiers in subtype tables. Users and accounts remain distinct. Reports are split by target type.

| Relationship | Cardinality and rule |
|---|---|
| users → accounts | One user to zero or many accounts; each account has one user |
| accounts → posts / stories | One to zero or many; each content item has one owner |
| posts → comments | One to zero or many; each comment has one post and account |
| posts ↔ hashtags | Many-to-many through post_hashtags |
| accounts ↔ accounts | Directed many-to-many through follows; sender/receiver for messages |
| groups/channels ↔ accounts | Many-to-many through membership tables, each with a role |
| posts/stories → subtype | One to zero or one per subtype; matching type enforced by composite FK |
| reports → target and reporter | Every report references an account and its appropriate target |

## Design decisions

- **Identifiers:** consistent snake_case; integer auto-increment surrogate keys except junction and shared-subtype keys.
- **Integrity:** mandatory FKs, unique email/username, unique membership pairs, valid content types and expiration CHECK constraints. Foreign keys default to restrictive deletion except explicit comment/tag/membership cascades.
- **Counters:** follower totals are derived from the follows table, eliminating the duplicated counter inconsistency.
- **Subtype strategy:** parent contains a type discriminator and unique (id, type); child has a constant type check and matching composite foreign key. This prevents conflicting child types but does not force a child row to exist. Insert parent and child within one application transaction. Delete subtype rows and reports explicitly before deleting parents; comments and post-tag links then cascade.
- **Normalization:** separate profiles, accounts, roles, hashtags and junctions reduce repeated data. Most scalar relation attributes depend on their keys; no formal proof of 3NF is claimed. JSON privacy settings and poll aggregates are deliberate flexible fields. A vote-level model would require poll options and votes as separate relations with one-vote rules.
- **Channel ownership:** `admin_id` identifies a channel owner; role membership is separate. Consistency between owner and admin membership must be maintained by application logic. Group capacity, channel capacity and privacy policy interpretation are also external rules.
- **Deletion:** no global cascade for accounts or reported objects, to avoid accidentally discarding history. Account deactivation is supported; a full erasure workflow needs explicit policy and transactional logic.

The diagrams were reconstructed from the revised SQL rather than copied from the original low-resolution relational image. They are not the original submitted diagram files.
