from datetime import datetime, timezone
from typing import List, Optional
from sqlalchemy import select, func, desc
from sqlalchemy.orm import selectinload
from sqlalchemy.ext.asyncio import AsyncSession

from app.models.quiz import Quiz
from app.models.user import User, UserRole
from app.models.attempt import QuizAttempt, AttemptStatus
from app.schemas.teacher import TeacherDashboardStats, RecentActivityItem


def format_time_ago(dt: Optional[datetime]) -> str:
    if not dt:
        return "Recently"
    now = datetime.now(timezone.utc)
    if dt.tzinfo is None:
        dt = dt.replace(tzinfo=timezone.utc)
    diff = now - dt
    seconds = int(diff.total_seconds())
    if seconds < 60:
        return "Just now"
    minutes = seconds // 60
    if minutes < 60:
        return f"{minutes} min ago" if minutes > 1 else "1 min ago"
    hours = minutes // 60
    if hours < 24:
        return f"{hours} hours ago" if hours > 1 else "1 hour ago"
    days = hours // 24
    if days == 1:
        return "Yesterday"
    if days < 30:
        return f"{days} days ago"
    return dt.strftime("%b %d, %Y")


class TeacherService:
    def __init__(self, db: AsyncSession):
        self.db = db

    async def get_dashboard_stats(self, teacher_id: int) -> TeacherDashboardStats:
        # 1. Total quizzes in system
        quiz_count_res = await self.db.execute(select(func.count(Quiz.id)))
        total_quizzes = quiz_count_res.scalar() or 0

        # 2. Total registered active students
        student_count_res = await self.db.execute(
            select(func.count(User.id)).where(User.role == UserRole.STUDENT, User.is_active == True)
        )
        total_students = student_count_res.scalar() or 0

        # 3. Passing rate % of all completed attempts
        total_completed_res = await self.db.execute(
            select(func.count(QuizAttempt.id)).where(QuizAttempt.status == AttemptStatus.COMPLETED)
        )
        total_completed = total_completed_res.scalar() or 0

        if total_completed > 0:
            passed_res = await self.db.execute(
                select(func.count(QuizAttempt.id)).where(
                    QuizAttempt.status == AttemptStatus.COMPLETED,
                    QuizAttempt.is_passed == True,
                )
            )
            total_passed = passed_res.scalar() or 0
            passing_rate = round((total_passed / total_completed) * 100.0, 1)
        else:
            passing_rate = 100.0

        # 4. Recent completed attempts with User & Quiz loaded
        recent_res = await self.db.execute(
            select(QuizAttempt)
            .options(selectinload(QuizAttempt.user), selectinload(QuizAttempt.quiz))
            .where(QuizAttempt.status == AttemptStatus.COMPLETED)
            .order_by(desc(QuizAttempt.completed_at), desc(QuizAttempt.id))
            .limit(10)
        )
        recent_attempts = list(recent_res.scalars().all())

        activity_items: List[RecentActivityItem] = []
        for att in recent_attempts:
            student_name = att.user.full_name if att.user else "Student"
            student_email = att.user.email if att.user else ""
            quiz_title = att.quiz.title if att.quiz else "Quiz"
            activity_items.append(
                RecentActivityItem(
                    attempt_id=att.id,
                    student_id=att.user_id,
                    student_name=student_name,
                    student_email=student_email,
                    quiz_id=att.quiz_id,
                    quiz_title=quiz_title,
                    score=att.score,
                    max_score=att.max_possible_score,
                    percentage=att.percentage,
                    is_passed=att.is_passed,
                    completed_at=att.completed_at,
                    time_ago=format_time_ago(att.completed_at),
                )
            )

        return TeacherDashboardStats(
            total_quizzes=total_quizzes,
            total_students=total_students,
            passing_rate_percentage=passing_rate,
            recent_activity=activity_items,
        )
