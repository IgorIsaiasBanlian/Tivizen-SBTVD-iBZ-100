# Tivizen SBTVD iBZ-100 para iPhone 4S (iOS 6)

Reconstrução do app perdido "tivizen SBTVD Dongle", a partir da engenharia reversa do app Android.
Versão 0.2 · armv7 · iOS 6.0 ou mais novo · precisa de jailbreak

## Instalar
`dist/Tivizen.deb` já está compilado e assinado (ad-hoc). Não precisa de Xcode, Apple ID nem renovação.

* **Só com o iPhone:** copie `Tivizen.deb` para o aparelho, abra no iFile e toque em Instalar.
* **Pelo computador:** instale o OpenSSH no Cydia (e troque a senha `alpine`), depois `./instalar.sh IP_DO_IPHONE`.
* `dist/Tivizen.ipa` é o mesmo app, para quem prefere AppSync.

## Primeiro teste, nesta ordem
1. **Sem o dongle:** Mais > Modo demonstração, Buscar canais, escolha um. Deve aparecer uma tela de barras coloridas com
   contador e bipes. Isso prova que app, vídeo e som funcionam no seu iPhone. Se falhar aqui, o problema não é o dongle.
2. **Com o dongle:** saia da demonstração e encaixe. Podem acontecer três coisas:
   * *"Protocolo do dongle descoberto!"*: o app achou e registrou a string MFi. Feche e abra de novo.
   * *"Dongle pronto"*: toque em Buscar canais.
   * *"O dongle não respondeu"* ou *"não encontrado"*: veja abaixo.
3. Se algo falhar: `tools/baixar_dados.sh IP` traz `log.txt` e `captura.bin` (a conversa crua com o dongle). O texto de
   Mais > Diagnóstico também ajuda (tem botão Copiar).

## O que ainda não se sabe
Só o aparelho pode responder:
1. **A string do protocolo MFi.** Não está em lugar nenhum público. O app tenta lê-la do próprio iOS (inclusive de campos
   internos) e registrá-la sozinho. Plano B: procurar `iapd` no log do sistema e usar `tools/registrar_protocolo.sh`.
2. **Qual protocolo de dados o conector de 30 pinos usa.** O app testa três, em ordem: TVNB em quadros, TVNB sem quadros e
   Siano direto. O primeiro é o mais provável: é o dos Tivizen com microcontrolador, e o iBZ-100 tem um (LM3S3634).

## Protocolos recuperados do APK
**TVNB** (`com.valups.protocol.udp`, `UDPReader/UDPWriter`), big-endian. Detalhes em `Core/tvnb.h`.

    abrir sessão 0x1E > info 0x28 > microcódigo 0xC9 (blocos de 240) > SCAN 0x64 > SELECT 0x6E > pacotes de TV 0xBF

**Siano SMS2130** (`com.valups.protocol.siano`), little-endian. Detalhes em `Core/sms.h`.

    versão 0x29C > se "Rio": init 0x242 > firmware 0x294 > validade 0x296 > disparo 0x298 > init > sintonia 0x308 > TV 0x2BB

Frequência (da `libbrengine.so`): `473143000 + 6000000 * (canal - 14)` Hz.

## Organização
| Pasta | Conteúdo |
|---|---|
| `Core/` | C portátil: protocolos, máquina de estados, TS para HLS, áudio LATM, tabelas SI, servidor local, simulador |
| `Sources/` | Objective-C: sessão com o acessório, diagnóstico, interface |
| `Resources/` | firmware `isdbt_rio.inp`, ícone e logotipo do app Android, clipe de demonstração |
| `tests/` | `run.sh` (núcleo, com detectores de erro de memória), `ios/run.sh` (camada iOS no GNUstep), `test_live.c` |
| `tools/` | toolchain, empacotador, leitura de captura, utilitários SSH |

## Compilar
* **Linux:** `tools/preparar_linux.sh` (uma vez) e `./build.sh`. Foi assim que o pacote de `dist/` foi feito.
* **macOS:** `brew install ldid` e `./build.sh`, com Xcode 15.4 ou anterior. Este caminho ainda não foi testado.

## Não implementado
Legendas, guia completo (há só programa atual e seguinte) e reprodução das gravações dentro do app
(os `.ts` ficam em `/var/mobile/Documents/Tivizen` e abrem no VLC).
