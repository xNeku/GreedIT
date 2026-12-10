shader_type spatial;
// Sprite de efecto que SUMA luz (destellos, chispas, anillos, runas): forma calculada, color por bandas y fundido
// con tramado. En partículas: COLOR = color y fuerza, INSTANCE_CUSTOM.x = giro, INSTANCE_CUSTOM.y = vida (0..1).
render_mode unshaded, cull_disabled, depth_draw_never, shadows_disabled, blend_add, fog_disabled;

#include "res://src/combat/fx/shaders/fx_common.gdshaderinc"
#include "res://src/combat/fx/shaders/fx_sprite_body.gdshaderinc"
