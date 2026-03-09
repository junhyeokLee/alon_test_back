from pydantic import BaseModel
from typing import Generic, TypeVar, List, Optional
import math

T = TypeVar('T')

class Pagination(BaseModel):
    total_count: int
    current_page: int
    limit: int
    total_pages: int
    has_next_page: bool
    has_prev_page: bool

class PaginatedResponse(BaseModel, Generic[T]):
    success: bool = True
    data: List[T]
    pagination: Pagination

def create_pagination(total: int, skip: int, limit: int) -> Pagination:
    current_page = (skip // limit) + 1
    total_pages = math.ceil(total / limit) if limit > 0 else 0
    return Pagination(
        total_count=total,
        current_page=current_page,
        limit=limit,
        total_pages=total_pages,
        has_next_page=current_page < total_pages,
        has_prev_page=current_page > 1
    )
