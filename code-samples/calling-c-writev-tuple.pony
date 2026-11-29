use @writev[ISize](fd: I32, iov: Pointer[IOVec] tag, iovcnt: I32)

type IOVec is (Pointer[U8] tag, USize)

actor Main
  new create(env: Env) =>
    let data = "Hello from Pony!\n"
    var iov: IOVec = (data.cpointer(), data.size())
    if @writev(1, addressof iov, 1) != data.size().isize() then
      env.err.print("Couldn't write the whole message")
      env.exitcode(1)
    end
