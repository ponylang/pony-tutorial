use @memcmp[I32](left: Pointer[U8] tag, right: Pointer[U8] tag, len: USize)

primitive Strings
  fun equal(left: String, right: String): Bool =>
    (left.size() == right.size()) and
      (@memcmp(left.cstring(), right.cstring(), left.size()) == 0)
