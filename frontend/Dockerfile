# 1단계: Flutter 빌드 환경
FROM debian:bookworm-slim AS build-env

# 필수 패키지 설치
RUN apt-get update && apt-get install -y \
    curl \
    git \
    unzip \
    xz-utils \
    libglu1-mesa \
    ca-certificates \
    sudo \
    && rm -rf /var/lib/apt/lists/*

# 비루트 사용자 생성 (Flutter 경고 방지 및 보안강화)
RUN useradd -m -s /bin/bash flutteruser
USER flutteruser
WORKDIR /home/flutteruser

# Flutter SDK 설치 (더 최신 안정 버전으로 업그레이드하여 Dart SDK 3.1+ 확보)
ENV FLUTTER_HOME=/home/flutteruser/flutter
ENV PATH=$FLUTTER_HOME/bin:$PATH

RUN git clone https://github.com/flutter/flutter.git -b stable $FLUTTER_HOME

# 웹 빌드 도구 준비
RUN flutter precache --web

# 소스 코드 복사 및 빌드
WORKDIR /home/flutteruser/app
COPY --chown=flutteruser:flutteruser . .

RUN flutter pub get
RUN flutter build web --release

# 2단계: Nginx를 이용한 정적 파일 서빙
FROM nginx:stable-alpine
COPY --from=build-env /home/flutteruser/app/build/web /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
