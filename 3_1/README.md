# Exercise 3.1: deployment pipeline

The express app from the course material is in express-app/. Every push
to the main branch builds a new image and pushes it to Docker Hub. The
workflow is in .github/workflows/deploy.yml at the root of this repo.

It uses the same steps as the course example: check out the code, log
in to Docker Hub, then build and push. The image is tagged
haseeb720/express-app:latest.

Two secrets have to exist in this repo before the workflow can run:
DOCKERHUB_USERNAME and DOCKERHUB_TOKEN. The token is made on Docker Hub
under Account Settings, Security. The Docker Hub repo haseeb720/express-app
has to exist too, and it has to be public.

The second half of the pipeline is Watchtower. It watches Docker Hub
and restarts the app when a new image shows up. The compose file for it
is watchtower.yml. Run it on the machine where the app should run:

```console
docker compose -f watchtower.yml up -d
```

I checked the app image builds and runs on this machine, but the
workflow itself has not run yet, because the Docker Hub secrets are
not set up.
