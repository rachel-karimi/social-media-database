# Requirements traceability

Original requirement identifiers are preserved. English descriptions are condensed from the academic Phase 1 report. Status describes the **revised design**, not verified application delivery.

| ID | Original intent | Revised mapping | Status |
|---|---|---|---|
| REQ_001 | Register with email, username and password hash | accounts; required and unique fields | Data support; registration service absent |
| REQ_002 | Login and authentication | accounts.password_hash | Application required |
| REQ_003 | Edit personal profile and image | users | Data support |
| REQ_004 | Deactivate/delete account | accounts.is_active; restrictive FKs | Partial; deletion workflow required |
| REQ_005 | Follow/unfollow users | follows | Data support; directed account identity |
| REQ_006 | Create text/media/audio/poll posts | posts, audio_posts, media_posts, poll_posts | Data support; atomic subtype creation required |
| REQ_007 | Edit/delete posts | posts and subtype tables | Data support; deletion policy required |
| REQ_008 | Report inappropriate posts | post_reports | Data support |
| REQ_009 | Add comments | comments | Data support |
| REQ_010 | Edit/delete comments | comments | Data support |
| REQ_011 | View comments | comments | Data support |
| REQ_012 | Create stories with publication/expiry | stories and four subtype tables | Data support; atomic subtype creation required |
| REQ_013 | Send/receive private messages | messages | Data support; delivery service absent |
| REQ_014 | Read state | messages.is_read | Data support |
| REQ_015 | Create group with name/date | social_groups | Data support |
| REQ_016 | Manage group settings, max 20 | privacy_settings, group_members | Partial; capacity not enforced |
| REQ_017 | Add/remove group members | group_members | Data support; authorization absent |
| REQ_018 | Group privacy/security | social_groups.privacy_settings | Partial; enforcement absent |
| REQ_019 | Create channel with name/date | channels | Data support |
| REQ_020 | Admin adds/removes channel members | channel_members, roles | Partial; authorization absent |
| REQ_021 | Channel settings, max 10,000 | channels, channel_members | Partial; capacity not enforced |
| REQ_022 | Admin manages channel privacy/security | channels.privacy_settings, admin_id | Partial; enforcement absent |
| REQ_023 | Report posts/accounts | post_reports, account_reports | Data support |
| REQ_024 | Review/manage reports | report status fields | Partial; moderation workflow absent |
| REQ_025 | Search users/posts by keywords, locations, tags | users, accounts, hashtags, posts; Q17/Q19 | Partial; sample search queries, no search API |
| REQ_026 | Fast response | query-oriented indexes | Not benchmarked |
| REQ_027 | Large volume and concurrency | InnoDB | Not load-tested |
| REQ_028 | Scalability | relational schema | Not validated |
| REQ_029 | Secure password storage | password_hash column | Application required; demo values not hashes |
| REQ_030 | Resist SQL injection and XSS | no application layer | Not implemented |
| REQ_031 | Strong authentication/authorization | roles and accounts | Not implemented at application level |
| REQ_032 | Availability | local demo only | Not validated |
| REQ_033 | Reliability and minimal data loss | InnoDB, transaction and constraints | Partial; no reliability test |
| REQ_034 | Documented schema/code | README and docs | Documentation provided |
| REQ_035 | Easy and intuitive use | no user interface | Not implemented |
| REQ_036 | Consistent and accurate data | PK, FK, UNIQUE, CHECK, tests | Constraints designed; runtime pending |
| REQ_037 | Backup and restore | no backup automation | Not implemented |
