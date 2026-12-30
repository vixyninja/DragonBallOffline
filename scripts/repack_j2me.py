import argparse
import os
import zipfile


def main():
    repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    parser = argparse.ArgumentParser(description="Package preverified J2ME classes and assets into JAR + JAD.")
    parser.add_argument("--classes-dir", required=True, help="Preverified classes directory.")
    parser.add_argument("--base-apk", required=True, help="Path to Ngoc Rong Offline APK (source of J2ME assets).")
    parser.add_argument("--out-jar", required=True, help="Output JAR path.")
    parser.add_argument("--out-jad", required=True, help="Output JAD path.")
    parser.add_argument("--include-x3", action="store_true", help="Include x3 high-res assets (~120 MB extra).")
    args = parser.parse_args()

    overlay_dir = os.path.join(repo_root, "apk_overlay")
    keep_prefixes = ["x1/", "img_by_name/", "map/", "mymap/", "myfont/", "music/", "sound/", "update_data/"]
    if args.include_x3:
        keep_prefixes.append("x3/")
    keep_prefixes_tuple = tuple(keep_prefixes)
    keep_exact = {"icon.png", "info", "info.txt", "multiscale-optional.txt"}

    overlays = {}
    if os.path.isdir(overlay_dir):
        for root, _, files in os.walk(overlay_dir):
            for fname in sorted(files):
                full_path = os.path.join(root, fname)
                rel_path = os.path.relpath(full_path, overlay_dir).replace(os.sep, "/")
                if not args.include_x3 and rel_path.startswith("x3/"):
                    continue
                with open(full_path, "rb") as f:
                    overlays[rel_path] = f.read()

    out_dir = os.path.dirname(os.path.abspath(args.out_jar))
    if out_dir:
        os.makedirs(out_dir, exist_ok=True)

    manifest = (
        "Manifest-Version: 1.0\r\n"
        "MIDlet-Name: Ngoc Rong Offline\r\n"
        "MIDlet-Version: 1.1.0\r\n"
        "MIDlet-Vendor: Yanii\r\n"
        "MIDlet-1: DragonBoy,/icon.png,main.GameMidlet\r\n"
        "MicroEdition-Profile: MIDP-2.0\r\n"
        "MicroEdition-Configuration: CLDC-1.1\r\n"
    )

    class_count = 0
    asset_count = 0
    written_assets = set()

    with zipfile.ZipFile(args.out_jar, "w", zipfile.ZIP_DEFLATED) as zout:
        zout.writestr("META-INF/MANIFEST.MF", manifest.encode("utf-8"))

        for root, _, files in os.walk(args.classes_dir):
            for fname in sorted(files):
                if not fname.endswith(".class"):
                    continue
                full_path = os.path.join(root, fname)
                rel_path = os.path.relpath(full_path, args.classes_dir).replace(os.sep, "/")
                zout.write(full_path, rel_path)
                class_count += 1

        with zipfile.ZipFile(args.base_apk, "r") as zapk:
            for item in zapk.infolist():
                name = item.filename
                if name.endswith("/"):
                    continue
                if name in keep_exact or name.startswith(keep_prefixes_tuple):
                    data = overlays[name] if name in overlays else zapk.read(name)
                    zout.writestr(name, data)
                    written_assets.add(name)
                    asset_count += 1

        for name, data in sorted(overlays.items()):
            if name not in written_assets:
                zout.writestr(name, data)
                asset_count += 1

    jar_size = os.path.getsize(args.out_jar)
    jar_name = os.path.basename(args.out_jar)
    jad = (
        "MIDlet-Name: Ngoc Rong Offline\r\n"
        "MIDlet-Version: 1.1.0\r\n"
        "MIDlet-Vendor: Yanii\r\n"
        "MIDlet-1: DragonBoy,/icon.png,main.GameMidlet\r\n"
        f"MIDlet-Jar-URL: {jar_name}\r\n"
        f"MIDlet-Jar-Size: {jar_size}\r\n"
        "MicroEdition-Profile: MIDP-2.0\r\n"
        "MicroEdition-Configuration: CLDC-1.1\r\n"
    )
    with open(args.out_jad, "wb") as f:
        f.write(jad.encode("utf-8"))

    print(f"Packaged {args.out_jar} ({jar_size} bytes, {class_count} classes, {asset_count} assets) + {args.out_jad}")


if __name__ == "__main__":
    main()
