class Wombat
  var _hunger: U64 = 5

  fun ref feed() =>
    _hunger = 0

  fun iso release(): Wombat iso^ =>
    consume this

actor Main
  new create(env: Env) =>
    let wombat: Wombat iso = recover Wombat end
    wombat.feed()
    let released: Wombat iso = (consume wombat).release()
    released.feed()
