#!/bin/bash
echo "========================================================="
echo "  ISMALINUX OS BUILDER (Android 15 / 16 / 17 Universal)  "
echo "========================================================="

if [ -z "$1" ]; then
    echo "Usage: ./build_ismalinux_os.sh <path_to_gsi_image.img>"
    exit 1
fi

INPUT_IMG="$1"
OUTPUT_IMG="output/IsmallinuxOS-17.0-ServerProt.img"

mkdir -p mount output erofs_tmp

echo "[1/5] Checking image format (Sparse vs Raw)..."
if file "$INPUT_IMG" | grep -q "Android sparse image"; then
    echo "Converting Android sparse image to raw..."
    simg2img "$INPUT_IMG" "$OUTPUT_IMG"
else
    cp "$INPUT_IMG" "$OUTPUT_IMG"
fi

echo "[2/5] Checking filesystem type..."
FS_TYPE=$(blkid -o value -s TYPE "$OUTPUT_IMG")
echo "Detected filesystem: $FS_TYPE"

if [ "$FS_TYPE" == "erofs" ]; then
    echo "Converting read-only EROFS (Android 17) to read-write EXT4..."
    sudo mount -t erofs -o loop "$OUTPUT_IMG" mount
    sudo cp -a mount/. erofs_tmp/
    sudo umount mount
    rm -f "$OUTPUT_IMG"
    dd if=/dev/zero of="$OUTPUT_IMG" bs=1M count=4800
    mkfs.ext4 -F "$OUTPUT_IMG"
    sudo mount -o loop,rw "$OUTPUT_IMG" mount
    sudo cp -a erofs_tmp/. mount/
    sudo rm -rf erofs_tmp
else
    e2fsck -f -y "$OUTPUT_IMG"
    resize2fs "$OUTPUT_IMG" 4800M
    sudo mount -o loop,rw "$OUTPUT_IMG" mount
fi

echo "[3/5] Injecting Ismallinux Boot Animation & ServerProt..."
if [ -d "mount/system/media" ]; then
    sudo cp ~/Downloads/bootanimation.zip mount/system/media/bootanimation.zip
    sudo chmod 644 mount/system/media/bootanimation.zip
fi
if [ -d "mount/system/product/media" ]; then
    sudo cp ~/Downloads/bootanimation.zip mount/system/product/media/bootanimation.zip
    sudo chmod 644 mount/system/product/media/bootanimation.zip
fi

if [ -f "mount/system/build.prop" ]; then
    sudo sed -i 's/ro.build.display.id=.*/ro.build.display.id=Ismallinux OS 17.0 - ServerProt/g' mount/system/build.prop
fi

sudo bash -c 'cat << HOSTS >> mount/system/etc/hosts

# ServerProt Security Shield
0.0.0.0 doubleclick.net
0.0.0.0 googleadservices.com
0.0.0.0 googlesyndication.com
HOSTS'

echo "[4/5] Unmounting and shrinking final OS image..."
sudo umount mount
e2fsck -f -y "$OUTPUT_IMG"
resize2fs -M "$OUTPUT_IMG"

echo "[5/5] SUCCESS! Built: $OUTPUT_IMG"
