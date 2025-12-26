//! iOS Exclusive
//!
//! iOS exclusive features (WidgetKit, Shortcuts, ShareExtension)

const std = @import("std");

pub const AppState = struct {
    initialized: bool = false,
};

var app_state: AppState = .{};

pub fn init() void {
    app_state.initialized = true;
}

pub fn deinit() void {
    app_state.initialized = false;
}

pub fn getState() *const AppState {
    return &app_state;
}

// C ABI exports
export fn zylix_init() void {
    init();
}

export fn zylix_deinit() void {
    deinit();
}

test "initialization" {
    init();
    defer deinit();
    try std.testing.expect(app_state.initialized);
}
