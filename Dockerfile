# use the alpine linux container as the basis
FROM alpine:3.25 AS zola

# install the zola executable into the container (pinned, as new minor versions of zola might be incompatible)
RUN apk add "zola~0.23"

# install libc compatibility for tailwindcss
RUN apk add libc6-compat

# install uglify-js, tailwindcss and daisyui (including their nodejs dependency)
RUN apk add nodejs npm
RUN npm install -g uglify-js
RUN npm install -g tailwindcss@4.1.6 @tailwindcss/cli@4.1.6 daisyui@5.1.23


FROM zola AS zola_ci

# install the tools needed to use the image as job container in a CI workflow (the checkout action needs git and node)
RUN apk add bash git
