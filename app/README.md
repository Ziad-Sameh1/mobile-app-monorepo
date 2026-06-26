# app/ — Swift iOS app

The Xcode project lives here. Xcode projects can't be created from the command
line, so create it in Xcode:

1. Open Xcode → **File ▸ New ▸ Project… ▸ iOS ▸ App**
2. Save it **inside this `app/` folder** (uncheck "Create Git repository" — the
   repo root already has one).
3. Add networking against the backend at `http://localhost:3000`.

## Typed client from the API contract

Generate a Swift client from `../shared/openapi.yaml` instead of hand-writing
request/response models. Recommended: Apple's
[swift-openapi-generator](https://github.com/apple/swift-openapi-generator)
SwiftPM plugin, pointed at the shared spec. Alternatively run
`../scripts/gen-client.sh`.

Generated code lands in `app/Generated/` and is gitignored — regenerate it
whenever the contract changes.
