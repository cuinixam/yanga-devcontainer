# Use official Python 3.13 Alpine image for minimal size with latest Python
FROM python:3.13-alpine

# Set labels for metadata
LABEL maintainer="cuinixam"
LABEL description="Minimal development image with C/C++ build tools, Python 3.13, pypeline-runner, and yanga"

# Install build essentials and C/C++ development tools
RUN apk update && apk add --no-cache \
    # Version control
    git \
    # C/C++ compilers and tools
    gcc \
    g++ \
    clang \
    clang-dev \
    make \
    cmake \
    ninja \
    cppcheck \
    # Additional utilities (musl-dev needed for C/C++ compilation)
    musl-dev \
    bash \
    ca-certificates \
    && rm -rf /var/cache/apk/*

# Install pipx for root user
RUN python3 -m pip install --no-cache-dir pipx

# Create a non-root user for better security
RUN addgroup -g 1000 devuser && \
    adduser -D -u 1000 -G devuser devuser

# Switch to non-root user
USER devuser
WORKDIR /home/devuser

# Update PATH for devuser to include pipx binaries
ENV PATH="/home/devuser/.local/bin:${PATH}"

# Install pypeline-runner and yanga via pipx as devuser
RUN pipx install pypeline-runner && \
    pipx install yanga

# Default command
CMD ["/bin/bash"]
