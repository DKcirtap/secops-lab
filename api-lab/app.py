from fastapi import FastAPI, Header, HTTPException
from typing import Optional

app = FastAPI(title="API Lab DevSecOps", version="0.2.0")


TOKENS = {
    "Bearer user-token": {
        "subject": "user-1",
        "role": "user",
        "allowed_user_id": 1
    },
    "Bearer admin-token": {
        "subject": "admin-1",
        "role": "admin",
        "allowed_user_id": None
    }
}


FAKE_USERS = {
    1: {
        "id": 1,
        "name": "User One",
        "role": "user"
    },
    2: {
        "id": 2,
        "name": "User Two",
        "role": "admin"
    }
}


def get_current_identity(authorization: Optional[str]):
    identity = TOKENS.get(authorization)

    if not identity:
        raise HTTPException(status_code=401, detail="Unauthorized")

    return identity


@app.get("/health")
def health():
    return {
        "status": "ok",
        "service": "api-lab",
        "version": "0.2.0"
    }


@app.get("/api/public")
def public():
    return {
        "message": "Endpoint público do laboratório DevSecOps"
    }


@app.get("/api/private")
def private(authorization: Optional[str] = Header(default=None)):
    identity = get_current_identity(authorization)

    return {
        "message": "Endpoint privado acessado com token válido",
        "subject": identity["subject"],
        "role": identity["role"]
    }


@app.get("/api/users/{user_id}")
def get_user(user_id: int, authorization: Optional[str] = Header(default=None)):
    identity = get_current_identity(authorization)

    user = FAKE_USERS.get(user_id)

    if not user:
        raise HTTPException(status_code=404, detail="User not found")

    if identity["role"] != "admin" and identity["allowed_user_id"] != user_id:
        raise HTTPException(status_code=403, detail="Forbidden")

    return user
