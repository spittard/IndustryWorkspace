FROM python:3.12-slim

WORKDIR /workspace

RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Clone repo if not already mounted
ARG CLONE_REPO=false
RUN if [ "$CLONE_REPO" = "true" ]; then \
      git clone https://github.com/spittard/IndustryMatcher.git /workspace; \
    fi

CMD ["bash"]
