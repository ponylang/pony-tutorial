use @printf[I32](fmt: Pointer[U8] tag, ...)

actor Main
  new create(env: Env) =>
    @printf("%s has %d letters\n".cstring(), "Pony".cstring(), I32(4))
