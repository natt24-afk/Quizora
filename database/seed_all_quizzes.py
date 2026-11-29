import asyncio
from app.database.connection import AsyncSessionLocal
from sqlalchemy import text
from app.core.security import hash_password

async def seed_all():
    async with AsyncSessionLocal() as s:
        # 1. Get or create Teacher User
        t = await s.execute(text("SELECT id FROM users WHERE role = 'TEACHER' OR role = 'teacher' LIMIT 1"))
        tid = t.scalar()
        if not tid:
            pwd = hash_password("Password123!")
            res = await s.execute(text("""
                INSERT INTO users (username, email, hashed_password, full_name, school_id, role, is_active)
                VALUES ('prof_alan', 'teacher@quizora.com', :pwd, 'Prof. Alan Turing', 'TCH-2025-001', 'TEACHER', 1)
            """), {"pwd": pwd})
            tid = res.lastrowid
            await s.commit()

        # 2. Categories
        cat_map = {}
        for cat_name, cat_desc in [
            ("Math", "Fundamental arithmetic, algebra, and logic"),
            ("Science", "Biology, Chemistry, Physics, and Earth Sciences"),
            ("General", "History, Geography, Arts, and World Knowledge")
        ]:
            c = await s.execute(text("SELECT id FROM categories WHERE name = :n"), {"n": cat_name})
            cid = c.scalar()
            if not cid:
                res = await s.execute(text("INSERT INTO categories (name, description) VALUES (:n, :d)"), {"n": cat_name, "d": cat_desc})
                cid = res.lastrowid
                await s.commit()
            cat_map[cat_name] = cid

        # Also map Mathematics -> Math if exists
        c_math = await s.execute(text("SELECT id FROM categories WHERE name = 'Mathematics'"))
        c_math_id = c_math.scalar()
        if c_math_id:
            # Update math quiz to point to cat_map['Math'] or keep it
            await s.execute(text("UPDATE quizzes SET category_id = :mid WHERE title = 'Math Basics'"), {"mid": cat_map["Math"]})
            await s.commit()

        # 3. Seed Science Quiz (15 Questions, 15 Minutes)
        sci_q = await s.execute(text("SELECT id FROM quizzes WHERE title = 'Science Quiz'"))
        sci_id = sci_q.scalar()
        if not sci_id:
            res = await s.execute(text("""
                INSERT INTO quizzes (title, description, category_id, creator_id, time_limit_minutes, passing_score, is_published)
                VALUES ('Science Quiz', 'Comprehensive science quiz testing biology, physics, and chemistry concepts.', :cid, :tid, 15, 70.0, 1)
            """), {"cid": cat_map["Science"], "tid": tid})
            sci_id = res.lastrowid
            await s.commit()

            science_questions = [
                ("What planet is known as the Red Planet?", [("Venus", 0), ("Mars", 1), ("Jupiter", 0), ("Saturn", 0)]),
                ("What is the chemical symbol for water?", [("O2", 0), ("CO2", 0), ("H2O", 1), ("NaCl", 0)]),
                ("What part of the plant conducts photosynthesis?", [("Leaf", 1), ("Root", 0), ("Stem", 0), ("Flower", 0)]),
                ("What is the powerhouse of the cell?", [("Nucleus", 0), ("Ribosome", 0), ("Mitochondria", 1), ("Chloroplast", 0)]),
                ("What gas do humans need to breathe to live?", [("Carbon dioxide", 0), ("Oxygen", 1), ("Nitrogen", 0), ("Hydrogen", 0)]),
                ("At what temperature Celsius does water boil?", [("90°C", 0), ("100°C", 1), ("110°C", 0), ("120°C", 0)]),
                ("What is the hardest natural substance on Earth?", [("Gold", 0), ("Iron", 0), ("Diamond", 1), ("Quartz", 0)]),
                ("What force pulls objects toward the center of the Earth?", [("Magnetism", 0), ("Friction", 0), ("Gravity", 1), ("Inertia", 0)]),
                ("How many bones are there in an adult human body?", [("186", 0), ("206", 1), ("226", 0), ("246", 0)]),
                ("What is the center of an atom called?", [("Electron", 0), ("Proton", 0), ("Nucleus", 1), ("Neutron", 0)]),
                ("Which organ pumps blood throughout the human body?", [("Brain", 0), ("Lungs", 0), ("Heart", 1), ("Liver", 0)]),
                ("What layer of the Earth do we live on?", [("Mantle", 0), ("Crust", 1), ("Outer Core", 0), ("Inner Core", 0)]),
                ("What is the chemical symbol for Gold?", [("Ag", 0), ("Au", 1), ("Fe", 0), ("Pb", 0)]),
                ("Which planet is the largest in our solar system?", [("Earth", 0), ("Saturn", 0), ("Jupiter", 1), ("Neptune", 0)]),
                ("What speed of light is approximately in vacuum?", [("300,000 km/s", 1), ("150,000 km/s", 0), ("500,000 km/s", 0), ("1,000,000 km/s", 0)])
            ]

            for i, (q_text, choices) in enumerate(science_questions, start=1):
                q_ins = await s.execute(text("""
                    INSERT INTO questions (quiz_id, question_text, question_type, points, order_num)
                    VALUES (:qid, :qt, 'multiple_choice', 1.0, :ord)
                """), {"qid": sci_id, "qt": q_text, "ord": i})
                quest_id = q_ins.lastrowid
                for c_text, is_c in choices:
                    await s.execute(text("""
                        INSERT INTO choices (question_id, choice_text, is_correct)
                        VALUES (:qst_id, :ct, :isc)
                    """), {"qst_id": quest_id, "ct": c_text, "isc": is_c})
            await s.commit()
            print("Successfully seeded Science Quiz with 15 questions and 15 mins!")
        else:
            print(f"Science Quiz already exists with id {sci_id}")

        # 4. Seed General Knowledge Quiz (20 Questions, 15 Minutes)
        gen_q = await s.execute(text("SELECT id FROM quizzes WHERE title = 'General Knowledge'"))
        gen_id = gen_q.scalar()
        if not gen_id:
            res = await s.execute(text("""
                INSERT INTO quizzes (title, description, category_id, creator_id, time_limit_minutes, passing_score, is_published)
                VALUES ('General Knowledge', 'Test your trivia knowledge across world history, geography, arts, and culture.', :cid, :tid, 15, 70.0, 1)
            """), {"cid": cat_map["General"], "tid": tid})
            gen_id = res.lastrowid
            await s.commit()

            general_questions = [
                ("What is the capital city of France?", [("Berlin", 0), ("Madrid", 0), ("Paris", 1), ("Rome", 0)]),
                ("Which ocean is the largest on Earth?", [("Atlantic", 0), ("Indian", 0), ("Pacific", 1), ("Arctic", 0)]),
                ("Who painted the Mona Lisa?", [("Vincent van Gogh", 0), ("Pablo Picasso", 0), ("Leonardo da Vinci", 1), ("Claude Monet", 0)]),
                ("What is the national currency of Japan?", [("Won", 0), ("Yuan", 0), ("Yen", 1), ("Baht", 0)]),
                ("In which country are the Great Pyramids of Giza located?", [("Greece", 0), ("Egypt", 1), ("Turkey", 0), ("Jordan", 0)]),
                ("What is the tallest mountain in the world?", [("K2", 0), ("Kangchenjunga", 0), ("Mount Everest", 1), ("Lhotse", 0)]),
                ("Which continent is known as the Dark Continent?", [("Asia", 0), ("Africa", 1), ("South America", 0), ("Europe", 0)]),
                ("How many days are in a leap year?", [("364", 0), ("365", 0), ("366", 1), ("367", 0)]),
                ("What is the longest river in the world?", [("Amazon", 0), ("Nile", 1), ("Yangtze", 0), ("Mississippi", 0)]),
                ("Who wrote the play Romeo and Juliet?", [("Charles Dickens", 0), ("Mark Twain", 0), ("William Shakespeare", 1), ("Jane Austen", 0)]),
                ("Which country is known as the Land of the Rising Sun?", [("China", 0), ("Japan", 1), ("South Korea", 0), ("Thailand", 0)]),
                ("What is the smallest country in the world by area?", [("Monaco", 0), ("Vatican City", 1), ("San Marino", 0), ("Liechtenstein", 0)]),
                ("What primary colors are on the flag of the United Nations?", [("Red and White", 0), ("Blue and White", 1), ("Green and White", 0), ("Yellow and Blue", 0)]),
                ("How many continents are there on Earth?", [("5", 0), ("6", 0), ("7", 1), ("8", 0)]),
                ("Which instrument has 88 keys?", [("Guitar", 0), ("Piano", 1), ("Violin", 0), ("Flute", 0)]),
                ("What is the capital city of Australia?", [("Sydney", 0), ("Melbourne", 0), ("Canberra", 1), ("Brisbane", 0)]),
                ("Who was the first person to step on the Moon?", [("Buzz Aldrin", 0), ("Neil Armstrong", 1), ("Yuri Gagarin", 0), ("Michael Collins", 0)]),
                ("What is the largest mammal on Earth?", [("African Elephant", 0), ("Blue Whale", 1), ("Giraffe", 0), ("Hippopotamus", 0)]),
                ("In which sport do you score a touchdown?", [("Basketball", 0), ("Soccer", 0), ("American Football", 1), ("Baseball", 0)]),
                ("What is the main language spoken in Brazil?", [("Spanish", 0), ("Portuguese", 1), ("French", 0), ("English", 0)])
            ]

            for i, (q_text, choices) in enumerate(general_questions, start=1):
                q_ins = await s.execute(text("""
                    INSERT INTO questions (quiz_id, question_text, question_type, points, order_num)
                    VALUES (:qid, :qt, 'multiple_choice', 1.0, :ord)
                """), {"qid": gen_id, "qt": q_text, "ord": i})
                quest_id = q_ins.lastrowid
                for c_text, is_c in choices:
                    await s.execute(text("""
                        INSERT INTO choices (question_id, choice_text, is_correct)
                        VALUES (:qst_id, :ct, :isc)
                    """), {"qst_id": quest_id, "ct": c_text, "isc": is_c})
            await s.commit()
            print("Successfully seeded General Knowledge Quiz with 20 questions and 15 mins!")
        else:
            print(f"General Knowledge Quiz already exists with id {gen_id}")

if __name__ == "__main__":
    asyncio.run(seed_all())
