use @from_c[Rect]()

struct Rect
  var length: U16 = 0
  var width: U16 = 0

actor Main
  new create(env: Env) =>
    let rect = @from_c()
    env.out.print(rect.length.string() + " cm x " + rect.width.string() + " cm")
