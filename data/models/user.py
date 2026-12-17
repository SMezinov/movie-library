from datetime import datetime
from pydantic import BaseModel, Field, EmailStr


class User(BaseModel):
    user_id: int
    username: str
    role_name: str
    is_blocked: bool


class UserProfile(User):
    email: EmailStr
    created_at: datetime
    last_active_at: datetime | None = None


class LoginData(BaseModel):
    username: str = Field(min_length=1, max_length=50)
    password: str = Field(min_length=1)


class BlockUpdate(BaseModel):
    user_id: int
    is_blocked: bool