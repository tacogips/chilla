import Starter

open Aeneas Aeneas.Std

theorem helloReturnsGreeting :
    VerifiedRust.hello = Aeneas.Std.Result.ok
      (Aeneas.Std.toStr "Hello from marky!") := rfl
