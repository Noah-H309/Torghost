echo "Torghost installer v4.0"
echo "Installing prerequisites "
sudo apt-get install tor iptables python3-pip python3-dev python3-stem python3-requests python3-packaging cython3 -y
echo "Installing dependencies "
sudo pip3 install -r requirements.txt || pip3 install --break-system-packages -r requirements.txt
mkdir build
cd build
cython3 ../torghost.py --embed -o torghost.c --verbose
if [ $? -eq 0 ]; then
    echo [SUCCESS] Generated C code
else
    echo [ERROR] Build failed. Unable to generate C code using cython3
    exit 1
fi
gcc -Os $(python3-config --embed --cflags) -o torghost torghost.c \
    $(python3-config --embed --ldflags) -lpthread -lm -lutil -ldl
if [ $? -eq 0 ]; then
    echo [SUCCESS] Compiled to static binay 
else
    echo [ERROR] Build failed
    exit 1
fi
sudo cp -r torghost /usr/bin/ --remove-destination
if [ $? -eq 0 ]; then
    echo [SUCCESS] Copied binary to /usr/bin 
else
    echo [ERROR] Unable to copy
    exit 1
fi
