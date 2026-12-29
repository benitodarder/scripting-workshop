#!/bin/bash

# Verificar que se proporcionaron los dos parámetros requeridos
if [ $# -ne 2 ]; then
    echo "Uso: $0 <tarea-jira> <mensaje-commit>"
    echo "Ejemplo: $0 CEOPS-1447 \"update lock and readme\""
    exit 1
fi

# Guardar los parámetros en variables
JIRA_TASK=$1
COMMIT_MSG=$2

# Colorear la salida para mejor visualización
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Función para mostrar el progreso
show_step() {
    echo -e "\n${YELLOW}==== $1 ====${NC}"
}

# Función para verificar si el comando anterior se ejecutó correctamente
check_status() {
    if [ $? -ne 0 ]; then
        echo -e "\n❌ Error en el paso: $1"
        exit 1
    else
        echo -e "${GREEN}✅ Completado: $1${NC}"
    fi
}

# Paso 1: Commit y push en la rama actual (asumimos que es dev)
show_step "Commit y push en la rama actual"
git add .
check_status "git add"

git commit -m "$COMMIT_MSG" -m "Refs: $JIRA_TASK"
check_status "git commit"

git push
check_status "git push"

# Paso 2: Despliegue en stage
show_step "Despliegue en stage"
git checkout stage
check_status "git checkout stage"

git pull
check_status "git pull en stage"

git merge -m "chore(deploy): deploy on stage" -m "Refs: $JIRA_TASK" dev
check_status "merge dev -> stage"

git push
check_status "git push en stage"

# Paso 3: Despliegue en pro
show_step "Despliegue en pro"
git checkout pro
check_status "git checkout pro"

git pull
check_status "git pull en pro"

git merge -m "chore(deploy): deploy on pro" -m "Refs: $JIRA_TASK" stage
check_status "merge stage -> pro"

git push
check_status "git push en pro"

# Volver a la rama de desarrollo
git checkout dev
check_status "volver a rama dev"

echo -e "\n${GREEN}🚀 ¡Despliegue completado con éxito!${NC}"
echo "Resumen:"
echo "- Commit en dev: $COMMIT_MSG (Refs: $JIRA_TASK)"
echo "- Merge en stage: chore(deploy): deploy on stage (Refs: $JIRA_TASK)"
echo "- Merge en pro: chore(deploy): deploy on pro (Refs: $JIRA_TASK)"