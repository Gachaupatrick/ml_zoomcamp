FROM public.ecr.aws/lambda/python:3.13
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/

COPY pyproject.toml uv.lock ./

RUN uv sync --no-install-project

ENV PYTHONPATH="/var/task/.venv/lib/python3.13/site-packages"

COPY lambda_function.py model.bin ./

CMD ["lambda_function.lambda_handler"]