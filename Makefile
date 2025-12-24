.PHONY: all clean

all: README.md

README.md:
	@echo "# Projet : Jeu de devinette de fichiers" > README.md
	@echo "" >> README.md
	@echo "Date et heure de génération : $$(date)" >> README.md
	@echo "" >> README.md
	@echo "Nombre de lignes dans guessinggame.sh : $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md
	@echo "" >> README.md
	@echo "## Description" >> README.md
	@echo "Ce projet est un jeu en Bash où l'utilisateur doit deviner le nombre de fichiers dans le répertoire courant." >> README.md

clean:
	rm -f README.md