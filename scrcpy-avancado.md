```makefile
# -----------------------------------------------------------------------------
# SCRCPY -- espelhamento básico
# -----------------------------------------------------------------------------

scrcpy: ## espelha a tela no PC (modo padrão)
	scrcpy

scrcpy-hd: ## alta qualidade (1080p, 8Mbps)
	scrcpy --max-size=1080 --video-bit-rate=8M

scrcpy-full: ## tela cheia
	scrcpy --fullscreen

scrcpy-top: ## janela sempre no topo
	scrcpy --always-on-top

scrcpy-readonly: ## só visualização, sem controle
	scrcpy --no-control

scrcpy-fps: ## mostra FPS no console
	scrcpy --print-fps

scrcpy-touches: ## mostra toques na tela
	scrcpy --show-touches

# -----------------------------------------------------------------------------
# SCRCPY -- áudio
# -----------------------------------------------------------------------------

scrcpy-noaudio: ## sem áudio
	scrcpy --no-audio

scrcpy-mic: ## captura microfone em vez do áudio do sistema
	scrcpy --audio-source=mic

scrcpy-audio-dup: ## áudio no PC e no celular simultaneamente
	scrcpy --audio-source=playback --audio-dup

scrcpy-opus: ## áudio codec opus (padrão, menor latência)
	scrcpy --audio-codec=opus

scrcpy-aac: ## áudio codec aac
	scrcpy --audio-codec=aac

# -----------------------------------------------------------------------------
# SCRCPY -- câmera (requer Android 12+)
# -----------------------------------------------------------------------------

scrcpy-camera: ## espelha câmera traseira
	scrcpy --video-source=camera --camera-facing=back

scrcpy-camera-front: ## espelha câmera frontal
	scrcpy --video-source=camera --camera-facing=front

scrcpy-camera-list: ## lista câmeras disponíveis
	scrcpy --list-cameras

scrcpy-camera-sizes: ## lista resoluções disponíveis por câmera
	scrcpy --list-camera-sizes

scrcpy-camera-hd: ## câmera traseira em alta resolução
	scrcpy --video-source=camera \
	       --camera-facing=back \
	       --camera-size=1920x1080 \
	       --camera-fps=60

scrcpy-camera-slow: ## câmera em modo high-speed (slow motion)
	scrcpy --video-source=camera \
	       --camera-facing=back \
	       --camera-high-speed

scrcpy-camera-43: ## câmera em aspect ratio 4:3
	scrcpy --video-source=camera \
	       --camera-ar=4:3

scrcpy-webcam: ## usa o celular como webcam via v4l2loopback
	scrcpy --video-source=camera \
	       --camera-facing=front \
	       --v4l2-sink=/dev/video0 \
	       --no-playback \
	       --lock-video-orientation=0

# -----------------------------------------------------------------------------
# SCRCPY -- gravação
# -----------------------------------------------------------------------------

scrcpy-record: ## grava tela em mp4
	scrcpy --record=/tmp/galaxy-$(shell date +%Y%m%d-%H%M%S).mp4

scrcpy-record-mkv: ## grava tela em mkv
	scrcpy --record=/tmp/galaxy-$(shell date +%Y%m%d-%H%M%S).mkv

scrcpy-record-audio: ## grava só o áudio em opus
	scrcpy --no-video \
	       --record=/tmp/galaxy-$(shell date +%Y%m%d-%H%M%S).opus

scrcpy-record-camera: ## grava câmera traseira em mp4
	scrcpy --video-source=camera \
	       --camera-facing=back \
	       --record=/tmp/camera-$(shell date +%Y%m%d-%H%M%S).mp4

scrcpy-timelimit: ## grava por 60 segundos e para
	scrcpy --record=/tmp/galaxy-$(shell date +%Y%m%d-%H%M%S).mp4 \
	       --time-limit=60

# -----------------------------------------------------------------------------
# SCRCPY -- teclado e mouse avançado
# -----------------------------------------------------------------------------

scrcpy-otg: ## modo OTG: teclado e mouse físico via USB (sem adb)
	scrcpy --otg

scrcpy-keyboard-uhid: ## teclado HID físico simulado
	scrcpy --keyboard=uhid

scrcpy-mouse-uhid: ## mouse HID físico simulado
	scrcpy --mouse=uhid

scrcpy-gamepad: ## gamepad HID simulado
	scrcpy --gamepad=uhid

scrcpy-noinput: ## sem teclado nem mouse
	scrcpy --keyboard=disabled --mouse=disabled

# -----------------------------------------------------------------------------
# SCRCPY -- janela
# -----------------------------------------------------------------------------

scrcpy-borderless: ## sem borda na janela
	scrcpy --window-borderless

scrcpy-landscape: ## força orientação paisagem
	scrcpy --lock-video-orientation=90

scrcpy-portrait: ## força orientação retrato
	scrcpy --lock-video-orientation=0

scrcpy-small: ## janela pequena 400x800
	scrcpy --window-width=400 --window-height=800

scrcpy-screen-off: ## espelha com tela do celular desligada
	scrcpy --turn-screen-off --stay-awake

scrcpy-list-displays: ## lista displays disponíveis
	scrcpy --list-displays

scrcpy-list-encoders: ## lista encoders de vídeo e áudio disponíveis
	scrcpy --list-encoders

# -----------------------------------------------------------------------------
# SCRCPY -- wifi
# -----------------------------------------------------------------------------

scrcpy-wifi: ## conecta via wifi (uso: make scrcpy-wifi IP=192.168.x.x)
	scrcpy --tcpip=$(IP):5555

scrcpy-wifi-auto: ## detecta IP e conecta via wifi automaticamente
	scrcpy --tcpip
```

Os mais úteis:

| target | uso |
|--------|-----|
| `scrcpy-webcam` | celular como webcam no PC via v4l2 |
| `scrcpy-camera-slow` | high-speed / slow motion |
| `scrcpy-screen-off` | espelha sem ligar a tela |
| `scrcpy-otg` | teclado/mouse físico sem ADB |
| `scrcpy-record-camera` | grava câmera diretamente |
| `scrcpy-mic` | captura microfone |
| `scrcpy-wifi-auto` | conecta wireless automaticamente |
