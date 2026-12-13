# Async boundaries

- Use the runtime and executor owned by the application. Keep UI state on its owning thread. Move blocking I/O and CPU work to bounded workers, then verify that the result still belongs to the active request before applying it.
- For static dispatch, consider native async trait methods. Check the future's Send requirements separately from those of the implementer. For dynamic dispatch, preserve a working object-safe abstraction such as an existing async-trait adapter or a boxed future when required by the supported compiler.
- Prefer a short synchronous critical section when contention is low and the guard is released before suspension. Scope guards explicitly. Use an async lock only when waiting or holding across suspension is necessary. Avoid holding either kind while calling user code.
- Define who owns spawned work, observes its errors and stops it. Dropping a Tokio JoinHandle detaches the task. Cancellation of a waiter may leave blocking work running. Bound queues, retries and concurrency. Preserve ordering when it matters.
- Review cancellation safety of operations in select loops and timeouts, especially partial writes, transactions and reservations. Use deterministic synchronization for race coverage.
