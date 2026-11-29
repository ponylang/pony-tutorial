use @frexp[F64](value: F64, exponent: Pointer[I32])

actor Main
  new create(env: Env) =>
    var exponent: I32 = 0
    let fraction = @frexp(0.125, addressof exponent)
    env.out.print(fraction.string() + " * 2^" + exponent.string())
