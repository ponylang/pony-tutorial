use @_mkdir[I32](path: Pointer[U8] tag) if windows
use @mkdir[I32](path: Pointer[U8] tag, mode: U32) if linux

actor Main
  new create(env: Env) =>
    let path = "pony-example"
    let result = ifdef windows then
      @_mkdir(path.cstring())
    elseif linux then
      @mkdir(path.cstring(), 0x1C0)
    else
      compile_error "This example supports Windows and Linux"
    end
    if result == 0 then
      env.out.print("Created " + path)
    else
      env.err.print("Couldn't create " + path)
      env.exitcode(1)
    end
