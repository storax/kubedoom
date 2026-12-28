# 0.7.0
* New image ghcr.io/gregbarasch/kubedoom:0.7.0
* Update kubernetes to 1.37.4
* Update to Debian 13 and Go 1.27
* Get the shareware game file from Debian, since the old download is gone
* Fix a crash when a sound plays with newer versions of SDL
* Only build for amd64

# 0.6.0
* New image ghcr.io/storax/kubedoom:0.6.0
* Latest image available as ghcr.io/storax/kubedoom:latest.
* Add support for building on different architectures.
* Update kubernetes to 1.23.2
* Update to Ubuntu 21.10
* Github Actions for building the image.
* VNC password can be configured during build via the `VNCPASSWORD` build argument.

# 0.5.0

* New image storaxdev/kubedoom:1.0.0
* New default VNC password is `idbehold`. 
* Update kubernetes to 1.19.1
* Update to Ubuntu 20.10

# 0.4.0

* New image storadev/kubedoom:0.4.0
* New `-mode` flag to switch between killing pods or namespaces.
* Update kubernetes to 1.18.2

# 0.3.0

* New image storadev/kubedoom:0.3.0
* Update kubernetes to 1.18.1

# 0.2.0

* New image storadev/kubedoom:0.2.0
* Update kubernetes to 1.17.3

# 0.1.0

* Initial release
