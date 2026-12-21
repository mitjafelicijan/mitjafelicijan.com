include makext.mk

help: .help

MAKEFLAGS+=-j2

dev: watch server # Starts a development server

watch:
	find . -type f \( -name "*.html" -o -name "*.js" -o -name "*.md" -o -name "*.yaml" -o -name "*.css" -o -name "*.xml" \) | entr jbmafp -b

server:
	jbmafp -s

deploy:
	-rm public/
	jbmafp --build
	rsync -avz --delete --progress ./public/ web@mitjafelicijan.com:/home/web/htdocs/
