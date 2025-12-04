FROM r-base:latest

# Install system dependencies for pak
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    libcurl4-openssl-dev \
    libssl-dev \
    libxml2-dev \
    && rm -rf /var/lib/apt/lists/*

# Install pak
RUN R -e "install.packages('pak', repos = 'https://r-lib.github.io/p/pak/stable/')"

# Install plumber2 using pak
RUN R -e "pak::pak('posit-dev/plumber2')"
RUN R -e "pak::pak('thomasp85/fiery')"
RUN R -e "pak::pak('thomasp85/reqres')"

# Copy the required files
COPY plumber.R route.R ./

# Expose the default plumber port
EXPOSE 8000

# Run the plumber API
CMD ["Rscript", "plumber.R"]


