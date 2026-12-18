PYTHON ?= python3

.PHONY: render serve

render:
	@set -e; cd src; \
	out=$$(mktemp -d); \
	trap 'find "$$out" -type f -name "*.html" -delete; rmdir "$$out"' EXIT; \
	$(PYTHON) -X utf8 -W 'ignore:invalid escape sequence:SyntaxWarning' \
		tools/jemdoc -c mysite.conf -o "$$out/" *.jemdoc; \
	mv "$$out"/*.html ../

serve: render
	$(PYTHON) -m http.server 8000 --bind 127.0.0.1
