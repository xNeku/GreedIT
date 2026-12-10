shader_type spatial;
// Sprite de efecto opaco que se pinta por encima de todo (destellos de impacto: que no los tape el cuerpo golpeado).
render_mode unshaded, cull_disabled, depth_draw_never, shadows_disabled, blend_mix, fog_disabled, depth_test_disabled;

#include "res://src/combat/fx/shaders/fx_common.gdshaderinc"
#include "res://src/combat/fx/shaders/fx_sprite_body.gdshaderinc"
