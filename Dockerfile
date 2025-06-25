FROM ruby:3.4.4

RUN curl -sL https://deb.nodesource.com/setup_20.x | bash -
RUN apt-get update -qq && apt-get install -y nodejs postgresql-client build-essential

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY package.json package-lock.json ./
RUN npm install

COPY . .

CMD ["bash", "-c", "rm -f tmp/pids/server.pid && bin/dev"]
