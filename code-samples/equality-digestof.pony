class Foo
  new create(value: String) => None

actor Main
  new create(env: Env) =>
    let a = Foo("hi")
    let b = a
    env.out.print((a is b).string())
    env.out.print(((digestof a) == (digestof b)).string())
