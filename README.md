# Gallery Database

A PostgreSQL database for an accessible gallery guide app. It stores the artworks in the Landscape gallery, where each one hangs on the wall, and the spoken descriptions the app reads to visitors who are blind or have low vision. This is our CS 330 database project.

## Project background

Most museum navigation and labeling assumes the visitor can see. Our goal is a mobile app that lets a blind or low-vision visitor find their way around a gallery and learn about the art without relying on sight. We worked with museum staff, and used interviews and site visits to the gallery to decide what the system needs to know.

The app is meant to run on a smartphone, with iPhone as the first target because most blind and low-vision users are on iOS and it already has screen reading and text size controls built in. This repository is the data layer behind that app. It answers questions like "what is on the wall in front of me?", "where is this painting in the room?" and "what does this painting look like?", and it is designed to answer "how do I get from here to there?" once the navigation data is filled in.

The gallery we modeled is the Landscape gallery, which holds American landscape paintings. Its floor plan is 521 inches long and 276 inches wide. All lengths in the database are in inches, measured from the top-left of the floor plan.

## Project structure

```
.
├── data                      # sample data, one CSV per table
│   ├── artist.csv
│   ├── artwork.csv
│   ├── description.csv
│   ├── gallery.csv
│   ├── physical_feature.csv
│   ├── wall.csv
│   └── zone.csv
├── gallery_queries.sql       # demo queries
├── images
│   └── artworks              # 16 artwork images, named by accession number
├── load.sql                  # loads the CSVs into the tables
├── README.md
└── schema.sql                # creates the tables
```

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
