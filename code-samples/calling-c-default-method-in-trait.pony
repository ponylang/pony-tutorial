use @printf[I32](fmt: Pointer[U8] tag, ...)

trait Foo
  fun apply() =>
    @printf("%s\n".cstring(), "Hello from trait Foo".cstring())

actor Main is Foo
  new create(env: Env) =>
    this.apply()
