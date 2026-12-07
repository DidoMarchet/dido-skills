"""Una foto finta e pesante, come quelle che arrivano dalla fotocamera: sfumature, forme e un po' di grana."""
import math
import random
import sys

from PIL import Image

out, width, height, seed = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
random.seed(seed)
small = Image.new("RGB", (width // 16, height // 16))
pixels = small.load()
base = [random.randint(90, 200) for _ in range(3)]
for y in range(small.height):
    for x in range(small.width):
        wave = math.sin(x / 7 + random.random() * 0.3) * 40 + math.cos(y / 5) * 30
        pixels[x, y] = tuple(max(0, min(255, int(c + wave + random.randint(-25, 25)))) for c in base)
photo = small.resize((width, height), Image.BICUBIC)
grain = Image.effect_noise((width, height), 18).convert("RGB")
Image.blend(photo, grain, 0.12).save(out, "JPEG", quality=94)
