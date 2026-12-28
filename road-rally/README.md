# OpenRally.org support for Road Rally

As of v1.0.3, `openrally.xsd` here is the road rally schema. It includes
`../cross-country/openrally.xsd`, so a road rally file may use every cross-country element, and adds:

| Element | Where | What |
|---|---|---|
| `distance_partial` | every waypoint | The distance from the waypoint before, as printed |
| `distance_regress` | every waypoint | The distance left to the next section header |
| `gravel_line top="" bottom=""` | every waypoint | The road surface before (`top`) and after (`bottom`) the waypoint: `0` tarmac, `1` gravel, `2` white chevron |
| `in_ss` | a waypoint in a special stage | Marks it as inside the stage |
| `ss_distance_regress` | a waypoint in a special stage | The distance left to the stage's end |
| `section_header` | the first waypoint of a section | A special stage (`transit="false"`) or road section (`transit="true"`): its name, number, stage length, average speed, length, time allowed, day, section and its From and To time controls |
| `signal_strength alt=""` | a waypoint that prints it | The phone signal, `0` to `3`; `alt` is the elevation in meters |

A road rally file says so in its metadata, `<format>road_rally</format>`, and validates against this
schema (`./validate.sh`). `example.gpx` shows each element. The earlier draft is at
https://github.com/openrally/openrally/tree/v0.3-DRAFT.
