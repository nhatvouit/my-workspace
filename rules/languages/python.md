# PYTHON RULES
- **Type Hints:** Enforce type annotations (`def fn(x: int) -> str:`) on all function signatures and use `Pydantic` or `dataclass` for structured data.
- **Pythonic Idioms:** Use context managers (`with`), list/dict comprehensions, and `pathlib.Path` over `os.path`.
- **Error Handling:** Catch specific exceptions (`ValueError`, `KeyError`), never bare `except:`. Use `logging` instead of `print()`.
- **Dependencies & Env:** Keep functions small, avoid mutable default arguments (`def f(a=[])`), and isolate side effects.
