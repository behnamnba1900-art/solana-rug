FROM python:3.12-slim

# Install solana-rug from PyPI
RUN pip install solana-rug

# Copy entrypoint script
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Set default environment variables
ENV WATCH_INTERVAL=300
ENV SOLANA_RUG_HISTORY_DB=/data/history.sqlite3

# Define volume mount point for persistent data
VOLUME /data

# Command to run the entrypoint script
CMD ["/entrypoint.sh"]
