# SharedMacros

Macros that check a literal while the code compiles. One macro so far.

## API

| Macro | Expands to | Refuses |
|-------|-----------|---------|
| `#URL(_ string: String) -> URL` | `URL(string: "…")!` | a literal that `URL(string:)` rejects, one without a scheme, and anything that is not a plain string literal |

```swift
import SharedMacros

enum Links {
    static let appStore = #URL("https://apps.apple.com/app/id1575138731")
}
```

## Layout

- `SharedMacros` — the declaration (`@freestanding(expression) public macro URL`). This is the
  product an app depends on.
- `SharedMacrosPlugin` — the `.macro` target the compiler loads. Not a product; nothing imports it
  except the tests.

## Why the force unwrap in the expansion is safe

`URLMacro` parses the literal with `URL(string:)` before it writes anything. If that returns `nil`,
or the address has no scheme, the macro throws and the compiler reports it at the call site — so the
`!` it emits only ever runs over characters already known to parse.

## Gotchas

- **The argument must be a plain literal.** Interpolation is rejected on purpose: a value known only
  at runtime cannot be checked here, and expanding it would hide a trap behind a macro that promises
  the opposite.
- **`import Foundation` in the plugin is explicit.** swift-syntax 604 stopped re-exporting it, and
  the macro needs `URL` to do its check.
- **Tests use XCTest, not Swift Testing**, against the rest of this package: `assertMacroExpansion`
  reports through `XCTFail`, which a `@Test` does not catch.
