DATE = formatdate( "YYYY.MM.DD", timestamp() )
APP = "forgejo-runner"
SOURCE = "https://gitea.com/gitea/runner-images"
variable "GIT_SHA" {}

variable "VERSION" {
  // renovate: datasource=docker depName=gitea/runner-images versioning=docker
  default = "ubuntu-26.04-v26.12.28"
}
PUBLISH_VERSION = regex("^ubuntu-[0-9.]+", VERSION)

group "default" {
  targets = ["image-local"]
}

target "image" {
  inherits = ["docker-metadata-action"]
  args = {
    VERSION = "${VERSION}"
  }
  labels = {
    "org.opencontainers.image.vendor" = "bjw-s"
    "org.opencontainers.image.source" = "https://github.com/bjw-s-labs/container-images"
    "org.opencontainers.image.created" = "${DATE}"
    "org.opencontainers.image.revision" = "${GIT_SHA}"
    "org.opencontainers.image.title" = "${APP}"
    "org.opencontainers.image.url" = "${SOURCE}"
    "org.opencontainers.image.version" = "${VERSION}"
  }
  no-cache = true
}

target "image-local" {
  inherits = ["image"]
  output = ["type=docker"]
  tags = ["${APP}:${PUBLISH_VERSION}"]
}

target "image-all" {
  inherits = ["image"]
  platforms = [
    "linux/amd64",
    "linux/arm64"
  ]
  tags = [
    "ghcr.io/bjw-s-labs/${APP}:sha-${GIT_SHA}",
    "ghcr.io/bjw-s-labs/${APP}:${PUBLISH_VERSION}",
  ]

}

target "docker-metadata-action" {}
