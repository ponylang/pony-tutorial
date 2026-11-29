use @is_positive[I32](number: I32)

primitive Positive
  fun apply(number: I32): I32 ? =>
    if @is_positive(number) == 0 then error end
    number

actor Main
  new create(env: Env) =>
    try
      env.out.print(Positive(1)?.string())
      env.out.print(Positive(0)?.string())
    else
      env.out.print("Expected a positive number")
    end
