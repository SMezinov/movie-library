from datetime import date, datetime
from typing import Literal
from pydantic import BaseModel, Field, ConfigDict


class MovieData(BaseModel):
    model_config = ConfigDict(str_strip_whitespace=True)

    title: str = Field(min_length=1, max_length=255)
    director: str = Field(min_length=1, max_length=255)
    release_year: int = Field(ge=1888, le=date.today().year)


class Movie(MovieData):
    movie_id: int
    rating: float | None = Field(default=None, ge=0, le=10)
    rating_status: Literal['pending', 'completed', 'not_found', 'failed']
    created_at: datetime
    tmdb_id: int | None = None
    poster_path: str | None = None
    backdrop_path: str | None = None
    overview: str | None = None