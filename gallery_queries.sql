-- 1. Look up Entrance 1.
SELECT label, position_x, position_y
FROM physical_feature
WHERE label = 'Entrance 1';

-- 2. Find Vale of Kashmir on the gallery floor plan.
SELECT a.title, z.zone_name, w.wall_label,
       (w.start_x, w.start_y) AS wall_start,
       (w.end_x, w.end_y) AS wall_end,
       a.position_along_wall AS distance_along_wall_in
FROM artwork AS a
JOIN wall AS w ON a.wall_id = w.wall_id
JOIN zone AS z ON a.zone_id = z.zone_id
WHERE a.accession_number = '2020.003';

-- 3. Retrieve the full overview, spatial, and thematic descriptions.
\pset format wrapped

SELECT d.description_type, d.content
FROM description AS d
JOIN artwork AS a ON d.artwork_id = a.artwork_id
WHERE a.accession_number = '2020.003'
ORDER BY d.description_id;

\pset format aligned


BEGIN;

-- 4. Create a sample artwork.
INSERT INTO artwork (accession_number, title, object_type)
VALUES ('2026.S01', 'River at Dusk', 'painting')
RETURNING accession_number, title;

-- 5. Read the artwork list, including the sample record.
SELECT artwork_id, accession_number, title
FROM artwork
ORDER BY artwork_id;

-- 6. Update the sample artwork's title.
UPDATE artwork
SET title = 'River at Dusk, Autumn'
WHERE accession_number = '2026.S01'
RETURNING accession_number, title;

-- 7. Delete the sample artwork.
DELETE FROM artwork
WHERE accession_number = '2026.S01'
RETURNING accession_number, title;

-- 8. Verify the artwork count. With the project data loaded, expect 16.
SELECT COUNT(*) AS total_artworks
FROM artwork;

ROLLBACK;