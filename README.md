# Specification for ECaaS APIs

This repository uses [TypeSpec](https://typespec.io) to specify the APIs exposed by the [ECaaS](https://docs.building-energy-calculator.communities.gov.uk/) project. TypeSpec allows us to define API specifications at a higher level of abstraction than using e.g. raw OpenAPI specification files, and supports features such as [versioning](https://typespec.io/docs/libraries/versioning/reference/).

## Generation

Once npm dependencies have been installed, run

```sh
npm run generate
```

to sync upstream JSON examples and emit OpenAPI 3.1 documents.

## Updating the FHS Compliance Request Example

TypeSpec's `@opExample` decorator requires inline TypeSpec value literals (`#{ ... }`) rather than raw `.json` files. During `npm run generate`, `scripts/build-examples.mjs` automatically converts the `example_request.json` into `generated-examples.tsp`, which is imported into `main.tsp`.

To change the FHS compliance request example, update the file (`example_request.json`) and re-run `npm run generate` to update `generated-examples.tsp` and recompile the specification.

> **Note:** Do not edit `generated-examples.tsp` directly, as any manual changes will be overwritten the next time `npm run generate` runs.
