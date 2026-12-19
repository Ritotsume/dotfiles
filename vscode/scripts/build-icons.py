"""Generate the Orbita Icons file icon theme for VS Code.

Labels are converted to SVG paths (DejaVu Sans Condensed Bold) so the icons
do not depend on fonts installed on the machine.
"""
import json, os, sys
from fontTools.ttLib import TTFont
from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.pens.transformPen import TransformPen
from fontTools.pens.boundsPen import BoundsPen

OUT = sys.argv[1] if len(sys.argv) > 1 else 'icons-theme'  # run from vscode/orbita-theme
os.makedirs(f'{OUT}/icons', exist_ok=True)

C = dict(bg='#0c0d10', bg_hl='#16181d', border='#23272f', fg='#d6dae2', fg_dim='#9aa1ad',
         comment='#666e7c', gutter='#3a3f4a', punct='#7c8494', cyan='#38d6ff', violet='#a78bfa',
         teal='#2ee6c5', mint='#86e5a8', magenta='#f472d0', orange='#ffa264', prop='#9cc4ff',
         amber='#c99a2e', amber_hi='#e6bc4f', red='#ff4f6d')

font = TTFont('/usr/share/fonts/truetype/dejavu/DejaVuSansCondensed-Bold.ttf')
gs = font.getGlyphSet(); cmap = font.getBestCmap(); upm = font['head'].unitsPerEm

def text_path(txt, cx, baseline, size, max_w):
    """Centered text as one SVG path, shrunk horizontally if wider than max_w."""
    scale = size / upm
    adv = sum(gs[cmap[ord(ch)]].width for ch in txt) * scale
    sx = min(1.0, max_w / adv) * scale
    x0 = cx - adv * (sx / scale) / 2
    pen = SVGPathPen(gs)
    x = 0
    for ch in txt:
        g = gs[cmap[ord(ch)]]
        g.draw(TransformPen(pen, (sx, 0, 0, -scale, x0 + x * sx, baseline)))
        x += g.width
    return pen.getCommands()

def svg(body):
    return f'<svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 16 16">{body}</svg>'

# Page with folded corner; accent line on the left edge in the language color.
PAGE = 'M3.5 1.5h6l3 3v10h-9z'
FOLD = 'M9.5 1.5v3h3'

def file_icon(label, color):
    if not label:
        body = (f'<path d="{PAGE}" fill="{C["bg_hl"]}" stroke="{C["punct"]}" stroke-linejoin="round"/>'
                f'<path d="{FOLD}" fill="none" stroke="{C["punct"]}" stroke-linejoin="round"/>'
                f'<path d="M5.5 8h5M5.5 10.5h5M5.5 13h3" stroke="{C["gutter"]}" stroke-linecap="round"/>')
        return svg(body)
    d = text_path(label, 8, 13.35, 6.9 if len(label) <= 2 else 5.9, 10.6)
    body = (f'<path d="{PAGE}" fill="{C["bg_hl"]}" stroke="{color}" stroke-opacity=".55" stroke-linejoin="round"/>'
            f'<path d="{FOLD}" fill="none" stroke="{color}" stroke-opacity=".55" stroke-linejoin="round"/>'
            f'<rect x="1.2" y="8" width="13.6" height="6.6" rx="1.4" fill="{C["bg"]}" stroke="{color}" stroke-width=".9"/>'
            f'<path d="{d}" fill="{color}"/>')
    return svg(body)

def folder_icon(color, open_, dim=False):
    op = ' opacity=".55"' if dim else ''
    back = 'M1.5 3.5a1 1 0 0 1 1-1h3.6l1.6 1.6h5.8a1 1 0 0 1 1 1v8.4a1 1 0 0 1-1 1h-11a1 1 0 0 1-1-1z'
    if open_:
        front = 'M3.2 7h11.6a.6.6 0 0 1 .58.75l-1.5 5.9a1 1 0 0 1-.97.85H2.2a.6.6 0 0 1-.58-.75l1.6-6a1 1 0 0 1 .97-.75z'
        body = (f'<g{op}><path d="{back}" fill="{C["amber"]}"/>'
                f'<path d="{front}" fill="{C["amber_hi"]}"/></g>')
    else:
        body = (f'<g{op}><path d="{back}" fill="{color}"/>'
                f'<path d="M1.5 6.2h13" stroke="{C["amber_hi"]}" stroke-opacity=".7"/></g>')
    return svg(body)

def root_icon(open_):
    # Folder with a cyan orbit ring: the workspace root.
    base = folder_icon(C['amber_hi'] if open_ else C['amber'], open_)[:-6]
    ring = f'<circle cx="12" cy="4" r="2.6" fill="{C["bg"]}" stroke="{C["cyan"]}" stroke-width="1.2"/><circle cx="12" cy="4" r=".9" fill="{C["cyan"]}"/>'
    return base + ring + '</svg>'

# id: (label, color, extensions, filenames, languageIds)
FILES = {
    'php':      ('PHP', C['violet'], ['php', 'phtml'], [], ['php']),
    'twig':     ('TW',  C['mint'], ['twig'], [], ['twig']),
    'js':       ('JS',  C['amber_hi'], ['js', 'mjs', 'cjs'], [], ['javascript']),
    'jsx':      ('JSX', C['cyan'], ['jsx'], [], ['javascriptreact']),
    'ts':       ('TS',  C['prop'], ['ts', 'mts', 'cts'], [], ['typescript']),
    'tsx':      ('TSX', C['cyan'], ['tsx'], [], ['typescriptreact']),
    'dts':      ('DTS', C['comment'], ['d.ts'], [], []),
    'json':     ('{ }', C['amber'], ['json', 'jsonc', 'json5'], [], ['json', 'jsonc']),
    'html':     ('<>',  C['orange'], ['html', 'htm'], [], ['html']),
    'xml':      ('XML', C['orange'], ['xml', 'xsd', 'xsl', 'dist'], [], ['xml']),
    'css':      ('CSS', C['prop'], ['css'], [], ['css']),
    'scss':     ('SCS', C['magenta'], ['scss', 'sass', 'less'], [], ['scss', 'sass', 'less']),
    'md':       ('MD',  C['fg_dim'], ['md', 'mdx'], [], ['markdown']),
    'yaml':     ('YML', C['teal'], ['yml', 'yaml'], [], ['yaml']),
    'toml':     ('TML', C['punct'], ['toml', 'ini', 'cfg', 'conf'], [], ['toml', 'ini']),
    'sh':       ('SH',  C['mint'], ['sh', 'bash', 'zsh', 'fish'], ['zshrc', '.zshrc', '.bashrc', 'zshenv', '.zshenv', 'install'], ['shellscript']),
    'py':       ('PY',  C['prop'], ['py', 'pyi'], [], ['python']),
    'lua':      ('LUA', C['cyan'], ['lua'], [], ['lua']),
    'rs':       ('RS',  C['orange'], ['rs'], [], ['rust']),
    'go':       ('GO',  C['cyan'], ['go'], [], ['go']),
    'sql':      ('SQL', C['teal'], ['sql'], [], ['sql']),
    'vue':      ('VUE', C['mint'], ['vue'], [], ['vue']),
    'env':      ('ENV', C['amber_hi'], ['env'], ['.env', '.env.local', '.env.dev', '.env.test', '.env.prod', '.env.example', '.env.dist'], ['dotenv']),
    'git':      ('GIT', C['orange'], [], ['.gitignore', '.gitattributes', '.gitmodules', '.gitkeep', 'gitconfig', 'gitignore_global', '.gitconfig'], ['ignore', 'git-commit', 'git-rebase']),
    'docker':   ('DKR', C['cyan'], ['dockerfile'], ['Dockerfile', 'docker-compose.yml', 'docker-compose.yaml', 'compose.yml', 'compose.yaml', 'compose.override.yml', '.dockerignore'], ['dockerfile', 'dockercompose']),
    'lock':     ('LCK', C['comment'], ['lock'], ['package-lock.json', 'composer.lock', 'yarn.lock', 'pnpm-lock.yaml', 'Cargo.lock', 'lazy-lock.json'], []),
    'composer': ('CMP', C['violet'], [], ['composer.json'], []),
    'npm':      ('NPM', C['red'], [], ['package.json', '.npmrc', '.nvmrc'], []),
    'image':    ('IMG', C['magenta'], ['png', 'jpg', 'jpeg', 'gif', 'webp', 'avif', 'ico', 'bmp'], [], []),
    'svg':      ('SVG', C['orange'], ['svg'], [], []),
    'txt':      ('TXT', C['fg_dim'], ['txt', 'log'], [], ['plaintext', 'log']),
    'license':  ('LIC', C['amber_hi'], [], ['LICENSE', 'LICENSE.md', 'LICENSE.txt', 'COPYING'], []),
    'make':     ('MK',  C['orange'], ['mk'], ['Makefile', 'makefile', 'justfile', 'Justfile'], ['makefile']),
    'test':     ('TST', C['mint'], ['test.ts', 'test.js', 'spec.ts', 'spec.js', 'test.tsx', 'spec.tsx'], ['phpunit.xml', 'phpunit.xml.dist', 'phpunit.unit.xml.dist', 'phpunit.functional.xml.dist'], []),
    'vim':      ('VIM', C['mint'], ['vim'], ['.vimrc'], ['vim']),
    'pdf':      ('PDF', C['red'], ['pdf'], [], []),
    'zip':      ('ZIP', C['amber'], ['zip', 'tar', 'gz', 'xz', 'zst', '7z', 'rar', 'vsix'], [], []),
    'ron':      ('RON', C['orange'], ['ron'], [], []),
    'kitty':    ('KTY', C['cyan'], [], ['kitty.conf', 'current-theme.conf'], []),
    'tmux':     ('TMX', C['mint'], [], ['tmux.conf', '.tmux.conf'], []),
}
DIM_FOLDERS = ['node_modules', 'vendor', '.git', 'var', 'cache', '.cache', 'dist', 'build', 'out', 'coverage', '.idea', '.vscode-test', 'target', '__pycache__']

defs = {}
theme = {'iconDefinitions': defs, 'fileExtensions': {}, 'fileNames': {}, 'languageIds': {},
                   'folderNames': {}, 'folderNamesExpanded': {}, 'hidesExplorerArrows': False}

def put(name, content):
    open(f'{OUT}/icons/{name}.svg', 'w').write(content)
    defs[f'_{name}'] = {'iconPath': f'./icons/{name}.svg'}
    return f'_{name}'

theme['file'] = put('file', file_icon('', None))
theme['folder'] = put('folder', folder_icon(C['amber'], False))
theme['folderExpanded'] = put('folder-open', folder_icon(C['amber'], True))
theme['rootFolder'] = put('root', root_icon(False))
theme['rootFolderExpanded'] = put('root-open', root_icon(True))
dim, dim_open = put('folder-dim', folder_icon(C['amber'], False, True)), put('folder-dim-open', folder_icon(C['amber'], True, True))
for n in DIM_FOLDERS:
    theme['folderNames'][n] = dim; theme['folderNamesExpanded'][n] = dim_open
for key, (label, color, exts, names, langs) in FILES.items():
    i = put(f'file-{key}', file_icon(label, color))
    for e in exts: theme['fileExtensions'][e] = i
    for n in names: theme['fileNames'][n] = i
    for l in langs: theme['languageIds'][l] = i
json.dump(theme, open(f'{OUT}/orbita-icon-theme.json', 'w'), indent=2)
print(len(defs), 'icons')
