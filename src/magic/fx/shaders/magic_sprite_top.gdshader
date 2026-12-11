shader_type spatial;
// Como magic_sprite, pero por encima de todo (rayos y contactos: que no los tape el cuerpo golpeado).
render_mode unshaded, cull_disabled, depth_draw_never, shadows_disabled, blend_mix, fog_disabled, depth_test_disabled;

#include "res://src/combat/fx/shaders/fx_common.gdshaderinc"
#include "res://src/magic/fx/shaders/magic_sprite_body.gdshaderinc"
