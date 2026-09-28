# Backups

Place your Postgres dump files here before running `setup.sh`.

| File name | Restored into |
|---|---|
| `auth.dump` or `auth.sql` | `devboard_auth` |
| `files.dump` or `files.sql` | `devboard_files` |
| `integrations.dump` or `integrations.sql` | `devboard_integrations` |
| `analytics.dump` or `analytics.sql` | `devboard_analytics` |
| `issue_tracker.dump` or `issue_tracker.sql` | `devboard_issue_tracker` |

Both custom-format (`.dump`, created with `pg_dump -Fc`) and plain-SQL (`.sql`,
created with `pg_dump` default) are accepted. Missing files are silently skipped
and the corresponding database starts empty.

## Creating the dumps (from your local Postgres)

```bash
pg_dump -Fc -d devboard_auth         -f backups/auth.dump
pg_dump -Fc -d devboard_files        -f backups/files.dump
pg_dump -Fc -d devboard_integrations -f backups/integrations.dump
pg_dump -Fc -d devboard_analytics    -f backups/analytics.dump
pg_dump -Fc -d devboard_issue_tracker -f backups/issue_tracker.dump
```

Replace the `-d` database names with whatever your local databases are actually called.

## Note on the MongoDB dump

MongoDB data is handled separately via Atlas migration (see `setup.sh`). The
analytics service will re-ingest events from Redis if you start fresh.
