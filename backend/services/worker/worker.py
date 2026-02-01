"""Background worker service using Celery."""
from celery import Celery

# Create Celery instance
celery_app = Celery(
    "worker",
    broker="redis://redis:6379/0",
    backend="redis://redis:6379/0",
)


@celery_app.task(name="worker.process_task")
def process_task(data: str) -> str:
    """Process a background task.

    Args:
        data: Input data to process.

    Returns:
        Processed result.
    """
    # Simulate some processing
    result = f"Processed: {data}"
    return result


@celery_app.task(name="worker.add")
def add(x: int, y: int) -> int:
    """Add two numbers.

    Args:
        x: First number.
        y: Second number.

    Returns:
        Sum of x and y.
    """
    return x + y
