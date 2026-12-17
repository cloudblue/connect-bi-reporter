FROM cloudblueconnect/connect-extension-runner:31.0

# poetry update resolves from pyproject.toml. poetry.lock is for CI and development, and the
# Poetry in this image doesn't read its format cleanly.
COPY pyproject.toml /install_temp/.
WORKDIR /install_temp
RUN poetry update && poetry install --no-root
COPY package*.json /extension/.
WORKDIR /extension
RUN if [ -f "/extension/package.json" ]; then npm install; fi
