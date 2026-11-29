use @memcpy[Pointer[U8]](
  dst: Pointer[None] tag, src: Pointer[None] tag, n: USize)

actor Main
  new create(env: Env) =>
    let source = "Hello"
    let copy = recover iso Array[U8].init(0, source.size()) end
    @memcpy(copy.cpointer(), source.cpointer(), source.size())
    env.out.print(String.from_iso_array(consume copy))
