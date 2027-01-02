---
title: Geographic Features
sidebar_position: 20
---

# Geographic Features

ChurchCRM provides:

- **Geocoding** — Convert street addresses to latitude/longitude
- **In-browser maps** — Show locations of people and families
- **Proximity** — Find families that live close to each other

Maps and geocoding work out of the box using **OpenStreetMap** tiles and geocoding services that need no API key (**Nominatim**, with the optional **US Census Bureau** and **Postcodes.io** (United Kingdom) services), plus the optional **LocationIQ** service (worldwide, with your own LocationIQ API key), or **None** to turn geocoding off. If you want background on how it works, how to change the service, or how to troubleshoot, see [Maps & Geocoding](/administration/maps-and-geocoding).

![People map in ChurchCRM](https://cdn.churchcrm.io/screenshots/en/desktop/people-map-overview.png)

---

## Geocoding

ChurchCRM stores latitude and longitude with each family for map pins and proximity. Map tiles come from **OpenStreetMap**. Addresses are looked up with the geocoding services an administrator has chosen under **Map Settings** on the Family Map — see [Geocoding services](/administration/maps-and-geocoding#geocoding-services).

The Family Map does not draw until the church address itself has been geocoded. If it has not, the page says the church address has not been geocoded yet.

Saving a family runs auto-geocode when the address changed and the family still has no coordinates.

Administrators see **Update All Coordinates** on the map. That finds coordinates for families that are missing them (for example after an import). It runs to completion from one click and reports any addresses it could not place.

If an administrator has turned on **Suggest address corrections from geocoding**, staff with **Edit people** can also review corrected addresses after a run. See [Address corrections from geocoding](/administration/maps-and-geocoding#address-corrections-from-geocoding).

---

## In-app maps

From the **People** area, use **Family Map** to view family locations by classification. The map uses Leaflet and OpenStreetMap tiles. Only families that have been successfully geocoded will appear as pins.

---

## Finding families that live close together

1. Go to **People** → **Family Map**.
2. Click **Find Neighbors** (header button on the map page).
3. Select a family, then set **Maximum number of neighbors** and **Maximum distance**, and optionally filter by classification.
4. Click **Find Neighbors** to see results as map markers and as a results table (distance, direction, family, people).

![Find Neighbors results: the selected family and the nearest families as map markers colored by distance, with the results listed below](https://cdn.churchcrm.io/screenshots/en/desktop/people-map-find-neighbors.png)
5. Use **Add All to Cart** / **Remove All from Cart** to act on the results.
