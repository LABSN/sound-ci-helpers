#!/bin/bash

set -xeo pipefail

packages="pulseaudio libportaudio2 dbus-x11 libasound-dev"
# The mirrors that GitHub's runners use, such as azure.archive.ubuntu.com, are very
# slow at times. The second try keeps what the first one got, and leaves them out.
fetch() {
    sudo timeout -k 10 "$1" sh -c 'apt-get update && apt-get install -y --download-only "$@"' sh $packages
}
fetch 120 || { sudo sed -i '/\.archive\.ubuntu\.com/d' /etc/apt/apt-mirrors.txt || true; fetch 300; }
sudo apt-get install -y $packages
systemctl --user restart pulseaudio.service
systemctl --user restart pulseaudio.socket
pactl list
