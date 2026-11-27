"""Génère les icônes de Briquothèque (Android et Windows).

Usage : python3 tool/make_icons.py   (depuis la racine du dépôt, Pillow requis)
"""
from pathlib import Path

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
RED = (184, 54, 30)
RED_DARK = (140, 36, 18)
CREAM = (255, 244, 224)
SHADOW = (225, 205, 175)


def brick(draw: ImageDraw.ImageDraw, size: int, scale: float, color=CREAM, shade=SHADOW):
    """Brique vue de face, avec deux tenons, centrée, occupant `scale` de la taille."""
    w = size * scale
    h = w * 0.62
    cx, cy = size / 2, size / 2 + w * 0.08
    x0, y0, x1, y1 = cx - w / 2, cy - h / 2, cx + w / 2, cy + h / 2
    r = w * 0.07
    # Tenons.
    stud_w, stud_h = w * 0.24, w * 0.13
    for sx in (x0 + w * 0.16, x1 - w * 0.16 - stud_w):
        draw.rounded_rectangle(
            [sx, y0 - stud_h, sx + stud_w, y0 + r], radius=w * 0.035, fill=color
        )
    # Corps.
    draw.rounded_rectangle([x0, y0, x1, y1], radius=r, fill=color)
    # Ombre basse, pour le relief.
    draw.rounded_rectangle([x0, y1 - h * 0.18, x1, y1], radius=r, fill=shade)
    draw.rectangle([x0, y1 - h * 0.18, x1, y1 - h * 0.18 + r], fill=color)


def full_icon(size: int) -> Image.Image:
    big = size * 4
    img = Image.new('RGBA', (big, big), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    # Fond rouge brique, légèrement plus sombre vers le bas.
    for y in range(big):
        t = y / big
        color = tuple(round(RED[i] * (1 - t * 0.25) + RED_DARK[i] * t * 0.25) for i in range(3))
        d.line([(0, y), (big, y)], fill=color)
    mask = Image.new('L', (big, big), 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, big - 1, big - 1], radius=big * 0.22, fill=255)
    img.putalpha(mask)
    d = ImageDraw.Draw(img)
    brick(d, big, 0.64)
    return img.resize((size, size), Image.LANCZOS)


def foreground(size: int, color=CREAM, shade=SHADOW) -> Image.Image:
    """Calque avant d'une icône adaptative Android (zone utile : 66/108)."""
    big = size * 4
    img = Image.new('RGBA', (big, big), (0, 0, 0, 0))
    brick(ImageDraw.Draw(img), big, 0.50, color, shade)
    return img.resize((size, size), Image.LANCZOS)


def main():
    res = ROOT / 'android/app/src/main/res'
    legacy = {'mdpi': 48, 'hdpi': 72, 'xhdpi': 96, 'xxhdpi': 144, 'xxxhdpi': 192}
    for density, px in legacy.items():
        folder = res / f'mipmap-{density}'
        folder.mkdir(parents=True, exist_ok=True)
        full_icon(px).save(folder / 'ic_launcher.png')
        fg = round(px * 108 / 48)
        foreground(fg).save(folder / 'ic_launcher_foreground.png')
        foreground(fg, (255, 255, 255), (255, 255, 255)).save(
            folder / 'ic_launcher_monochrome.png'
        )
    anydpi = res / 'mipmap-anydpi-v26'
    anydpi.mkdir(parents=True, exist_ok=True)
    (anydpi / 'ic_launcher.xml').write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
        '    <background android:drawable="@color/ic_launcher_background"/>\n'
        '    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>\n'
        '    <monochrome android:drawable="@mipmap/ic_launcher_monochrome"/>\n'
        '</adaptive-icon>\n',
        encoding='utf-8',
    )
    (res / 'values' / 'colors.xml').write_text(
        '<?xml version="1.0" encoding="utf-8"?>\n'
        '<resources>\n'
        '    <color name="ic_launcher_background">#B8361E</color>\n'
        '</resources>\n',
        encoding='utf-8',
    )
    ico = ROOT / 'windows/runner/resources/app_icon.ico'
    sizes = [16, 24, 32, 48, 64, 128, 256]
    full_icon(256).save(ico, sizes=[(s, s) for s in sizes])
    full_icon(512).save(ROOT / 'tool/icone-512.png')
    print('Icônes générées.')


if __name__ == '__main__':
    main()
