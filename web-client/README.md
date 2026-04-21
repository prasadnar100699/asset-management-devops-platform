# React + TypeScript + Vite

This template provides a minimal setup to get React working in Vite with HMR and some ESLint rules.

Currently, two official plugins are available:

- [@vitejs/plugin-react](https://github.com/vitejs/vite-plugin-react/blob/main/packages/plugin-react/README.md) uses [Babel](https://babeljs.io/) for Fast Refresh
- [@vitejs/plugin-react-swc](https://github.com/vitejs/vite-plugin-react-swc) uses [SWC](https://swc.rs/) for Fast Refresh

## Expanding the ESLint configuration

If you are developing a production application, we recommend updating the configuration to enable type aware lint rules:

- Configure the top-level `parserOptions` property like this:

```js
   parserOptions: {
    ecmaVersion: 'latest',
    sourceType: 'module',
    project: ['./tsconfig.json', './tsconfig.node.json'],
    tsconfigRootDir: __dirname,
   },
```

- Replace `plugin:@typescript-eslint/recommended` to `plugin:@typescript-eslint/recommended-type-checked` or `plugin:@typescript-eslint/strict-type-checked`
- Optionally add `plugin:@typescript-eslint/stylistic-type-checked`
- Install [eslint-plugin-react](https://github.com/jsx-eslint/eslint-plugin-react) and add `plugin:react/recommended` & `plugin:react/jsx-runtime` to the `extends` list

# Frontend Docker Configuration

## Overview
This directory contains the Docker configuration files for the frontend web client of the Asset Management Application. Docker is used to containerize the frontend application for consistent deployment across environments.

---

## Files
- `Dockerfile`: Defines the Docker image for the frontend web client.
- `docker-compose.yml`: Defines the services and their configurations for local development.
- `nginx/`: Contains the Nginx configuration for serving the frontend.

---

## Usage

### Prerequisites
- Install [Docker](https://www.docker.com/) and [Docker Compose](https://docs.docker.com/compose/).

### Steps
1. **Build Docker Image**:
   ```bash
   docker build -t frontend-client .
   ```
2. **Run Docker Container**:
   ```bash
   docker run -d -p 3000:80 frontend-client
   ```
3. **Use Docker Compose**:
   ```bash
   docker-compose up -d
   ```

---

## Best Practices
- Use multi-stage builds to reduce image size.
- Keep Docker images updated with security patches.
- Use `.dockerignore` to exclude unnecessary files.

---

## Contact
For any questions or issues, please contact the repository maintainers.
