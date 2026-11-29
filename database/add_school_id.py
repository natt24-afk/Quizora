import asyncio
from app.database.connection import AsyncSessionLocal
from sqlalchemy import text

async def alter_table():
    async with AsyncSessionLocal() as session:
        check = await session.execute(text("SHOW COLUMNS FROM users LIKE 'school_id'"))
        if not check.fetchone():
            await session.execute(text("ALTER TABLE users ADD COLUMN school_id VARCHAR(50) NULL AFTER full_name"))
            await session.commit()
            print("Successfully added school_id column to users table!")
        else:
            print("school_id column already exists.")

if __name__ == "__main__":
    asyncio.run(alter_table())
