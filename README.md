# ThetaData Terminal Dockerized

> [ThetaData Terminal](https://www.thetadata.us/) is proprietary software owned by ThetaData and is subject to their [Terms and Conditions](https://www.thetadata.net/terms-and-conditions). This repository does not distribute or sublicense ThetaData's software — the JAR is downloaded directly from ThetaData's servers at build time. Users are responsible for ensuring their use complies with ThetaData's terms.
>
> This repository publishes only the Dockerfile — no pre-built images are distributed. Users are responsible for building their own image. This project is provided as-is, solely as an automation solution for running ThetaData Terminal in Docker. The author assumes no responsibility for the functioning of the software. Use at your own risk.

## Environment Variables

| Variable             | Description                  | Required |
|----------------------|------------------------------|----------|
| `THETADATA_USERNAME` | Your ThetaData username      | Yes      |
| `THETADATA_PASSWORD` | Your ThetaData password      | Yes      |

## Exposed Ports

| Port    | Description           |
|---------|-----------------------|
| `25503` | Default terminal port |

## Usage

### Build the image

```bash
docker build -t theta-data-terminal .
```

### Run with Docker

```bash
docker run -d \
  -e THETADATA_USERNAME=your_username \
  -e THETADATA_PASSWORD=your_password \
  -p 25503:25503 \
  theta-data-terminal
```

### Run with Docker Compose

Create a `.env` file:

```
THETADATA_USERNAME=your_username
THETADATA_PASSWORD=your_password
```

Add to `docker-compose.yml`:

```yaml
services:
  theta-terminal:
    build: .
    ports:
      - "25503:25503"
    environment:
      - THETADATA_USERNAME=${THETADATA_USERNAME}
      - THETADATA_PASSWORD=${THETADATA_PASSWORD}
```

Then run:

```bash
docker compose up -d
```

## License

The Dockerfile and associated configuration files in this repository are licensed under the [MIT License](LICENSE).
