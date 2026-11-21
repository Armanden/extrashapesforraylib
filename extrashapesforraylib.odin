package extrashapesforraylib

import rl "vendor:raylib"
import "core:math"

DEG_TO_RAD :: 0.017453292519943295
PI :: 3.14159265358979323846

draw_circle_hollow :: proc(center_x, center_y: i32, radius, border: f32, color, background_color: rl.Color) {
	rl.DrawCircle(center_x, center_y, radius, color)
	rl.DrawCircle(center_x, center_y, radius - border, background_color)
}

draw_circle_v_hollow :: proc(center: rl.Vector2, radius, border: f32, color, background_color: rl.Color) {
	rl.DrawCircleV(center, radius, color)
	rl.DrawCircleV(center, radius - border, background_color)
}

draw_circle_gradient_hollow :: proc(center: rl.Vector2, radius, border: f32, inner, outer: rl.Color, background_color: rl.Color) {
	rl.DrawCircleGradient(center, radius, inner, outer)
	rl.DrawCircleV(center, radius - border, background_color)
}

draw_circle_sector_hollow :: proc(center: rl.Vector2, radius, start_angle, end_angle: f32, segments: i32, border: f32, color, background_color: rl.Color) {
	rl.DrawCircleSector(center, radius, start_angle, end_angle, segments, color)
	rl.DrawCircleSector(center, radius - border, start_angle, end_angle, segments, background_color)
}

draw_circle_sector_lines_hollow :: proc(center: rl.Vector2, radius, start_angle, end_angle: f32, segments: i32, border: f32, color, background_color: rl.Color) {
	rl.DrawCircleSectorLines(center, radius, start_angle, end_angle, segments, color)
	rl.DrawCircleSectorLines(center, radius - border, start_angle, end_angle, segments, background_color)
}

draw_circle_lines_hollow :: proc(center_x, center_y: i32, radius, border: f32, color, background_color: rl.Color) {
	rl.DrawCircleLines(center_x, center_y, radius, color)
	rl.DrawCircleLines(center_x, center_y, radius - border, background_color)
}

draw_circle_lines_v_hollow :: proc(center: rl.Vector2, radius, border: f32, color, background_color: rl.Color) {
	rl.DrawCircleLinesV(center, radius, color)
	rl.DrawCircleLinesV(center, radius - border, background_color)
}

draw_ellipse_hollow :: proc(center_x, center_y: i32, radius_h, radius_v, border: f32, color, background_color: rl.Color) {
	rl.DrawEllipse(center_x, center_y, radius_h, radius_v, color)
	rl.DrawEllipse(center_x, center_y, radius_h - border, radius_v - border, background_color)
}

draw_ellipse_v_hollow :: proc(center: rl.Vector2, radius_h, radius_v, border: f32, color, background_color: rl.Color) {
	rl.DrawEllipseV(center, radius_h, radius_v, color)
	rl.DrawEllipseV(center, radius_h - border, radius_v - border, background_color)
}

draw_ellipse_lines_hollow :: proc(center_x, center_y: i32, radius_h, radius_v, border: f32, color, background_color: rl.Color) {
	rl.DrawEllipseLines(center_x, center_y, radius_h, radius_v, color)
	rl.DrawEllipseLines(center_x, center_y, radius_h - border, radius_v - border, background_color)
}

draw_ellipse_lines_v_hollow :: proc(center: rl.Vector2, radius_h, radius_v, border: f32, color, background_color: rl.Color) {
	rl.DrawEllipseLinesV(center, radius_h, radius_v, color)
	rl.DrawEllipseLinesV(center, radius_h - border, radius_v - border, background_color)
}

draw_ring_hollow :: proc(center: rl.Vector2, inner_radius, outer_radius, start_angle, end_angle: f32, segments: i32, border: f32, color, background_color: rl.Color) {
	rl.DrawRing(center, inner_radius, outer_radius, start_angle, end_angle, segments, color)
	rl.DrawRing(center, inner_radius + border, outer_radius - border, start_angle, end_angle, segments, background_color)
}

draw_ring_lines_hollow :: proc(center: rl.Vector2, inner_radius, outer_radius, start_angle, end_angle: f32, segments: i32, border: f32, color, background_color: rl.Color) {
	rl.DrawRingLines(center, inner_radius, outer_radius, start_angle, end_angle, segments, color)
	rl.DrawRingLines(center, inner_radius + border, outer_radius - border, start_angle, end_angle, segments, background_color)
}

draw_rectangle_hollow :: proc(pos_x, pos_y, width, height: i32, border: f32, color, background_color: rl.Color) {
	rl.DrawRectangle(pos_x, pos_y, width, height, color)
	rl.DrawRectangle(
		i32(f32(pos_x) + border),
		i32(f32(pos_y) + border),
		i32(f32(width) - border * 2),
		i32(f32(height) - border * 2),
		background_color,
	)
}

draw_rectangle_v_hollow :: proc(position, size: rl.Vector2, border: f32, color, background_color: rl.Color) {
	rl.DrawRectangleV(position, size, color)
	rl.DrawRectangleV(
		rl.Vector2{position.x + border, position.y + border},
		rl.Vector2{size.x - border * 2, size.y - border * 2},
		background_color,
	)
}

draw_rectangle_rec_hollow :: proc(rec: rl.Rectangle, border: f32, color, background_color: rl.Color) {
	rl.DrawRectangleRec(rec, color)
	rl.DrawRectangleRec(
		rl.Rectangle{rec.x + border, rec.y + border, rec.width - border * 2, rec.height - border * 2},
		background_color,
	)
}

draw_rectangle_pro_hollow :: proc(rec: rl.Rectangle, origin: rl.Vector2, rotation, border: f32, color, background_color: rl.Color) {
	rl.DrawRectanglePro(rec, origin, rotation, color)
	rl.DrawRectanglePro(
		rl.Rectangle{rec.x + border, rec.y + border, rec.width - border * 2, rec.height - border * 2},
		rl.Vector2{origin.x - border, origin.y - border},
		rotation,
		background_color,
	)
}

draw_rectangle_gradient_v_hollow :: proc(pos_x, pos_y, width, height: i32, border: f32, top, bottom: rl.Color, background_color: rl.Color) {
	rl.DrawRectangleGradientV(pos_x, pos_y, width, height, top, bottom)
	rl.DrawRectangleRec(
		rl.Rectangle{f32(pos_x) + border, f32(pos_y) + border, f32(width) - border * 2, f32(height) - border * 2},
		background_color,
	)
}

draw_rectangle_gradient_h_hollow :: proc(pos_x, pos_y, width, height: i32, border: f32, left, right: rl.Color, background_color: rl.Color) {
	rl.DrawRectangleGradientH(pos_x, pos_y, width, height, left, right)
	rl.DrawRectangleRec(
		rl.Rectangle{f32(pos_x) + border, f32(pos_y) + border, f32(width) - border * 2, f32(height) - border * 2},
		background_color,
	)
}

draw_rectangle_gradient_ex_hollow :: proc(rec: rl.Rectangle, border: f32, top_left, bottom_left, bottom_right, top_right: rl.Color, background_color: rl.Color) {
	rl.DrawRectangleGradientEx(rec, top_left, bottom_left, bottom_right, top_right)
	rl.DrawRectangleRec(
		rl.Rectangle{rec.x + border, rec.y + border, rec.width - border * 2, rec.height - border * 2},
		background_color,
	)
}

draw_rectangle_lines_hollow :: proc(pos_x, pos_y, width, height: i32, border: f32, color, background_color: rl.Color) {
	rl.DrawRectangleLines(pos_x, pos_y, width, height, color)
	rl.DrawRectangleLines(
		i32(f32(pos_x) + border),
		i32(f32(pos_y) + border),
		i32(f32(width) - border * 2),
		i32(f32(height) - border * 2),
		background_color,
	)
}

draw_rectangle_lines_ex_hollow :: proc(rec: rl.Rectangle, line_thick, border: f32, color, background_color: rl.Color) {
	rl.DrawRectangleLinesEx(rec, line_thick, color)
	rl.DrawRectangleLinesEx(
		rl.Rectangle{rec.x + border, rec.y + border, rec.width - border * 2, rec.height - border * 2},
		line_thick,
		background_color,
	)
}

draw_rectangle_rounded_hollow :: proc(rec: rl.Rectangle, roundness: f32, segments: i32, border: f32, color, background_color: rl.Color) {
	rl.DrawRectangleRounded(rec, roundness, segments, color)
	rl.DrawRectangleRounded(
		rl.Rectangle{rec.x + border, rec.y + border, rec.width - border * 2, rec.height - border * 2},
		roundness,
		segments,
		background_color,
	)
}

draw_rectangle_rounded_lines_hollow :: proc(rec: rl.Rectangle, roundness: f32, segments: i32, border: f32, color, background_color: rl.Color) {
	rl.DrawRectangleRoundedLines(rec, roundness, segments, color)
	rl.DrawRectangleRoundedLines(
		rl.Rectangle{rec.x + border, rec.y + border, rec.width - border * 2, rec.height - border * 2},
		roundness,
		segments,
		background_color,
	)
}

draw_rectangle_rounded_lines_ex_hollow :: proc(rec: rl.Rectangle, roundness: f32, segments: i32, line_thick, border: f32, color, background_color: rl.Color) {
	rl.DrawRectangleRoundedLinesEx(rec, roundness, segments, line_thick, color)
	rl.DrawRectangleRoundedLinesEx(
		rl.Rectangle{rec.x + border, rec.y + border, rec.width - border * 2, rec.height - border * 2},
		roundness,
		segments,
		line_thick,
		background_color,
	)
}

draw_triangle_hollow :: proc(v1, v2, v3: rl.Vector2, border: f32, color, background_color: rl.Color) {
	scale := border / 100
	center := rl.Vector2{(v1.x + v2.x + v3.x) / 3, (v1.y + v2.y + v3.y) / 3}

	rl.DrawTriangle(v1, v2, v3, color)
	rl.DrawTriangle(
		rl.Vector2{center.x + (v1.x - center.x) * scale, center.y + (v1.y - center.y) * scale},
		rl.Vector2{center.x + (v2.x - center.x) * scale, center.y + (v2.y - center.y) * scale},
		rl.Vector2{center.x + (v3.x - center.x) * scale, center.y + (v3.y - center.y) * scale},
		background_color,
	)
}

draw_triangle_lines_hollow :: proc(v1, v2, v3: rl.Vector2, border: f32, color, background_color: rl.Color) {
	scale := border / 100
	center := rl.Vector2{(v1.x + v2.x + v3.x) / 3, (v1.y + v2.y + v3.y) / 3}

	rl.DrawTriangleLines(v1, v2, v3, color)
	rl.DrawTriangleLines(
		rl.Vector2{center.x + (v1.x - center.x) * scale, center.y + (v1.y - center.y) * scale},
		rl.Vector2{center.x + (v2.x - center.x) * scale, center.y + (v2.y - center.y) * scale},
		rl.Vector2{center.x + (v3.x - center.x) * scale, center.y + (v3.y - center.y) * scale},
		background_color,
	)
}

draw_triangle_fan_hollow :: proc(points: []rl.Vector2, border: f32, color, background_color: rl.Color) {
	if len(points) < 3 {
		return
	}

	scale := border / 100
	center := points[0]
	inner := make([]rl.Vector2, len(points))
	defer delete(inner)

	for point, i in points {
		inner[i] = rl.Vector2{center.x + (point.x - center.x) * scale, center.y + (point.y - center.y) * scale}
	}

	rl.DrawTriangleFan(raw_data(points), i32(len(points)), color)
	rl.DrawTriangleFan(raw_data(inner), i32(len(points)), background_color)
}

draw_triangle_strip_hollow :: proc(points: []rl.Vector2, border: f32, color, background_color: rl.Color) {
	if len(points) < 3 {
		return
	}

	center := rl.Vector2{0, 0}
	for point in points {
		center.x += point.x
		center.y += point.y
	}
	center.x /= f32(len(points))
	center.y /= f32(len(points))

	scale := border / 100
	inner := make([]rl.Vector2, len(points))
	defer delete(inner)

	for point, i in points {
		inner[i] = rl.Vector2{center.x + (point.x - center.x) * scale, center.y + (point.y - center.y) * scale}
	}

	rl.DrawTriangleStrip(raw_data(points), i32(len(points)), color)
	rl.DrawTriangleStrip(raw_data(inner), i32(len(points)), background_color)
}

draw_poly_hollow :: proc(center: rl.Vector2, sides: i32, radius, rotation, border: f32, color, background_color: rl.Color) {
	rl.DrawPoly(center, sides, radius, rotation, color)
	rl.DrawPoly(center, sides, radius - border, rotation, background_color)
}

draw_poly_lines_hollow :: proc(center: rl.Vector2, sides: i32, radius, rotation, border: f32, color, background_color: rl.Color) {
	rl.DrawPolyLines(center, sides, radius, rotation, color)
	rl.DrawPolyLines(center, sides, radius - border, rotation, background_color)
}

draw_poly_lines_ex_hollow :: proc(center: rl.Vector2, sides: i32, radius, rotation, line_thick, border: f32, color, background_color: rl.Color) {
	rl.DrawPolyLinesEx(center, sides, radius, rotation, line_thick, color)
	rl.DrawPolyLinesEx(center, sides, radius - border, rotation, line_thick, background_color)
}

clamp_f32 :: proc(value, min_value, max_value: f32) -> f32 {
	if value < min_value do return min_value
	if value > max_value do return max_value
	return value
}

rotate_point :: proc(point: rl.Vector2, rotation: f32) -> rl.Vector2 {
	radians := rotation * DEG_TO_RAD
	c := math.cos(radians)
	s := math.sin(radians)
	return rl.Vector2{point.x * c - point.y * s, point.x * s + point.y * c}
}

radial_point :: proc(center: rl.Vector2, radius, angle: f32) -> rl.Vector2 {
	return rl.Vector2{center.x + math.cos(angle) * radius, center.y + math.sin(angle) * radius}
}

draw_polygon_fan :: proc(center: rl.Vector2, points: []rl.Vector2, color: rl.Color) {
	if len(points) < 3 do return
	for point, i in points {
		rl.DrawTriangle(center, point, points[(i + 1) % len(points)], color)
	}
}

draw_quad_filled :: proc(a, b, c, d: rl.Vector2, color: rl.Color) {
	rl.DrawTriangle(a, b, c, color)
	rl.DrawTriangle(a, c, d, color)
}

draw_rounded_rectangle_filled :: proc(rec: rl.Rectangle, radius: f32, segments: i32, color: rl.Color) {
	r := clamp_f32(radius, 0, math.min(f32(rec.width), f32(rec.height)) / 2)
	if r <= 0 || segments <= 0 {
		rl.DrawRectangleRec(rec, color)
		return
	}

	rl.DrawRectangleRec(rl.Rectangle{rec.x + r, rec.y, rec.width - r * 2, rec.height}, color)
	rl.DrawRectangleRec(rl.Rectangle{rec.x, rec.y + r, rec.width, rec.height - r * 2}, color)
	rl.DrawCircleSector(rl.Vector2{rec.x + r, rec.y + r}, r, 180, 270, segments, color)
	rl.DrawCircleSector(rl.Vector2{rec.x + rec.width - r, rec.y + r}, r, 270, 360, segments, color)
	rl.DrawCircleSector(rl.Vector2{rec.x + r, rec.y + rec.height - r}, r, 90, 180, segments, color)
	rl.DrawCircleSector(rl.Vector2{rec.x + rec.width - r, rec.y + rec.height - r}, r, 0, 90, segments, color)
}

draw_star_filled :: proc(center: rl.Vector2, points: i32, outer_radius, inner_radius, rotation: f32, color: rl.Color) {
	if points < 3 do return

	count := points * 2
	step := f32(180) / f32(points)
	for i in 0 ..< count {
		next := (i + 1) % count
		radius_a := outer_radius
		if i % 2 != 0 do radius_a = inner_radius
		radius_b := outer_radius
		if next % 2 != 0 do radius_b = inner_radius
		angle_a := (rotation + f32(i) * step) * DEG_TO_RAD
		angle_b := (rotation + f32(next) * step) * DEG_TO_RAD
		rl.DrawTriangle(center, radial_point(center, radius_a, angle_a), radial_point(center, radius_b, angle_b), color)
	}
}

draw_trapezoid_filled :: proc(center: rl.Vector2, top_width, bottom_width, height: f32, color: rl.Color) {
	top_left := rl.Vector2{center.x - top_width / 2, center.y - height / 2}
	top_right := rl.Vector2{center.x + top_width / 2, center.y - height / 2}
	bottom_right := rl.Vector2{center.x + bottom_width / 2, center.y + height / 2}
	bottom_left := rl.Vector2{center.x - bottom_width / 2, center.y + height / 2}
	draw_quad_filled(top_left, top_right, bottom_right, bottom_left, color)
}

draw_parallelogram_filled :: proc(center: rl.Vector2, width, height, skew: f32, color: rl.Color) {
	bottom_left := rl.Vector2{center.x - width / 2 - skew / 2, center.y + height / 2}
	bottom_right := rl.Vector2{center.x + width / 2 - skew / 2, center.y + height / 2}
	top_right := rl.Vector2{center.x + width / 2 + skew / 2, center.y - height / 2}
	top_left := rl.Vector2{center.x - width / 2 + skew / 2, center.y - height / 2}
	draw_quad_filled(top_left, top_right, bottom_right, bottom_left, color)
}

draw_cross_filled :: proc(center: rl.Vector2, length, thickness, rotation: f32, color: rl.Color) {
	l := length / 2
	t := thickness / 2
	local := [12]rl.Vector2{
		rl.Vector2{-t, -l}, rl.Vector2{t, -l}, rl.Vector2{t, -t}, rl.Vector2{l, -t},
		rl.Vector2{l, t}, rl.Vector2{t, t}, rl.Vector2{t, l}, rl.Vector2{-t, l},
		rl.Vector2{-t, t}, rl.Vector2{-l, t}, rl.Vector2{-l, -t}, rl.Vector2{-t, -t},
	}
	vertices: [12]rl.Vector2
	for point, i in local {
		rotated := rotate_point(point, rotation)
		vertices[i] = rl.Vector2{center.x + rotated.x, center.y + rotated.y}
	}
	draw_polygon_fan(center, vertices[:], color)
}

bezier_point :: proc(start, control, end: rl.Vector2, t: f32) -> rl.Vector2 {
	u := 1 - t
	return rl.Vector2{
		u * u * start.x + 2 * u * t * control.x + t * t * end.x,
		u * u * start.y + 2 * u * t * control.y + t * t * end.y,
	}
}

bezier_tangent :: proc(start, control, end: rl.Vector2, t: f32) -> rl.Vector2 {
	return rl.Vector2{
		2 * (1 - t) * (control.x - start.x) + 2 * t * (end.x - control.x),
		2 * (1 - t) * (control.y - start.y) + 2 * t * (end.y - control.y),
	}
}

draw_curved_ribbon_filled :: proc(start, end: rl.Vector2, thickness, bend: f32, segments: i32, color: rl.Color) {
	if segments < 1 do return

	dx := end.x - start.x
	dy := end.y - start.y
	length := math.sqrt(dx * dx + dy * dy)
	if length <= 0 do return

	control := rl.Vector2{
		(start.x + end.x) / 2 - dy / length * bend,
		(start.y + end.y) / 2 + dx / length * bend,
	}
	half := thickness / 2
	count := f32(segments)
	for i in 0 ..< segments {
		t0 := f32(i) / count
		t1 := f32(i + 1) / count
		p0 := bezier_point(start, control, end, t0)
		p1 := bezier_point(start, control, end, t1)
		d0 := bezier_tangent(start, control, end, t0)
		d1 := bezier_tangent(start, control, end, t1)
		l0 := math.sqrt(d0.x * d0.x + d0.y * d0.y)
		l1 := math.sqrt(d1.x * d1.x + d1.y * d1.y)
		if l0 <= 0 do l0 = 1
		if l1 <= 0 do l1 = 1

		n0 := rl.Vector2{-d0.y / l0, d0.x / l0}
		n1 := rl.Vector2{-d1.y / l1, d1.x / l1}
		a := rl.Vector2{p0.x + n0.x * half, p0.y + n0.y * half}
		b := rl.Vector2{p0.x - n0.x * half, p0.y - n0.y * half}
		c := rl.Vector2{p1.x + n1.x * half, p1.y + n1.y * half}
		d := rl.Vector2{p1.x - n1.x * half, p1.y - n1.y * half}

		rl.DrawTriangle(a, b, c, color)
		rl.DrawTriangle(b, d, c, color)
	}
}

draw_map_pin_filled :: proc(tip: rl.Vector2, width, height: f32, segments: i32, color: rl.Color) {
	if segments < 1 do return

	radius := width / 2
	distance := height - radius
	if distance < radius {
		radius = height / 2
		distance = height - radius
	}
	if radius <= 0 || distance <= 0 do return

	angle := math.asin(clamp_f32(radius / distance, -1, 1))
	from := PI - angle
	to := 2 * PI + angle
	center := rl.Vector2{tip.x, tip.y - distance}
	first := radial_point(center, radius, from)
	previous := first
	count := f32(segments)
	for i in 1 ..< segments + 1 {
		phi := from + (to - from) * (f32(i) / count)
		current := radial_point(center, radius, phi)
		rl.DrawTriangle(center, previous, current, color)
		previous = current
	}
	rl.DrawTriangle(center, previous, tip, color)
	rl.DrawTriangle(center, tip, first, color)
}

draw_speech_bubble_filled :: proc(body: rl.Rectangle, tail_tip: rl.Vector2, tail_width, roundness: f32, segments: i32, color: rl.Color) {
	draw_rounded_rectangle_filled(body, roundness, segments, color)

	width := clamp_f32(tail_width, 0, body.width)
	half := width / 2
	base_y := body.y
	if tail_tip.y >= body.y + body.height / 2 do base_y = body.y + body.height
	base_x := clamp_f32(tail_tip.x, body.x + half, body.x + body.width - half)
	rl.DrawTriangle(rl.Vector2{base_x - half, base_y}, rl.Vector2{base_x + half, base_y}, tail_tip, color)
}

draw_lightning_bolt_filled :: proc(center: rl.Vector2, width, height: f32, color: rl.Color) {
	u := [7]f32{0.45, 0.80, 0.55, 0.90, 0.20, 0.45, 0.10}
	v := [7]f32{0.00, 0.00, 0.40, 0.40, 1.00, 0.55, 0.55}
	vertices: [7]rl.Vector2
	for uu, i in u {
		vv := v[i]
		vertices[i] = rl.Vector2{center.x + (uu - 0.5) * width, center.y + (vv - 0.5) * height}
	}
	draw_polygon_fan(center, vertices[:], color)
}

draw_arrow_filled :: proc(start, end: rl.Vector2, shaft_thickness, head_length, head_width: f32, color: rl.Color) {
	dx := end.x - start.x
	dy := end.y - start.y
	length := math.sqrt(dx * dx + dy * dy)
	if length <= 0 do return

	dir := rl.Vector2{dx / length, dy / length}
	perp := rl.Vector2{-dir.y, dir.x}
	half := shaft_thickness / 2
	base := rl.Vector2{end.x - dir.x * head_length, end.y - dir.y * head_length}

	a := rl.Vector2{start.x + perp.x * half, start.y + perp.y * half}
	b := rl.Vector2{start.x - perp.x * half, start.y - perp.y * half}
	c := rl.Vector2{base.x + perp.x * half, base.y + perp.y * half}
	d := rl.Vector2{base.x - perp.x * half, base.y - perp.y * half}
	rl.DrawTriangle(a, b, c, color)
	rl.DrawTriangle(b, d, c, color)

	head_half := head_width / 2
	rl.DrawTriangle(
		rl.Vector2{base.x + perp.x * head_half, base.y + perp.y * head_half},
		rl.Vector2{base.x - perp.x * head_half, base.y - perp.y * head_half},
		end,
		color,
	)
}

draw_rounded_rectangle :: proc(rec: rl.Rectangle, radius: f32, segments: i32, color: rl.Color) {
	draw_rounded_rectangle_filled(rec, radius, segments, color)
}

draw_rounded_rectangle_hollow :: proc(rec: rl.Rectangle, radius: f32, segments: i32, border: f32, color, background_color: rl.Color) {
	draw_rounded_rectangle_filled(rec, radius, segments, color)
	draw_rounded_rectangle_filled(
		rl.Rectangle{rec.x + border, rec.y + border, rec.width - border * 2, rec.height - border * 2},
		radius - border,
		segments,
		background_color,
	)
}

draw_star :: proc(center: rl.Vector2, points: i32, outer_radius, inner_radius, rotation: f32, color: rl.Color) {
	draw_star_filled(center, points, outer_radius, inner_radius, rotation, color)
}

draw_star_hollow :: proc(center: rl.Vector2, points: i32, outer_radius, inner_radius, rotation, border: f32, color, background_color: rl.Color) {
	draw_star_filled(center, points, outer_radius, inner_radius, rotation, color)
	draw_star_filled(center, points, outer_radius - border, inner_radius - border, rotation, background_color)
}

draw_trapezoid :: proc(center: rl.Vector2, top_width, bottom_width, height: f32, color: rl.Color) {
	draw_trapezoid_filled(center, top_width, bottom_width, height, color)
}

draw_trapezoid_hollow :: proc(center: rl.Vector2, top_width, bottom_width, height, border: f32, color, background_color: rl.Color) {
	draw_trapezoid_filled(center, top_width, bottom_width, height, color)
	draw_trapezoid_filled(center, top_width - border * 2, bottom_width - border * 2, height - border * 2, background_color)
}

draw_parallelogram :: proc(center: rl.Vector2, width, height, skew: f32, color: rl.Color) {
	draw_parallelogram_filled(center, width, height, skew, color)
}

draw_parallelogram_hollow :: proc(center: rl.Vector2, width, height, skew, border: f32, color, background_color: rl.Color) {
	draw_parallelogram_filled(center, width, height, skew, color)
	inner_width := width - border * 2
	inner_skew := skew
	if width > 0 do inner_skew = skew * (inner_width / width)
	draw_parallelogram_filled(center, inner_width, height - border * 2, inner_skew, background_color)
}

draw_cross :: proc(center: rl.Vector2, length, thickness, rotation: f32, color: rl.Color) {
	draw_cross_filled(center, length, thickness, rotation, color)
}

draw_cross_hollow :: proc(center: rl.Vector2, length, thickness, rotation, border: f32, color, background_color: rl.Color) {
	draw_cross_filled(center, length, thickness, rotation, color)
	draw_cross_filled(center, length - border * 2, thickness - border * 2, rotation, background_color)
}

draw_curved_ribbon :: proc(start, end: rl.Vector2, thickness, bend: f32, segments: i32, color: rl.Color) {
	draw_curved_ribbon_filled(start, end, thickness, bend, segments, color)
}

draw_curved_ribbon_hollow :: proc(start, end: rl.Vector2, thickness, bend: f32, segments: i32, border: f32, color, background_color: rl.Color) {
	draw_curved_ribbon_filled(start, end, thickness, bend, segments, color)
	draw_curved_ribbon_filled(start, end, thickness - border * 2, bend, segments, background_color)
}

draw_map_pin :: proc(tip: rl.Vector2, width, height: f32, segments: i32, color: rl.Color) {
	draw_map_pin_filled(tip, width, height, segments, color)
}

draw_map_pin_hollow :: proc(tip: rl.Vector2, width, height: f32, segments: i32, border: f32, color, background_color: rl.Color) {
	draw_map_pin_filled(tip, width, height, segments, color)
	draw_map_pin_filled(rl.Vector2{tip.x, tip.y - border}, width - border * 2, height - border * 2, segments, background_color)
}

draw_speech_bubble :: proc(body: rl.Rectangle, tail_tip: rl.Vector2, tail_width, roundness: f32, segments: i32, color: rl.Color) {
	draw_speech_bubble_filled(body, tail_tip, tail_width, roundness, segments, color)
}

draw_speech_bubble_hollow :: proc(body: rl.Rectangle, tail_tip: rl.Vector2, tail_width, roundness: f32, segments: i32, border: f32, color, background_color: rl.Color) {
	draw_speech_bubble_filled(body, tail_tip, tail_width, roundness, segments, color)

	body_center := rl.Vector2{body.x + body.width / 2, body.y + body.height / 2}
	dx := body_center.x - tail_tip.x
	dy := body_center.y - tail_tip.y
	length := math.sqrt(dx * dx + dy * dy)
	inner_tip := tail_tip
	if length > 0 {
		inner_tip = rl.Vector2{tail_tip.x + dx / length * border, tail_tip.y + dy / length * border}
	}

	draw_speech_bubble_filled(
		rl.Rectangle{body.x + border, body.y + border, body.width - border * 2, body.height - border * 2},
		inner_tip,
		tail_width - border * 2,
		roundness - border,
		segments,
		background_color,
	)
}

draw_lightning_bolt :: proc(center: rl.Vector2, width, height: f32, color: rl.Color) {
	draw_lightning_bolt_filled(center, width, height, color)
}

draw_lightning_bolt_hollow :: proc(center: rl.Vector2, width, height, border: f32, color, background_color: rl.Color) {
	draw_lightning_bolt_filled(center, width, height, color)
	draw_lightning_bolt_filled(center, width - border * 2, height - border * 2, background_color)
}

draw_arrow :: proc(start, end: rl.Vector2, shaft_thickness, head_length, head_width: f32, color: rl.Color) {
	draw_arrow_filled(start, end, shaft_thickness, head_length, head_width, color)
}

draw_arrow_hollow :: proc(start, end: rl.Vector2, shaft_thickness, head_length, head_width, border: f32, color, background_color: rl.Color) {
	draw_arrow_filled(start, end, shaft_thickness, head_length, head_width, color)

	dx := end.x - start.x
	dy := end.y - start.y
	length := math.sqrt(dx * dx + dy * dy)
	if length <= 0 do return

	dir := rl.Vector2{dx / length, dy / length}
	inner_start := rl.Vector2{start.x + dir.x * border, start.y + dir.y * border}
	inner_end := rl.Vector2{end.x - dir.x * border, end.y - dir.y * border}
	draw_arrow_filled(inner_start, inner_end, shaft_thickness - border * 2, head_length - border, head_width - border * 2, background_color)
}

draw_burst :: proc(center: rl.Vector2, inner_radius, outer_radius: f32, spikes: i32, rotation: f32, color: rl.Color) {
	draw_star_filled(center, spikes, outer_radius, inner_radius, rotation, color)
}

draw_burst_hollow :: proc(center: rl.Vector2, inner_radius, outer_radius: f32, spikes: i32, rotation, border: f32, color, background_color: rl.Color) {
	draw_star_filled(center, spikes, outer_radius, inner_radius, rotation, color)
	draw_star_filled(center, spikes, outer_radius - border, inner_radius - border, rotation, background_color)
}
