# docker-node

Ubuntu-based Node.js images for CI and local development, published as
[`webgang/node`](https://hub.docker.com/r/webgang/node) on Docker Hub.

Every image has Node.js and npm (from NodeSource), the AWS CLI v2, git, zip,
unzip, curl and build-essential, and uses `/www` as the working directory.
They run as root.

| Variant      | Adds                                              | Platforms     |
| ------------ | ------------------------------------------------- | ------------- |
| `slim`       |                                                   | amd64, arm64  |
| `utils`      | openssh-client                                    | amd64, arm64  |
| `playwright` | openssh-client, Playwright with all browsers      | amd64, arm64  |
| `chrome`     | Google Chrome stable                              | amd64         |
| `dind`       | Docker CLI, buildx and compose plugins            | amd64, arm64  |

`dind` is a client for use with a `docker:dind` service. It does not run a
daemon.

## Tags

For each Node.js major in `versions.json`:

- `<major>-<variant>`, for example `24-slim`; moves with every rebuild
- `<major>-<variant>-<yyyymmdd>`, for example `24-slim-20261219`
- `<major>-<variant>-<tag>` when built from a git tag

The newest major is also published as `<variant>` (`slim`, `utils`, ...), and
`latest` is the newest `slim`. Images are rebuilt every Monday to pick up
Ubuntu and Node.js security updates, so pin a dated tag or a digest if you need
a fixed image.

## Usage

```yaml
# .gitlab-ci.yml
build:
  image: webgang/node:24-slim
  script:
    - npm ci
    - npm test
```

```sh
docker run --rm -v "$PWD":/www webgang/node:24-slim npm ci
```

Yarn is not installed; add it with `npm install -g yarn`.

The `playwright` image has the Playwright version set by `PLAYWRIGHT_VERSION`
(see `playwright/Dockerfile`) installed globally. Use the same version in your
project, because the browsers are matched to it.

## Building

The build context is the repository root:

```sh
docker build -f slim/Dockerfile --build-arg NODE_MAJOR=24 -t webgang/node:24-slim .
tests/smoke.sh webgang/node:24-slim slim 24
```

The Node.js and Docker apt repositories and the Chrome repository are added
with their signing keys checked against pinned fingerprints. The AWS CLI zip is
verified against its detached signature; the version is set in
`common/awscli.sh`.

To change the Node.js versions that are built, edit `versions.json`.

## CI

Pull requests build the newest major of every variant for amd64 and run
`tests/smoke.sh`. Pushes to `main`, `v*` tags and the weekly schedule build all
majors for amd64 and arm64 and push to Docker Hub. This needs the repository
secrets `DOCKERHUB_USERNAME` and `DOCKERHUB_TOKEN`. The repository variable
`DOCKERHUB_NAMESPACE` overrides the default namespace `webgang`.

## License

MIT
