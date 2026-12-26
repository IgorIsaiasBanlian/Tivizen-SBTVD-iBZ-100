# Tivizen para iPhone 4S

App novo para o receptor de TV digital **Tivizen SBTVD iBZ-100** (1seg, conector de 30 pinos). O app original para
iPhone se perdeu. Este foi escrito do zero, com os protocolos recuperados do app Android por engenharia reversa.

**Versão 0.2.1** · armv7 · iOS 6.0 ou mais novo · precisa de jailbreak ·
[baixar o `.deb`](dist/Tivizen.deb) · [baixar o `.ipa`](dist/Tivizen.ipa)

> [!WARNING]
> Até agora o app só foi testado com um dongle simulado. Falta confirmar em um iPhone e em um iBZ-100 de verdade.

## Telas

> [!NOTE]
> **Estas imagens não são fotos de um iPhone.** Elas saem do código real da interface, executado no Linux e ligado ao
> dongle simulado. Textos, posições e comportamento são os do app. Fontes, botões, menus e janelas foram redesenhados
> para parecer com o iOS 6, então o aparelho vai mostrar pequenas diferenças.

<table>
  <tr><th width="33%">Busca</th><th width="33%">Canais</th><th width="33%">Assistindo</th></tr>
  <tr>
    <td align="center"><img src="docs/buscando.png" width="250" alt="Busca no canal 27, 14 de 38, com um canal achado"></td>
    <td align="center"><img src="docs/canais.png" width="250" alt="Lista com dois canais de demonstração, com número, nome, canal físico e frequência"></td>
    <td align="center"><img src="docs/assistindo.png" width="250" alt="Vídeo de barras coloridas, programa atual, programa seguinte e lista de canais"></td>
  </tr>
</table>

Com a TV no ar, basta deitar o iPhone ou tocar no vídeo para ver em tela cheia:

<p align="center"><img src="docs/tela-cheia.png" width="560" alt="Vídeo de demonstração ocupando a tela deitada"></p>

<table>
  <tr><th width="33%">Gravando</th><th width="33%">Menu Mais</th><th width="33%">Sintonizar direto</th></tr>
  <tr>
    <td align="center"><img src="docs/gravando.png" width="250" alt="Aviso REC em vermelho e botão Encerrar"></td>
    <td align="center"><img src="docs/menu.png" width="250" alt="Menu com Diagnóstico do dongle, Log, Reconectar, Modo demonstração, Sintonizar canal e Busca completa"></td>
    <td align="center"><img src="docs/sintonizar.png" width="250" alt="Janela que pede o canal físico UHF, de 14 a 69"></td>
  </tr>
</table>

<table>
  <tr><th width="33%">Sem o dongle</th><th width="33%">Protocolo descoberto</th><th width="33%">Log</th></tr>
  <tr>
    <td align="center"><img src="docs/sem-dongle.png" width="250" alt="Aviso para encaixar o Tivizen no iPhone"></td>
    <td align="center"><img src="docs/protocolo.png" width="250" alt="Aviso de protocolo descoberto, com o nome de exemplo com.exemplo.tivizen"></td>
    <td align="center"><img src="docs/log.png" width="250" alt="Log com os bytes trocados com o dongle simulado"></td>
  </tr>
</table>

O nome `com.exemplo.tivizen`, na tela do meio, é inventado. O protocolo verdadeiro ainda não é conhecido.

## O que o app faz

- Busca os canais 14 a 51, ou 14 a 69 na busca completa, e guarda a lista.
- Mostra nome da emissora, número do canal, nível de sinal, programa atual e o seguinte.
- Volta sozinho ao último canal quando é aberto com o dongle.
- Grava o que está no ar em arquivos `.ts`, na pasta `/var/mobile/Documents/Tivizen`. Eles abrem no VLC.
- Descobre qual protocolo o dongle usa e envia o firmware do sintonizador quando ele pede.
- Tem um modo demonstração, que testa vídeo e som sem o dongle.

Ainda não tem legendas, guia de programação completo nem reprodução das gravações dentro do app.

## Instalar

O pacote já vem compilado. Não precisa de Xcode, de Apple ID nem de renovação.

- **Só com o iPhone:** copie `Tivizen.deb` para o aparelho, abra no iFile e toque em Instalar.
- **Pelo computador:** instale o OpenSSH pelo Cydia, troque a senha padrão (`alpine`) e rode `bash instalar.sh IP_DO_IPHONE`.
- **Com AppSync:** `Tivizen.ipa` é o mesmo app.

## Primeiro teste

Siga esta ordem, porque ela separa um problema do app de um problema do dongle.

1. **Sem o dongle**, abra *Mais > Modo demonstração*, toque em *Buscar canais* e escolha um. Devem aparecer barras
   coloridas com um contador, e devem soar bipes. Se falhar aqui, o problema não é o dongle.
2. **Saia da demonstração e encaixe o dongle.** O app vai mostrar um destes avisos:

| Aviso | O que fazer |
|---|---|
| *Protocolo do dongle descoberto!* | O app achou e registrou o nome que faltava. Se a TV não funcionar, feche e abra de novo. **Anote esse nome e publique no repositório.** |
| *Dongle pronto* | Toque em *Buscar canais*. |
| *Dongle não encontrado* | Espere 5 segundos e abra *Mais > Diagnóstico do dongle*. |
| *O dongle não respondeu* | Abra *Mais > Diagnóstico do dongle* e *Mais > Log*. |

As telas de Diagnóstico e Log têm um botão *Copiar*. Pelo computador, `bash tools/baixar_dados.sh IP_DO_IPHONE` traz o
`log.txt` e o `captura.bin`, que guarda a conversa crua com o dongle. Para ler a captura, use
`python3 tools/ler_captura.py dados_iphone/Tivizen/captura.bin`.

## O que já foi testado

| Parte | Situação |
|---|---|
| Protocolos, vídeo, áudio e servidor local | ✅ 953 verificações com o dongle simulado, com detectores de erro de memória |
| Conexão, reconexão, busca, gravação e registro do protocolo | ✅ 33 verificações com o código real, no Linux |
| Interface | ✅ 19 telas geradas pelo código real, sem texto cortado |
| Instalação e uso em um iPhone | ❓ Falta testar |
| Vídeo e som no player do iOS 6 | ❓ Falta testar |
| Conversa com um iBZ-100 de verdade | ❓ Falta testar |

## O que ainda não se sabe

Só o aparelho pode responder a estas duas perguntas.

1. **Qual é o nome do protocolo MFi?** O iOS só deixa um app falar com um acessório se o app declarar esse nome, e ele
   não foi encontrado em nenhuma fonte pública. O app declara 23 palpites. Se nenhum servir, tenta ler o nome do próprio
   iOS e registrá-lo sozinho. Se isso também falhar, procure por `iapd` no log do sistema e use
   `bash tools/registrar_protocolo.sh IP_DO_IPHONE NOME`.
2. **Qual protocolo de dados passa pelo conector de 30 pinos?** O app tenta três, nesta ordem: TVNB em quadros, TVNB sem
   quadros e Siano direto. O primeiro é o mais provável, porque é o dos Tivizen com microcontrolador, e o iBZ-100 tem um
   (LM3S3634).

## Como funciona

```mermaid
flowchart LR
  A[Dongle] -->|conector de 30 pinos| B[Protocolo<br>dongle.c]
  B -->|pacotes de TV| C[Vídeo e áudio<br>ts_hls.c, latm.c]
  C -->|segmentos HLS| D[Servidor local<br>hls_server.c]
  D -->|127.0.0.1| E[Player do iOS]
```

O dongle entrega o sinal 1seg já demodulado. O app separa o canal, converte o áudio de LATM para ADTS e serve o resultado
como uma transmissão HLS local, que o player do iOS toca com o decodificador de vídeo do aparelho.

| Protocolo | Ordem dos bytes | Sequência | Detalhes |
|---|---|---|---|
| **TVNB** | big-endian | sessão `0x1E` → info `0x28` → firmware `0xC9` → busca `0x64` → seleção `0x6E` → TV `0xBF` | [`tvnb.h`](Core/tvnb.h) |
| **Siano SMS2130** | little-endian | versão `0x29C` → init `0x242` → firmware `0x294`, `0x296`, `0x298` → sintonia `0x308` → TV `0x2BB` | [`sms.h`](Core/sms.h) |

A frequência de cada canal, em Hz, é `473143000 + 6000000 × (canal − 14)`.

## Pastas

| Pasta | Conteúdo |
|---|---|
| [`Core/`](Core) | C portátil: protocolos, vídeo, áudio, dados dos programas, servidor local e dongle simulado |
| [`Sources/`](Sources) | Objective-C: conexão com o acessório, diagnóstico e interface |
| [`Resources/`](Resources) | Firmware `isdbt_rio.inp`, ícone e logotipo do app Android, clipe de demonstração |
| [`tests/`](tests) | Testes do núcleo, da camada iOS e das telas |
| [`tools/`](tools) | Preparo do compilador, empacotador, leitor de captura e utilitários para o iPhone |
| [`docs/`](docs) | As imagens deste README |
| [`dist/`](dist) | Pacotes prontos |

## Compilar

- **Linux:** rode `bash tools/preparar_linux.sh` uma vez e depois `bash build.sh`. Foi assim que os pacotes de `dist/` foram
  feitos, no Ubuntu 24.04. O começo do script lista os pacotes necessários.
- **macOS:** rode `brew install ldid` e depois `bash build.sh`, com o Xcode 15.4 ou anterior. Este caminho ainda não foi
  testado.

## Testar

```bash
bash tests/run.sh                                         # núcleo; Linux ou macOS
GS=/pasta/do/gnustep bash tests/ios/run.sh                # camada iOS; Linux com GNUstep
GS=/pasta/do/gnustep bash tests/ios/telas/run.sh telas/   # gera uma imagem de cada tela
```

O último comando precisa também de `libpango1.0-dev`, `fonts-urw-base35` e `ffmpeg`. Ele aperta os botões do app, grava as
telas em `telas/` e avisa se algum texto ficou cortado. Depois de mudar a interface, use-o para atualizar as imagens de
`docs/`.
