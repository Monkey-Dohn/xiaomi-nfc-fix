"""把 Magisk 模块目录打包成可直接安装的 zip

Magisk 模块 zip 要求：
  - module.prop 在 zip 的根目录
  - 文件用 / 分隔的 Unix 路径
  - 不要带外层目录名
"""

import zipfile, os, sys


def pack(src_dir, out_zip):
    """src_dir 的内容直接放到 zip 根"""
    src_dir = os.path.abspath(src_dir)
    count = 0
    with zipfile.ZipFile(out_zip, "w", zipfile.ZIP_DEFLATED) as z:
        for root, dirs, files in os.walk(src_dir):
            dirs.sort()
            for f in sorted(files):
                full = os.path.join(root, f)
                arc = os.path.relpath(full, src_dir).replace(os.sep, "/")

                info = zipfile.ZipInfo(arc)
                # Magisk 的 shell 脚本必须带可执行位，否则不会被执行
                if f.endswith(".sh"):
                    mode = 0o100755
                else:
                    mode = 0o100644
                info.external_attr = mode << 16
                info.compress_type = zipfile.ZIP_DEFLATED

                with open(full, "rb") as fh:
                    z.writestr(info, fh.read())
                count += 1
    print(f"[+] {out_zip}  ({count} files, {os.path.getsize(out_zip)} bytes)")


if __name__ == "__main__":
    base = os.path.dirname(os.path.abspath(__file__))
    modules = os.path.join(base, "原始文件", "模块")

    for name in ("nfc_mta_fix", "nfc_repair_watch"):
        src = os.path.join(modules, name)
        out = os.path.join(base, "原始文件", f"{name}.zip")
        if os.path.isdir(src):
            pack(src, out)
        else:
            print(f"[!] missing: {src}")
