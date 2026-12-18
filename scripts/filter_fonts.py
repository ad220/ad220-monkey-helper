import sys
import glob
import os
import re
import runpy
from xml.sax.saxutils import escape

config_path = os.path.join(os.getcwd(), "config.py")
if len(sys.argv) > 2: config_path = sys.argv[2]
filter_cfg = runpy.run_path(config_path)["filter_cfg"]


def sort_filter(filter):
    return "".join(sorted(set("".join(filter))))


def extract_word(line:str):
    label = line.split('<')[1].split('>')[1]
    return "".join(label.split("\\n"))


def disp_filter(filter:str, key:str):
    print(key.ljust(12) + ' : "' + sort_filter(filter) + '"')


def filter_file(filename:str, translatable:bool):
    cfg = filter_cfg.copy()
    with open(filename, 'r', encoding="utf-8") as f:
        lines = f.readlines()
        selected_keys = []
        for line in lines:
            if '$$$' in line:
                selected_keys = [cfg[key] for key in cfg if key in line]

            if 'string id' in line and not line.strip().startswith("<!--"):
                if translatable != ('translatable="false"' in line):
                    word = extract_word(line)
                    for filter in selected_keys:
                        filter += word
    
    return {key: sort_filter(cfg[key]) for key in cfg}


def update_fonts_files(rootpath:str, filters:dict):
    for filename in glob.glob(f'{rootpath}/**/fonts.xml', recursive=True):
        with open(filename, 'r', encoding="utf-8") as f:
            content = f.read()

        def update_font(match):
            tag = match.group(0)
            id_match = re.search(r'\bid="([^"]*)"', tag)
            if not id_match or id_match.group(1) not in filters:
                return tag
            value = escape(sort_filter(filters[id_match.group(1)]), {'"': '&quot;'})
            return re.sub(r'\bfilter="[^"]*"', f'filter="{value}"', tag)

        updated = re.sub(r'<font\b[^>]*>', update_font, content)
        with open(filename, 'w', encoding="utf-8") as f:
            f.write(updated)
        print(f"updated {filename}")


def filter_all_files(rootpath:str):
    files = glob.glob(f'{rootpath}/**/strings.xml', recursive=True)

    not_translatable = filter_file(files[0], False)
    global_filter = not_translatable.copy()
    for f in files:
        print(f)
        filter = filter_file(f, True)
        for key in filter:
            global_filter[key] += filter[key]
            disp_filter(filter[key] + not_translatable[key], key)
        print()

    print("global")
    for key in global_filter: disp_filter(global_filter[key], key)

    update_fonts_files(rootpath, global_filter)


if __name__ == '__main__':
    filter_all_files(sys.argv[1])