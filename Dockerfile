ARG RUBY_VERSION=3.4.12

FROM ruby:${RUBY_VERSION}-slim

# Empty uses the Gemfile's default Rails; CI sets it to test the oldest supported Rails
ARG RAILS_VERSION=
ENV RAILS_VERSION=${RAILS_VERSION}

RUN apt update && \
    apt install -y --no-install-recommends \
    build-essential \
    libyaml-dev \
    git \
    curl \
    libjemalloc2 \
    libvips \
    pkg-config \
    sqlite3

WORKDIR /workspace

COPY . .

RUN bundle install

CMD ["bundle", "exec", "rspec"]