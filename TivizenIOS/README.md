# Tivizen iBZ-100 — reconstrução para iPhone 4S (iOS 4.3+)

App novo (Objective-C, ARC, sem storyboard) para o dongle ISDB-T Tivizen SBTVD iBZ-100, reconstruído a partir do
que o app Android deixou no repositório. **Ainda não foi compilado nem testado num iPhone/dongle reais** — veja
"Estado" abaixo.

## O que veio do app Android
| Peça | Origem no APK | Uso aqui |
|---|---|---|
| Protocolo host do Siano SMS2130 (cabeçalho de 8 bytes, tipos 0x242/0x259/0x294/0x296/0x298/0x308/0x2BB…) | `com.valups.protocol.siano.CommandPacket` | `Core/sms_proto.c` |
| Firmware do sintonizador ISDB-T | `res/raw/isdbt_rio.inp` | `Resources/isdbt_rio.inp` (carga em blocos de 240 B, como no Android) |
| Sequência: download → validity → trigger → init → tune (6 MHz, cristal 12 MHz) → add PID → TS em `0x2BB` | `AndroidUsbSianoReceiver` | `Sources/TVZDongle.m` |
| Decoder de áudio LATM/LOAS (1seg usa AAC-LATM) | `libmgone.so` (ffmpeg `aac_latm`) | reescrito em C: LATM→ADTS (`Core/ts_hls.c`) |
| Ícone | `launcher_icon_brazil_usb.png` | `Resources/Icon*.png` |

## Como o vídeo toca no iOS 4.3
O iOS não toca MPEG-TS cru. O app demultiplexa o TS do dongle, converte o áudio para ADTS, corta segmentos de ~2 s
em quadros IDR e serve tudo como **HLS ao vivo em 127.0.0.1** para o `MPMoviePlayerController`.

## Verificado aqui (Linux, sem iOS)
- `tests/test_sms.c`: pacotes TUNE/ADD_PID/TRIGGER saem com os mesmos tamanhos do Android (24/12/28 bytes); os 375
  pacotes de firmware, remontados pelo parser mesmo fragmentado, reconstroem o `.inp` byte a byte.
- `tests/test_ts.c`: um TS H.264 + AAC é segmentado em pedaços de 2,0 s que o `ffprobe`/`ffmpeg` abrem e decodificam sem erro.
- `tests/test_latm.c`: LATM/LOAS → ADTS fica **idêntico** ao ADTS original.

## NÃO verificado (precisa do seu hardware)
1. **String do protocolo MFi (External Accessory).** Não existe em nenhum arquivo do repositório. O iOS só mostra ao
   app os acessórios cujo protocolo está em `UISupportedExternalAccessoryProtocols` (`Resources/Info.plist`). A lista
   que está lá são **palpites**. Se nenhum bater, o app mostra "Nenhum acessório com protocolo conhecido".
   *Descobrindo:* num 4S com jailbreak, conecte o dongle e leia o syslog (`eaaccessoryd` registra o protocolo);
   ou leia as strings da flash do LM3S3634, se ela não estiver protegida.
2. **O dongle de 30 pinos pode não repassar o protocolo Siano cru.** O app tenta: manda `GET_VERSION`; se o
   firmware já responde, segue; se não, carrega o `.inp`. Se o LM3S3634 usar um protocolo próprio, o app apenas
   registra os bytes brutos. Use o botão **Log** (copia para a área de transferência) e me envie.
3. Sintonia/PIDs do 1seg (PMT 0x1FC8 etc.) foram inferidos; a varredura (canais 14–69, ~3 s cada) mostra o que achar.
4. Faltam: nome dos serviços (SDT), guia (EPG), legendas e gravação.

## Compilar e instalar (Mac com macOS 14 + iPhone 4S com jailbreak, iOS 6.1.3)
1. Instale o **Xcode 15.4** (baixe em developer.apple.com/download/all; o da App Store e novo demais para armv7) e rode:
   `sudo xcode-select -s /Applications/Xcode.app/Contents/Developer && sudo xcodebuild -license accept && xcodebuild -runFirstLaunch`
2. `brew install ldid`
3. `./build_ipa.sh` -> gera `Tivizen.ipa` (sem assinatura) e `build/Payload/Tivizen.app`.
4. No iPhone: Cydia -> instale **OpenSSH** (e troque a senha padrao `alpine`). Descubra o IP em Ajustes -> Wi-Fi.
5. `./install_jb.sh IP_DO_IPHONE` -> assina com ldid, copia para /Applications e roda uicache.
(Alternativa: instalar o .ipa com AppSync + iFile/Filza.)

## Achando a string do protocolo MFi (com jailbreak)
Instale "syslogd to /var/log/syslog" no Cydia, conecte o dongle e rode via SSH:
`tail -f /var/log/syslog | grep -i -E "accessor|eaaccessoryd"` -- procure por `protocolStrings`/`protocol`.
Coloque a string em `Resources/Info.plist` (UISupportedExternalAccessoryProtocols) e recompile.
