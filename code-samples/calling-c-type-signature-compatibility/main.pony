use cmp = "compare"
use @memcmp[I32](left: Pointer[None] tag, right: Pointer[None] tag, len: USize)

actor Main
  new create(env: Env) =>
    let left = "Pony"
    let right = "Pond"
    if @memcmp(left.cpointer(), right.cpointer(), 3) == 0 then
      env.out.print("The first three bytes match")
    end
    if not cmp.Strings.equal(left, right) then
      env.out.print("The whole strings differ")
    end
