FROM ubuntu:22.04

# Install dependencies for jhbuild & Meson builds
RUN apt-get update && apt-get install -y \
    git python3 python3-pip build-essential \
    pkg-config cmake ninja-build \
    && rm -rf /var/lib/apt/lists/*

# Create custom user and group
RUN groupadd -g 1234 customgroup && \
    useradd -m -u 1234 -g customgroup customuser

# Switch to custom user
USER customuser
WORKDIR /home/customuser

# Install jhbuild in user space
RUN git clone https://gitlab.gnome.org/GNOME/jhbuild.git /home/customuser/jhbuild && \
    cd /home/customuser/jhbuild && \
    ./autogen.sh --prefix=/home/customuser/.local && \
    make install && \
    echo 'export PATH=$HOME/.local/bin:$PATH' >> /home/customuser/.bashrc

# Copy project files
# COPY --chown=customuser:customgroup modules /home/customuser/modules
COPY --chown=customuser:customgroup my-moduleset.modules /home/customuser/my-moduleset.modules

# Create jhbuildrc
RUN printf "%s\n" \
    "moduleset = '/home/customuser/my-moduleset.modules'" \
    "modules = ['cmake-hello-world']" \
    "checkoutroot = '/home/customuser/checkout'" \
    "prefix = '/home/customuser/install'" \
    > /home/customuser/.jhbuildrc

# Ensure PATH is set
ENV PATH="/home/customuser/.local/bin:${PATH}"

CMD ["/bin/bash"]
