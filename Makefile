VENV_DIR = .venv
PYTHON = $(VENV_DIR)/bin/python
UV = uv

.PHONY: run install clean

run: install
	uv run -m speech_to_text

install: $(VENV_DIR)
	$(UV) sync

$(VENV_DIR):
	$(UV) venv

clean:
	rm -rf $(VENV_DIR)
