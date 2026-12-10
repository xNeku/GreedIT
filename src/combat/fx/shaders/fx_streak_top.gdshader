shader_type spatial;
// Chispa alargada que se pinta por encima de todo (impactos: que no la tape el cuerpo golpeado) en la dirección en la que vuela (partículas con `particle_flag_align_y`) y siempre de cara a la
// cámara. El largo sale de la escala de la partícula; `width` es el ancho en metros.
render_mode unshaded, cull_disabled, depth_draw_never, shadows_disabled, blend_mix, fog_disabled, depth_test_disabled;

#include "res://src/combat/fx/shaders/fx_common.gdshaderinc"
#include "res://src/combat/fx/shaders/fx_streak_body.gdshaderinc"
