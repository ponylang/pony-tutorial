actor Main
  let _out: OutStream

  new create(env: Env) =>
    _out = env.out
    let aardvark = Aardvark("Arnie")
    aardvark.tell_name(this)

  be receive_name(name: String) =>
    _out.print(name)

actor Aardvark
  let name: String

  new create(name': String) =>
    name = name'

  be tell_name(caller: Main) =>
    caller.receive_name(name)
