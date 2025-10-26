main:
		@echo "USAGE:"
		@echo "- 'make docker_build':"
		@echo "- 'make docker_run':"
		@echo "- 'make docker_ssh':"

docker_build:
		@echo "NOTE: Requires 'buildwise.zip' in 'cwd'."
		@echo "See https://agileway.com.au/buildwise/download"
		docker build -t buildwise .

docker_run:
		docker run -p 80:80 -p 3618:3618 buildwise

docker_ssh:
		docker exec -it buildwise bash

open:
		@echo "admin:buildwise"
		open http://localhost:3618
