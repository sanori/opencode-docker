# Cafe24 Docker Spec

Goal: 현재 사용중인 cafe24 웹 호스팅 사양에 맞는 image를 만들어서 simulation / testing 환경을 구축한다.

## Requirements

### 10G 광아우토만 FullSSD Plus 절약형의 사양
- PHP 8.4
- mariadb-10.6.5
- python 2.7.18

### 필요 기능

- apache2 기반 web server
  - log는 docker logs로 볼 수 있도록
  - log가 쌓이지 않도록 하는 목적 포함
- php를 script로 쓸 수는 없음
  - `php` command가 없음. `*.php`파일을 web service에서 사용하는 것만 가능
