import os
import sys
from datetime import datetime

sys.path.append(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from dotenv import load_dotenv

load_dotenv(os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), '.env'))

import asyncio
from app.database.connection import AsyncSessionLocal
from app.models.attempt import QuizAttempt
from app.models.quiz import Quiz
from app.models.user import User
from sqlalchemy import select, delete

async def seed_attempts():
    async with AsyncSessionLocal() as session:
        # Find student
        student_res = await session.execute(select(User).where(User.username == 'mobilestudent1'))
        student = student_res.scalar_one_or_none()
        if not student:
            # Fallback to any student
            all_students = await session.execute(select(User))
            student = all_students.scalars().first()
            if not student:
                print("No student found in DB.")
                return

        print(f"Target student: {student.username} (id={student.id})")

        # Find quizzes
        quizzes_res = await session.execute(select(Quiz))
        quizzes = quizzes_res.scalars().all()
        quiz_map = {q.title: q for q in quizzes}

        # Clear existing attempts for this student if any
        await session.execute(delete(QuizAttempt).where(QuizAttempt.user_id == student.id))
        await session.commit()

        # Seed 3 attempts matching the reference layout
        attempts_to_add = []

        math_quiz = next((q for q in quizzes if "Math" in q.title), None)
        if math_quiz:
            attempts_to_add.append(
                QuizAttempt(
                    quiz_id=math_quiz.id,
                    user_id=student.id,
                    score=8.0,
                    max_possible_score=10.0,
                    percentage=80.0,
                    is_passed=True,
                    status="completed",
                    started_at=datetime(2025, 4, 25, 10, 0, 0),
                    completed_at=datetime(2025, 4, 25, 10, 8, 30),
                )
            )

        science_quiz = next((q for q in quizzes if "Science" in q.title), None)
        if science_quiz:
            attempts_to_add.append(
                QuizAttempt(
                    quiz_id=science_quiz.id,
                    user_id=student.id,
                    score=15.0,
                    max_possible_score=15.0,
                    percentage=100.0,
                    is_passed=True,
                    status="completed",
                    started_at=datetime(2025, 4, 24, 14, 0, 0),
                    completed_at=datetime(2025, 4, 24, 14, 13, 45),
                )
            )

        gk_quiz = next((q for q in quizzes if "General" in q.title), None)
        if gk_quiz:
            attempts_to_add.append(
                QuizAttempt(
                    quiz_id=gk_quiz.id,
                    user_id=student.id,
                    score=14.0,
                    max_possible_score=20.0,
                    percentage=70.0,
                    is_passed=True,
                    status="completed",
                    started_at=datetime(2025, 4, 20, 9, 30, 0),
                    completed_at=datetime(2025, 4, 20, 9, 44, 10),
                )
            )

        session.add_all(attempts_to_add)
        await session.commit()
        print(f"Successfully seeded {len(attempts_to_add)} sample attempts for user {student.username}!")

if __name__ == "__main__":
    asyncio.run(seed_attempts())
