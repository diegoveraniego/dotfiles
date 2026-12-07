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

El instalador obtiene Emacs, Syncthing y las herramientas necesarias desde
Termux, clona Doom Core en `~/.config/emacs` y ejecuta `doom install` con este
perfil. La primera instalación necesita conexión y puede tardar por la descarga
de paquetes.

## Sincronizar las notas desde Termux

Si vas a editar las notas con Doom en el teléfono, usa `~/org` dentro de Termux.
Así Emacs y Syncthing usan la misma carpeta privada, con las operaciones de
archivos que necesita Emacs. Antes del cambio, comprueba que el PC ya tenga la
versión más reciente de las notas. Si Syncthing-Fork ya sincroniza otra copia en
el teléfono, detén la aplicación y conserva los archivos como
respaldo hasta verificar el nuevo flujo. No sincronices dos copias activas de
las mismas notas en el teléfono.

Comprueba `ls -ld ~/org` antes de continuar. Si `~/org` es un enlace simbólico
creado con la guía anterior, `unlink ~/org` elimina solo el enlace y deja
intacta la carpeta compartida; después crea el directorio privado.

```sh
mkdir -p ~/org
test -e ~/org/.stignore || printf '/.git\n' > ~/org/.stignore
syncthing serve --no-browser
```

Mientras Syncthing está ejecutándose, abre `http://127.0.0.1:8384` en el
navegador del teléfono. En **Acciones → Mostrar ID**, copia el ID nuevo de la
instancia Termux; agrégalo como dispositivo remoto en el PC y comparte la
carpeta de notas con él. En Termux, acepta la carpeta usando `~/org` como ruta.
Syncthing debe traer también `.attach`. Crea una regla `/.git` en `.stignore`
del PC; `.stignore` no se transmite entre dispositivos.

La base `org-roam.db` queda en el espacio privado de Termux y no se sincroniza.
Para la primera prueba, deja la sesión de Syncthing abierta; el arranque
automático puede configurarse después de comprobar que todo funciona.

### Si también quieres seguir usando Orgzly

Orgzly no puede acceder normalmente a `~/org` privado de Termux. En ese caso,
usa la carpeta compartida de Android sincronizada por la aplicación Syncthing
del teléfono, como antes. Da acceso con `termux-setup-storage` y señala esa
carpeta al iniciar Doom; por ejemplo:

```sh
termux-setup-storage
DOOM_ORG_DIR="$HOME/storage/shared/Documents/org" \
  bash ~/.config/doom/android/run.sh
```

Sustituye `Documents/org` por la ruta real del teléfono. La carpeta debe
incluir `.attach` para que Emacs resuelva los enlaces `attachment:` de Org.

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
