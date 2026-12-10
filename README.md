# Database Systems: SQL, Spatial Databases and Data Mining

Three sets of work on databases:
- **Relational SQL:** schema design and queries for a small business database
- **Spatial databases:** PostGIS queries, map layers in KML and shapefile formats, and web mapping
- **Data mining:** linear regression models built in Weka, KNIME and RapidMiner

![Spirograph layer centred on campus, in Google Earth](02-spatial/figures/google_earth_spirograph.jpg)

## 1 · Relational SQL

Tables and queries for a music-tutoring business: enrollments, project progress, instructors and the classes they teach. Written for Oracle (LiveSQL). Each file creates its tables, inserts the data and runs the query.

| Problem | SQL concepts | File | Result |
|---|---|---|---|
| Design a room-booking table that rejects invalid and overlapping bookings | Constraints and table design | [`q1_room_booking_design.md`](01-sql/q1_room_booking_design.md) | — |
| Enrollment per class, most popular first | `GROUP BY`, `COUNT`, `ORDER BY` | [`q2.sql`](01-sql/q2.sql) | [table](01-sql/results/q2_result.csv) |
| Projects where only step 0 is complete and later steps are waiting | Subquery with `IN` | [`q3.sql`](01-sql/q3.sql) | P100 |
| Highest instructor bonus (hourly rate × total students × 0.1) | `JOIN`, aggregation in a derived table, `MAX` | [`q4.sql`](01-sql/q4.sql) | 110.00 |
| Instructors who can teach all three required subjects | `GROUP BY … HAVING COUNT(DISTINCT …)` (relational division) | [`q5.sql`](01-sql/q5.sql) | Dat, Emscr |

## 2 · Spatial databases

Twelve campus landmarks (statues and fountains) were geotagged on site, then analysed and mapped with several tools.

| Task | Tool | File |
|---|---|---|
| Store the landmarks as point geometries; compute their **convex hull**; find the **4 nearest neighbours** of a reference point | PostgreSQL + PostGIS (`ST_ConvexHull`, `ST_Collect`, `ST_Distance`) | [`postgis_queries.sql`](02-spatial/sql/postgis_queries.sql), [output](02-spatial/sql/query_output.txt) |
| Map the landmarks, grouped in folders | KML / Google Earth | [`locations.kml`](02-spatial/kml/locations.kml) |
| Generate a **spirograph** curve (epitrochoid: R = 6, r = 1, a = 8) centred on a landmark and export it as KML | MATLAB | [`spirograph_to_kml.m`](02-spatial/matlab/spirograph_to_kml.m), [`spirograph.kml`](02-spatial/kml/spirograph.kml) |
| Convert the spirograph to a shapefile and display it in ArcGIS Online | ArcGIS | [`spirograph_shapefile.zip`](02-spatial/shapefile/spirograph_shapefile.zip) |
| Plot the landmarks on an OpenStreetMap web map, with the coordinates stored in browser `localStorage` | OpenLayers, JavaScript | [`openlayers_map.html`](02-spatial/web/openlayers_map.html) |

**Results:** 6 of the 12 landmarks form the convex hull. The 4 nearest neighbours of Tommy Trojan are HorseS, RonaldF, PrentissF and TirebiterS.

![Spirograph in ArcGIS Online](02-spatial/figures/arcgis_spirograph.jpg)

## 3 · Data mining

Linear regression on two benchmark datasets, built with three different tools.

**Boston housing, Weka:** predicts median home value (MEDV) from 11 attributes selected by Weka's M5 method (506 instances; correlation 0.861, RMSE 4.68 on the training set).

```
MEDV = −0.1084·CRIM + 0.0458·ZN + 2.7187·(CHAS=1) − 17.376·NOX + 3.8016·RM − 1.4927·DIS
       + 0.2996·RAD − 0.0118·TAX − 0.9465·PTRATIO + 0.0093·B − 0.5226·LSTAT + 36.3411
```

Negative coefficients lower the predicted value, and positive ones raise it.

**Abalone, KNIME:** predicts the number of shell rings (a proxy for age) from sex and eight physical measurements.

```
Rings = −0.825·(sex=I) + 0.058·(sex=M) − 0.458·length + 11.075·diameter + 10.762·height
        + 8.975·whole_weight − 19.787·shucked_weight − 10.582·viscera_weight + 8.742·shell_weight + 3.895
```

**Abalone, RapidMiner:** the same target, using only the three size measurements.

```
Rings = −11.933·length + 25.766·diameter + 20.358·height + 2.836
```

| Weka | KNIME |
|---|---|
| ![Weka](03-data-mining/figures/weka_boston_linear_regression.jpg) | ![KNIME](03-data-mining/figures/knime_abalone_linear_regression.jpg) |

RapidMiner process and coefficients: [process](03-data-mining/figures/abalone_regression_q3_a.jpg), [results](03-data-mining/figures/abalone_regression_q3_b.jpg)

## Tools

Oracle SQL · PostgreSQL / PostGIS · Google Earth · ArcGIS Online · OpenLayers · MATLAB · Weka · KNIME · RapidMiner

## License

MIT, see [LICENSE](LICENSE).
