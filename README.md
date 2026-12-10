# Building a data analysis pipeline

Adapted from [Software Carpentry](http://software-carpentry.org/).

This project counts the words in 4 novels and shows the 10 most common words of each book
in a [report](report/count_report.qmd).

Everything runs inside a Docker container, which has Python, Quarto and GNU Make installed.
You don't need to install anything else.

## Run the analysis

1. Clone this repository and `cd` into it:

    ```bash
    git clone <repository_url>
    cd <repository_name>
    ```

2. Open Docker Desktop, then start a terminal inside the container:

    ```bash
    docker compose run --rm ia4
    ```

    The first time, Docker downloads the image (a few minutes).

3. In the container's terminal, run the analysis:

    ```bash
    bash runall.sh
    ```

    The word counts and figures appear in `results/`,
    and the rendered report in `report/count_report.html`.

4. Type `exit` to leave the container.

## Exercise

Replace `runall.sh` with a "smarter" data analysis pipeline using GNU Make:

- `make all` does the same job as `bash runall.sh`
- `make clean` puts the repository back the way you found it

## What is in the container

- GNU Make
- Quarto
- Python 3.14, with the packages listed in `pyproject.toml` (`click`, `matplotlib`, `pandas`),
  installed with [uv](https://docs.astral.sh/uv/) from `uv.lock`
