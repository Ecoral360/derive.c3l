# derive.c3l

A rust-like derive for C3.

## Usage

If you are using a derive-compatible lib, then you can use its derive macro like this :

```c3
import std::io;
import derive;

$expand(derive{Bar}(my_lib::foo, dessert));
struct Bar {
    int a;
}

fn void main() {
    Bar bar = { .a = 12 };
    io::printn(bar.foo());
}
```

## Make a derive

Implement in a `derive` submodule like :

```c3
module derive::my_lib;

// Must take a $Type as the only parameter and return a String
macro String foo($Type) @const {
    return @sprintf(`fn String %s.foo(&self) { return "foo!"; }`, $Type::name);
}
```
