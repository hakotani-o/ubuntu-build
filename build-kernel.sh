#!/bin/bash

set -eE
trap 'echo Error: in $0 on line $LINENO' ERR

if [ $# -ne 1 ]; then
	echo "$0 linux_dir"
	exit 1
fi

# ディスクイメージを作成するために必要なツールをインストール
sudo apt-get update && sudo apt-get -y install  build-essential gcc-aarch64-linux-gnu bison \
qemu-user-binfmt qemu-system-arm qemu-efi-aarch64 binfmt-support \
debootstrap flex libssl-dev bc rsync kmod cpio xz-utils fakeroot parted \
udev dosfstools uuid-runtime git-lfs device-tree-compiler python3 \
python-is-python3 fdisk bc debhelper python3-pyelftools python3-setuptools \
python3-pkg-resources swig libfdt-dev libpython3-dev gawk \
git fakeroot build-essential ncurses-dev xz-utils libssl-dev bc flex \
libelf-dev bison libgnutls28-dev libdw-dev wget

linux_dir=$1

rm -rf $linux_dir && mkdir $linux_dir
mem_size=`free --giga|grep Mem|awk '{print $2}'`
if [ $mem_size -gt 8 ]; then
	sudo mount -t tmpfs -o size=8G tmpfs $linux_dir
fi

sudo chown $USER:$USER $linux_dir
cd $linux_dir
git clone --depth 1 https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git -b linux-7.4.y

mkdir minimyth2 && cd minimyth2 && cp ../../hym8563.patch . && cp ../../??.txt .

cd ..

cd linux

# minimyth2 patch
for i in ../minimyth2/*.patch
do
        echo $i
        patch -p1 < $i
done

wget https://raw.githubusercontent.com/archlinuxarm/PKGBUILDs/refs/heads/master/core/linux-aarch64/config

cp ../../ai-config.sh .
/bin/bash ./ai-config.sh

# dont delete CONFIG_DRM_TI_SN65DSI86
#sed -i '/^CONFIG_DRM_TI_SN65DSI86/d' config

./scripts/kconfig/merge_config.sh -m config ../../my-add.txt

./scripts/config --set-val DEBUG_INFO_NONE y
./scripts/config --disable DEBUG_INFO_DWARF_TOOLCHAIN_DEFAULT
./scripts/config --disable DEBUG_INFO_DWARF4
./scripts/config --disable DEBUG_INFO_DWARF5

make olddefconfig
 sed -i 's/CONFIG_LOCALVERSION="-ARCH"/CONFIG_LOCALVERSION=""/' .config
 
#export KCFLAGS="-march=armv8-a+crypto+crc -mtune=cortex-a76.cortex-a55"
export KCFLAGS=" -O2 -mcpu=cortex-a76.cortex-a55+crypto+dotprod+nosve -fno-plt "
fakeroot make -j$(nproc) LOCALVERSION="-rockchip" deb-pkg
tmp_var=$(make LOCALVERSION="-rockchip" -s kernelrelease)
echo "tmp_var=$tmp_var" > ../../tmp_var.txt

# Exit trap is no longer needed
trap '' EXIT
cd ..
cp *.deb ..
cd ..
echo "DISK usage"
df $1
if [ $mem_size -gt 4 ]; then
	sudo umount $linux_dir
	sleep 2
fi
exit 0
