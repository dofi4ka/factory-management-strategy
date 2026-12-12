package main

import "core:math"
import rl "vendor:raylib"

CAMERA_MIN_ZOOM :: 0.125
CAMERA_MAX_ZOOM :: 16.0

Camera :: struct {
	using rl_camera: rl.Camera2D,
	desired_zoom:    f32,
	desired_target:  rl.Vector2,
}

update_zoom :: proc(camera: ^Camera) {
	wheel := rl.GetMouseWheelMoveV().y
	if wheel != 0 {
		camera.desired_zoom = clamp(
			camera.desired_zoom * math.pow(f32(1.15), wheel),
			CAMERA_MIN_ZOOM,
			CAMERA_MAX_ZOOM,
		)
	}

	alpha := 1.0 - math.exp(-18.0 * rl.GetFrameTime())
	camera.zoom *= math.pow(camera.desired_zoom / camera.zoom, alpha)
}

update_camera :: proc(camera: ^Camera, target: rl.Vector2) {
	update_zoom(camera)
	camera.offset = rl.Vector2 {
		cast(f32)rl.GetRenderWidth() / 2.0,
		cast(f32)rl.GetRenderHeight() / 2.0,
	}

	camera.desired_target = target

	t := 1.0 - math.exp(-8 * rl.GetFrameTime())
	camera.target += (camera.desired_target - camera.target) * t
}

init_camera :: proc(game: ^Game) {
	game.camera.desired_zoom = 1.0
	game.camera.zoom = 1.0
	game.camera.target = game.player.pos
	game.camera.desired_target = game.player.pos
	update_camera(&game.camera, game.player.pos)
}
