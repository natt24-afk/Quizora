from fastapi import APIRouter, status
from app.core.dependencies import DbSession, RequireTeacherOrAdmin
from app.schemas.teacher import TeacherDashboardStats
from app.services.teacher_service import TeacherService

router = APIRouter(prefix="/teacher", tags=["Teacher"])


@router.get(
    "/dashboard",
    response_model=TeacherDashboardStats,
    status_code=status.HTTP_200_OK,
    summary="Get Teacher Dashboard KPIs and Recent Student Attempts (Teacher/Admin only)",
)
async def get_teacher_dashboard(
    db: DbSession,
    current_user: RequireTeacherOrAdmin,
):
    service = TeacherService(db)
    return await service.get_dashboard_stats(teacher_id=current_user.id)
