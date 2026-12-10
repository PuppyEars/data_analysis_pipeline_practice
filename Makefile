BOOKS := isles abyss last sierra
COUNTS := $(addprefix results/,$(addsuffix .dat,$(BOOKS)))
FIGURES := $(addprefix results/figure/,$(addsuffix .png,$(BOOKS)))

.PHONY: all clean

all: report/count_report.html

# Count words in a book.
results/%.dat: data/%.txt scripts/wordcount.py
	python scripts/wordcount.py --input_file=$< --output_file=$@

# Plot the word counts for a book.
results/figure/%.png: results/%.dat scripts/plotcount.py
	python scripts/plotcount.py --input_file=$< --output_file=$@

# Keep the count files so Make can reuse them on later runs.
.SECONDARY: $(COUNTS)

# Render the report from its source and the four plots.
report/count_report.html: report/count_report.qmd $(FIGURES)
	quarto render $<

# Remove generated files while keeping the template's README files.
clean:
	rm -f $(COUNTS) $(FIGURES) report/count_report.html
	rm -rf report/count_report_files