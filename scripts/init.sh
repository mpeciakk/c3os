rm -rf build/
mkdir -p build/
git clone https://github.com/limine-bootloader/limine.git --branch=v9.x-binary --depth=1 build/limine
make -C build/limine