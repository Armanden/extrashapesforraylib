package extrashapesforraylib

import rl "vendor:raylib"
import rlgl "vendor:raylib/rlgl"
import "core:math"



main :: proc() {
	rl.InitWindow(960, 540, "Extra Shapes for raylib - Odin examples")
	defer rl.CloseWindow()
	rlgl.DisableBackfaceCulling()
	rl.SetTargetFPS(60)


	for !rl.WindowShouldClose() {

		rl.BeginDrawing()

		rl.ClearBackground(rl.DARKGRAY)
			rl.DrawText("1 - Shape gallery", 24, 56, 24, rl.DARKBLUE)

	draw_rounded_rectangle_hollow(rl.Rectangle{60, 110, 190, 90}, 24, 12, 6, rl.ORANGE, rl.RAYWHITE)
	rl.DrawText("RoundedRectangleHollow", 60, 212, 14, rl.YELLOW)

	draw_star_hollow(rl.Vector2{385, 155}, 5, 56, 24, -90, 5, rl.GOLD, rl.RAYWHITE)
	rl.DrawText("StarHollow", 335, 212, 14, rl.YELLOW)

	draw_burst_hollow(rl.Vector2{560, 155}, 22, 58, 10, 0, 5, rl.RED, rl.RAYWHITE)
	rl.DrawText("BurstHollow", 515, 212, 14, rl.YELLOW)

	draw_cross_hollow(rl.Vector2{770, 155}, 110, 28, 0, 6, rl.BLUE, rl.RAYWHITE)
	rl.DrawText("CrossHollow", 725, 212, 14, rl.YELLOW)

	draw_trapezoid(rl.Vector2{160, 330}, 90, 150, 100, rl.BLUE)
	rl.DrawText("Trapezoid", 120, 392, 14, rl.YELLOW)

	draw_parallelogram_hollow(rl.Vector2{380, 330}, 140, 100, 38, 6, rl.PURPLE, rl.RAYWHITE)
	rl.DrawText("ParallelogramHollow", 305, 392, 14, rl.YELLOW)

	draw_lightning_bolt_hollow(rl.Vector2{620, 330}, 90, 130, 6, rl.ORANGE, rl.RAYWHITE)
	rl.DrawText("LightningBoltHollow", 545, 392, 14, rl.YELLOW)


		rl.DrawText("Examples", 24, 500, 16, rl.GRAY)
		rl.EndDrawing()
	}
}
