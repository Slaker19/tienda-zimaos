# Alvin Store — tienda de apps personalizada para ZimaOS

Tienda propia para ZimaOS en el **protocolo oficial v2** (`store.json` + `index.json`), pensada para desplegar muchas apps autoalojadas en un clic desde el App Store de ZimaOS.

- **311 apps** de multimedia, productividad, domótica, redes, IA, finanzas, desarrollo, juegos y acceso remoto: 150 definidas a medida desde repositorios oficiales (30 iniciales + 35 + 20 localizadas revisando el catálogo de ProxMenux + 63 del lote anterior + 2 de WebKVM, proyecto propio) y 161 importadas del catálogo oficial de IceWhale (CasaOS-AppStore) y adaptadas a esta tienda.
- **Siempre en la última versión**: las imágenes principales usan `latest` (o la etiqueta móvil oficial del proyecto: `stable`, `release`, `main`, `server`) siempre que el proyecto la publique. No hay versiones de apps que mantener a mano.
- **Definiciones basadas en los repositorios oficiales** de cada aplicación (compose, volúmenes, variables y puertos recomendados por el proyecto). En stacks de varios contenedores (bases de datos, motores de búsqueda, etc.) solo la imagen principal va en `latest`; las dependencias conservan la etiqueta oficial que exige la app para no romper compatibilidades.
- **Sin choques de puertos**: cuando dos apps usaban el mismo puerto, las importadas se han reasignado automáticamente a puertos `26xxx`/`27xxx` (el mosaico de ZimaOS abre el puerto correcto). Única excepción intencional: AdGuard Home y Pi-hole comparten el puerto 53; elige una de las dos. Las dos variantes de WebKVM (WebKVM y WebKVM + Incus) son excluyentes y comparten 8443; el HTTPS de Nginx Proxy Manager se movió a 27376 para dejar libre 8443.
- **Compilada con la acción oficial** [`IceWhaleTech/build-appstore-action`](https://github.com/IceWhaleTech/build-appstore-action), publicada en la rama `gh-pages` y servida por **jsDelivr**. La alternativa es GitHub Pages (ver más abajo).
- **Bilingüe**: textos en español e inglés (`es_ES` / `en_US`).

📚 **[Catálogo completo de las 311 apps](APPS.md)** — una tabla por categoría con puertos, número de contenedores y descripción.

### Apps destacadas (definidas a medida)

### Media

| App | Puerto(s) | Qué hace |
| --- | --- | --- |
| **Audiobookshelf** | 13378 | Audiolibros y pódcasts autoalojados con apps móviles |
| **Bazarr** | 6767 | Subtítulos automáticos para tus películas y series |
| **Immich** | 2283 | Copia de seguridad de fotos y vídeos con búsqueda por IA |
| **Jellyfin** | 8096 | Servidor multimedia libre para películas, series, música y fotos |
| **Navidrome** | 4533 | Tu servidor personal de música en streaming |
| **Prowlarr** | 9696 | Gestor de indexadores para Sonarr, Radarr y compañía |
| **Radarr** | 7878 | Gestor automático de tu colección de películas |
| **Seerr** | 5055 | Deja que familia y amigos pidan películas y series |
| **Sonarr** | 8989 | Gestión y descarga automática de series |
| **qBittorrent** | 8085 | Cliente BitTorrent sencillo con interfaz web moderna |

### Productividad

| App | Puerto(s) | Qué hace |
| --- | --- | --- |
| **Homepage** | 3002 | Un panel moderno y rápido para todos tus servicios |
| **Memos** | 5230 | Notas y microblog autoalojado, ligero y rápido |
| **Paperless-ngx** | 8000 | Escanea, aplica OCR y encuentra todos tus documentos |
| **Stirling PDF** | 8081 | La navaja suiza de las herramientas PDF, 100 % autoalojada |
| **Syncthing** | 8384 | Sincronización continua y privada de archivos entre tus dispositivos |
| **Vaultwarden** | 8080 | Servidor de contraseñas ligero compatible con Bitwarden |

### Hogar

| App | Puerto(s) | Qué hace |
| --- | --- | --- |
| **ESPHome** | 6052 | Crea y actualiza firmware ESP32/ESP8266 desde YAML |
| **Eclipse Mosquitto** | 1883 | Broker MQTT ligero para tu hogar conectado |
| **Home Assistant** | 8123 | Domótica local que reúne todos tus dispositivos en un solo lugar |
| **Zigbee2MQTT** | 9442 | Controla dispositivos Zigbee con cualquier coordinador, sin hubs de marca |

### Redes

| App | Puerto(s) | Qué hace |
| --- | --- | --- |
| **Nginx Proxy Manager** | 8088, 8181, 27376 | Proxy inverso sencillo con certificados SSL gratuitos |
| **RustDesk Server** | 21115-21119 | Tu propio servidor de escritorio remoto y retransmisión |
| **Uptime Kuma** | 3001 | Monitor de disponibilidad autoalojado con páginas de estado |

### IA

| App | Puerto(s) | Qué hace |
| --- | --- | --- |
| **Open WebUI + Ollama** | 3008 | Chat de IA privado estilo ChatGPT con modelos locales |

### Finanzas

| App | Puerto(s) | Qué hace |
| --- | --- | --- |
| **Actual Budget** | 5006 | Presupuesto rápido, privado y local, con sincronización bancaria opcional |

### Desarrollo

| App | Puerto(s) | Qué hace |
| --- | --- | --- |
| **Dozzle** | 8084 | Visor de logs en tiempo real para todos tus contenedores |
| **Gitea** | 3000, 2222 (SSH) | Git autoalojado y ligero con issues, paquetes y CI |
| **IT-Tools** | 8083 | Más de 70 utilidades para desarrolladores y sysadmin en una página |
| **WebKVM** | 8443 (HTTPS) | Gestiona VMs KVM en ZimaOS sin tocar el sistema base (sin Incus) |
| **WebKVM + Incus** | 8443 (HTTPS) | WebKVM con contenedores LXC vía Incus (requiere extensión sysext) |

### Juegos y otros

| App | Puerto(s) | Qué hace |
| --- | --- | --- |
| **DiscoPanel** | 8098, 25565 (Minecraft) | Servidores de Minecraft, modpacks y proxy integrado en un clic |
| **Servidor de Minecraft** | 25566 | Servidor de Java Edition listo para jugar (Paper, Fabric, Forge...) |

### Novedades del último lote (63 apps)

Definidas desde los repositorios y compose oficiales de cada proyecto (imágenes oficiales verificadas en registro), con puertos nuevos en `273xx`:

- **Buscadores, notas y productividad:** SearXNG, LinkStack, Flatnotes, SilverBullet, Shiori, Readeck, Papra, linkding, Kanboard, Grist, Donetick, Super Productivity, Wakapi, Spoolman, Artalk, Apache Answer, Homarr, Dashy, Glance.
- **Archivos, compartición y finanzas:** FileBrowser Quantum, RustFS (S3), Gokapi, Plik, Dufs, miniserve, YOURLS, BookOrbit, I Hate Money, LubeLogger.
- **Desarrollo y monitorización:** CyberChef, DrawDB, ChartDB, Forgejo, LibreTranslate, SQLPage, Prometheus, Zipkin, GoatCounter, Umami, Zabbix, Mailpit.
- **Redes y acceso remoto:** Zoraxy, Traefik, Caddy, MeshCentral, Termix, Sshwifty, Traccar, Homelable, Web Check, MyIP, Apache Guacamole.
- **Multimedia y ocio:** Gameyfin, Gonic, Maloja, Maintainerr, Suwayomi Server, TorrServer, Wizarr.
- **Hogar, diseño y colaboración:** TasmoAdmin, Penpot, Baserow.

> Muchas de estas apps tienen credenciales iniciales conocidas (por ejemplo `admin / cambia-esta-clave` en linkding, Flatnotes, SilverBullet, FileBrowser Quantum, RustFS, YOURLS, Suwayomi, Maloja, Sshwifty y Homelable; `admin / admin` en Kanboard, Gonic y Traccar; `guacadmin / guacadmin` en Guacamole; `admin / umami` en Umami; `Admin / zabbix` en Zabbix). Cámbialas tras el primer acceso o antes de exponerlas fuera de la LAN.

### WebKVM (proyecto propio)

Dos variantes excluyentes del mismo proyecto [Slaker19/webkvm](https://github.com/Slaker19/webkvm), con la imagen oficial `slaker1908/webkvm` fijada al digest de la última versión publicada:

- **WebKVM** (`es.alvin.zima.webkvm`): solo KVM. La opción de un clic.
- **WebKVM + Incus** (`es.alvin.zima.webkvm-incus`): misma app con contenedores LXC. También de un clic: la extensión `systemd-sysext` de Incus va incluida en la imagen y un contenedor auxiliar la verifica, instala o actualiza sola al arrancar (sin descargas, comandos ni SSH); el progreso se ve en la página **Estado** de WebKVM.

#### Instalación y uso (ambas variantes)

1. En ZimaOS x86_64 abre el App Store → tu tienda (**Alvin Store**) → instala **WebKVM** o **WebKVM + Incus**. Instala solo una variante: comparten el puerto `8443` y `/DATA/.webkvm`.
2. Si eliges **WebKVM + Incus**, el primer arranque tarda aproximadamente un minuto: el contenedor auxiliar verifica la extensión de Incus incluida en la imagen, la activa en el host y crea `incusbr0` si no hay redes; el estado aparece en **Estado → Preparación de Incus** (Preparando/Listo/Error). Si no existe ninguna red de Incus, crea `incusbr0` (`10.188.0.1/24`); si ya tienes redes, no toca ninguna.
3. Abre `https://<IP-de-tu-ZimaOS>:8443` y acepta el aviso del certificado autofirmado.
4. La contraseña inicial de `admin` está **solo** en `/DATA/.webkvm/admin-password.initial`; **no se imprime en los logs del contenedor**. Para leerla:
   - **Sin SSH:** en Archivos de ZimaOS activa *Mostrar archivos ocultos*, entra en `/DATA/.webkvm/` y abre `admin-password.initial`.
   - **Con terminal/SSH:** `cat /DATA/.webkvm/admin-password.initial`
   - **Con Docker:** `sudo docker exec "$(sudo docker ps -qf label=com.docker.compose.service=webkvm)" cat /DATA/.webkvm/admin-password.initial`

   Ese archivo se borra al cambiar la contraseña; guárdala en tu gestor de contraseñas.
5. Entra como `admin`, cambia la contraseña cuando te lo pida y crea tu primera VM eligiendo el puente `virbr0` (ya existe en ZimaOS). Los pools `webkvm-disks` y `webkvm-isos` se crean solos en `/DATA/WebKVM/pools`. WebKVM en ZimaOS no toca el cortafuegos del anfitrión ni crea redes propias.
6. En **WebKVM + Incus**, usa la red `incusbr0` (o la red Incus que tengas) al crear contenedores LXC; `virbr0` sigue siendo para las VMs KVM.

WebKVM usa `año.mesdía.revisión` sin ceros iniciales en el índice de ZimaOS. Por ejemplo, `2027.101.12` corresponde al 1 de enero de 2027, revisión 12. La versión de la tienda se conserva entre compilaciones y cambia al sincronizar una imagen nueva.

**Actualizaciones:** el workflow de la tienda sincroniza a diario (y al publicar) el digest de `slaker1908/webkvm:latest` en ambas variantes. Cuando haya una versión nueva, abre **App Store → Mis apps → WebKVM (o WebKVM + Incus) → Actualizar/Recrear**. En `+ Incus`, el contenedor auxiliar ejecuta el bootstrap incluido en la imagen (`/usr/share/webkvm-incus/incus-bootstrap.sh`) y actualiza el sysext de Incus al arrancar. No uses el botón de actualizar dentro de WebKVM cuando corre en Docker. Los datos persistentes se conservan en `/DATA/.webkvm` y `/DATA/WebKVM` (y `/DATA/.incus` en `+ Incus`); no los borres al actualizar.

> Los puertos son los del host. Todos los datos persistentes van a `/DATA/AppData/<app>/...` y los medios compartidos a `/DATA/Media`. Cada app indica en su descripción y en sus *tips* lo que conviene revisar antes de instalar (contraseñas de ejemplo, HTTPS, firewall, etc.).
>
> El resto de apps (hasta 311) están en [`APPS.md`](APPS.md). Las apps importadas del catálogo oficial usan sus mismas definiciones e iconos; se les ha cambiado el ID (`es.alvin.zima.*`), las rutas `$AppID` por `/DATA/AppData/<app>`, las variables `$TZ`/`$PUID`/`$PGID` por valores fijos (Europe/Madrid, 1000) y los puertos en conflicto.
>
> **Notas de convivencia:** AdGuard Home y Pi-hole no pueden usar el puerto 53 a la vez (elige una). Las variantes `[GPU]` y apps como Virtual Machine Manager, Frigate, Zigbee2MQTT o las que montan dispositivos necesitan el hardware correspondiente (NVIDIA, `/dev/kvm`, cámaras, adaptador USB...); si no existe, el contenedor no arrancará hasta editar sus dispositivos en *Avanzado*. Algunas apps importadas traen credenciales de ejemplo del catálogo oficial (Docmost, Dify, LibreChat, etc.): cámbialas si las expones fuera de tu LAN.

## Publicación (ya hecha)

La tienda está publicada desde el repositorio público [`Slaker19/tienda-zimaos`](https://github.com/Slaker19/tienda-zimaos). El workflow construye `dist/` y lo publica en la rama `gh-pages`; **jsDelivr** sirve esa rama por HTTPS con CORS y tipo de contenido correctos:

```text
https://cdn.jsdelivr.net/gh/Slaker19/tienda-zimaos@gh-pages/store.json
```

Cada push a `main` (o lanzar a mano el workflow **Publicar tienda ZimaOS** desde la pestaña Actions) hace lo siguiente:

- estampa la versión de la tienda con la fecha UTC y el número de ejecución (`YYYY.MM.DD-rN`),
- ejecuta la acción oficial `IceWhaleTech/build-appstore-action@v1` con `base-url` apuntando a jsDelivr,
- copia `category-list.json` y `recommend-list.json`,
- hace commit y push forzado de `dist/` a la rama `gh-pages` con el `GITHUB_TOKEN` del propio workflow (no hace falta habilitar GitHub Pages ni tocar permisos del token).

> ¿Prefieres `https://slaker19.github.io/tienda-zimaos/`? Activa **Settings → Pages → Source: GitHub Actions** y se puede añadir un job de despliegue a Pages; mientras tanto la URL de jsDelivr funciona sin configurar nada y es la que usa la tienda.

## Añadir la tienda a ZimaOS

**Desde la interfaz:** App Store → tienda de la comunidad / fuentes personalizadas → **+** → pega `https://cdn.jsdelivr.net/gh/Slaker19/tienda-zimaos@gh-pages/store.json` → confirmar. La tienda aparece como un grupo propio (**Alvin Store**) y sus apps se instalan con el botón normal.

**Desde la terminal (API oficial de ZimaOS):**

```bash
./scripts/conectar-zimaos.sh 192.168.1.4 https://cdn.jsdelivr.net/gh/Slaker19/tienda-zimaos@gh-pages/store.json
```

Pide usuario y contraseña de ZimaOS (no los guarda). Hace el mismo `POST /v3/app_store/repo` que la interfaz.

> **Firewall de ZimaOS 1.8:** el cortafuegos (ZFW) puede bloquear por defecto los puertos nuevos publicados por Docker. Si una app arranca pero no abre desde otro equipo de la LAN, permite su puerto en los ajustes de cortafuegos de ZimaOS.

## Probar y desarrollar en local

```bash
./scripts/construir-local.sh
# opcional: BASE_URL=https://mi-dominio.example ./scripts/construir-local.sh
```

Descarga el script oficial `build_appstore.py` y `ruamel.yaml` en `/tmp/zima-store-build`, construye la tienda en `./dist` (ignorado por git) y copia los catálogos. No necesita pip, Docker ni git.

Para servirla en tu red y probarla antes de publicar:

```bash
python3 -m http.server 8099 --directory dist
# y añade como fuente: http://<IP-de-tu-PC>:8099/store.json
```

### Añadir una app nueva

1. Crea `Apps/<nombre>/docker-compose.yml` con el bloque `x-casaos` (mira cualquier app como plantilla): `id` único con formato `es.alvin.zima.<nombre>`, `main`, `port_map`, `icon: icon.svg`, `version` (se reestampa sola al compilar), `category`, `architectures`, `title`, `tagline`, `description` y `tips.before_install` en `es_ES` y `en_US`.
2. Guarda el icono como `Apps/<nombre>/icon.svg`.
3. Usa la imagen oficial de la app en `latest` (o su etiqueta móvil) y copia volúmenes/puertos del compose oficial del proyecto, cambiando las rutas a `/DATA/AppData/<nombre>/...` y `/DATA/Media`.
4. Si quieres que salga destacada, añade su `id` a `recommend-list.json`.
5. Ejecuta `./scripts/construir-local.sh`: el script oficial valida metadatos, arquitecturas e imágenes de todas las apps y falla si algo no cuadra.

## Cómo funciona

```text
Apps/<app>/docker-compose.yml   definición de la app + metadatos x-casaos (es_ES / en_US)
Apps/<app>/icon.svg             icono local
store-config.json               identidad de la tienda (nombre, descripción, store_id)
supported-languages.json        es_ES, en_US
category-list.json              categorías que muestra ZimaOS
recommend-list.json             apps destacadas
.github/workflows/publish.yml   compila con la acción oficial y despliega en Pages
scripts/construir-local.sh      misma compilación en local
scripts/conectar-zimaos.sh      registra la tienda en un ZimaOS por API
APPS.md                         catálogo completo de las 311 apps con puertos
```

- El resultado (`dist/`) usa el formato plano v2: `store.json`, `store.es_ES.json`, `index.json`, `index.es_ES.json`, `apps/<id>/docker-compose.yml`, `docker-compose.<arch>.yml` (imágenes fijadas por digest), `meta.json`, `meta.es_ES.json` y `assets/`. ZimaOS 1.8 pide los archivos `.es_ES.json`; por eso todas las apps tienen textos en ambos idiomas.
- Las etiquetas `latest` de `docker-compose.yml` son las que instala ZimaOS; los archivos por arquitectura con digest solo los genera la acción oficial como referencia.
- La versión que muestra ZimaOS es la fecha de compilación (`2026.12.26-r1`), no una versión de la app.

## Seguridad

- La tienda está pensada para una **LAN de confianza** o detrás de VPN / proxy con autenticación. No expongas directamente a Internet apps como Dozzle, Syncthing, Uptime Kuma, Mosquitto, RustDesk o las apps de descarga.
- Algunos compose incluyen credenciales de ejemplo visibles en este repositorio público (Immich, Paperless-ngx, Gitea). Cámbialas antes de instalar; las descripciones de cada app lo recuerdan.
- **WebKVM** usa `network_mode: host`, accede al KVM/libvirt de ZimaOS y publica HTTPS autofirmado en 8443; instala solo una de sus dos variantes y no lo expongas directamente a Internet sin proxy/HTTPS de confianza.
- Revisa las descripciones y *tips* de cada app: Zigbee2MQTT necesita ajustar el dispositivo USB, RustDesk y Minecraft necesitan abrir puertos en el cortafuegos, Vaultwarden necesita HTTPS para la bóveda web, etc.

## Créditos y licencias

- Metadatos, scripts y compilación: [IceWhaleTech/build-appstore-action](https://github.com/IceWhaleTech/build-appstore-action) (acción oficial de ZimaOS/CasaOS).
- Cada app pertenece a su proyecto original; las definiciones se basan en sus repositorios y documentación oficiales.
- Las 161 apps importadas proceden del catálogo oficial [IceWhaleTech/CasaOS-AppStore](https://github.com/IceWhaleTech/CasaOS-AppStore) (Apache-2.0), adaptadas como se describe arriba.
- Las 35 apps del segundo lote se definieron a partir de los repositorios y documentación oficiales de cada proyecto (imagen `latest`, volúmenes, puertos y variables recomendados por upstream), con textos propios en español e inglés.
- Las 63 apps del cuarto lote se definieron a partir de los repositorios y compose oficiales de cada proyecto, localizadas con el catálogo OCI de ProxMenux como referencia; se verificó que cada imagen existe en su registro y se escribieron compose, iconos y textos propios en español e inglés.
- **WebKVM** y **WebKVM + Incus** son el proyecto propio [Slaker19/webkvm](https://github.com/Slaker19/webkvm) (AGPL-3.0), añadido a partir de su perfil ZimaOS `packaging/zimaos` y la imagen oficial `slaker1908/webkvm` fijada por digest.
- Las 20 apps del tercer lote se localizaron revisando el catálogo OCI de [ProxMenux](https://github.com/MacRimi/ProxMenux) (`oci/catalog`) como referencia; se comprobó que cada imagen existe en Docker y que el proyecto tiene repositorio oficial, y se escribieron sus compose y textos propios.
- Iconos: [homarr-labs/dashboard-icons](https://github.com/homarr-labs/dashboard-icons) y [selfhst/icons](https://github.com/selfhst/icons); las marcas y logotipos pertenecen a sus respectivos proyectos.
- El contenido propio de este repositorio se publica bajo licencia MIT (ver `LICENSE`).
