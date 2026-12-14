#!/bin/bash
# This is the public-facing version.
set -ex

export LD_LIBRARY_PATH=$(python3 -c 'import sysconfig; print(sysconfig.get_config_var("LIBDIR"))')

if [ -n "$HUGGING_FACE_HUB_TOKEN" ]; then
  uvx hf auth login --token "$HUGGING_FACE_HUB_TOKEN"
fi

CARGO_TARGET_DIR=/app/target cargo install --features cuda moshi-server@0.6.4

# Subtle detail here: We use the full path to `moshi-server` because there is a `moshi-server` binary
# from the `moshi` Python package. We'll fix this conflict soon.
/root/.cargo/bin/moshi-server $@