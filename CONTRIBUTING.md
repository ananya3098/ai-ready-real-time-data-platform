# Contributing Guide

## Development Workflow

1. Create a feature branch from `main`
2. Make your changes
3. Add tests for new functionality
4. Ensure all tests pass: `make test`
5. Format code: `make format`
6. Submit a pull request

## Code Style

- Follow PEP 8 for Python code
- Use type hints where possible
- Write docstrings for all functions and classes
- Keep functions focused and small

## Testing

- Write unit tests for all new functionality
- Aim for >80% code coverage
- Test edge cases and error conditions

## Documentation

- Update README.md for user-facing changes
- Update ARCHITECTURE.md for architectural changes
- Add docstrings to all new code

## Commit Messages

Use clear, descriptive commit messages:
- `feat: Add Kafka producer for user events`
- `fix: Resolve Iceberg table creation issue`
- `docs: Update setup instructions`

