-- PostgreSQL + PostGIS
CREATE EXTENSION IF NOT EXISTS postgis;
DROP TABLE IF EXISTS geometries;
-------------------------------------------------------------------
-- Table Creation
CREATE TABLE geometries (name varchar, geom geometry);

INSERT INTO geometries VALUES
  ('FubonF' ,'POINT(-118.2851959 34.0253211)'),
  ('HecubaS' ,'POINT(-118.2847852 34.0250574)'),
  ('GenF' ,'POINT(-118.2832889 34.0222280)'),
  ('TommyT' ,'POINT(-118.2854169 34.0205693)'),
  ('ViterbiF' ,'POINT(-118.2890258 34.0204120)'),
  ('TirebiterS' ,'POINT(-118.2862447 34.0188505)'),
  ('PrentissF' ,'POINT(-118.2846062 34.0205193)'),
  ('HorseS' ,'POINT(-118.2851765 34.0201127)'),
  ('RonaldF' ,'POINT(-118.2861270 34.0204509)'),
  ('CinematicS' ,'POINT(-118.2865635 34.0235549)'),
  ('GeroF' ,'POINT(-118.2905855 34.0201866)'),
  ('WildS' ,'POINT(-118.2867137 34.0222177)');

SELECT name, ST_AsText(geom) FROM geometries;

-------------------------------------------------------------------------------
-- Query1) Compute the convex hull for all the points in the "geometries" table
SELECT ST_AsText(ST_ConvexHull(ST_Collect(geom))) AS convex_hull
FROM geometries;
--------------------------------------------------------------------------------
-- Query2) Compute the four nearest neighbors to TommyT
SELECT name, ST_AsText(geom), ST_Distance(geom, (SELECT geom FROM geometries WHERE name = 'TommyT')) AS distance
FROM geometries
WHERE name != 'TommyT'
ORDER BY distance
LIMIT 4;


