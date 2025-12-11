# Use Ubuntu as the base image
FROM ubuntu:22.04

# Avoid interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install Apache and basic tools
RUN apt-get update && \
    apt-get install -y apache2 curl wget vim && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Expose the default Apache port
EXPOSE 80

# Start Apache in the foreground
CMD ["apache2ctl", "-D", "FOREGROUND"]
