FROM python:3.15-alpine@sha256:0f9552bb28711333da16915ec146f5e6bb44a7fdac9ced15dc17c2e0206346dd

ENV PORT 3000

WORKDIR /usr/src/app

# Create app directory
WORKDIR /usr/src/app/

COPY Pipfile .
COPY Pipfile.lock .

# Install reqs
RUN pip install pipenv
RUN apk add build-base && \
	pipenv lock -r > requirements.txt && \
	pip install -r requirements.txt && \
	apk del build-base

COPY . .

USER 1000

CMD [ "python", "/usr/src/app/app.py" ]