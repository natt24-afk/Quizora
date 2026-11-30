from datetime import datetime
from typing import List, Optional
from pydantic import BaseModel, ConfigDict


class RecentActivityItem(BaseModel):
    attempt_id: int
    student_id: int
    student_name: str
    student_email: str
    quiz_id: int
    quiz_title: str
    score: float
    max_score: float
    percentage: float
    is_passed: bool
    completed_at: Optional[datetime] = None
    time_ago: str = ""

    model_config = ConfigDict(from_attributes=True)


class TeacherDashboardStats(BaseModel):
    total_quizzes: int
    total_students: int
    passing_rate_percentage: float
    recent_activity: List[RecentActivityItem] = []
