#!/bin/bash
# Doctor – valida todas las herramientas
set -e
echo "🔍 Validando herramientas..."
# Versiones mínimas
NODE_MIN=22
PYTHON_MIN=3.10
RUST_MIN=1.78

function check {
    if ! command -v $1 &> /dev/null; then
        echo "❌ $1 no encontrado"
        exit 1
    else
        echo "✅ $1"
    fi
}

check git
check node
check python3
check docker
check terraform
check wireshark
check make
check cargo
check code
check gh
check pnpm
check syft
check grype
check hadolint
check commitlint
check wasm-pack

# Versiones críticas
NODE_VER=$(node -v | cut -d'.' -f1 | sed 's/v//')
if (( NODE_VER < NODE_MIN )); then echo "❌ Node < $NODE_MIN"; exit 1; fi
PYTHON_VER=$(python3 -c 'import sys; print(sys.version_info[1])')
if (( PYTHON_VER < 10 )); then echo "❌ Python < $PYTHON_MIN"; exit 1; fi
RUST_VER=$(rustc --version | cut -d'.' -f2)
if (( RUST_VER < 78 )); then echo "❌ Rust < $RUST_MIN"; exit 1; fi

# Docker funciona
if ! docker info &>/dev/null; then echo "❌ Docker no responde"; exit 1; fi

# WSL2 kernel
if [[ ! $(uname -r) == *"WSL2"* ]]; then echo "❌ No estás en WSL2"; exit 1; fi

echo "✅ Todo perfecto – ready para Overkill!"
