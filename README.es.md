# 🍾 ARA 5212 · Cronista · Reciclaje de Vidrio

[![CI](https://github.com/allyxzs/ara5212/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5212/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5212/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5212/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5212/)

## Acerca de
Agente local-first y trilingüe para **Reciclaje de Vidrio** en el rol de **Cronista**. Conduce el día: guion, bienvenida y plan B.

- 🍾 Metas de reciclaje de vidrio
- 🍾 Kit de reciclaje de vidrio
- 🍾 Calendario de reciclaje de vidrio
- 🍾 Favoritos de reciclaje de vidrio

## Captura
![ARA 5212 screenshot](docs/screenshot.png)

## Demostración
![ARA 5212 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: orientación general, sin sustituir normas y servicios oficiales.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5212.cr` with specs in `spec/ara5212_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
