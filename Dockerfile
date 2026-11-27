FROM pufferpanel/pufferpanel:latest

# Switch to root to set up startup script and permissions
USER root

COPY start.sh /start.sh
RUN chmod +x /start.sh

# Render defaults to port 10000 for web traffic
EXPOSE 10000

ENTRYPOINT ["/bin/sh", "/start.sh"]
