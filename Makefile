.PHONY: up env key config_clear setup composer_install down downv clean shell migrate

# 1) 컨테이너 기동(빌드 포함)
up:
	docker compose up -d --build

# 2) .env가 없으면 생성
env:
	test -f .env || cp .env.example .env

# 3) APP_KEY가 비어있을 때만 생성 주입
#    (이미 설정돼 있으면 건드리지 않음)
key:
	docker compose exec app sh -lc 'grep -qE "^APP_KEY=base64:.+" .env || php artisan key:generate'

# 4) 설정 캐시 정리
config_clear:
	docker compose exec app php artisan config:clear

# 원래 있던 타겟 유지
composer_install:
	docker compose run --rm app composer install

down:
	docker compose down --remove-orphans

downv:
	docker compose down --remove-orphans --volumes

clean:
	docker compose down --remove-orphans --volumes --rmi local

# 편의: 컨테이너 접속
shell:
	docker compose exec app sh

# 한번에 초기화(개발용): up → env → key → config_clear → composer_install
setup: up env key config_clear composer_install
	@echo "Setup complete ✅"

migrate:
	docker compose exec app php artisan migrate

generate_swagger:
	docker compose exec app php artisan l5-swagger:generate

make_request:
	docker compose exec app php artisan make:request Auth/LoginRequest

make_controller:
	docker compose exec app php artisan make:controller API/AuthController

make_service:
	docker compose exec app php artisan make:class App/Services/UserService

make_repository:
	docker compose exec app php artisan make:class App/Repositories/UserRepository

make_exception:
	docker compose exec app php artisan make:exception InvalidCredentialsException

make_values:
	docker compose exec app php artisan make:class App/Values/ApiToken

make_resources:
	docker compose exec app php artisan make:resource UserResource

composer_remove:
	docker compose exec app composer remove darkaonline/l5-swagger

file_rm:
	docker compose exec app composer require laravel/sanctum
cmd_php_artisan:
	docker compose exec app php artisan install:api

install_ide_helper:
	docker compose exec app composer require --dev barryvdh/laravel-ide-helper

exec_ide_helper:
	docker compose exec app php artisan ide-helper:models --write
