# Makefile
README.md: guessinggame.sh
	echo "# Guessing Game Project" > README.md
	echo "" >> README.md
	echo "## Run Information" >> README.md
	echo "" >> README.md
	echo "This README was generated on: $$(date)" >> README.md
	echo "" >> README.md
	echo "The number of lines in guessinggame.sh is: $$(wc -l < guessinggame.sh)" >> README.md
	echo "" >> README.md
	echo "To run the program use: \`bash guessinggame.sh\`" >> README.md

clean:
	rm -f README.md
