FROM mcr.microsoft.com/devcontainers/python:1-3.12-bookworm

# The base image ships a Yarn apt source whose signing key has expired, which
# makes `apt-get update` (run by the docker-in-docker feature) fail. The lab
# doesn't need Yarn, so drop the source before features are installed.
RUN rm -f /etc/apt/sources.list.d/yarn.list /etc/apt/sources.list.d/yarn*.list
