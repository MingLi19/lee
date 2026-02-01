"""Tests for the worker service."""
from worker import add, process_task


def test_process_task() -> None:
    """Test process_task function."""
    result = process_task("test data")
    assert result == "Processed: test data"


def test_add() -> None:
    """Test add function."""
    assert add(2, 3) == 5
    assert add(-1, 1) == 0
    assert add(0, 0) == 0
