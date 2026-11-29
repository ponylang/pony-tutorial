use @writev[ISize](fd: I32, iov: IOVec tag, iovcnt: I32)

struct IOVec
  let base: Pointer[U8] tag
  let len: USize

  new create(data: String) =>
    base = data.cpointer()
    len = data.size()

actor Main
  new create(env: Env) =>
    let data = "Hello from Pony!\n"
    if @writev(1, IOVec(data), 1) != data.size().isize() then
      env.err.print("Couldn't write the whole message")
      env.exitcode(1)
    end
