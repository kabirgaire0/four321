# four321
KMS for myself

# docs and plans
https://www.notion.so/four321-notes-2a724cdf0138800eb83dfaf36aec7dfa


# Development
ENV=dev docker-compose up --build

# Production
ENV=prod docker-compose up --build


```
fullstack-app/
├── back/
│   ├── backend/
│   │   ├── app/
│   │   │   └── main.py
│   │   └── requirements.txt
│   └── Dockerfile.backend
├── front/
│   ├── frontend/
│   │   ├── src/
│   │   │   └── App.jsx
│   │   └── public/
│   │       └── vite.svg
│   └── Dockerfile.frontend
├── infra/
│   └── main.tf
├── scripts/
├── docker-compose.yml
└── .env
```
