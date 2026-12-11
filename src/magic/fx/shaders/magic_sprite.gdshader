shader_type spatial;
// Dibujo de magia en 5 grises coloreado con la rampa del elemento (ver magic_sprite_body.gdshaderinc).
render_mode unshaded, cull_disabled, depth_draw_never, shadows_disabled, blend_mix, fog_disabled;

#include "res://src/combat/fx/shaders/fx_common.gdshaderinc"
#include "res://src/magic/fx/shaders/magic_sprite_body.gdshaderinc"
