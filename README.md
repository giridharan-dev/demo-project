# Giridharan's DevOps Portfolio

A responsive static portfolio website served by Nginx in a Docker container. GitHub Actions builds the image, starts the container, runs an HTTP smoke test, and publishes the image to GitHub Container Registry (GHCR) when changes are pushed to `main`.

## Project overview

- **Frontend:** HTML5 and CSS3
- **Web server:** Nginx
- **Containerization:** Docker
- **CI/CD:** GitHub Actions
- **Image registry:** GitHub Container Registry

## Architecture

```text
Developer
   |
   | git push / pull request
   v
GitHub repository
   |
   v
GitHub Actions
   |
   +--> Build Docker image
   |
   +--> Start container
   |
   +--> HTTP smoke test (curl)
   |
   +--> On push to main only
          |
          v
       GitHub Container Registry (GHCR)
```

## Run locally

### Prerequisites

- Git
- Docker Engine or Docker Desktop

### Clone and build

```bash
git clone https://github.com/giridharan-dev/demo-project.git
cd demo-project
docker build -t portfolio-site .
```

### Start the container

```bash
docker run -d --name portfolio-site -p 8080:80 portfolio-site
```

Open [http://localhost:8080](http://localhost:8080).

### Check and stop

```bash
docker ps
docker logs portfolio-site
docker stop portfolio-site
docker rm portfolio-site
```

## CI/CD workflow

The workflow is defined in [`.github/workflows/build-and-run.yml`](.github/workflows/build-and-run.yml).

1. Runs for pull requests targeting `main`, pushes to `main`, and manual dispatch.
2. Builds the Docker image.
3. Starts the container and checks that the website returns a successful HTTP response.
4. Removes the test container, including after a failed test.
5. On pushes to `main` only, authenticates to GHCR using the built-in `GITHUB_TOKEN` and publishes `latest` and commit-SHA tags.

No Docker Hub credentials or manually created registry secrets are required.

### Pull the published image

After a successful push to `main`, the image is published as:

```bash
docker pull ghcr.io/giridharan-dev/demo-project:latest
docker run -d --name portfolio-site -p 8080:80 ghcr.io/giridharan-dev/demo-project:latest
```

GitHub may initially create the container package with private visibility. If you want others to pull it without authentication, change the package visibility to public in the package settings.

## Repository structure

```text
.
├── .github/
│   └── workflows/
│       └── build-and-run.yml
├── .dockerignore
├── Dockerfile
├── README.md
├── index.html
└── style.css
```

## What this project demonstrates

- Serving a static website with Nginx.
- Creating and running a Docker image.
- Automating image build and container smoke testing with GitHub Actions.
- Publishing versioned container images to GHCR.
- Documenting a repeatable local development workflow.

## Next improvements

- Add automated HTML and accessibility checks.
- Add a deployment stage to a cloud VM or static hosting platform.
- Add image vulnerability scanning.
- Add deployment health checks and rollback documentation.

## Author

**Giridharan**

- GitHub: [giridharan-dev](https://github.com/giridharan-dev)
- Email: [giridharann.dev@gmail.com](mailto:giridharann.dev@gmail.com)
