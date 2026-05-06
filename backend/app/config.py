import os


def get_database_url() -> str:
    return os.getenv(
        "DATABASE_URL",
        "postgresql+psycopg://app_user:app_password@db:5432/app_db",
    )
