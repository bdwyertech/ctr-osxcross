FROM alpine:3.23

RUN apk add bash clang curl git gcc gtk+3.0-dev libc++-dev musl-dev musl-fts

RUN git clone --depth 1 https://github.com/tpoechtrager/osxcross.git /osxcross

ARG OSX_VERSION_MIN=10.14
ARG OSX_TAR='MacOSX11.1.sdk.tar.xz'

RUN curl -sfLo /osxcross/tarballs/${OSX_TAR} https://github.com/bdwyertech/dkr-crosscompile/releases/download/macsdk/${OSX_TAR} \
    && apk add --no-cache --virtual .build-deps build-base bsd-compat-headers clang-dev cmake libxml2-dev openssl-dev musl-fts-dev python3 xz \
    && OSX_VERSION_MIN=${OSX_VERSION_MIN} UNATTENDED=1 /osxcross/build.sh \
    && rm -f /osxcross/tarballs/${OSX_TAR} \
    && rm -rf /osxcross/build \
    && apk del .build-deps
