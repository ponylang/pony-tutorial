# Program Annotations

In Pony, we provide a special syntax for implementation-specific annotations to various elements of a program. The basic syntax is a comma-separated list of identifiers surrounded by backslashes:

```pony
--8<-- "appendices-annotations-syntax.pony"
```

Here, `annotation1` and `annotation2` can be any valid Pony identifier, i.e. a sequence of alphanumeric characters starting with a letter or an underscore. An annotation can take an integer argument in parentheses, as in `annotation_with_argument(100)`, or a comma-separated list of one or more identifiers, as in `mutate_only(aor, ror)`. The allowed arguments depend on the annotation.

## What can be annotated

Annotations are allowed after any scoping keyword or symbol. The full list is:

- `type`
- `actor`
- `class`
- `struct`
- `primitive`
- `trait`
- `interface`
- `new`
- `fun`
- `be`
- `if` (only as a condition, not as a guard)
- `ifdef`
- `elseif`
- `else`
- `while`
- `repeat`
- `until`
- `for`
- `match`
- `|` (only as a case in a `match` expression)
- `recover`
- `object`
- `{` (only as a lambda)
- `with`
- `try`
- `then` (only when part of a `try` block)

Annotations are also allowed on parameter types and return types in FFI declarations (`use @`). See [`by_value`](#by_value) below for the annotation recognised in these positions.

## The effect of annotations

Annotations are entirely implementation-specific. In other words, the Pony compiler (or any other tool that processes Pony programs) is free to take any action for any annotation that it encounters, including not doing anything at all. Annotations starting with `ponyint` are reserved by the compiler for internal use and shouldn't be used by external tools.

### Annotations in the Pony compiler

The following annotations are recognised by the Pony compiler.

#### `packed`

Recognised on a `struct` declaration. Removes padding in the associated `struct`, making it ABI-compatible with a packed C structure with compatible members (declared with the `__attribute__((packed))` extension or the `#pragma pack` preprocessor directive in many C compilers).

```pony
--8<-- "appendices-annotations-packed-annotation.pony:1:3"
```

#### `likely` and `unlikely`

Recognised on a conditional expression (`if`, `while`, `until` and `|` (as a pattern matching case)). Gives optimisation hints to the compiler on the likelihood of a given conditional expression.

```pony
--8<--
appendices-annotations-likely-and-unlikely-annotations.pony:12:14
appendices-annotations-likely-and-unlikely-annotations.pony:17:19
appendices-annotations-likely-and-unlikely-annotations.pony:22:24
appendices-annotations-likely-and-unlikely-annotations.pony:27:30
--8<--
```

### `nodoc`

Recognised on objects and methods (`actor`, `class`, `struct`, `primitive`, `trait`, `interface`, `new`, `be`, `fun`). Indicates to the documentation system that the item and any of its children shouldn't be included in generated output.

```pony
--8<-- "appendices-annotations-nodoc-annotation.pony"
```

### `nosupertype`

Recognised on objects(`actor`, `class`, `primitive`, `struct`). A type annotated with `nosupertype` will not be a subtype of any other type (except _), even if the type structurally provides an interface. If a `nosupertype` type has a provides list, a compiler error is reported. As a result, a `nosupertype` type is excluded from both nominal and structural subtyping.

Here's an example of how `nosupertype` can be important:

```pony
--8<-- "appendices-annotations-empty-without-nosupertype-annotation.pony"
```

The above code won't compile because you could supply `Empty ref`. Doing so results in a compiler error about an unsafe match because we would need to distinguish between `Empty val` and `Empty ref` at runtime.

By adding `nosupertype` to the definition of `Empty`, we declare that `Empty` is not a subtype of `Any` and thereby allow the code to compile as there is no longer an unsafe match.

```pony
--8<-- "appendices-annotations-empty-with-nosupertype-annotation.pony:1:7"
```

`nosupertype` is particularly valuable when constructing generic classes like collections that need a marker class to describe "lack of an item".

#### `exhaustive`

Recognised on a `match` expression. Asserts that the match must explicitly handle all possible cases. Without this annotation, a non-exhaustive match silently gets an implicit `else None` added by the compiler, which widens the result type to include `None` and often produces a confusing indirect type error like "function body isn't the result type". With `\exhaustive\`, the compiler instead reports `match marked \exhaustive\ is not exhaustive`, making the problem immediately clear.

The annotation is also useful on matches that are already exhaustive as a future-proofing measure. Without it, if a new member is later added to the union type and the match isn't updated, the compiler silently injects `else None`. You'll only get an error if the match result is assigned to a variable whose type doesn't include `None` — otherwise the bug is completely silent. With `\exhaustive\`, the compiler catches the missing case immediately.

```pony
--8<-- "appendices-annotations-exhaustive-annotation.pony:8:13"
```

#### `c_api`

Recognised on type declarations (`class`, `primitive`, `struct`, `actor`, `type`). Generates C-ABI wrapper functions for the type's eligible public methods and a `.h` header that declares them, so C code can call Pony methods on Pony objects. This feature is experimental and may change in future releases.

```pony
--8<-- "appendices-annotations-c-api-annotation.pony"
```

See [Exporting Pony Methods to C](/c-ffi/exporting.md) for the full details.

#### `by_value`

Recognised on parameter types and return types in FFI declarations (`use @`). Causes the compiler to pass or return the annotated struct by value instead of by pointer when calling the C function.

```pony
--8<-- "appendices-annotations-by-value-annotation.pony"
```

Struct fields must be primitives or pointers. Nested embedded structs, zero-field structs, 128-bit integers, and variadic functions are not supported.

See [Passing structs by value](/c-ffi/calling-c.md#passing-structs-by-value) and [Returning structs by value](/c-ffi/calling-c.md#returning-structs-by-value) for the full details.

#### `inline`, `inline(N)`, and `noinline`

Recognised on `fun` declarations (not `be` or `new`). These annotations control LLVM's inlining decisions for the annotated function.

`\inline\` forces the function to be inlined at every call site. `\inline(N)\` raises LLVM's inline cost threshold to `N` for the function, making it more likely to be inlined without forcing it. `\noinline\` prevents the function from being inlined.

```pony
--8<--
appendices-annotations-inline-annotations.pony:1:2
appendices-annotations-inline-annotations.pony:4:5
appendices-annotations-inline-annotations.pony:7:8
--8<--
```

These annotations cannot be combined with each other — `\inline, noinline\` or `\inline, inline(500)\` will produce a compiler error.

#### `noalloc`

Recognised on method declarations (`fun`, `be`, `new`). In release builds, the compiler checks that the method's body and everything it transitively calls allocates nothing on the heap. If it finds a heap allocation, compilation fails.

```pony
--8<-- "appendices-annotations-noalloc-annotation.pony"
```

A trait method can carry `\noalloc\`, requiring every implementer to match. Inside a `\noalloc\` method, a virtual call through a trait requires the trait method to be `\noalloc\` too. Virtual calls through interfaces are not supported — `\noalloc\` cannot appear on interface methods.

A `\noalloc\` method cannot call C functions through FFI, call bare lambdas, send messages, or create actors.

The body check runs only in release builds. The release optimizer can move short-lived objects to the stack, and those pass the check. Signature conformance (a trait requiring `\noalloc\`) is checked in every build.

#### `nomutate`

Recognised on concrete types (`actor`, `class`, `struct`, `primitive`) and methods (`new`, `fun`, `be`). On a method with a body, `\nomutate\` suppresses mutations in the method. On a trait or interface method without a body, it suppresses mutations in that method's parameter defaults. See the [rules for traits and interfaces](#mutate_only-and-mutate_except).

```pony
--8<-- "appendices-annotations-nomutate-annotation.pony"
```

On a type, `\nomutate\` suppresses mutations by default. To enable mutations in an individual method, annotate it with `mutate_only`.

#### `mutate_only` and `mutate_except`

Recognised on concrete types (`actor`, `class`, `struct`, `primitive`) and methods (`new`, `fun`, `be`), including trait and interface methods with or without a body. Each takes one or more mutation category codes. `\mutate_only(aor, ror)\` selects just the listed categories. `\mutate_except(aor, ror)\` removes the listed categories from the current selection.

A type's selection limits all methods written in the type. A method's `mutate_only` must list only categories allowed by the type's `mutate_only` or `mutate_except`. The compiler checks this even without `--mutate`. Use at most one of `nomutate`, `mutate_only` and `mutate_except` on a declaration.

When a type inherits a default body from a trait or interface, the mutation annotation on the method that supplies the body applies to that body. An annotation on the inheriting type, or on a method without a body that the type also inherits, doesn't change which mutations that body gets. The type's `mutate_only` or `mutate_except` must still allow every category that the body's `mutate_only` lists, or compilation fails. A mutation annotation on a trait or interface method without a body applies to that method's parameter defaults. A call through the trait or interface type uses those defaults. The command-line filters can narrow any of these selections further.

See [Mutation Testing](/testing/mutation-testing.md#selecting-mutations-in-source) for a worked example.
