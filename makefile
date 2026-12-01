.PHONY: all README.md
all: README.md

README.md: guessinggame.sh
	@echo '# Guessing Game' > README.md
	@echo '' >> README.md
	@echo "Date and time make was run: $$(date)" >> README.md
	@echo '' >> README.md
	@echo "Number of lines in guessinggame.sh: $$(wc -l < guessinggame.sh | tr -d '[:space:]')" >> README.md
