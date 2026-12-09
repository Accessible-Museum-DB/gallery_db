-- Run from this folder: psql -d gallery -f schema.sql -f load.sql

\copy gallery FROM 'data/gallery.csv' CSV HEADER
\copy artist FROM 'data/artist.csv' CSV HEADER
\copy wall FROM 'data/wall.csv' CSV HEADER
\copy zone FROM 'data/zone.csv' CSV HEADER
\copy physical_feature FROM 'data/physical_feature.csv' CSV HEADER
\copy artwork FROM 'data/artwork.csv' CSV HEADER
\copy description FROM 'data/description.csv' CSV HEADER

-- The CSVs set their own ids, so move the counters past them.
SELECT setval(pg_get_serial_sequence('gallery', 'gallery_id'), MAX(gallery_id)) FROM gallery;
SELECT setval(pg_get_serial_sequence('artist', 'artist_id'), MAX(artist_id)) FROM artist;
SELECT setval(pg_get_serial_sequence('wall', 'wall_id'), MAX(wall_id)) FROM wall;
SELECT setval(pg_get_serial_sequence('zone', 'zone_id'), MAX(zone_id)) FROM zone;
SELECT setval(pg_get_serial_sequence('physical_feature', 'feature_id'), MAX(feature_id)) FROM physical_feature;
SELECT setval(pg_get_serial_sequence('artwork', 'artwork_id'), MAX(artwork_id)) FROM artwork;
SELECT setval(pg_get_serial_sequence('description', 'description_id'), MAX(description_id)) FROM description;
