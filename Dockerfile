# Ubuntu-based image with Python 3.13, Python 3.11, and build tools
FROM ubuntu:24.04

# Set labels for metadata
LABEL maintainer="cuinixam"
LABEL description="Development image with C/C++ build tools, Python 3.11 & 3.13, pypeline-runner, and yanga"

# Avoid interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install Python 3.13, Python 3.11, and build tools
RUN apt-get update && apt-get install -y --no-install-recommends \
    software-properties-common \
    && add-apt-repository -y ppa:deadsnakes/ppa \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
    # Python versions
    python3.13 \
    python3.13-venv \
    python3.11 \
    python3.11-venv \
    # Version control
    git \
    # C/C++ compilers and tools
    gcc \
    g++ \
    clang \
    make \
    cmake \
    ninja-build \
    cppcheck \
    # Additional utilities
    bash \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Set Python 3.13 as default and install pip/pipx
RUN update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.13 1 \
    && python3 -m ensurepip --upgrade \
    && python3 -m pip install --no-cache-dir pipx

# Create a non-root user for better security
RUN useradd -m -s /bin/bash devuser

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
