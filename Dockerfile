FROM python:3.12-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    wget \
    xz-utils \
    fonts-roboto \
    && rm -rf /var/lib/apt/lists/*

# Install Typst
ENV TYPST_VERSION=0.12.0
RUN wget -O typst.tar.xz https://github.com/typst/typst/releases/download/v${TYPST_VERSION}/typst-x86_64-unknown-linux-musl.tar.xz \
    && tar -xf typst.tar.xz \
    && mv typst-x86_64-unknown-linux-musl/typst /usr/local/bin/typst \
    && rm -rf typst*

# Set font path for system fonts (like Roboto)
ENV TYPST_FONT_PATHS=/usr/share/fonts

# Set work directory
WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install -r requirements.txt

# Copy source code
COPY src/ src/
COPY templates/ templates/

# Default command
CMD ["python", "src/main.py"]
