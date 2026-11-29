# Aliasing

__Aliasing__ means having more than one reference to the same object, within the same actor. This can be the case for a variable or a field.

In most programming languages, aliasing is pretty simple. You just assign some variable to another variable, and there you go, you have an alias. The variable you assign to has the same type (or some supertype) as what's being assigned to it, and everything is fine.

In Pony, that works for some reference capabilities, but not all.

## Aliasing and deny guarantees

The reason for this is that the `iso` reference capability denies other `iso` variables that point to the same object. That is, you can only have one `iso` variable pointing to any given object. The same goes for `trn`.

```pony
--8<-- "aliasing-multiple-references-to-an-iso-object.pony:5:6"
```

Here we have some function that gets passed an isolated Wombat. If we try to alias `a` by assigning it to `b`, we'll be breaking reference capability guarantees, so the compiler will stop us. Instead, we can only store aliases that are compatible with the original capability.

__What can I alias an `iso` as?__ Since an `iso` says no other variable can be used by _any_ actor to read from or write to that object, we can only create aliases to an `iso` that can neither read nor write. Fortunately, we have a reference capability that does exactly that: `tag`. So we can do this and the compiler will be happy:

```pony
--8<-- "aliasing-iso-to-tag.pony:5:6"
```

__What about aliasing `trn`?__ Since a `trn` says no other variable can be used by _any_ actor to write to that object, we need something that doesn't allow writing but also doesn't prevent our `trn` variable from writing. Fortunately, we have a reference capability that does that too: `box`. So we can do this and the compiler will be happy:

```pony
--8<-- "aliasing-trn-to-box.pony:5:6"
```

__What about aliasing other stuff?__ For both `iso` and `trn`, the guarantees require that aliases must give up on some ability (reading and writing for `iso`, writing for `trn`). For the other capabilities (`ref`, `val`, `box` and `tag`), aliases allow for the same operations, so such a reference can just be aliased as itself.

## What counts as making an alias?

There are three things that count as making an alias:

1. When you __assign__ a value to a variable or a field.
2. When you __pass__ a value as an argument to a method.
3. When you __call a method__, the method body can refer to the receiver as `this`. The receiver capability in the method declaration tells you what the method can do through `this`.

In all three cases, you are making a new _name_ for the object. This might be the name of a local variable, the name of a field, or the name of a parameter to a method.

Suppose you have an isolated wombat and want to feed it. Its `feed` method needs a `ref` so it can change the wombat's hunger level.

```pony
--8<-- "aliasing-method-receivers.pony:1:5"
```

You can call that method on a `Wombat iso`:

```pony
--8<-- "aliasing-method-receivers.pony:12:13"
```

Inside `feed`, `this` is a `Wombat ref`. The method takes no arguments and returns `None`, so [automatic receiver recovery](recovering-capabilities.md#automatic-receiver-recovery) allows the call. When it returns, you can still use `wombat` as a `Wombat iso`.

## Alias types

Occasionally we'll want to talk about the type of an alias generically. An alias type is a way of saying "whatever we can safely alias this thing as". We'll discuss generic types later, which will put this to use, but for now it will help us talk about aliases of capabilities in the future.

We indicate an alias type by putting a `!` at the end. Here's an example:

```pony
--8<-- "aliasing-alias-types.pony"
```

Here, we're using `A` as a __type variable__, which we'll cover later. So `A!` means "an alias of whatever type `A` is". We can also use it to talk about capabilities: we could have written the statements about `iso` and `trn` as just `iso!` = `tag` and `trn!` = `box`.

## Ephemeral types

In Pony, every expression has a type. So what's the type of `consume a`? It's not the same type as `a`, because it might not be possible to alias `a`. Instead, it's an __ephemeral__ type. That is, it's a type for a value that currently has no name (it might have a name through some other alias, but not the one we just consumed or destructively read).

To show a type is ephemeral, we put a `^` at the end. For example:

```pony
--8<-- "aliasing-ephemeral-types.pony"
```

Here, our function takes an isolated Wombat as a parameter and returns an ephemeral isolated Wombat.

This is useful for dealing with `iso` and `trn` types, and for generic types, but it's also important for constructors. A constructor always returns an ephemeral type, because it's a new object.

What if a method needs `this` to be a `Wombat iso`? Here's a method we can add to the same class:

```pony
--8<-- "aliasing-method-receivers.pony:7:8"
```

The compiler rejects `wombat.release()` because the caller would still have its isolated reference while the method held another. To give the method the isolated reference, consume the caller's variable:

```pony
--8<-- "aliasing-method-receivers.pony:14:15"
```

The method returns the isolated reference to you with `consume this`. You can now feed the same wombat through `released`. The original name, `wombat`, has been consumed.
