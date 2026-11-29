actor Main
  new create(env: Env) =>
    let arg = try
      env.args(1)?
    else
      env.err.print("Please supply a number.")
      return
    end

    try
      let number = arg.u64()?
      env.out.print("You entered " + number.string())
    else
      env.err.print("Expected an unsigned integer, got '" + arg + "'.")
    end
