"""Gera os ícones das cartas pelo mesmo fluxo do MCP Flux (ComfyUI local)."""
import asyncio
import json
import sys
from pathlib import Path

import numpy as np
from PIL import Image

sys.path.insert(0, r"C:\Users\jucia\Downloads\mcp_generate_img")
import server

ROOT = Path(r"C:\Users\jucia\Documents\projects-local\loom")
MANIFEST = ROOT / ".godot" / "icon_cards.json"
OUT = ROOT / "art" / "cards"
LOG = ROOT / ".godot" / "gen_card_art.log"


class Ctx:
    async def report_progress(self, *args, **kwargs):
        return None


def log(message):
    print(message, flush=True)
    with LOG.open("a", encoding="utf-8") as handle:
        handle.write(message + "\n")


def key_green(img):
    arr = np.asarray(img.convert("RGB")).astype(np.float32)
    red, green, blue = arr[..., 0], arr[..., 1], arr[..., 2]
    dominance = green - np.maximum(red, blue)
    alpha = 1.0 - np.clip((dominance - 18.0) / 50.0, 0.0, 1.0)
    green = np.minimum(green, np.maximum(red, blue) + 4.0)
    out = np.stack([red, green, blue, alpha * 255.0], axis=-1).clip(0, 255).astype(np.uint8)
    return Image.fromarray(out, "RGBA")


def fit(img, size=512, content=440):
    alpha = img.getchannel("A").point(lambda value: 255 if value > 24 else 0)
    box = alpha.getbbox()
    if box is None:
        return img.resize((size, size), Image.LANCZOS)
    art = img.crop(box)
    scale = content / max(art.size)
    art = art.resize(
        (max(1, round(art.width * scale)), max(1, round(art.height * scale))),
        Image.LANCZOS,
    )
    canvas = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    canvas.alpha_composite(art, ((size - art.width) // 2, (size - art.height) // 2))
    return canvas


def path_from_result(result):
    text = result[0] if result else ""
    for line in str(text).splitlines():
        if line.startswith("- ") and line.lower().endswith(".png"):
            return Path(line[2:].strip())
    raise RuntimeError(f"sem arquivo no resultado:\n{text}")


async def one(item, index, total):
    destination = OUT / item["file"]
    if destination.exists() and destination.stat().st_size > 0:
        log(f"pula {index}/{total} {item['file']}")
        return
    prompt = (
        f"{item['prompt']}, soft illustrated game icon, centered, thick friendly rounded shapes, "
        "gentle pastel shading, no text, no letters, no watermark, no border, "
        "isolated on a perfectly flat solid #00FF00 green background"
    )
    log(f"gera {index}/{total} {item['file']}")
    result = await server.run_generation(
        prompt=prompt,
        aspect_ratio="1:1 (Square)",
        megapixels=0.6,
        seed=None,
        steps=12,
        upsampler=False,
        ctx=Ctx(),
    )
    source = path_from_result(result)
    fit(key_green(Image.open(source))).save(destination)
    log(f"ok {item['file']}")


async def main():
    items = json.loads(MANIFEST.read_text(encoding="utf-8"))
    OUT.mkdir(parents=True, exist_ok=True)
    log(server.comfy_status() if False else "inicio")
    status = await server.comfy_status()
    log(status)
    if "inacessível" in status or "ausente" in status:
        raise SystemExit(status)
    for index, item in enumerate(items, start=1):
        await one(item, index, len(items))
    log("fim")


if __name__ == "__main__":
    asyncio.run(main())
