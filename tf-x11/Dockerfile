FROM tensorflow/tensorflow:latest-gpu-jupyter
LABEL maintainer="Todor Stoyanov"

WORKDIR /
#Installing Python, Jupyter, PyTorch 
###################################################
# 1. installing python2 and python3
RUN apt-get update && \
	apt install -y --no-install-recommends build-essential gcc python3-pip python3 python3-dev 
#install system tools, git, x11
RUN apt-get update && \
	apt install -y git x11-apps freeglut3-dev libglfw3-dev libxinerama-dev

# 1.1 uppgrade pip
RUN pip install --upgrade pip setuptools

# 2. installing jupyter, and a bunch of Science Python Packages
# packages taken from https://hub.docker.com/r/jupyter/datascience-notebook/
RUN pip install jupyter pandas matplotlib scipy numpy opencv-python pillow
RUN pip install gym

ARG user=tsv
ARG home=/home/$user
RUN groupadd -g 1000 $user
RUN useradd -d $home -s /bin/bash -m $user -u 1000 -g 1000 \
        && echo $user:ubuntu | chpasswd \
        && adduser $user sudo
WORKDIR $home
USER $user
ENV HOME $home

COPY entrypoint.sh .
ENTRYPOINT ["./entrypoint.sh"]
