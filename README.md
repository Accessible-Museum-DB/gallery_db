# Accessible Museum database

PostgreSQL database for the Accessible Gallery App. All lengths are in inches, measured from the top-left of the floor plan.

## Setup

You need PostgreSQL 13 or newer and the `psql` client. From the repo folder:

    createdb gallery
    psql -d gallery -f schema.sql -f load.sql

Run it from the repo folder, since `load.sql` reads the CSVs in `data/` by relative path. If `createdb` asks for a user, add `-U your_username` to both commands. Re-running `schema.sql` wipes and rebuilds the tables.

## Check it worked

    psql -d gallery -c "SELECT COUNT(*) FROM artwork;"

You should get 16.

## Demo queries

    psql -d gallery -f gallery_queries.sql

The create, update and delete steps run in a transaction that rolls back, so your data stays unchanged.

## Open data questions

Still to confirm against the placards: Kensett on W2-B, Campfire on W2-E, Bingham on W2-F, Durand on W3-A and Bannister's Untitled on W4-D. The W2-B size (37 x 51) also looks wrong and needs re-measuring.
