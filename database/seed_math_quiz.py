import asyncio
from app.database.connection import AsyncSessionLocal
from sqlalchemy import text
from app.core.security import hash_password

async def seed_math():
    async with AsyncSessionLocal() as s:
        # 1. Ensure Teacher User
        t = await s.execute(text("SELECT id FROM users WHERE role = 'TEACHER' OR role = 'teacher' LIMIT 1"))
        tid = t.scalar()
        if not tid:
            pwd = hash_password("Password123!")
            res = await s.execute(text("""
                INSERT INTO users (username, email, hashed_password, full_name, school_id, role, is_active)
                VALUES ('prof_math', 'math_teacher@quizora.com', :pwd, 'Prof. Alan Turing', 'TCH-2025-001', 'TEACHER', 1)
                RETURNING id
            """), {"pwd": pwd})
            tid = res.scalar()
            await s.commit()

        # 2. Ensure Category
        c = await s.execute(text("SELECT id FROM categories WHERE name = 'Mathematics'"))
        cid = c.scalar()
        if not cid:
            res = await s.execute(text("INSERT INTO categories (name, description) VALUES ('Mathematics', 'Fundamental arithmetic, algebra, and logic') RETURNING id"))
            cid = res.scalar()
            await s.commit()

        # 3. Check if Math Basics exists
        q = await s.execute(text("SELECT id FROM quizzes WHERE title = 'Math Basics'"))
        qid = q.scalar()
        if not qid:
            res = await s.execute(text("""
                INSERT INTO quizzes (title, description, category_id, creator_id, time_limit_minutes, passing_score, is_published)
                VALUES ('Math Basics', 'Fundamental arithmetic and algebra quiz designed to test mental math.', :cid, :tid, 10, 70.0, 1)
                RETURNING id
            """), {"cid": cid, "tid": tid})
            qid = res.scalar()

            questions = [
                ("What is 2 + 2?", [("3", 0), ("4", 1), ("5", 0), ("6", 0)]),
                ("What is 15 x 3?", [("35", 0), ("45", 1), ("55", 0), ("60", 0)]),
                ("What is 100 / 4?", [("20", 0), ("25", 1), ("30", 0), ("15", 0)]),
                ("Solve for x: x + 7 = 15", [("6", 0), ("7", 0), ("8", 1), ("9", 0)]),
                ("What is the square root of 64?", [("6", 0), ("7", 0), ("8", 1), ("9", 0)]),
                ("What is 9 x 9?", [("72", 0), ("81", 1), ("99", 0), ("89", 0)]),
                ("What is 50% of 240?", [("100", 0), ("110", 0), ("120", 1), ("140", 0)]),
                ("What is 12 + 28?", [("38", 0), ("40", 1), ("42", 0), ("50", 0)]),
                ("Solve for y: 2y = 18", [("7", 0), ("8", 0), ("9", 1), ("10", 0)]),
                ("What is 7 x 8?", [("54", 0), ("56", 1), ("58", 0), ("64", 0)])
            ]

            for i, (q_text, choices) in enumerate(questions, start=1):
                q_ins = await s.execute(text("""
                    INSERT INTO questions (quiz_id, question_text, question_type, points, order_num)
                    VALUES (:qid, :qt, 'multiple_choice', 1.0, :ord)
                    RETURNING id
                """), {"qid": qid, "qt": q_text, "ord": i})
                quest_id = q_ins.scalar()
                for c_text, is_c in choices:
                    await s.execute(text("""
                        INSERT INTO choices (question_id, choice_text, is_correct)
                        VALUES (:qst_id, :ct, :isc)
                    """), {"qst_id": quest_id, "ct": c_text, "isc": is_c})
            await s.commit()
            print("Successfully seeded Math Basics with 10 questions and choices in MariaDB!")
        else:
            print(f"Math Basics already exists with id {qid}")

if __name__ == "__main__":
    asyncio.run(seed_math())
