# Mapa de progreso

Código del artefacto https://claude.ai/artifact/Dj6ocnWYdrGEZc1XNHdzW5 (mapa conceptual de la progresión del juego).

- `index.html`: la página (tablero que se arrastra y se acerca, fichas al pasar el ratón, cajón de Objetos y Pendientes).
  Las posiciones de los nodos se guardan en la base de datos del artefacto (colección `layout`).
- `data.json`: todo el contenido. Sale de Notion (Greedit › Progreso: páginas de cada fase, base de datos Objetos y
  ❓ Preguntas y contradicciones). Si Notion cambia, se cambia aquí y se vuelve a publicar en la misma URL.
  - `items`: un objeto por fila de la base de datos Objetos (`pn`/`pp` = % normal / % en la versión + del boss).
  - `maps`: `mundo` (las fases) y una entrada por fase con `nodes` (x, y = centro) y `edges`
    (`main` camino, `side` relación, `loot` suelta, `craft` se craftea, `need` hace falta).
  - `s`: `ok` decidido, `prov` provisional, `todo` por diseñar; `game: true` = ya está en el juego.
- `img/`: iconos de las armas (copias de `assets/ui/icons/`) y capturas del juego.

`.gdignore` hace que Godot no importe esta carpeta.
