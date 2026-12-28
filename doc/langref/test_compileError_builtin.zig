const unused_const = @compileError("This will not be analyzed");

const Foo = struct {};
const Bar = opaque {};

comptime {
    @compileError("Expected ", Foo, ", found ", Bar);
}

// test_error=Expected 'test_compileError_builtin.Foo', found 'test_compileError_builtin.Bar'
