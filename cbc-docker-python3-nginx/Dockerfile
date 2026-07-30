FROM ubuntu:noble

# Set the frontend to noninteractive to avoid interactive prompts during the build
ENV DEBIAN_FRONTEND=noninteractive

# Create a new user 'developer'
RUN useradd developer -U -m -s /bin/bash

# Update the package list
RUN apt-get update

# Install necessary packages for HTTPS and CA certificates
RUN apt-get -y install apt-transport-https ca-certificates unzip curl supervisor

# Update the package list again
RUN apt-get update

# Install Python, pip, and git
RUN apt-get -y install python3 python3-pip git

# Symlink python -> python3 so both names work
RUN ln -sf /usr/bin/python3 /usr/bin/python

# Install Nginx
RUN apt-get -y install nginx

# Clean up the package lists
RUN apt-get clean && rm -rf /var/lib/apt/lists/*

# Install Python packages system-wide.
# These must cover every framework Podium scaffolds, because project containers
# are recreated from this image on each `podium up` — anything pip installed
# into a running container's filesystem is lost, so a framework that isn't here
# comes back to a 502 after a restart.
RUN pip3 install --break-system-packages fastapi uvicorn django flask gunicorn python-dotenv sqlalchemy psycopg2-binary PyMySQL pymongo redis pymemcache

# Copy Nginx configuration
COPY nginx/site.conf /etc/nginx/sites-enabled/default

# Expose port 80 to the outside world
EXPOSE 80

RUN chown -R developer:developer /home/developer

# Copy supervisor configuration files
COPY supervisor/supervisord.conf /etc/supervisor/conf.d/supervisord.conf

# Copy and enable the Python app startup script
COPY scripts/start-python-app.sh /usr/local/bin/start-python-app.sh
RUN chmod +x /usr/local/bin/start-python-app.sh

# Create supervisor log directory
RUN mkdir -p /var/log/supervisor

# Switch back to root to run services (since 'developer' might lack permissions)
USER root

# Start services with supervisor
CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]
