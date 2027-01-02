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

Maps use **OpenStreetMap** tiles rendered via **Leaflet**. Addresses are geocoded with **Nominatim** (OpenStreetMap), a free, keyless service. Administrators can also choose **LocationIQ** (worldwide, with their own LocationIQ API key), the free **US Census Bureau** geocoder (United States) or **Postcodes.io** (United Kingdom), each backed up by Nominatim, or choose **None** to turn geocoding off — see [Geocoding services](#geocoding-services).

:::tip Zero configuration
There is nothing to set up. No Google Cloud account, no API key, no billing. Maps and Nominatim geocoding work out of the box on every new install and every upgrade.
:::

---

## Map tile server

Maps draw their tiles from OpenStreetMap by default. An administrator can point them at another tile server instead: go to **People → Admin → People Settings → Map Settings** and enter the server's address in **Map Tile Server**.

- The address must be an `https` address containing the `{z}`, `{x}` and `{y}` placeholders, for example `https://tile.openstreetmap.org/{z}/{x}/{y}.png`. `{s}` subdomain placeholders are not supported.
- Anything else is ignored and ChurchCRM silently keeps using OpenStreetMap, so check the map after saving if you enter an address by hand.
- The map credit stays "OpenStreetMap contributors", so use an OpenStreetMap-based server. A provider that needs its own credit is not covered by this setting.

Every map also carries a **Report a map issue** link, for reporting a wrong or missing detail in the map itself.

---

## Geocoding services

**People → Admin → People Settings → Map Settings** (administrators only) has a **Geocoding service** choice. The **Map Settings** button on the Family Map opens the same place. The choice saves as soon as you make it. The default is **Nominatim (worldwide)**.

| Choice | What happens |
|--------|--------------|
| **None (geocoding off)** | ChurchCRM stops new lookups and sends no address to a geocoding service. Coordinates already saved are kept, and new or changed addresses get none until you choose a service. |
| **Nominatim (worldwide)** | Nominatim looks up every address. |
| **LocationIQ (worldwide, API key), Nominatim as backup** | LocationIQ is asked first for every address. It needs your own LocationIQ API key, entered in Map Settings; without a key, LocationIQ is skipped and Nominatim is asked instead. |
| **US Census (United States), Nominatim as backup** | US Census is asked first for United States addresses, then Nominatim. US Census stays off until you choose it. |
| **Postcodes.io (United Kingdom), Nominatim as backup** | Postcodes.io is asked first for United Kingdom addresses, then Nominatim. |

Every other service listed is free and needs no key. LocationIQ has a free tier at locationiq.com, and you bring your own key. Nominatim needs the street spelled the way OpenStreetMap has it, and house-number coverage is thin outside well-mapped cities. US Census interpolates house numbers from TIGER street ranges, so it resolves most suburban and rural US addresses that Nominatim misses. Postcodes.io places a United Kingdom address at the center of its postcode rather than at the building.

- Map Settings offers US Census when the country is the United States or blank, and Postcodes.io when it is the United Kingdom or blank. For that country it uses the **Default Country** in People Settings; when Default Country is blank, it uses the church's country from Church Information. A choice that starts with US Census or Postcodes.io stays in the list once saved, wherever the church is.
- A lookup for one address works differently. A country-specific service is skipped for an address outside its country, and Nominatim is asked instead. To decide that address's country, ChurchCRM uses the record's own country, then the **Default Country** in People Settings, then the church's country.
- A church that saved its own order of services in an earlier release keeps that order, and the list shows it as saved. If a saved value names no known service, Nominatim is used.
- Once about 18 seconds have passed on one lookup, ChurchCRM stops trying further services.
- The choice applies everywhere ChurchCRM geocodes: family and person addresses, the church address on the Church Information page, and **Update All Coordinates** on the Family Map.

### Upgrade and rollback

After the upgrade, a church that had already saved a blank geocoding setting has geocoding off. Older releases used Nominatim when the setting was blank. To use geocoding again, choose a service in Map Settings.

If you roll back to an older release and need geocoding to stay off, block your server's outbound access to the geocoding services before you roll back, because the older release treats the blank setting as Nominatim.

Before an address is sent to any service, ChurchCRM normalises common street-name variants (for example `NW 10 Street` is looked up as `NW 10th Street`), which improves the hit rate for addresses typed in a hurry.

---

## Address corrections from geocoding

When a geocoding service matches an address that differs from the one on file, ChurchCRM can show staff the difference and let them decide. Nothing changes unless a person chooses **Accept**.

### Turn it on

The setting starts off. As an administrator, go to **People → Admin → People Settings → Map Settings** and check **Suggest address corrections from geocoding**.

### When suggestions appear

A suggestion is created when an address is geocoded while the setting is on: when you save a family or person, and when **Update All Coordinates** runs. Differences in capital letters, punctuation, accents, street abbreviations (such as `St` and `Street`) and apartment or unit numbers are ignored.

A suggestion belongs to the address it was made for. If someone edits that address, the suggestion is dropped. A dismissed suggestion is not offered again for the same address and values.

### Review one suggestion

Staff with **Edit people** see a **Suggested address correction** banner on the family or person profile. It lists the current value and the matched value for each field that differs, and which service matched it.

- Click **Accept** to save the matched values. The coordinates are kept, and a note is added to the record's timeline.
- Click **Dismiss** to keep the address as it is.

### Review many at once

1. Go to **People → Congregation Map** and click **Update All Coordinates**. It works only on records that are missing coordinates, so an address that already has coordinates is not checked again until it is edited.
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

Saving does not look up the address again while coordinates are filled in. If you move or correct the address, the card warns that the address has changed since the coordinates were set: click **Generate Coordinates** before you save to refresh them.

---

## Geocoding family addresses

Geocoding a family record happens automatically when you save a family whose address changed and who has no coordinates yet. The save finishes without waiting for the lookup, and the coordinates arrive moments later. Saving an address change does not refresh coordinates a family already has.

To backfill coordinates for existing records, open **People → Family Map** as an administrator and click **Update All Coordinates**. The button shows how many families are still missing coordinates. It works through them in batches of 50 (about a minute per batch) using the geocoding services chosen in Map Settings, runs to completion from one click, and lists the families it could not resolve when it finishes. Each batch reports at most 20 failed families; if a batch has more, the page shows how many are not listed. You can keep the page open while it runs.

---

## Finding neighbors and viewing the map

Once families are geocoded, use **People → Family Map** to see them plotted on the map, and **Find Neighbors** (from the map page) to locate families near a given family for pastoral visits or outreach — see [Geographic Features](/user-guide/geographic) for the full walkthrough.

---

## Fair use and rate limits

Nominatim is a free public service with a [usage policy](https://operations.osmfoundation.org/policies/nominatim/) that caps lookups at roughly 1 request per second and prohibits heavy bulk scraping. The US Census Bureau geocoder, when you turn it on, is likewise a free public service. ChurchCRM's usage — a handful of lookups whenever an address is saved, and a paced batch run for **Update All Coordinates** — stays well within these limits for any normal church.

If your installation does frequent bulk imports that save many family addresses in a short window, consider running your own [Nominatim instance](https://nominatim.org/release-docs/latest/admin/Installation/) to avoid throttling.

---

## Troubleshooting

| Symptom | Cause | Solution |
|---------|-------|----------|
| Map tiles don't load | Server or client can't reach the tile server (`tile.openstreetmap.org` by default, or your **Map Tile Server** address) | Check outbound HTTPS from your server and from the user's browser |
| Address saves but no coordinates appear | Geocoding service is set to **None**, or `nominatim.openstreetmap.org` or `geocoding.geo.census.gov` is unreachable from your server | Choose a service in Map Settings, or check your server's outbound HTTPS and DNS |
| Many US suburban or rural addresses stay unresolved | Only Nominatim is picked under Geocoding services | Pick **US Census** in People Settings → Map Settings, then run **Update All Coordinates** again |
| Map shows but centers on the wrong place | Church location not set | Open **Admin → Church Information**, save a valid address |
| No address suggestions appear | **Suggest address corrections from geocoding** is off, the record already had coordinates, or the service matched the same address | Turn the setting on in Map Settings, then edit the address or run **Update All Coordinates** for records missing coordinates |
| Coordinates are wrong for one family | The geocoding service couldn't parse the address | Edit the family address for clarity (spell out street suffixes, include country) and re-save |

---

## Related pages

- [Families](/user-guide/families) — where addresses are edited
- [Geographic Features](/user-guide/geographic) — neighbor finder and map view
- [First Run Configuration](/getting-started/first-run) — initial church location setup
