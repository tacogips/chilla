# Types and compatibility

- Separate distinct identifiers or units with newtypes when interchange is a realistic error. Validate once at construction, including deserialization. A derived deserializer can bypass constructor invariants. Keep wire formats compatible.
- Model mutually exclusive states as variants. Use typestate when callers can enforce transitions statically and the added generic types earn their cost. Use non-exhaustive public types deliberately because they affect downstream construction and matching.
- Prefer borrowed inputs for inspection and owned values across storage or task boundaries. Choose slices, strings and paths that callers already have. Avoid adding Deref to a domain type merely for convenience.
- A clone can be appropriate for shared handles or a small owned snapshot. Check whether a hot-path clone copies the payload, how long it stays alive and whether it prolongs a borrow or a lock.
- Check public changes for auto traits, object safety, generic bounds, representation, equality and hashing. Preserve existing semver and persistence guarantees.
