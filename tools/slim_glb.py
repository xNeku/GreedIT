"""Aligera un .glb para el juego: quita las texturas que world_lit no usa y reduce la de color.

El material del juego (assets/materials/world_lit.gdshader, lo pone pixel_look_import.gd) solo lee el color y su
textura: el relieve (normal), el brillo (metallicRoughness), la oclusión y la emisión sobran. Los packs suelen traer
texturas de 2048 px que a 60 px de alto en pantalla no se ven, así que la de color se reduce (`--size`).

Uso:  python3 tools/slim_glb.py ENTRADA.glb SALIDA.glb [--size 512]
Se puede volver a ejecutar sobre el original cuando quieras otro tamaño (no toca la malla ni el esqueleto).
"""
import argparse
import io
import json
import struct

from PIL import Image


def read_glb(path):
    data = open(path, "rb").read()
    magic, _version, _length = struct.unpack_from("<III", data, 0)
    assert magic == 0x46546C67, "no es un .glb"
    offset, gltf, binary = 12, None, b""
    while offset < len(data):
        size, kind = struct.unpack_from("<II", data, offset)
        chunk = data[offset + 8: offset + 8 + size]
        if kind == 0x4E4F534A:
            gltf = json.loads(chunk)
        elif kind == 0x004E4942:
            binary = chunk
        offset += 8 + size
    return gltf, binary


def write_glb(path, gltf, binary):
    text = json.dumps(gltf, separators=(",", ":")).encode()
    text += b" " * (-len(text) % 4)
    binary += b"\0" * (-len(binary) % 4)
    total = 12 + 8 + len(text) + 8 + len(binary)
    with open(path, "wb") as f:
        f.write(struct.pack("<III", 0x46546C67, 2, total))
        f.write(struct.pack("<II", len(text), 0x4E4F534A) + text)
        f.write(struct.pack("<II", len(binary), 0x004E4942) + binary)


def slim(gltf, binary, size):
    textures = gltf.get("textures", [])
    # 1) Los materiales solo se quedan con el color.
    keep_textures = set()
    for material in gltf.get("materials", []):
        for key in ("normalTexture", "occlusionTexture", "emissiveTexture"):
            material.pop(key, None)
        pbr = material.get("pbrMetallicRoughness", {})
        pbr.pop("metallicRoughnessTexture", None)
        if "baseColorTexture" in pbr:
            keep_textures.add(pbr["baseColorTexture"]["index"])
    keep_images = {textures[t]["source"] for t in keep_textures}

    # 2) Texturas e imágenes que quedan, renumeradas.
    tex_map, new_textures = {}, []
    for t in sorted(keep_textures):
        tex_map[t] = len(new_textures)
        new_textures.append(textures[t])
    img_map, new_images = {}, []
    for i in sorted(keep_images):
        img_map[i] = len(new_images)
        new_images.append(gltf["images"][i])
    for texture in new_textures:
        texture["source"] = img_map[texture["source"]]
    for material in gltf.get("materials", []):
        pbr = material.get("pbrMetallicRoughness", {})
        if "baseColorTexture" in pbr:
            pbr["baseColorTexture"]["index"] = tex_map[pbr["baseColorTexture"]["index"]]

    # 3) Datos de cada imagen: reducida y en PNG.
    image_views = {img["bufferView"]: img for img in gltf.get("images", []) if "bufferView" in img}
    new_bytes = {}
    for img in new_images:
        view = gltf["bufferViews"][img["bufferView"]]
        raw = binary[view.get("byteOffset", 0): view.get("byteOffset", 0) + view["byteLength"]]
        picture = Image.open(io.BytesIO(raw))
        picture = picture.convert("RGBA" if "A" in picture.getbands() else "RGB")
        if max(picture.size) > size:
            scale = size / max(picture.size)
            picture = picture.resize((max(1, round(picture.width * scale)), max(1, round(picture.height * scale))),
                                     Image.LANCZOS)
        out = io.BytesIO()
        picture.save(out, "PNG", optimize=True)
        new_bytes[img["bufferView"]] = out.getvalue()
        img["mimeType"] = "image/png"

    # 4) Se rehace el buffer: las vistas de imágenes quitadas desaparecen.
    view_map, new_views, out = {}, [], bytearray()
    for index, view in enumerate(gltf["bufferViews"]):
        if index in image_views and index not in new_bytes:
            continue
        chunk = new_bytes.get(index)
        if chunk is None:
            start = view.get("byteOffset", 0)
            chunk = binary[start: start + view["byteLength"]]
        out += b"\0" * (-len(out) % 4)
        view = dict(view)
        view["byteOffset"] = len(out)
        view["byteLength"] = len(chunk)
        out += chunk
        view_map[index] = len(new_views)
        new_views.append(view)
    for accessor in gltf.get("accessors", []):
        if "bufferView" in accessor:
            accessor["bufferView"] = view_map[accessor["bufferView"]]
        sparse = accessor.get("sparse")
        if sparse:
            sparse["indices"]["bufferView"] = view_map[sparse["indices"]["bufferView"]]
            sparse["values"]["bufferView"] = view_map[sparse["values"]["bufferView"]]
    for img in new_images:
        img["bufferView"] = view_map[img["bufferView"]]
    gltf["bufferViews"] = new_views
    gltf["textures"] = new_textures
    gltf["images"] = new_images
    if not new_textures:
        gltf.pop("textures")
        gltf.pop("images")
    gltf["buffers"] = [{"byteLength": len(out)}]
    return gltf, bytes(out)


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("source")
    parser.add_argument("target")
    parser.add_argument("--size", type=int, default=512, help="lado máximo de la textura de color (px)")
    args = parser.parse_args()
    gltf, binary = read_glb(args.source)
    gltf, binary = slim(gltf, binary, args.size)
    write_glb(args.target, gltf, binary)
    print("%s: %.1f MB" % (args.target, (len(binary) + 4096) / 1e6))


if __name__ == "__main__":
    main()
