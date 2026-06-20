FROM ubuntu:noble

# Set the frontend to noninteractive to avoid interactive prompts during the build
ENV DEBIAN_FRONTEND=noninteractive

# Create a new user 'developer'
RUN useradd developer -U -m -s /bin/bash

# Update the package list
RUN apt-get update

# Install base packages
RUN apt-get -y install apt-transport-https ca-certificates unzip curl supervisor git build-essential python3

# Install Node.js 22 LTS via NodeSource
RUN curl -fsSL https://deb.nodesource.com/setup_22.x | bash -
RUN apt-get install -y nodejs

# Enable corepack for yarn/pnpm support
RUN corepack enable

# Install Nginx
RUN apt-get -y install nginx

# Clean up the package lists
RUN apt-get clean && rm -rf /var/lib/apt/lists/*

# Copy Nginx configuration
COPY nginx/site.conf /etc/nginx/sites-enabled/default

# Expose port 80 to the outside world
EXPOSE 80

RUN chown -R developer:developer /home/developer

# Copy supervisor configuration
COPY supervisor/supervisord.conf /etc/supervisor/conf.d/supervisord.conf

# Copy and enable the Node app startup script
COPY scripts/start-node-app.sh /usr/local/bin/start-node-app.sh
RUN chmod +x /usr/local/bin/start-node-app.sh

# Create supervisor log directory
RUN mkdir -p /var/log/supervisor

# Switch back to root to run services
USER root

# Start services with supervisor
CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]
