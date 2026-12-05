from fastapi import Depends, FastAPI, HTTPException, status
from fastapi.security import OAuth2PasswordRequestForm
from sqlalchemy.orm import Session

import auth
import models
import schemas
from database import Base, engine, get_db
from models import Category, TaskItem, User
from schemas import (
    CategoryCreate,
    CategoryResponse,
    CategoryUpdate,
    RegisterRequest,
    TaskCreate,
    TaskResponse,
    TaskUpdate,
    TokenResponse,
    UserResponse,
)

Base.metadata.create_all(bind=engine)

app = FastAPI(
    title="Week 5 & 6 API - Auth & CRUD",
    description="FastAPI with JWT Authentication and protected CRUD endpoints for Tasks and Categories.",
    version="1.1.0",
)


@app.get("/", tags=["Health"])
def root():
    return {"status": "ok", "docs": "/docs"}


@app.post(
    "/auth/register",
    response_model=UserResponse,
    status_code=status.HTTP_201_CREATED,
    tags=["Auth"],
)
def register(payload: RegisterRequest, db: Session = Depends(get_db)):
    existing_user = (
        db.query(User)
        .filter((User.username == payload.username) | (User.email == payload.email))
        .first()
    )
    if existing_user:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Username or email already registered",
        )

    new_user = User(
        username=payload.username,
        email=payload.email,
        password_hash=auth.hash_password(payload.password),
    )
    db.add(new_user)
    db.commit()
    db.refresh(new_user)
    return new_user


@app.post("/auth/login", response_model=TokenResponse, tags=["Auth"])
def login(
    form_data: OAuth2PasswordRequestForm = Depends(),
    db: Session = Depends(get_db),
):
    user = db.query(User).filter(User.username == form_data.username).first()
    if not user or not auth.verify_password(form_data.password, user.password_hash):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid username or password",
            headers={"WWW-Authenticate": "Bearer"},
        )

    access_token = auth.create_access_token(data={"sub": str(user.id)})
    return {"access_token": access_token, "token_type": "bearer"}


@app.post(
    "/tasks",
    response_model=TaskResponse,
    status_code=status.HTTP_201_CREATED,
    tags=["Tasks (Protected)"],
)
def create_task(
    payload: TaskCreate,
    db: Session = Depends(get_db),
    current_user: User = Depends(auth.get_current_user),
):
    task = TaskItem(
        title=payload.title,
        description=payload.description,
        is_completed=payload.is_completed,
        owner_id=current_user.id,
    )
    db.add(task)
    db.commit()
    db.refresh(task)
    return task


@app.get("/tasks", response_model=list[TaskResponse], tags=["Tasks (Protected)"])
def get_tasks(
    db: Session = Depends(get_db),
    current_user: User = Depends(auth.get_current_user),
):
    return db.query(TaskItem).filter(TaskItem.owner_id == current_user.id).all()


@app.get("/tasks/{task_id}", response_model=TaskResponse, tags=["Tasks (Protected)"])
def get_task(
    task_id: int,
    db: Session = Depends(get_db),
    current_user: User = Depends(auth.get_current_user),
):
    task = (
        db.query(TaskItem)
        .filter(TaskItem.id == task_id, TaskItem.owner_id == current_user.id)
        .first()
    )
    if not task:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Task not found")
    return task


@app.put("/tasks/{task_id}", response_model=TaskResponse, tags=["Tasks (Protected)"])
def update_task(
    task_id: int,
    payload: TaskUpdate,
    db: Session = Depends(get_db),
    current_user: User = Depends(auth.get_current_user),
):
    task = (
        db.query(TaskItem)
        .filter(TaskItem.id == task_id, TaskItem.owner_id == current_user.id)
        .first()
    )
    if not task:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Task not found")

    if payload.title is not None:
        task.title = payload.title
    if payload.description is not None:
        task.description = payload.description
    if payload.is_completed is not None:
        task.is_completed = payload.is_completed

    db.commit()
    db.refresh(task)
    return task


@app.delete(
    "/tasks/{task_id}",
    status_code=status.HTTP_204_NO_CONTENT,
    tags=["Tasks (Protected)"],
)
def delete_task(
    task_id: int,
    db: Session = Depends(get_db),
    current_user: User = Depends(auth.get_current_user),
):
    task = (
        db.query(TaskItem)
        .filter(TaskItem.id == task_id, TaskItem.owner_id == current_user.id)
        .first()
    )
    if not task:
        raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Task not found")

    db.delete(task)
    db.commit()
    return None


@app.post(
    "/api/Categories",
    response_model=CategoryResponse,
    status_code=status.HTTP_201_CREATED,
    tags=["Categories (Protected)"],
)
def create_category(
    payload: CategoryCreate,
    db: Session = Depends(get_db),
    current_user: User = Depends(auth.get_current_user),
):
    new_category = Category(
        name=payload.name,
        description=payload.description,
        owner_id=current_user.id,
    )
    db.add(new_category)
    db.commit()
    db.refresh(new_category)
    return new_category


@app.get(
    "/api/Categories",
    response_model=list[CategoryResponse],
    tags=["Categories (Protected)"],
)
def get_categories(
    db: Session = Depends(get_db),
    current_user: User = Depends(auth.get_current_user),
):
    return db.query(Category).filter(Category.owner_id == current_user.id).all()


@app.put(
    "/api/Categories/{category_id}",
    response_model=CategoryResponse,
    tags=["Categories (Protected)"],
)
def update_category(
    category_id: int,
    payload: CategoryUpdate,
    db: Session = Depends(get_db),
    current_user: User = Depends(auth.get_current_user),
):
    category = (
        db.query(Category)
        .filter(Category.id == category_id, Category.owner_id == current_user.id)
        .first()
    )
    if not category:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND, detail="Category not found"
        )

    if payload.name is not None:
        category.name = payload.name
    if payload.description is not None:
        category.description = payload.description

    db.commit()
    db.refresh(category)
    return category


@app.delete(
    "/api/Categories/{category_id}",
    status_code=status.HTTP_204_NO_CONTENT,
    tags=["Categories (Protected)"],
)
def delete_category(
    category_id: int,
    db: Session = Depends(get_db),
    current_user: User = Depends(auth.get_current_user),
):
    category = (
        db.query(Category)
        .filter(Category.id == category_id, Category.owner_id == current_user.id)
        .first()
    )
    if not category:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND, detail="Category not found"
        )

    db.delete(category)
    db.commit()
    return None