#!/bin/bash

#allow local bindings to the xserver
xhost local:docker

#run docker image
docker run --runtime=nvidia -it \
  --user=$(id -u $USER):$(id -g $USER) \
  -e DISPLAY \
  -e XAUTHORITY \
  -h $HOSTNAME \
  --volume="/tmp/.X11-unix:/tmp/.X11-unix:rw" \
  --volume="/home/tsv/mbrl_ws:/home/tsv/mbrl_ws" \
  tstoyanov/mb-rl bash

