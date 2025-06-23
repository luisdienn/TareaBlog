FROM ruby:3.2.2

RUN apt-get update -yqq \
  && apt-get install -yqq --no-install-recommends curl gnupg \
  && curl -fsSL https://deb.nodesource.com/setup_18.x | bash - \
  && apt-get install -yqq --no-install-recommends nodejs postgresql-client yarn


WORKDIR /usr/src/app

COPY . /usr/src/app

RUN bundle install

CMD ["rails", "s", "-b", "0.0.0.0"]
