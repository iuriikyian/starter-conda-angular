#!/usr/bin/env bash

export ANGULAR_CLI=@angular/cli@22
export ENV_NAME=$(awk '$1 == "name:" {print $2; exit}' environment.yml)

echo creating conda env: $ENV_NAME

# Configure conda
source "$(conda info --base)/etc/profile.d/conda.sh"

# Create the environment if missing, then activate it
if ! conda env list | awk '{print $1}' |  grep -qF "$ENV_NAME"; then
  conda env create -f environment.yml || return 1
fi

conda activate $ENV_NAME
# Install Angular CLI if it
if [[ ! -x "$CONDA_PREFIX/bin/ng" ]]; then
  npm install -g --prefix $CONDA_PREFIX $ANGULAR_CLI
fi

 #conda env list | awk '{print $1}' |  grep -xF "$ENV_NAME"