use @ioctl[I32](fd: I32, request: ULong, ...)

struct Winsize
  var rows: U16 = 0
  var cols: U16 = 0
  var xpixel: U16 = 0
  var ypixel: U16 = 0

actor Main
  new create(env: Env) =>
    let size: Winsize = Winsize
    let get_window_size: ULong = 0x5413
    if @ioctl(0, get_window_size, size) == 0 then
      let rows = size.rows.string()
      env.out.print(rows + " rows, " + size.cols.string() + " columns")
    else
      env.err.print("Couldn't read the terminal size from standard input")
      env.exitcode(1)
    end
