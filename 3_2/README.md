# Exercise 3.2: deployment pipeline to a cloud service

This builds on exercise 1.16. The workflow in
.github/workflows/deploy-cloud.yml runs on every push to main and calls
the deploy hook of the cloud service, so a new push redeploys the app.

It is not running yet. It needs the 1.16 deployment first: a cloud
service with the app running on it, and its deploy hook URL saved in
this repo as the secret RENDER_DEPLOY_HOOK_URL. The app itself is the
same express app as in exercise 3.1, and its Dockerfile is in
3_1/express-app/.

Once the cloud service exists, the README here will carry the link to
the running app.
