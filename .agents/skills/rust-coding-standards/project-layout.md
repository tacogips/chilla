# Module boundaries

- Inspect the crate roots and the product's design before adding a layer. Follow nearby module naming and visibility. Prefer private items, then the narrowest visibility that serves callers.
- Keep reusable behavior independent of process startup and platform integration. Isolate I/O from transformations so behavior can be exercised without launching a UI, a server or an external service.
- Split a growing module along responsibilities, including fixtures and tests where appropriate. Preserve public paths through small facades or re-exports. Respect the repository's nesting limit. Check file sizes again after formatting.
- Keep platform-dependent imports, definitions and callers under compatible configuration predicates. Consider the minimum supported platform and the difference between normal and dev dependencies.
- Adding a workspace member changes dependency resolution and build boundaries. Justify it with independent consumers, ownership or measured build costs. For a new virtual workspace using Edition 2024, declare resolver 3 explicitly.
