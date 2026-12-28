# Contributing to OpenRally

OpenRally lets independent applications and devices exchange rally route data. A route author should be able to issue one file that a navigator, a tripmeter, and a timing system can each interpret for their own purposes.

Our goal is to preserve the author's instructions and decisions across implementations. Each application chooses how to store and present them. A reader should be able to understand a route without recreating the page layout or knowing which editor produced it.

If you implement OpenRally in an application, see [Implementing OpenRally readers and writers](CONSUMERS.md), including [how to test your exports](CONSUMERS.md#test-your-exports-before-release).

## Five tests for every proposed change

Please answer these questions in your issue or pull request. A short example from a real route is often enough.

1. **Meaning.** What fact or instruction about the route, navigation, safety, or competition does this convey? What does its absence mean?
2. **Independent use.** Who needs to receive it? What would another implementation do differently with it, and what would go wrong without it?
3. **Existing vocabulary.** Can GPX or OpenRally already express it? Would an optional attribute on an existing element suffice?
4. **Reproducibility.** Can a reader reproduce the authoritative value exactly from the file and the published rules? Account for measurement precision, rounding, resets, and decisions made by the author.
5. **Presentation independence.** If the route were read aloud, shown on a map, or used by a device with no roadbook display, what information would the receiving application still need?

A route fact can be accurate and still be unnecessary in the standard. If the receiving use is unclear, defer the addition. Even an optional tag becomes a compatibility commitment once applications rely on it. Adding it later is usually a minor change. Removing it or changing its meaning may require a major release.

## Follow the existing conventions

- Use GPX fields where their meaning fits. For example, waypoint elevation belongs in GPX `<ele>`.
- Keep related values together. Follow the precedent of `<danger>2</danger>` instead of creating a tag for each possible value.
- Define units, defaults, and the difference between zero and an omitted value. Identify which value takes precedence if two inputs disagree.
- Describe the route independently of an editor's icons and layout. An authored tulip may contain a navigation instruction absent from the track. The width of the printed page is a layout choice.
- Identify which rally disciplines share the same meaning before adding a field to a shared schema.

## Show how the change works

Include a small GPX example, the behavior you expect from a receiving application, and any changes to the schema and documentation. For a correction, show what currently goes wrong and how to reproduce it.

Explain how existing files and readers are affected. OpenRally uses [Semantic Versioning](https://semver.org/). Consider both XML validity and the instructions a reader would give.

| Release | Effect on the published format |
| --- | --- |
| Patch | Correct an error without changing the meaning or validity of existing files. |
| Minor | Add backward-compatible functionality or deprecate a feature while continuing to support it. |
| Major | Invalidate a previously valid file or change its interpretation, for example by changing a time unit or default. |

Check compatibility against a published release. Describe any migration needed for vendor-specific exports separately. See [how readers handle version differences](CONSUMERS.md#decide-whether-to-proceed).

For schema changes, run the [validation checks](README.md#testingvalidation) and report the results. Include an unchanged example from the previous release as well as one exercising the change. Use the corresponding schema for each namespace. Check the interpreted values too. XML validation alone cannot tell whether a reader applies the right speed or time.
