use "debug"

actor Main
  new create(env: Env) =>
    greet()

  be greet() =>
    Debug.out("Running greet")
