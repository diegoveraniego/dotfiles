# Doom Emacs para Termux

Este perfil parte de la configuración de escritorio de Diego. Conserva Org,
Org-roam, Magit, Eglot, Python, shell y edición sin Evil. Usa Emacs en la
terminal y deja fuera Vterm, PDF, Treemacs, fuentes y otros elementos gráficos.
El perfil no altera los archivos `init.el`, `config.el` y `packages.el` del PC.

## Instalar en el teléfono

Ejecuta estos comandos **dentro de Termux**:

```sh
pkg install git
mkdir -p ~/.config
git clone https://github.com/diegoveraniego/dotfiles.git ~/.config/doom
bash ~/.config/doom/android/install-termux.sh
```

El instalador obtiene Emacs y las herramientas necesarias desde Termux, clona
Doom Core en `~/.config/emacs` y ejecuta `doom install` con este perfil. La
primera instalación necesita conexión y puede tardar por la descarga de paquetes.

## Usar las notas sincronizadas

Da acceso a los archivos compartidos de Android con `termux-setup-storage`.
Luego apunta `~/org` a la carpeta **existente** donde Syncthing guardó tus
notas. Por ejemplo, si en el teléfono están en `Documents/org`:

```sh
termux-setup-storage
ls ~/storage/shared/Documents/org/todo.org
ln -s ~/storage/shared/Documents/org ~/org
```

Si `~/org` ya existe, no ejecutes `ln -s`: comprueba primero qué contiene. Como
alternativa, puedes indicar la ruta al iniciar Emacs sin crear un enlace:

```sh
DOOM_ORG_DIR="$HOME/storage/shared/Documents/org" \
  bash ~/.config/doom/android/run.sh
```

La carpeta sincronizada debe incluir `.attach` para que Emacs resuelva los
enlaces `attachment:` de Org. `org-roam.db` queda en el espacio privado de
Termux; no hace falta sincronizar esa base de datos.

## Abrir y mantener

```sh
bash ~/.config/doom/android/run.sh
bash ~/.config/doom/android/run.sh ~/org/todo.org
```

Si cambia la configuración móvil en GitHub:

```sh
git -C ~/.config/doom pull --ff-only origin main
bash ~/.config/doom/android/sync.sh
```

Para programar desde Termux, abre archivos desde el mismo Emacs o usa `M-x
eshell`. Magit funciona sobre proyectos Git abiertos en Termux. Para hacer push
desde el teléfono, instala y autentica `gh` con `gh auth login` y después
`gh auth setup-git`.

## Comprobación

En Termux, ejecuta `emacs --version`, abre `run.sh`, entra a `~/org/todo.org`
y prueba un enlace `attachment:` de una nota cuya imagen esté en `.attach`.
Si Doom falla al instalar algún paquete, guarda el mensaje completo: puede
depender de la arquitectura del teléfono o de una biblioteca nativa.
