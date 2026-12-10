# aat-kiwi-descriptions

Builds image appliances via KIWI-NG. For now, only Debian is supported but I plan to add more distributions.
Images are built for various architectures. I recommend using Docker for building foreign platforms which are not compatible
with the host architecture.

Apart from usual kiwi configurations, there is some configuration mangling (.in files) done via `Makefile`, so I would not recommend
tweaking generated configurations directly. Modify the .in files instead.

## Build

    make <platform> DISTRO=<debian|alpine|pmos> TIER=<workstation|server> [RELEASE=<release>] [COMPRESS=0|1] [LOCALE=<locale>] [TIMEZONE=<timezone>] [KEYTABLE=<keytable>] [USERNAME=<name>] [PASSWORD=<password>] [HOSTNAME=<hostname>]

### With Docker

    make docker-pc-x86_64 DISTRO=debian TIER=workstation

Foreign-arch platforms need QEMU binfmt registered on the host, once:

    docker run --privileged --rm tonistiigi/binfmt --install all

## Output

Output is stored in `build/<platform>_<distro>-<release>-<arch>-<tier>_YYYYMMDDHHmmss.img.xz` by default. You can choose to not compress the image by passing `COMPRESS=0` in the `Makefile` build phase.

## Layout

- `components/<distro>/*.xml`: package lists per distro
- `platforms/*.xml`: per-device settings and packages
- `preferences/`, `repositories/`, `users/`: distro-wide config, package sources, default account
- `includes/profiles.xml`: how platform, distro, and tier combine
- `bsp/`: per-device software tweaks
- `scripts/`: build helpers
- `config.xml.in`, `config.sh.in`, `post_bootstrap.sh.in`, `pre_disk_sync.sh`: image description and chroot scripts
- `docker-compose.yml`, `Dockerfile`: builder container definition

## Help

Take a look especially at `make help`. That will indicate the usage of this repository.

## References

- [KIWI-NG](https://github.com/OSInside/kiwi): image builder
- [Docker](https://www.docker.com/): isolated builds
- [xmllint](http://xmlsoft.org/): XML validation and formatting
- [shellcheck](https://www.shellcheck.net/): shell script linting
- [shfmt](https://github.com/scop/shfmt): shell script formatting
- [QEMU](https://www.qemu.org/): foreign architecture emulation

## License

[LICENSE](LICENSE)
