# Mongo Blog Container

## Description

Ce projet consiste à créer une image Docker basée sur MongoDB qui initialise automatiquement une base de données `blog_db` avec une collection `posts` contenant des données de test.

Un validateur JSON Schema est également mis en place pour garantir l'intégrité des données.

---

## Lancer le projet

### Build de l'image

```bash
docker build -t blog-mongo:1.0.0 .
```

### Lancer le conteneur

```bash
docker run -d \
  --name mongo_blog_container \
  --env-file .env \
  -p 27017:27017 \
  blog-mongo:1.0.0
```

---

## Connexion et vérifications

### Se connecter à MongoDB

```bash
docker exec -it mongo_blog_container sh
```

## Publication sur Docker Hub

```bash
docker tag blog-mongo:1.0.0 <username>/blog-mongo:1.0.0
docker login
docker push <username>/blog-mongo:1.0.0
```

---

Version 1.0.0 - Avril 2026
