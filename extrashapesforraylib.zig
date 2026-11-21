const std = @import("std");
const rl = @cImport({
    @cInclude("raylib.h");
});

pub const Vector2 = rl.Vector2;
pub const Color = rl.Color;
pub const Rectangle = rl.Rectangle;

pub fn draw_circle_hollow(center_x: c_int, center_y: c_int, radius: f32, border: f32, color: Color, background_color: Color) void {
    rl.DrawCircle(center_x, center_y, radius, color);
    rl.DrawCircle(center_x, center_y, radius - border, background_color);
}

pub fn draw_circle_v_hollow(center: Vector2, radius: f32, border: f32, color: Color, background_color: Color) void {
    rl.DrawCircleV(center, radius, color);
    rl.DrawCircleV(center, radius - border, background_color);
}

pub fn draw_circle_gradient_hollow(center: Vector2, radius: f32, border: f32, inner: Color, outer: Color, background_color: Color) void {
    rl.DrawCircleGradient(center, radius, inner, outer);
    rl.DrawCircleV(center, radius - border, background_color);
}

pub fn draw_circle_sector_hollow(center: Vector2, radius: f32, start_angle: f32, end_angle: f32, segments: c_int, border: f32, color: Color, background_color: Color) void {
    rl.DrawCircleSector(center, radius, start_angle, end_angle, segments, color);
    rl.DrawCircleSector(center, radius - border, start_angle, end_angle, segments, background_color);
}

pub fn draw_circle_sector_lines_hollow(center: Vector2, radius: f32, start_angle: f32, end_angle: f32, segments: c_int, border: f32, color: Color, background_color: Color) void {
    rl.DrawCircleSectorLines(center, radius, start_angle, end_angle, segments, color);
    rl.DrawCircleSectorLines(center, radius - border, start_angle, end_angle, segments, background_color);
}

pub fn draw_circle_lines_hollow(center_x: c_int, center_y: c_int, radius: f32, border: f32, color: Color, background_color: Color) void {
    rl.DrawCircleLines(center_x, center_y, radius, color);
    rl.DrawCircleLines(center_x, center_y, radius - border, background_color);
}

pub fn draw_circle_lines_v_hollow(center: Vector2, radius: f32, border: f32, color: Color, background_color: Color) void {
    rl.DrawCircleLinesV(center, radius, color);
    rl.DrawCircleLinesV(center, radius - border, background_color);
}

pub fn draw_ellipse_hollow(center_x: c_int, center_y: c_int, radius_h: f32, radius_v: f32, border: f32, color: Color, background_color: Color) void {
    rl.DrawEllipse(center_x, center_y, radius_h, radius_v, color);
    rl.DrawEllipse(center_x, center_y, radius_h - border, radius_v - border, background_color);
}

pub fn draw_ellipse_v_hollow(center: Vector2, radius_h: f32, radius_v: f32, border: f32, color: Color, background_color: Color) void {
    rl.DrawEllipseV(center, radius_h, radius_v, color);
    rl.DrawEllipseV(center, radius_h - border, radius_v - border, background_color);
}

pub fn draw_ellipse_lines_hollow(center_x: c_int, center_y: c_int, radius_h: f32, radius_v: f32, border: f32, color: Color, background_color: Color) void {
    rl.DrawEllipseLines(center_x, center_y, radius_h, radius_v, color);
    rl.DrawEllipseLines(center_x, center_y, radius_h - border, radius_v - border, background_color);
}

pub fn draw_ellipse_lines_v_hollow(center: Vector2, radius_h: f32, radius_v: f32, border: f32, color: Color, background_color: Color) void {
    rl.DrawEllipseLinesV(center, radius_h, radius_v, color);
    rl.DrawEllipseLinesV(center, radius_h - border, radius_v - border, background_color);
}

pub fn draw_ring_hollow(center: Vector2, inner_radius: f32, outer_radius: f32, start_angle: f32, end_angle: f32, segments: c_int, border: f32, color: Color, background_color: Color) void {
    rl.DrawRing(center, inner_radius, outer_radius, start_angle, end_angle, segments, color);
    rl.DrawRing(center, inner_radius + border, outer_radius - border, start_angle, end_angle, segments, background_color);
}

pub fn draw_ring_lines_hollow(center: Vector2, inner_radius: f32, outer_radius: f32, start_angle: f32, end_angle: f32, segments: c_int, border: f32, color: Color, background_color: Color) void {
    rl.DrawRingLines(center, inner_radius, outer_radius, start_angle, end_angle, segments, color);
    rl.DrawRingLines(center, inner_radius + border, outer_radius - border, start_angle, end_angle, segments, background_color);
}

pub fn draw_rectangle_hollow(pos_x: c_int, pos_y: c_int, width: c_int, height: c_int, border: f32, color: Color, background_color: Color) void {
    rl.DrawRectangle(pos_x, pos_y, width, height, color);
    rl.DrawRectangle(
        @intFromFloat(@as(f32, @floatFromInt(pos_x)) + border),
        @intFromFloat(@as(f32, @floatFromInt(pos_y)) + border),
        @intFromFloat(@as(f32, @floatFromInt(width)) - border * 2),
        @intFromFloat(@as(f32, @floatFromInt(height)) - border * 2),
        background_color,
    );
}

pub fn draw_rectangle_v_hollow(position: Vector2, size: Vector2, border: f32, color: Color, background_color: Color) void {
    rl.DrawRectangleV(position, size, color);
    rl.DrawRectangleV(
        .{ .x = position.x + border, .y = position.y + border },
        .{ .x = size.x - border * 2, .y = size.y - border * 2 },
        background_color,
    );
}

pub fn draw_rectangle_rec_hollow(rec: Rectangle, border: f32, color: Color, background_color: Color) void {
    rl.DrawRectangleRec(rec, color);
    rl.DrawRectangleRec(
        .{ .x = rec.x + border, .y = rec.y + border, .width = rec.width - border * 2, .height = rec.height - border * 2 },
        background_color,
    );
}

pub fn draw_rectangle_pro_hollow(rec: Rectangle, origin: Vector2, rotation: f32, border: f32, color: Color, background_color: Color) void {
    rl.DrawRectanglePro(rec, origin, rotation, color);
    rl.DrawRectanglePro(
        .{ .x = rec.x + border, .y = rec.y + border, .width = rec.width - border * 2, .height = rec.height - border * 2 },
        .{ .x = origin.x - border, .y = origin.y - border },
        rotation,
        background_color,
    );
}

pub fn draw_rectangle_gradient_v_hollow(pos_x: c_int, pos_y: c_int, width: c_int, height: c_int, border: f32, top: Color, bottom: Color, background_color: Color) void {
    rl.DrawRectangleGradientV(pos_x, pos_y, width, height, top, bottom);
    rl.DrawRectangleRec(
        .{
            .x = @as(f32, @floatFromInt(pos_x)) + border,
            .y = @as(f32, @floatFromInt(pos_y)) + border,
            .width = @as(f32, @floatFromInt(width)) - border * 2,
            .height = @as(f32, @floatFromInt(height)) - border * 2,
        },
        background_color,
    );
}

pub fn draw_rectangle_gradient_h_hollow(pos_x: c_int, pos_y: c_int, width: c_int, height: c_int, border: f32, left: Color, right: Color, background_color: Color) void {
    rl.DrawRectangleGradientH(pos_x, pos_y, width, height, left, right);
    rl.DrawRectangleRec(
        .{
            .x = @as(f32, @floatFromInt(pos_x)) + border,
            .y = @as(f32, @floatFromInt(pos_y)) + border,
            .width = @as(f32, @floatFromInt(width)) - border * 2,
            .height = @as(f32, @floatFromInt(height)) - border * 2,
        },
        background_color,
    );
}

pub fn draw_rectangle_gradient_ex_hollow(rec: Rectangle, border: f32, top_left: Color, bottom_left: Color, bottom_right: Color, top_right: Color, background_color: Color) void {
    rl.DrawRectangleGradientEx(rec, top_left, bottom_left, bottom_right, top_right);
    rl.DrawRectangleRec(
        .{ .x = rec.x + border, .y = rec.y + border, .width = rec.width - border * 2, .height = rec.height - border * 2 },
        background_color,
    );
}

pub fn draw_rectangle_lines_hollow(pos_x: c_int, pos_y: c_int, width: c_int, height: c_int, border: f32, color: Color, background_color: Color) void {
    rl.DrawRectangleLines(pos_x, pos_y, width, height, color);
    rl.DrawRectangleLines(
        @intFromFloat(@as(f32, @floatFromInt(pos_x)) + border),
        @intFromFloat(@as(f32, @floatFromInt(pos_y)) + border),
        @intFromFloat(@as(f32, @floatFromInt(width)) - border * 2),
        @intFromFloat(@as(f32, @floatFromInt(height)) - border * 2),
        background_color,
    );
}

pub fn draw_rectangle_lines_ex_hollow(rec: Rectangle, line_thick: f32, border: f32, color: Color, background_color: Color) void {
    rl.DrawRectangleLinesEx(rec, line_thick, color);
    rl.DrawRectangleLinesEx(
        .{ .x = rec.x + border, .y = rec.y + border, .width = rec.width - border * 2, .height = rec.height - border * 2 },
        line_thick,
        background_color,
    );
}

pub fn draw_rectangle_rounded_hollow(rec: Rectangle, roundness: f32, segments: c_int, border: f32, color: Color, background_color: Color) void {
    rl.DrawRectangleRounded(rec, roundness, segments, color);
    rl.DrawRectangleRounded(
        .{ .x = rec.x + border, .y = rec.y + border, .width = rec.width - border * 2, .height = rec.height - border * 2 },
        roundness,
        segments,
        background_color,
    );
}

pub fn draw_rectangle_rounded_lines_hollow(rec: Rectangle, roundness: f32, segments: c_int, border: f32, color: Color, background_color: Color) void {
    rl.DrawRectangleRoundedLines(rec, roundness, segments, color);
    rl.DrawRectangleRoundedLines(
        .{ .x = rec.x + border, .y = rec.y + border, .width = rec.width - border * 2, .height = rec.height - border * 2 },
        roundness,
        segments,
        background_color,
    );
}

pub fn draw_rectangle_rounded_lines_ex_hollow(rec: Rectangle, roundness: f32, segments: c_int, line_thick: f32, border: f32, color: Color, background_color: Color) void {
    rl.DrawRectangleRoundedLinesEx(rec, roundness, segments, line_thick, color);
    rl.DrawRectangleRoundedLinesEx(
        .{ .x = rec.x + border, .y = rec.y + border, .width = rec.width - border * 2, .height = rec.height - border * 2 },
        roundness,
        segments,
        line_thick,
        background_color,
    );
}

pub fn draw_triangle_hollow(v1: Vector2, v2: Vector2, v3: Vector2, border: f32, color: Color, background_color: Color) void {
    const scale = border / 100.0;
    const center = Vector2{
        .x = (v1.x + v2.x + v3.x) / 3.0,
        .y = (v1.y + v2.y + v3.y) / 3.0,
    };

    rl.DrawTriangle(v1, v2, v3, color);
    rl.DrawTriangle(
        .{ .x = center.x + (v1.x - center.x) * scale, .y = center.y + (v1.y - center.y) * scale },
        .{ .x = center.x + (v2.x - center.x) * scale, .y = center.y + (v2.y - center.y) * scale },
        .{ .x = center.x + (v3.x - center.x) * scale, .y = center.y + (v3.y - center.y) * scale },
        background_color,
    );
}

pub fn draw_triangle_lines_hollow(v1: Vector2, v2: Vector2, v3: Vector2, border: f32, color: Color, background_color: Color) void {
    const scale = border / 100.0;
    const center = Vector2{
        .x = (v1.x + v2.x + v3.x) / 3.0,
        .y = (v1.y + v2.y + v3.y) / 3.0,
    };

    rl.DrawTriangleLines(v1, v2, v3, color);
    rl.DrawTriangleLines(
        .{ .x = center.x + (v1.x - center.x) * scale, .y = center.y + (v1.y - center.y) * scale },
        .{ .x = center.x + (v2.x - center.x) * scale, .y = center.y + (v2.y - center.y) * scale },
        .{ .x = center.x + (v3.x - center.x) * scale, .y = center.y + (v3.y - center.y) * scale },
        background_color,
    );
}

pub fn draw_triangle_fan_hollow(points: []const Vector2, border: f32, color: Color, background_color: Color) void {
    if (points.len < 3) return;

    var stack_fallback = std.heap.stackFallback(4096, std.heap.page_allocator);
    const allocator = stack_fallback.get();
    const inner = allocator.alloc(Vector2, points.len) catch return;
    defer allocator.free(inner);

    const scale = border / 100.0;
    const center = points[0];
    for (points, 0..) |point, i| {
        inner[i] = .{
            .x = center.x + (point.x - center.x) * scale,
            .y = center.y + (point.y - center.y) * scale,
        };
    }

    rl.DrawTriangleFan(points.ptr, @intCast(points.len), color);
    rl.DrawTriangleFan(inner.ptr, @intCast(points.len), background_color);
}

pub fn draw_triangle_strip_hollow(points: []const Vector2, border: f32, color: Color, background_color: Color) void {
    if (points.len < 3) return;

    var stack_fallback = std.heap.stackFallback(4096, std.heap.page_allocator);
    const allocator = stack_fallback.get();
    const inner = allocator.alloc(Vector2, points.len) catch return;
    defer allocator.free(inner);

    var center = Vector2{ .x = 0, .y = 0 };
    for (points) |point| {
        center.x += point.x;
        center.y += point.y;
    }
    center.x /= @floatFromInt(points.len);
    center.y /= @floatFromInt(points.len);

    const scale = border / 100.0;
    for (points, 0..) |point, i| {
        inner[i] = .{
            .x = center.x + (point.x - center.x) * scale,
            .y = center.y + (point.y - center.y) * scale,
        };
    }

    rl.DrawTriangleStrip(points.ptr, @intCast(points.len), color);
    rl.DrawTriangleStrip(inner.ptr, @intCast(points.len), background_color);
}

pub fn draw_poly_hollow(center: Vector2, sides: c_int, radius: f32, rotation: f32, border: f32, color: Color, background_color: Color) void {
    rl.DrawPoly(center, sides, radius, rotation, color);
    rl.DrawPoly(center, sides, radius - border, rotation, background_color);
}

pub fn draw_poly_lines_hollow(center: Vector2, sides: c_int, radius: f32, rotation: f32, border: f32, color: Color, background_color: Color) void {
    rl.DrawPolyLines(center, sides, radius, rotation, color);
    rl.DrawPolyLines(center, sides, radius - border, rotation, background_color);
}

pub fn draw_poly_lines_ex_hollow(center: Vector2, sides: c_int, radius: f32, rotation: f32, line_thick: f32, border: f32, color: Color, background_color: Color) void {
    rl.DrawPolyLinesEx(center, sides, radius, rotation, line_thick, color);
    rl.DrawPolyLinesEx(center, sides, radius - border, rotation, line_thick, background_color);
}

const deg_to_rad: f32 = std.math.pi / 180.0;

fn clamp(value: f32, min_value: f32, max_value: f32) f32 {
    return @min(@max(value, min_value), max_value);
}

fn rotate(point: Vector2, rotation: f32) Vector2 {
    const radians = rotation * deg_to_rad;
    const c = @cos(radians);
    const s = @sin(radians);
    return .{ .x = point.x * c - point.y * s, .y = point.x * s + point.y * c };
}

fn radial_point(center: Vector2, radius: f32, angle: f32) Vector2 {
    return .{ .x = center.x + @cos(angle) * radius, .y = center.y + @sin(angle) * radius };
}

fn draw_polygon_fan(center: Vector2, points: []const Vector2, color: Color) void {
    if (points.len < 3) return;
    for (points, 0..) |point, i| {
        rl.DrawTriangle(center, point, points[(i + 1) % points.len], color);
    }
}

fn draw_quad_filled(a: Vector2, b: Vector2, c: Vector2, d: Vector2, color: Color) void {
    rl.DrawTriangle(a, b, c, color);
    rl.DrawTriangle(a, c, d, color);
}

fn draw_rounded_rectangle_filled(rec: Rectangle, radius: f32, segments: c_int, color: Color) void {
    const r = clamp(radius, 0, @min(rec.width, rec.height) / 2);
    if (r <= 0 or segments <= 0) {
        rl.DrawRectangleRec(rec, color);
        return;
    }

    rl.DrawRectangleRec(.{ .x = rec.x + r, .y = rec.y, .width = rec.width - r * 2, .height = rec.height }, color);
    rl.DrawRectangleRec(.{ .x = rec.x, .y = rec.y + r, .width = rec.width, .height = rec.height - r * 2 }, color);
    rl.DrawCircleSector(.{ .x = rec.x + r, .y = rec.y + r }, r, 180, 270, segments, color);
    rl.DrawCircleSector(.{ .x = rec.x + rec.width - r, .y = rec.y + r }, r, 270, 360, segments, color);
    rl.DrawCircleSector(.{ .x = rec.x + r, .y = rec.y + rec.height - r }, r, 90, 180, segments, color);
    rl.DrawCircleSector(.{ .x = rec.x + rec.width - r, .y = rec.y + rec.height - r }, r, 0, 90, segments, color);
}

fn draw_star_filled(center: Vector2, points: c_int, outer_radius: f32, inner_radius: f32, rotation: f32, color: Color) void {
    if (points < 3) return;

    const count: usize = @intCast(points * 2);
    const step: f32 = 180.0 / @as(f32, @floatFromInt(points));
    for (0..count) |i| {
        const next = (i + 1) % count;
        const radius_a: f32 = if (i % 2 == 0) outer_radius else inner_radius;
        const radius_b: f32 = if (next % 2 == 0) outer_radius else inner_radius;
        const angle_a = (rotation + @as(f32, @floatFromInt(i)) * step) * deg_to_rad;
        const angle_b = (rotation + @as(f32, @floatFromInt(next)) * step) * deg_to_rad;
        rl.DrawTriangle(center, radial_point(center, radius_a, angle_a), radial_point(center, radius_b, angle_b), color);
    }
}

fn draw_trapezoid_filled(center: Vector2, top_width: f32, bottom_width: f32, height: f32, color: Color) void {
    const top_left = Vector2{ .x = center.x - top_width / 2, .y = center.y - height / 2 };
    const top_right = Vector2{ .x = center.x + top_width / 2, .y = center.y - height / 2 };
    const bottom_right = Vector2{ .x = center.x + bottom_width / 2, .y = center.y + height / 2 };
    const bottom_left = Vector2{ .x = center.x - bottom_width / 2, .y = center.y + height / 2 };
    draw_quad_filled(top_left, top_right, bottom_right, bottom_left, color);
}

fn draw_parallelogram_filled(center: Vector2, width: f32, height: f32, skew: f32, color: Color) void {
    const bottom_left = Vector2{ .x = center.x - width / 2 - skew / 2, .y = center.y + height / 2 };
    const bottom_right = Vector2{ .x = center.x + width / 2 - skew / 2, .y = center.y + height / 2 };
    const top_right = Vector2{ .x = center.x + width / 2 + skew / 2, .y = center.y - height / 2 };
    const top_left = Vector2{ .x = center.x - width / 2 + skew / 2, .y = center.y - height / 2 };
    draw_quad_filled(top_left, top_right, bottom_right, bottom_left, color);
}

fn draw_cross_filled(center: Vector2, length: f32, thickness: f32, rotation: f32, color: Color) void {
    const l = length / 2;
    const t = thickness / 2;
    const local = [12]Vector2{
        .{ .x = -t, .y = -l }, .{ .x = t, .y = -l }, .{ .x = t, .y = -t }, .{ .x = l, .y = -t },
        .{ .x = l, .y = t }, .{ .x = t, .y = t }, .{ .x = t, .y = l }, .{ .x = -t, .y = l },
        .{ .x = -t, .y = t }, .{ .x = -l, .y = t }, .{ .x = -l, .y = -t }, .{ .x = -t, .y = -t },
    };
    var vertices: [12]Vector2 = undefined;
    for (local, 0..) |point, i| {
        const rotated = rotate(point, rotation);
        vertices[i] = .{ .x = center.x + rotated.x, .y = center.y + rotated.y };
    }
    draw_polygon_fan(center, &vertices, color);
}

fn bezier_point(start: Vector2, control: Vector2, end: Vector2, t: f32) Vector2 {
    const u = 1 - t;
    return .{
        .x = u * u * start.x + 2 * u * t * control.x + t * t * end.x,
        .y = u * u * start.y + 2 * u * t * control.y + t * t * end.y,
    };
}

fn bezier_tangent(start: Vector2, control: Vector2, end: Vector2, t: f32) Vector2 {
    return .{
        .x = 2 * (1 - t) * (control.x - start.x) + 2 * t * (end.x - control.x),
        .y = 2 * (1 - t) * (control.y - start.y) + 2 * t * (end.y - control.y),
    };
}

fn draw_curved_ribbon_filled(start: Vector2, end: Vector2, thickness: f32, bend: f32, segments: c_int, color: Color) void {
    if (segments < 1) return;

    const dx = end.x - start.x;
    const dy = end.y - start.y;
    const length = @sqrt(dx * dx + dy * dy);
    if (length <= 0) return;

    const control = Vector2{
        .x = (start.x + end.x) / 2 - dy / length * bend,
        .y = (start.y + end.y) / 2 + dx / length * bend,
    };
    const half = thickness / 2;
    const count: f32 = @floatFromInt(segments);
    var i: c_int = 0;
    while (i < segments) : (i += 1) {
        const t0 = @as(f32, @floatFromInt(i)) / count;
        const t1 = @as(f32, @floatFromInt(i + 1)) / count;
        const p0 = bezier_point(start, control, end, t0);
        const p1 = bezier_point(start, control, end, t1);
        const d0 = bezier_tangent(start, control, end, t0);
        const d1 = bezier_tangent(start, control, end, t1);
        var l0 = @sqrt(d0.x * d0.x + d0.y * d0.y);
        var l1 = @sqrt(d1.x * d1.x + d1.y * d1.y);
        if (l0 <= 0) l0 = 1;
        if (l1 <= 0) l1 = 1;

        const n0 = Vector2{ .x = -d0.y / l0, .y = d0.x / l0 };
        const n1 = Vector2{ .x = -d1.y / l1, .y = d1.x / l1 };
        const a = Vector2{ .x = p0.x + n0.x * half, .y = p0.y + n0.y * half };
        const b = Vector2{ .x = p0.x - n0.x * half, .y = p0.y - n0.y * half };
        const c = Vector2{ .x = p1.x + n1.x * half, .y = p1.y + n1.y * half };
        const d = Vector2{ .x = p1.x - n1.x * half, .y = p1.y - n1.y * half };

        rl.DrawTriangle(a, b, c, color);
        rl.DrawTriangle(b, d, c, color);
    }
}

fn draw_map_pin_filled(tip: Vector2, width: f32, height: f32, segments: c_int, color: Color) void {
    if (segments < 1) return;

    var radius = width / 2;
    var distance = height - radius;
    if (distance < radius) {
        radius = height / 2;
        distance = height - radius;
    }
    if (radius <= 0 or distance <= 0) return;

    const angle = std.math.asin(clamp(radius / distance, -1, 1));
    const from = std.math.pi - angle;
    const to = 2 * std.math.pi + angle;
    const center = Vector2{ .x = tip.x, .y = tip.y - distance };
    const first = radial_point(center, radius, from);
    var previous = first;
    const count: f32 = @floatFromInt(segments);
    var i: c_int = 1;
    while (i <= segments) : (i += 1) {
        const phi = from + (to - from) * (@as(f32, @floatFromInt(i)) / count);
        const current = radial_point(center, radius, phi);
        rl.DrawTriangle(center, previous, current, color);
        previous = current;
    }
    rl.DrawTriangle(center, previous, tip, color);
    rl.DrawTriangle(center, tip, first, color);
}

fn draw_speech_bubble_filled(body: Rectangle, tail_tip: Vector2, tail_width: f32, roundness: f32, segments: c_int, color: Color) void {
    draw_rounded_rectangle_filled(body, roundness, segments, color);

    const width = clamp(tail_width, 0, body.width);
    const half = width / 2;
    const base_y = if (tail_tip.y >= body.y + body.height / 2) body.y + body.height else body.y;
    const base_x = clamp(tail_tip.x, body.x + half, body.x + body.width - half);
    rl.DrawTriangle(.{ .x = base_x - half, .y = base_y }, .{ .x = base_x + half, .y = base_y }, tail_tip, color);
}

fn draw_lightning_bolt_filled(center: Vector2, width: f32, height: f32, color: Color) void {
    const u = [7]f32{ 0.45, 0.80, 0.55, 0.90, 0.20, 0.45, 0.10 };
    const v = [7]f32{ 0.00, 0.00, 0.40, 0.40, 1.00, 0.55, 0.55 };
    var vertices: [7]Vector2 = undefined;
    for (u, v, 0..) |uu, vv, i| {
        vertices[i] = .{ .x = center.x + (uu - 0.5) * width, .y = center.y + (vv - 0.5) * height };
    }
    draw_polygon_fan(center, &vertices, color);
}

fn draw_arrow_filled(start: Vector2, end: Vector2, shaft_thickness: f32, head_length: f32, head_width: f32, color: Color) void {
    const dx = end.x - start.x;
    const dy = end.y - start.y;
    const length = @sqrt(dx * dx + dy * dy);
    if (length <= 0) return;

    const dir = Vector2{ .x = dx / length, .y = dy / length };
    const perp = Vector2{ .x = -dir.y, .y = dir.x };
    const half = shaft_thickness / 2;
    const base = Vector2{ .x = end.x - dir.x * head_length, .y = end.y - dir.y * head_length };

    const a = Vector2{ .x = start.x + perp.x * half, .y = start.y + perp.y * half };
    const b = Vector2{ .x = start.x - perp.x * half, .y = start.y - perp.y * half };
    const c = Vector2{ .x = base.x + perp.x * half, .y = base.y + perp.y * half };
    const d = Vector2{ .x = base.x - perp.x * half, .y = base.y - perp.y * half };
    rl.DrawTriangle(a, b, c, color);
    rl.DrawTriangle(b, d, c, color);

    const head_half = head_width / 2;
    rl.DrawTriangle(
        .{ .x = base.x + perp.x * head_half, .y = base.y + perp.y * head_half },
        .{ .x = base.x - perp.x * head_half, .y = base.y - perp.y * head_half },
        end,
        color,
    );
}

pub fn draw_rounded_rectangle(rec: Rectangle, radius: f32, segments: c_int, color: Color) void {
    draw_rounded_rectangle_filled(rec, radius, segments, color);
}

pub fn draw_rounded_rectangle_hollow(rec: Rectangle, radius: f32, segments: c_int, border: f32, color: Color, background_color: Color) void {
    draw_rounded_rectangle_filled(rec, radius, segments, color);
    draw_rounded_rectangle_filled(
        .{ .x = rec.x + border, .y = rec.y + border, .width = rec.width - border * 2, .height = rec.height - border * 2 },
        radius - border,
        segments,
        background_color,
    );
}

pub fn draw_star(center: Vector2, points: c_int, outer_radius: f32, inner_radius: f32, rotation: f32, color: Color) void {
    draw_star_filled(center, points, outer_radius, inner_radius, rotation, color);
}

pub fn draw_star_hollow(center: Vector2, points: c_int, outer_radius: f32, inner_radius: f32, rotation: f32, border: f32, color: Color, background_color: Color) void {
    draw_star_filled(center, points, outer_radius, inner_radius, rotation, color);
    draw_star_filled(center, points, outer_radius - border, inner_radius - border, rotation, background_color);
}

pub fn draw_trapezoid(center: Vector2, top_width: f32, bottom_width: f32, height: f32, color: Color) void {
    draw_trapezoid_filled(center, top_width, bottom_width, height, color);
}

pub fn draw_trapezoid_hollow(center: Vector2, top_width: f32, bottom_width: f32, height: f32, border: f32, color: Color, background_color: Color) void {
    draw_trapezoid_filled(center, top_width, bottom_width, height, color);
    draw_trapezoid_filled(center, top_width - border * 2, bottom_width - border * 2, height - border * 2, background_color);
}

pub fn draw_parallelogram(center: Vector2, width: f32, height: f32, skew: f32, color: Color) void {
    draw_parallelogram_filled(center, width, height, skew, color);
}

pub fn draw_parallelogram_hollow(center: Vector2, width: f32, height: f32, skew: f32, border: f32, color: Color, background_color: Color) void {
    draw_parallelogram_filled(center, width, height, skew, color);
    const inner_width = width - border * 2;
    const inner_skew = if (width > 0) skew * (inner_width / width) else skew;
    draw_parallelogram_filled(center, inner_width, height - border * 2, inner_skew, background_color);
}

pub fn draw_cross(center: Vector2, length: f32, thickness: f32, rotation: f32, color: Color) void {
    draw_cross_filled(center, length, thickness, rotation, color);
}

pub fn draw_cross_hollow(center: Vector2, length: f32, thickness: f32, rotation: f32, border: f32, color: Color, background_color: Color) void {
    draw_cross_filled(center, length, thickness, rotation, color);
    draw_cross_filled(center, length - border * 2, thickness - border * 2, rotation, background_color);
}

pub fn draw_curved_ribbon(start: Vector2, end: Vector2, thickness: f32, bend: f32, segments: c_int, color: Color) void {
    draw_curved_ribbon_filled(start, end, thickness, bend, segments, color);
}

pub fn draw_curved_ribbon_hollow(start: Vector2, end: Vector2, thickness: f32, bend: f32, segments: c_int, border: f32, color: Color, background_color: Color) void {
    draw_curved_ribbon_filled(start, end, thickness, bend, segments, color);
    draw_curved_ribbon_filled(start, end, thickness - border * 2, bend, segments, background_color);
}

pub fn draw_map_pin(tip: Vector2, width: f32, height: f32, segments: c_int, color: Color) void {
    draw_map_pin_filled(tip, width, height, segments, color);
}

pub fn draw_map_pin_hollow(tip: Vector2, width: f32, height: f32, segments: c_int, border: f32, color: Color, background_color: Color) void {
    draw_map_pin_filled(tip, width, height, segments, color);
    draw_map_pin_filled(.{ .x = tip.x, .y = tip.y - border }, width - border * 2, height - border * 2, segments, background_color);
}

pub fn draw_speech_bubble(body: Rectangle, tail_tip: Vector2, tail_width: f32, roundness: f32, segments: c_int, color: Color) void {
    draw_speech_bubble_filled(body, tail_tip, tail_width, roundness, segments, color);
}

pub fn draw_speech_bubble_hollow(body: Rectangle, tail_tip: Vector2, tail_width: f32, roundness: f32, segments: c_int, border: f32, color: Color, background_color: Color) void {
    draw_speech_bubble_filled(body, tail_tip, tail_width, roundness, segments, color);

    const body_center = Vector2{ .x = body.x + body.width / 2, .y = body.y + body.height / 2 };
    const dx = body_center.x - tail_tip.x;
    const dy = body_center.y - tail_tip.y;
    const length = @sqrt(dx * dx + dy * dy);
    var inner_tip = tail_tip;
    if (length > 0) {
        inner_tip = .{ .x = tail_tip.x + dx / length * border, .y = tail_tip.y + dy / length * border };
    }

    draw_speech_bubble_filled(
        .{ .x = body.x + border, .y = body.y + border, .width = body.width - border * 2, .height = body.height - border * 2 },
        inner_tip,
        tail_width - border * 2,
        roundness - border,
        segments,
        background_color,
    );
}

pub fn draw_lightning_bolt(center: Vector2, width: f32, height: f32, color: Color) void {
    draw_lightning_bolt_filled(center, width, height, color);
}

pub fn draw_lightning_bolt_hollow(center: Vector2, width: f32, height: f32, border: f32, color: Color, background_color: Color) void {
    draw_lightning_bolt_filled(center, width, height, color);
    draw_lightning_bolt_filled(center, width - border * 2, height - border * 2, background_color);
}

pub fn draw_arrow(start: Vector2, end: Vector2, shaft_thickness: f32, head_length: f32, head_width: f32, color: Color) void {
    draw_arrow_filled(start, end, shaft_thickness, head_length, head_width, color);
}

pub fn draw_arrow_hollow(start: Vector2, end: Vector2, shaft_thickness: f32, head_length: f32, head_width: f32, border: f32, color: Color, background_color: Color) void {
    draw_arrow_filled(start, end, shaft_thickness, head_length, head_width, color);

    const dx = end.x - start.x;
    const dy = end.y - start.y;
    const length = @sqrt(dx * dx + dy * dy);
    if (length <= 0) return;

    const dir = Vector2{ .x = dx / length, .y = dy / length };
    const inner_start = Vector2{ .x = start.x + dir.x * border, .y = start.y + dir.y * border };
    const inner_end = Vector2{ .x = end.x - dir.x * border, .y = end.y - dir.y * border };
    draw_arrow_filled(inner_start, inner_end, shaft_thickness - border * 2, head_length - border, head_width - border * 2, background_color);
}

pub fn draw_burst(center: Vector2, inner_radius: f32, outer_radius: f32, spikes: c_int, rotation: f32, color: Color) void {
    draw_star_filled(center, spikes, outer_radius, inner_radius, rotation, color);
}

pub fn draw_burst_hollow(center: Vector2, inner_radius: f32, outer_radius: f32, spikes: c_int, rotation: f32, border: f32, color: Color, background_color: Color) void {
    draw_star_filled(center, spikes, outer_radius, inner_radius, rotation, color);
    draw_star_filled(center, spikes, outer_radius - border, inner_radius - border, rotation, background_color);
}
