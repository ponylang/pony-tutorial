use @list_create[Pointer[_List]]()
use @list_free[None](list: Pointer[_List])
use @list_push[None](list: Pointer[_List], data: Pointer[None] tag)
use @list_pop[Pointer[None]](list: Pointer[_List])

primitive _List

struct Point
  let x: U64
  new create(x': U64) => x = x'

actor Main
  let _point: Point = Point(42)

  new create(env: Env) =>
    let points = @list_create()
    @list_push(points, NullablePointer[Point](_point))

    let strings = @list_create()
    @list_push(strings, "Hello".cstring())

    let entry = @list_pop(points)
    @list_push(points, entry)

    let first = @list_pop[Point](points)
    env.out.print(first.x.string())
    let text = @list_pop[Pointer[U8] val](strings)
    env.out.print(recover val String.copy_cstring(text) end)

    @list_free(points)
    @list_free(strings)
