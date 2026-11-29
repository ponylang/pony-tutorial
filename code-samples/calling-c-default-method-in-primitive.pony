use @printf[I32](fmt: Pointer[U8] tag, ...)

trait Foo
  fun apply() =>
    Printf("Hello from trait Foo")

primitive Printf
  fun apply(str: String) =>
    @printf("%s\n".cstring(), str.cstring())

actor Main is Foo
  new create(env: Env) =>
    this.apply()
