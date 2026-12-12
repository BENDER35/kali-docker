# Mirror Status
- GitHub: https://github.com/BENDER35/kali-docker
- GitLab: https://gitlab.com/BENDER_5000/kali-docker

This project is mirrored between GitHub and GitLab for backup and accessibility.


This Kali Linux Docker image provides a minimal base install of the latest
version of the Kali Linux Rolling Distribution. There are no tools added
to this image, so you will need to install them yourself. 

For details about Kali Linux metapackages, check
<https://www.kali.org/blog/kali-linux-metapackages/>.

# Weekly updates

Docker images are updated weekly and pushed to the Docker Hub at
<https://hub.docker.com/u/kalilinux>.

You can run those images with either Docker or Podman, at your convenience:

```
# Podman
podman run --rm -it kali-rolling
# Docker
docker run --rm -it kalilinux/kali-rolling
```

For more documentation, refer to:
* <https://www.kali.org/docs/containers/using-kali-podman-images/>
* <https://www.kali.org/docs/containers/using-kali-docker-images/>

# How to build those images

The easiest is probably to build via the GitLab infrastructure. All it takes is
to fork the GitLab repository, and let the CI/CD build it for you. Images are
rebuilt every time a commit is pushed, and can be found in the GitLab Registry
that is associated with your fork.

For those who prefer to build locally, there is the script `build.sh`.  A good
starting point is `./build.sh -h`.


## Uso en Windows

- **WSL2 (recomendado):** `wsl --install`, después abre Ubuntu y ejecuta los scripts `.sh` como en Linux.
- **PowerShell nativo:** los scripts de espejo tienen versión `.ps1` en `scripts/`:

```powershell
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "tu-token-de-github"
.\scripts\mirror-to-github.ps1
```

- Si el script principal solo existe en Bash, ejecútalo desde WSL o Git Bash.


## Uso en Android

- **Termux (recomendado):** instala Termux desde F-Droid y ejecuta `pkg update && pkg install git openssh`; después clona el repositorio con `git clone <url>`.
- **Scripts de espejo para Termux:** están en `scripts/` con el sufijo `.termux.sh`:

```bash
export GITLAB_TOKEN="tu-token-de-gitlab"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="tu-token-de-github"
./scripts/mirror-to-github.termux.sh
```

- Los scripts `.sh` originales también funcionan en Termux. Si alguna herramienta requiere escritorio, usa `proot-distro install ubuntu`.


## Versión Windows (.NET)

El espejo también está implementado en C#/.NET 10 en `dotnet/MirrorNet`:

```powershell
cd dotnet\MirrorNet
dotnet publish -c Release -r win-x64 --self-contained false
$env:GITLAB_TOKEN = "tu-token-de-gitlab"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=gitlab
$env:GH_TOKEN = "tu-token-de-github"
.\bin\Release\net10.0\win-x64\publish\MirrorNet.exe --to=github
```

Los repositorios de destino ya vienen configurados en `mirror.json`; también puedes indicarlos con `--repo=owner/name.git`.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`build-rootfs.sh`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/kali-docker.cmd` / `windows/kali-docker.ps1` | `powershell -ExecutionPolicy Bypass -File windows\kali-docker.ps1 --list` · `windows\kali-docker.cmd` |
| Android (APK) | `android/kali-docker.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/kali-docker.sh` | `bash termux/kali-docker.sh --install` · `bash termux/kali-docker.sh --list` · `bash termux/kali-docker.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/kali-docker · GitLab: https://gitlab.com/BENDER_5000/kali-docker
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
