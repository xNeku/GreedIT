shader_type spatial;
// Sprite de efecto opaco (polvo, humo, gotas, escombros planos): como fx_sprite_add pero tapando lo de detrás.
render_mode unshaded, cull_disabled, depth_draw_never, shadows_disabled, blend_mix, fog_disabled;

#include "res://src/combat/fx/shaders/fx_common.gdshaderinc"
#include "res://src/combat/fx/shaders/fx_sprite_body.gdshaderinc"
