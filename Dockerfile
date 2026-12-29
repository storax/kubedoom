FROM golang:1.27.5-alpine AS build-kubedoom
WORKDIR /src
COPY go.mod kubedoom.go ./
RUN CGO_ENABLED=0 go build -o /kubedoom .

FROM debian:trixie-slim AS build-doom
RUN apt-get update && apt-get install -y --no-install-recommends \
  build-essential \
  libsdl-mixer1.2-dev \
  libsdl-net1.2-dev
COPY dockerdoom /dockerdoom
WORKDIR /dockerdoom/trunk
# Leave out libsamplerate, an optional library that this version of Doom doesn't compile with
RUN ./configure ac_cv_lib_samplerate_src_new=no && make -j"$(nproc)" && make install

FROM debian:trixie-slim
ARG VNCPASSWORD=idbehold
# Debian keeps the Doom shareware game file in non-free
RUN sed -i 's/^Components: main$/Components: main non-free/' /etc/apt/sources.list.d/debian.sources \
  && apt-get update && apt-get install -y --no-install-recommends \
  doom-wad-shareware \
  libsdl-mixer1.2 \
  libsdl-net1.2 \
  netcat-openbsd \
  x11vnc \
  xvfb \
  && rm -rf /var/lib/apt/lists/* \
  && ln -s /usr/share/games/doom/doom1.wad /root/doom1.wad \
  && mkdir /root/.vnc && x11vnc -storepasswd "${VNCPASSWORD}" /root/.vnc/passwd
COPY --from=registry.k8s.io/kubectl:v1.37.4 /bin/kubectl /usr/bin/kubectl
COPY --from=build-kubedoom /kubedoom /usr/bin/kubedoom
COPY --from=build-doom /usr/local/games/psdoom /usr/local/games/psdoom
# Draw without OpenGL. There's no graphics card, so it would use a lot of CPU
ENV SDL_RENDER_DRIVER=software SDL_FRAMEBUFFER_ACCELERATION=0
WORKDIR /root
ENTRYPOINT ["/usr/bin/kubedoom"]
