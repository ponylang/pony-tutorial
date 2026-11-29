use "lib:X11"
use "lib:EGL"

use @XOpenDisplay[Pointer[_XDisplay]](name: Pointer[U8] tag)
use @eglGetDisplay[Pointer[_EGLDisplay]](display: Pointer[_XDisplay] tag)
use @XCloseDisplay[I32](display: Pointer[_XDisplay] tag)

primitive _XDisplay
primitive _EGLDisplay

actor Main
  new create(env: Env) =>
    let x_display = @XOpenDisplay(Pointer[U8])
    if x_display.is_null() then
      env.err.print("Couldn't open the X display")
      env.exitcode(1)
      return
    end

    let egl_display = @eglGetDisplay(x_display)
    if egl_display.is_null() then
      env.err.print("Couldn't get an EGL display")
      env.exitcode(1)
    else
      env.out.print("Got an EGL display")
    end
    @XCloseDisplay(x_display)
