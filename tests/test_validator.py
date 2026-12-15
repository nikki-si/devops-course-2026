import pytest

from validator import validate_phone


@pytest.mark.parametrize(
    ("phone", "expected"),
    [
        ("+79991234567", True),
        ("79991234567", True),
        ("+7 999-123-45-67", True),
        ("89991234567", False),
        ("+7999123", False),
        ("+79991234567\n", False),
    ],
)
def test_validate_phone(phone, expected):
    assert validate_phone(phone) is expected
