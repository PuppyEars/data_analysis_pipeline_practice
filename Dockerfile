# The computer for Individual Assignment 4: Python, Quarto and Make.
# Adapted from docker-uv-renv by Daniel Chen (MIT License)
# https://github.com/chendaniely/docker-uv-renv

# Start from a small Debian Linux with Python 3.14
FROM python:3.14-slim

# Install the programs the assignment needs:
# curl downloads Quarto, make runs your Makefile, nano edits files in a terminal
RUN apt-get update && apt-get install --yes --no-install-recommends \
    curl \
    make \
    nano \
  && rm -rf /var/lib/apt/lists/*

# Install Quarto, to render the report.
# dpkg --print-architecture gives amd64 or arm64, to match the computer.
RUN curl --location --output quarto.deb \
    https://github.com/quarto-dev/quarto-cli/releases/download/v1.11.9/quarto-1.11.9-linux-$(dpkg --print-architecture).deb \
  && apt-get install --yes ./quarto.deb \
  && rm quarto.deb

# Copy the uv program into the image (0.13.7 pins uv's version)
COPY --from=ghcr.io/astral-sh/uv:0.13.7 /uv /uvx /usr/local/bin/

# Your repository folder is mounted at /workspace,
# so the Python packages go in /opt/venv instead
WORKDIR /workspace
ENV UV_PROJECT_ENVIRONMENT=/opt/venv
COPY pyproject.toml uv.lock .python-version ./
# --locked: stop if uv.lock doesn't match pyproject.toml
RUN uv sync --locked

# Put the environment first on the PATH, so `python` is the one with the packages
ENV PATH="/opt/venv/bin:$PATH"

# Open a terminal when the container starts
CMD ["/bin/bash"]
