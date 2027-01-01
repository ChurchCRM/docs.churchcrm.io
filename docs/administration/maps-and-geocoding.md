---
title: Maps & Geocoding
sidebar_position: 6
---

# Maps & Geocoding

ChurchCRM displays interactive maps and geocodes addresses (converting street addresses into latitude/longitude coordinates) so you can:

- View family and person locations on a map
- Find neighbors for pastoral visits and community outreach
- Auto-center the church map on your location
- Show a preview map on the Church Information page

## No API key required

Maps use **OpenStreetMap** tiles rendered via **Leaflet**. On a fresh install, addresses are geocoded with **Nominatim** (OpenStreetMap), a free, keyless service. Administrators can instead choose the free **US Census Bureau** geocoder for United States addresses or **Postcodes.io** for United Kingdom postcodes, with Nominatim as a backup — see [Geocoding services](#geocoding-services).

:::tip Zero configuration
There is nothing to set up. No Google Cloud account, no API key, no billing. Maps work out of the box on a fresh install.
:::

---

## Geocoding services

**People → Admin → People Settings → Map Settings** (administrators only) has a **Geocoding service** field. The **Map Settings** button on the Family Map opens the same place. Choose one option. Changes save as soon as you make them. A fresh install starts on **Nominatim (worldwide)**.

Upgrading does not change your choice. The service you saved carries forward, and ChurchCRM does not switch an upgraded site to Nominatim. If the choice was blank before the upgrade, geocoding stays off after it: new addresses are not looked up until you pick a service here.

| Service | Coverage | Strengths and limits |
|---------|----------|----------------------|
| **Nominatim (worldwide)** (OpenStreetMap) | Worldwide | Free, no key. Needs the street spelled the way OpenStreetMap has it, and house-number coverage is thin outside well-mapped cities. |
| **US Census (United States), Nominatim as backup** | United States only | Free, no key. Interpolates house numbers from TIGER street ranges, so it resolves most suburban and rural US addresses that Nominatim misses. Skipped for addresses outside the United States. |
| **Postcodes.io (United Kingdom), Nominatim as backup** | United Kingdom only | Free, no key. Returns the center of the postcode rather than the individual address. Skipped for addresses outside the United Kingdom. |
| **None (geocoding off)** | — | Turns geocoding off. No addresses are sent to a geocoding service, and coordinates already saved are kept. |

- US Census is offered when the default country is the United States, and Postcodes.io when it is the United Kingdom. Both are offered when no country is set, and a country-specific service that is already saved remains available.
- With US Census or Postcodes.io, ChurchCRM asks that service first and then Nominatim if it does not return coordinates.

- To decide whether an address is in the United States, ChurchCRM uses the record's own country, then the **Default Country** in People Settings, then the church's country. When all three are blank, US Census is not asked.
- To decide whether to ask Postcodes.io, ChurchCRM uses the same country order. Postcodes.io reads the postcode from the postal code field, or from the street address if that field has no UK postcode.
- Once about 18 seconds have passed on one lookup, ChurchCRM stops trying further services, so a slow service cannot hold up saving an address for long.
- Your choice applies everywhere ChurchCRM geocodes — family and person addresses on save, the church address on the Church Information page, and **Update All Coordinates** on the Family Map.

Before an address is sent to any service, ChurchCRM normalises common street-name variants (for example `NW 10 Street` is looked up as `NW 10th Street`), which improves the hit rate for addresses typed in a hurry.

---

## Address corrections from geocoding

When a geocoding service matches an address that differs from the one on file, ChurchCRM can show staff the difference and let them decide. Nothing changes unless a person chooses **Accept**.

### Turn it on or off

The setting starts on, for new and upgraded installations alike. Addresses are never changed until someone accepts a suggestion. To turn it off, go to **People → Admin → People Settings → Map Settings** and uncheck **Suggest address corrections from geocoding**.

### When suggestions appear

A suggestion is created when an address is geocoded while the setting is on: when you save a family or person, and when **Update All Coordinates** runs. Differences in capital letters, punctuation, accents, street abbreviations (such as `St` and `Street`) and apartment or unit numbers are ignored.

A suggestion belongs to the address it was made for. If someone edits that address, the suggestion is dropped. A dismissed suggestion is not offered again for the same address and values.

### Review one suggestion

Staff with the **Edit people** permission see a **Suggested address correction** banner on the family or person profile. It lists the current value and the matched value for each field that differs, and which service matched it.

- Click **Accept** to save the matched values. The coordinates are kept, and a note is added to the record's timeline.
- Click **Dismiss** to keep the address as it is.

### Review many at once

Reviewing address suggestions requires the **Edit people** permission.

1. Go to **People → Family Map** and click **Update All Coordinates**. It works only on records that are missing coordinates, so an address that already has coordinates is not checked again until it is edited.
2. When the run finishes, click **Address Suggestions**. The button on the map also shows how many are waiting.
3. Check the rows you want. **Select All** picks every row.
4. Click **Accept Selected**. Rows you leave unchecked stay in the list, and you can use **Dismiss** on any row.

Accept Selected saves one record at a time, so a long list takes a little while.

---

## Personal address priority

When a person has their own address on record (overriding the family address), ChurchCRM uses the **personal address** for geocoding instead of the family address. Members who live at a different location from their household are mapped to the right place automatically.

---

## Setting your church location

The church location centers the main map view and the Church Information preview.

1. Log in as an administrator
2. Go to **Admin → Church Information** (or complete the first-run wizard)
3. Enter your church address in the **Location** card
4. Under **Map Coordinates**, click **Generate Coordinates** to look up the latitude and longitude from the address, or type them in yourself
5. Click **Save Church Information**. If both coordinates are blank, ChurchCRM looks them up from the address when you save. Once coordinates are saved, a Leaflet map shows the church's location.

If you move or correct the address, the card warns that the address has changed since the coordinates were set. Click **Generate Coordinates** before you save to refresh them. If you save without doing that, the old coordinates are cleared and ChurchCRM looks the new address up again.

---

## Geocoding family addresses

Geocoding a family record happens automatically when you save a family whose address changed. A real address change clears the old coordinates, and the new address is looked up as soon as the save succeeds. Coordinates you generate or enter yourself in the same save are kept. A save that leaves the address as it was does not look it up again.

To backfill coordinates for existing records, open **People → Family Map** and click **Update All Coordinates**. Anyone with the **Edit people** permission can use this button. It shows the total number of families and people (with their own addresses) that are still missing coordinates. It works through them in batches of 50 (about a minute per batch) using the **Geocoding service** chosen in Map Settings, runs to completion from one click, and lists the records it could not resolve when it finishes. Each batch reports at most 20 failed records; if a batch has more, the page shows how many are not listed. You can keep the page open while it runs.

---

## Finding neighbors and viewing the map

Once families are geocoded, use **People → Family Map** to see them plotted on the map, and **Find Neighbors** (from the map page) to locate families near a given family for pastoral visits or outreach — see [Geographic Features](/user-guide/geographic) for the full walkthrough.

---

## Fair use and rate limits

Nominatim is a free public service with a [usage policy](https://operations.osmfoundation.org/policies/nominatim/) that caps lookups at roughly 1 request per second and prohibits heavy bulk scraping. The US Census Bureau geocoder and Postcodes.io, when selected, are likewise free public services. ChurchCRM's usage — a handful of lookups whenever an address is saved, and a paced batch run for **Update All Coordinates** — stays well within these limits for any normal church.

If your installation does frequent bulk imports that save many family addresses in a short window, consider running your own [Nominatim instance](https://nominatim.org/release-docs/latest/admin/Installation/) to avoid throttling.

---

## Troubleshooting

| Symptom | Cause | Solution |
|---------|-------|----------|
| Map tiles don't load | Server or client can't reach `tile.openstreetmap.org` | Check outbound HTTPS from your server and from the user's browser |
| Address saves but no coordinates appear | The server can't reach the selected service or its backup: `nominatim.openstreetmap.org` for **Nominatim (worldwide)**; `geocoding.geo.census.gov`, then `nominatim.openstreetmap.org`, for **US Census**; `api.postcodes.io`, then `nominatim.openstreetmap.org`, for **Postcodes.io**. Or **Geocoding service** is set to **None (geocoding off)**, so no new lookups run | Check **Geocoding service** in Map Settings, then check outbound HTTPS and DNS from your server for the hosts that selection uses. If it is **None (geocoding off)**, choose a provider to resume new lookups if you want them. Addresses saved while it was off stay without coordinates until you run **Update All Coordinates** |
| Many US suburban or rural addresses stay unresolved | Only Nominatim is selected under **Geocoding service** | Pick **US Census (United States), Nominatim as backup** in People Settings → Map Settings, then run **Update All Coordinates** again |
| Map shows but centers on the wrong place | Church location not set | Open **Admin → Church Information**, save a valid address |
| No address suggestions appear | Your account lacks the **Edit people** permission; **Suggest address corrections from geocoding** has been turned off, the address was not looked up again (it was not changed, or **Update All Coordinates** skipped it because it already had coordinates), or the service matched the same address | Make sure the setting is checked in Map Settings, then change the address to a different one or run **Update All Coordinates** for records missing coordinates |
| Coordinates are wrong for one family | The geocoding service couldn't parse the address | Edit the family address for clarity (spell out street suffixes, include country) and re-save |

---

## Related pages

- [Families](/user-guide/families) — where addresses are edited
- [Geographic Features](/user-guide/geographic) — neighbor finder and map view
- [First Run Configuration](/getting-started/first-run) — initial church location setup
