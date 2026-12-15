#!/bin/sh

export WINEDLLOVERRIDES="winepulse.drv="			# Proton Exp 11 offers PulseAudio to fix broken game audio but prefer OSS
export PULSE_LATENCY_MSEC=60					# PulseAudio may have audio issues that adjusting the pulse latency fixes
export PROTON_DXVK_SAREK=0					# DXVK Sarek is for old graphics cards that only support upto Vulkan 1.2
export PROTON_D7VK_DDRAW=1					# Enable DXVK support in classic games that utilize Direct3D 7 and older
export GDK_DPI_SCALE=1.5					# Increase DPI scaling to make text easier to read and enlarge UI elements
export WINEDEBUG=-all #+seh,+module,+process,+loaddll		# Disable Wine debugging to stop logging overhead; re-enable for debugging
export DXVK_HUD=0						# Only enable DXVK HUD on a per-game basis via Steam game launch options

xfconf-query -c xfwm4 -p /general/use_compositing -s false	# Disable Xfce compositing on X11 for improved gaming performance
/opt/steam-utils/bin/steam -console "$@"
xfconf-query -c xfwm4 -p /general/use_compositing -s true	# Re-enable Xfce compositing after Steam is closed for better visuals
