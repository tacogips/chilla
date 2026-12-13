# Error boundaries

- Use the crate's existing result alias and error vocabulary. Add a distinct variant when callers need to act differently. Preserve source errors and include useful, redacted context at boundaries.
- Use Option for expected absence. Keep malformed data, permission failures, cancellation and absence distinguishable. A fallback should be a deliberate product decision.
- Propagate failures with `?` when conversions preserve meaning. Avoid silently discarding fallible results, even in cleanup and background tasks. Consider how a secondary failure affects the primary error.
- Result already carries `must_use`. Reserve an additional annotation for a meaningful message or a return value whose loss would otherwise go unnoticed.
- Keep production code free of `unwrap()` and `expect()`. Test assertions may explain an invariant. Avoid matching entire human-readable error messages when the contract is a variant or code.
