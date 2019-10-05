MD = $(wildcard *.md)

NO_COLOR="\033[0m"
RED = "\033[38;5;009m"
GREEN = "\033[38;5;010m"
YELLOW = "\033[38;5;011m"
ORANGE = "\033[38;5;214m"
LIGHTPURPLE = "\033[38;5;177m"
PURPLE = "\033[38;5;135m"
CYAN = "\033[38;5;014m"
LIGHTGRAY = "\033[38;5;252m"
DARKGRAY = "\033[38;5;242m"
BRIGHTRED = "\033[91m"
BOLD = "\033[1m"

toc: gh-md-toc $(MD)
	@for f in $(MD) ; do \
		echo ""; \
		echo $(YELLOW)"gh-md-toc --insert "$$f$(DARKGRAY); \
		gh-md-toc --insert $$f; \
	done
	@echo $(GREEN)"TOC updated."


gh-md-toc:
	@echo $(RED)"gh-md-toc not found!"
	@echo $(ORANGE)"Downloading gh-md-toc"$(DARKGRAY)
	wget https://raw.githubusercontent.com/ekalinin/github-markdown-toc/master/gh-md-toc
	@echo $(GREEN)"gh-md-toc downloaded."
	@echo $(YELLOW)"Changing permissions."$(DARKGRAY)
	chmod a+x gh-md-toc
	@echo $(NO_COLOR)

clean:
	@echo $(RED)"Cleaning..."$(DARKGRAY)
	@echo "rm *.toc.*"
	@rm *.toc.* 2> /dev/null || true
	@echo "rm *.orig.*"
	@rm *.orig.* 2> /dev/null  || true

arch-clean: clean
	@echo $(DARKGRAY)"rm gh-md-toc"
	@rm gh-md-toc 2> /dev/null  || true
