package main

import rl "vendor:raylib"

BuildingType :: enum {
	Drill,
}

BuildingsTextures := [BuildingType]struct {
	textures: []rl.Texture2D,
	frames:   []cstring,
} {
	.Drill = {frames = {"assets/buildings/drill-01.png", "assets/buildings/drill-02.png"}},
}

load_buildings :: proc() -> bool {
	for &texture_data in BuildingsTextures {
		texture_data.textures = make([]rl.Texture2D, len(texture_data.frames))

		for frame := 0; frame < len(texture_data.frames); frame += 1 {
			texture_data.textures[frame] = rl.LoadTexture(texture_data.frames[frame])
		}
	}

	return true
}

MENU_BUILDINGS_MARGIN :: UNIT_SIZE * 0.05
MENU_BUILDINGS_COLS :: 8
MENU_BUILDINGS_ROWS :: 4

render_building_menu :: proc() {
	menu_pos := rl.Vector2{10, f32(rl.GetRenderHeight()) - 310}
	menu_size := rl.Vector2{MENU_BUILDINGS_COLS * UNIT_SIZE, MENU_BUILDINGS_ROWS * UNIT_SIZE}

	rl.DrawRectangleV(menu_pos, menu_size, rl.Color{0, 0, 0, 128})

	i := 0
	for building in BuildingType {
		tex := BuildingsTextures[building].textures[0]
		size := f32(UNIT_SIZE)
		offset := rl.Vector2 {
			f32(i % MENU_BUILDINGS_COLS * UNIT_SIZE),
			f32(i / MENU_BUILDINGS_COLS * UNIT_SIZE),
		}

		src := rl.Rectangle{0, 0, f32(tex.width), f32(tex.height)}
		dst := rl.Rectangle {
			menu_pos.x + offset.x + MENU_BUILDINGS_MARGIN,
			menu_pos.y + offset.y + MENU_BUILDINGS_MARGIN,
			size - 2 * MENU_BUILDINGS_MARGIN,
			size - 2 * MENU_BUILDINGS_MARGIN,
		}

		rl.DrawTexturePro(tex, src, dst, rl.Vector2{}, 0, rl.WHITE)

		i += 1
	}
}
