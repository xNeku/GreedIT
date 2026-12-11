# Magia de Rayo (Lote 7) — Guía técnica para Claude / Godot 4

Esta carpeta (`magia_rayo/`) es un paquete autocontenido con **todo el arte completo de la escuela de Rayo** (concepto `R00`, 16 piezas/claves FX `R01–R12` y los 6 iconos `I01–I06`), pensado para copiar y pegar directo en el proyecto de Godot o pasar por `tools/postprocess.py`.

## Estructura de la carpeta

- `incoming/`: Los **23 PNGs originales** con los nombres exactos de `manifest.md` / `lote7_rayo`, fondo magenta plano `#FF00FF`, rejilla exacta sin suavizado y 5 grises exactos (listos si Claude quiere pasarlos por `tools/postprocess.py`).
- `godot_ready/heat_grey/`: **Sprites ya postprocesados a escala nativa 1:1** con fondo **transparente (`alpha = 0`)** y los 5 grises exactos (`#323232`, `#646464`, `#969696`, `#c8c8c8`, `#fafafa`). Se pueden copiar directo a `res://assets/fx/rayo/` sin ejecutar postproceso.
- `godot_ready/icons_48x48/` y `godot_ready/icons_16x16/`: Los 6 iconos de hechizo con transparencia (`48×48` listo para HUD a x3 nearest, y `16×16` nativo).
- `previews/`: GIFs animados de todas las animaciones y hojas recoloreadas sobre el terreno real del juego (`scene_base.png`).
- `manifest_godot.json`: Metadatos estructurados (tamaños, rejillas, pivotes, FPS, timings y shaders) para cargar por script si hace falta.

---

## 1. Configuración global en Godot 4 (CRÍTICO para pixel art)

- **Importación de texturas**: `Filter = Nearest` (`CanvasItem -> Texture -> Filter = Nearest`), `Mipmaps = Off`, `Compress = Lossless`.
- **Paletas recomendadas** (de oscuro `#323232` → núcleo blanco `#fafafa`):
  - **Azul eléctrico (por defecto / Lord of Thunder / Cadena / Rayo / Wang / Voltaje)**:
    `#10213f`, `#1f4c86`, `#3d8fd0`, `#8fd0f5`, `#f2fbff`
  - **Morado eléctrico (variante Queen of Thunder / encantamiento)**:
    `#1a0a2a`, `#3d1466`, `#6a2aa8`, `#bf59ff`, `#efd0ff`
  - **Oro (variante críticos / overcharge)**:
    `#2a1f10`, `#5a4119`, `#8e6a2c`, `#c49a48`, `#f0d58c`

### Shader A: Recoloreo de 5 grises (`fx_heat_ramp.gdshader`)
Usado por **todos los sprites FX salvo `R04` y `R05`** (`R01`, `R02`, `R03`, `R06`, `R07`, `R08`, `R09`, `R10`, `R11`, `R12`):

```glsl
shader_type canvas_item;

uniform vec4 c1 : source_color = vec4(0.063, 0.129, 0.247, 1.0); // #10213f (0x32)
uniform vec4 c2 : source_color = vec4(0.122, 0.298, 0.525, 1.0); // #1f4c86 (0x64)
uniform vec4 c3 : source_color = vec4(0.239, 0.561, 0.816, 1.0); // #3d8fd0 (0x96)
uniform vec4 c4 : source_color = vec4(0.561, 0.816, 0.961, 1.0); // #8fd0f5 (0xc8)
uniform vec4 c5 : source_color = vec4(0.949, 0.984, 1.000, 1.0); // #f2fbff (0xfa)
uniform float flash_boost : hint_range(0.0, 2.0) = 0.0; // >0 empuja tonos hacia blanco en impactos/críticos
uniform float alpha_mul : hint_range(0.0, 1.0) = 1.0;

void fragment() {
    vec4 tex = texture(TEXTURE, UV);
    if (tex.a < 0.5) {
        discard;
    }
    // Los 5 grises están en 50, 100, 150, 200, 250 (/255 = 0.196, 0.392, 0.588, 0.784, 0.980)
    float step_idx = clamp(round(tex.r * 5.0) + flash_boost, 1.0, 5.0);
    vec4 col = c1;
    if (step_idx >= 4.5) col = c5;
    else if (step_idx >= 3.5) col = c4;
    else if (step_idx >= 2.5) col = c3;
    else if (step_idx >= 1.5) col = c2;
    COLOR = vec4(col.rgb, col.a * alpha_mul);
}
```

### Shader B: Revelado temporal por grises (`fx_time_reveal.gdshader`)
Usado por los **calcos de suelo `R04` (`fx_strike_mark_v2.png`) y `R05` (`fx_wang_sigil_v2.png`)**. En ambos sprites, **`#fafafa` (nivel 5) aparece PRIMERO y `#323232` (nivel 1) aparece ÚLTIMO**:
- En **`R04`** (marca de impacto): el centro es nivel 5 y las puntas nivel 1 → el quemado/descarga se abre **hacia fuera**.
- En **`R05`** (sello de Wang): el aro exterior (r=60) es nivel 5 y el anillo interior (r=14) es nivel 1 → la energía corre **hacia dentro** durante los `1.5 s` de stun y culmina en detonación.

```glsl
shader_type canvas_item;

uniform float progress : hint_range(0.0, 1.0) = 0.0; // 0 -> empieza en #fafafa (5), 1 -> todo revelado hasta #323232 (1)
uniform float fade : hint_range(0.0, 1.0) = 1.0;     // bajar a 0 tras completar
uniform vec4 c1 : source_color = vec4(0.063, 0.129, 0.247, 1.0);
uniform vec4 c2 : source_color = vec4(0.122, 0.298, 0.525, 1.0);
uniform vec4 c3 : source_color = vec4(0.239, 0.561, 0.816, 1.0);
uniform vec4 c4 : source_color = vec4(0.561, 0.816, 0.961, 1.0);
uniform vec4 c5 : source_color = vec4(0.949, 0.984, 1.000, 1.0);

void fragment() {
    vec4 tex = texture(TEXTURE, UV);
    if (tex.a < 0.5) discard;
    float lvl = clamp(round(tex.r * 5.0), 1.0, 5.0); // 5 = primero, 1 = último
    float appear_at = (5.0 - lvl) / 4.0;             // 0.0, 0.25, 0.50, 0.75, 1.0
    if (progress < appear_at) discard;
    // El frente de onda recién aparecido brilla en blanco (#f2fbff) y se enfría hacia atrás
    float age = clamp((progress - appear_at) * 3.0, 0.0, 1.0);
    float heat = clamp(5.0 - age * 3.0, 1.0, 5.0);
    vec4 col = c1;
    if (heat >= 4.5) col = c5;
    else if (heat >= 3.5) col = c4;
    else if (heat >= 2.5) col = c3;
    else if (heat >= 1.5) col = c2;
    COLOR = vec4(col.rgb, fade);
}
```

---

## 2. Tabla maestra de sprites, pivotes y timings

| ID | Archivo (`godot_ready/heat_grey/`) | Nativo | Rejilla (`cols×rows`) | Celda | Pivote (`px`) | Tipo / Loop | FPS / Duración recomendada |
|---|---|---:|---:|---:|---:|---|---|
| **R01** | `fx_bolt_tile_v2.png` | 128×96 | `1×4` | 128×24 | Empalme en filas `11–12` | Variantes aleatorias | Cambiar variante cada `45–60 ms` |
| **R02** | `fx_arc_tile_v2.png` | 128×96 | `1×4` | 128×24 | Empalme en filas `11–12` | Variantes aleatorias | Cambiar variante cada `40–50 ms` |
| **R03** | `fx_strike_v2.png` | 192×192 | `4×1` | 48×192 | **`(24, 181)`** (punto suelo) | One-shot (`loop=false`) | 16 FPS (`55, 110, 70, 85 ms`) |
| **R04** | `fx_strike_mark_v2.png` | 64×64 | `1×1` | 64×64 | `(32, 32)` + `scale.y = 0.5` | Calco temporal (fuera) | Revelado `0.18 s` → fade `0.45 s` |
| **R05** | `fx_wang_sigil_v2.png` | 128×128 | `1×1` | 128×128 | `(64, 64)` + `scale.y = 0.5` | Calco temporal (dentro) | Revelado `1.50 s` (stun) → pico `flash_boost` + fade `0.25 s` |
| **R06** | `fx_crackle_v2.png` | 64×48 | `4×3` | 16×16 | `(8, 8)` | Atlas 12 partículas | `GPUParticles2D` (`h_frames=4, v_frames=3`, random frame), vida `0.06–0.14 s` |
| **R07** | `fx_voltaje_v2.png` | 192×128 | `2×2` | 96×64 | **`(48, 56)`** (caster) + `scale.y = 0.5` | One-shot (`loop=false`) | 15 FPS (`60, 110, 75, 85 ms`), rotar hacia el cursor antes del squash isométrico |
| **R08** | `fx_hand_orb_v2.png` | 64×64 | `2×2` | 32×32 | `(16, 16)` | Loop (`loop=true`) | 14 FPS (pegar al hueso/socket de la mano) |
| **R09** | `fx_aura_lord_v2.png` | 192×84 | `4×1` | 48×84 | **`(24, 80)`** (pies héroe) | Loop (`loop=true`) | 12 FPS (flujo ascendente ordenado) |
| **R10** | `fx_aura_shocked_v2.png` | 192×84 | `4×1` | 48×84 | **`(24, 80)`** (pies bicho) | Loop (`loop=true`) | 16 FPS (espasmódico; escalar proporcional a la altura del bicho) |
| **R11** | `fx_zap_contact_v2.png` | 64×64 | `2×2` | 32×32 | `(16, 16)` | One-shot (`loop=false`) | 18 FPS (`45, 75, 65, 65 ms`) |
| **R12** | `fx_trail_lightning_v2.png` | 128×16 | `1×1` | 128×16 | Borde derecho `x=127` = hoja | Textura de estela (`Line2D`) | `texture_mode = STRETCH`, `joint_mode = ROUND`, cabeza en último punto del swing |

---

## 3. Montaje por habilidad (receta rápida en Godot)

1. **Lord of Thunder (Bufo)** — Icono: `I01` (`icon_spell_lord_thunder_v2.png`)
   - Hijo en el héroe (pies): `AnimatedSprite2D` con **`R09`** (`pivot=(24, 80)`, 12 FPS, loop, `z_index` por delante del héroe).
   - Opcional en movimiento: `GPUParticles2D` emitiendo **`R06`** (12 chispazos aleatorios) a lo largo del cuerpo + 1–2 arcos cortos de **`R02`** saltando al suelo cuando hace crítico.
2. **Queen of Thunder (Imbuir arma)** — Icono: `I02` (`icon_spell_queen_thunder_v2.png`)
   - En el arma durante el ataque: `Line2D` usando **`R12`** (estela eléctrica; opcional rampa **morada** `queen_thunder_purple` para distinguir visualmente el imbuido).
   - En reposo sobre el arma: `GPUParticles2D` lento con **`R06`**.
   - Al golpear y rebotar a enemigos: `Line2D` (o segmentos rotados) con **`R02`** entre enemigos + one-shot **`R11`** en cada impacto.
3. **Clic izquierdo — Cadena de rayos (dos manos)** — Icono: `I03` (`icon_spell_chain_v2.png`)
   - En las manos mientras mantienes clic: `AnimatedSprite2D` con **`R08`** (14 FPS, loop).
   - Entre mano → enemigo 1 → enemigo 2 → enemigo N: `Line2D` con `texture_mode = TILE` usando una de las 4 filas de **`R01`** (cambiar fila/AtlasTexture cada `50 ms` y perturbar ligeramente vértices intermedios). Al entrar y salir todas exactamente por filas `11–12`, el empalme no tiene costuras.
   - En cada enemigo golpeado: one-shot **`R11`** + si aturde (`0.1 s`), activar **`R10`** sobre el enemigo.
4. **Clic derecho — Rayo del cielo** — Icono: `I04` (`icon_spell_storm_v2.png`)
   - En la posición del ratón (suelo): instanciar **`R03`** con `offset = Vector2(0, -85)` (para que el píxel `(24, 181)` caiga exacto sobre el cursor), 16 FPS one-shot.
   - En el fotograma 2 de `R03` (pico de impacto, `t = 55 ms`): spawnear **`R04`** en el suelo (`scale = Vector2(1, 0.5)`, `z_index` debajo de personajes, Shader B `progress` 0→1 en `0.18 s`) + **`R11`** encima del objetivo + ligero screen-shake.
5. **Wang (Círculo eléctrico que aturde 1.5 s y daña al cerrar)** — Icono: `I05` (`icon_spell_wang_v2.png`)
   - En el suelo (`scale = Vector2(1, 0.5)`, debajo de personajes): `Sprite2D` con **`R05`** + Shader B avanzando `progress` de `0.0 → 1.0` durante los `1.5 s` exactos de stun.
   - Sobre el borde exterior (elipse 2:1 de radio `60 px` en mundo): opcionalmente trazar un `Line2D` cerrado con **`R01`** parpadeando mientras dura el stun.
   - Sobre cada enemigo dentro del círculo: **`R10`** en loop (`16 FPS`) durante el stun.
   - Al terminar `1.5 s` (detonación): flash breve en `R05` (`flash_boost = 2.0`) + **`R11`** / **`R03`** en el centro.
6. **Voltaje (Barrido eléctrico tipo espadazo)** — Icono: `I06` (`icon_spell_voltaje_v2.png`)
   - Contenedor raíz en posición del héroe con `scale = Vector2(1, 0.5)` (para aplastar a isométrico), y dentro un `AnimatedSprite2D` rotado hacia el ángulo del ratón (`rotation = aim_angle + PI/2`, ya que el arco apunta hacia `-Y` / arriba del sprite) con **`R07`**, pivote en `(48, 56)`, 15 FPS one-shot.
   - Cada enemigo alcanzado en el cono de 160°: spawnear **`R11`** + ráfaga de **`R06`**.
