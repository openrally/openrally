# OpenRally.org
OpenRally.org - Establishing Rally Interoperability Standards For The World Ahead

Except where otherwise noted, content on this site is licensed under a Creative Commons Attribution 4.0 International license

## What is OpenRally?
OpenRally is a community standard for electronic exchange of rally information. It is owned and maintained by those who choose to collaborate.

## Release Notes:

### v1.0.3:
Every addition is optional, and files written for v1.0.2 still validate. The namespace stays
`http://www.openrally.org/xmlschemas/GpxExtensions/v1.0.3`, which Rally Navigator already writes,
so files already in use validate as they are.

* Road rally schema: `road-rally/openrally.xsd`, with an example. It includes the cross-country
  schema and adds `distance_partial`, `distance_regress`, `gravel_line`, `in_ss`,
  `ss_distance_regress`, `section_header` and `signal_strength`
* New route tags, in the metadata: `format` (`road_rally` or `cross_country`), `wide`,
  `stage_info`, `fuel_range`, `elevation_profile`, `outofsequence_summary`
* Control penalties: `<penalty control="wpm">900</penalty>`, in seconds, one per control on the waypoint
* Zone controls: `regroup`, `service`, `flexi_service`, `tfz`, `parc_ferme` and `technical_zone`,
  each `_in` and `_out`, on the time control at the zone's entrance or exit
* Opening crew's road book marks: `modif` and `newnote`
* `outofsequence` on a waypoint whose control zone overlaps one out of sequence
* `dt` takes `time` (seconds allowed); `neutralization` takes `open` and `clear`; `wpp` takes `show`
* Markers from roadbook icon libraries: `assistance`, `tyre_marking`, `radio`, `marshal`,
  `parking`, `tow`, `tow_truck`, `user_notes`, `waiting_for_restart`, `stop_for_restart`,
  `slow_zone`, `spectator_zone`, `chicane_left`, `chicane_right`, `virtual_chicane`,
  `speed_limit_30`, `speed_limit_50`, `speed_limit_70`
* `units` accepts `statute`, as documented; the misspelling `statue` is still accepted

### v1.0.2:
* Added new marker tag "show_coordinates" to indicate that GPS coordinates should be displayed to competitors

### v1.0.0:
* Separation of cross-country tags from road rally tags
* Removal of duplicate tags
* Specified sensible defaults in XSD, per FIM or other current regulations
* Inclusion of tulip and notes drawings/icons via base64 PNG or SVG

## Compatbility
These software and hardware projects currently support OpenRally format.

### Roadbook Creation Software
* Rally Navigator
* RiverNotes

### Devices
* TowerOne
* Rally Comp
* RallyBlitz
* F2R γ1000

## Collaborators
(in order of joining)
* ICO Racing
* Rally Navigator
* CoMaster
* F2R
* Rally Comp
* Amageza Rally
* Hog Wild Racing
* R3 - Roadbook Rally Raid
* Tulip
* Rally Blitz
* RiverNotes
* TerraPirata

## Mailing Lists
To join the discussion or follow along, subscribe to the OpenRally.org mailing list by sending an email to [openrally-request](mailto:openrally-request@freelists.org?subject=subscribe) with 'subscribe' in the Subject field.

## Why GPX?
GPX is the most common geo-mapping file format. Most devices which record tracks or have online maps can import/export GPX format.

GPX is also a format with many existing tools for converting.

GPX was designed with extensibility in mind.

### But GPX is XML and XML is too verbose...
It's true that XML *can* be more verbose than a binary format. However, once image data for tulips and notes fields are included, the weight of the XML text is negligible. Keep in mind, this is an *interchange* format, not the required format for storage or network transfer, which are entirely in the domain of the user. As an interchange format, ease of use is paramount.

## Implementation notes
Authors of software which are consuming OpenRally GPX files should inspect the version of the schema specified in the GPX document. Parsing should be according to the version specified. We will implement http://semver.org versioning as of v1.0.0.

## Examples
Check out cross-country/example.gpx and cross-country/openrally.xsd for the latest specification,
and road-rally/example.gpx and road-rally/openrally.xsd for road rally

## Testing/validation
Please test and validate using xmllint.

```
$ cd cross-country
$ ./validate.sh
openrally.xsd validates
../common/gpx-strict.xsd validates
test_wrapper.xsd validates
example.gpx validates
$ cd ../road-rally
$ ./validate.sh
openrally.xsd validates
example.gpx validates
```

## What about road rally?
As of v1.0.3, road rally has its own schema, `road-rally/openrally.xsd`. It uses the same namespace
and every cross-country element, and adds the distances, surfaces, special stages and section
headers a road rally roadbook prints. A road rally file says `<format>road_rally</format>` in its
metadata. See [road-rally/README.md](road-rally/README.md).
