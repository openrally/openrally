# Implementing OpenRally readers and writers

Pin your application to a specific OpenRally release. Record the exact version you implemented and tested, then define which file versions and features you can safely read. Check each file before using it for navigation, timing, or scoring.

## Pin the implementation

For example, an application might target [OpenRally 1.0.2](https://github.com/openrally/openrally/tree/v1.0.2/cross-country), support earlier 1.0 files, and accept compatible patch updates automatically. Keep the tested schema and sample files with your build. Update that baseline deliberately.

This works like separating a tested dependency version from the range allowed in `package.json`. In [npm range notation](https://github.com/npm/node-semver#tilde-ranges-123-12-1), `~1.0.2` permits stable versions from 1.0.2 up to, but excluding, 1.1.0. Support for earlier files is a separate decision. The range is an analogy for your application's policy. OpenRally files carry a specific version.

## Identify the file version

Read the namespace URI of the OpenRally elements. In this excerpt the file uses **OpenRally 1.0.2** and **GPX 1.1**.

```xml
<gpx xmlns="http://www.topografix.com/GPX/1/1"
     xmlns:or="http://www.openrally.org/xmlschemas/GpxExtensions/v1.0.2"
     version="1.1" creator="Example">
  <metadata>
    <extensions>
      <or:units>metric</or:units>
    </extensions>
  </metadata>
</gpx>
```

The prefix `or` is arbitrary. Use a namespace-aware parser and compare the major, minor, and patch numbers numerically. The GPX `version` attribute identifies GPX. A filename or schema location hint cannot establish OpenRally compatibility.

If there are no OpenRally elements, treat the file as ordinary GPX. If OpenRally versions are mixed or unrecognizable, report the ambiguity before attempting rally functions.

## Decide whether to proceed

[Semantic Versioning](https://semver.org/) describes what changed between releases. Backward compatibility means a newer reader can interpret older files. An older reader may still encounter instructions it does not understand in a newer file.

The examples below assume a reader targeting 1.0.2. The version numbers illustrate the policy.

| File version | Recommended behavior |
| --- | --- |
| Supported 1.0 release | Read normally using the applicable version's rules. |
| 1.0.3 or another later patch in 1.0 | Normally proceed without prompting. A patch alone should not require acknowledgement. |
| 1.1.0 or a later 1.x minor | Check which features the file actually uses. Proceed if the requested operation is fully supported. Otherwise explain the limitation and restrict the affected operation. |
| 2.0.0 or another unsupported major | Assume breaking changes are possible. Decline rally processing unless a compatible reader or conversion is available. Offer a clearly labeled GPX-only view if safe. |
| Older unsupported major, draft, or prerelease | Use an explicitly supported reader for that format or report it as unsupported. |

**Ignore the patch difference for routine compatibility decisions, but keep the full namespace when parsing.** XML treats two namespace URIs as distinct even if only the patch differs. A strict validator may need a matching schema. If validation is unavailable, distinguish that from a malformed file. Never rewrite the namespace to force validation.

## When a file exceeds the application's capabilities

Check the data as well as the version. A supported version can contain an optional feature your application does not implement. A newer minor version may use only features it already understands.

- **Proceed** when all information required for the requested operation is understood.
- **Ask for acknowledgement** before offering a reduced mode that omits relevant information. Show the file version, the supported version, what will be unavailable, and what the user can still do.
- **Block the affected operation** when an unknown instruction could change navigation, timing, scoring, or safety and its effect cannot be established. Acknowledgement cannot make that operation reliable.

For example, a reader that encounters an unsupported speed-zone instruction could display the following message.

> This route uses OpenRally 1.1.0. This device supports 1.0.2 and cannot interpret one of the speed zones. Speed alerts are unavailable. Open the track for map viewing only, or cancel and update the device.

An unattended importer should return the same information to its caller and leave unsupported functions disabled. If your application writes files back out, preserve unknown data or warn before saving a copy that would lose it.

## Test your exports before release

If your application writes OpenRally files, run `xmllint` against its own output in automated pre-release tests. The repository's validation script checks the sample file. It cannot catch a regression in your exporter.

1. For each supported output version and discipline, have the release build export representative routes using the same code your users run.
2. Check that the exported OpenRally namespace matches the target release. Validate each generated GPX file against that release's test wrapper. Fail the test on a nonzero exit status.
3. Read the file back and compare the result with the source route. Check waypoint order, distances, units, and control times. A duration in the wrong unit can still pass schema validation.

For example, from the root of a checkout pinned to the target cross-country release, validate a file your application generated at `build/export.gpx`.

```sh
xmllint --noout --schema cross-country/test_wrapper.xsd build/export.gpx
```

Include a negative test. Change a known valid danger level to `<danger>4</danger>` in a test copy and confirm validation fails. This checks that the test actually validates the OpenRally extensions. The strict wrapper is a development tool. Production readers should follow the compatibility policy above.
