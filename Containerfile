ARG PY_BASE=registry.access.redhat.com/ubi9/python-312:9.6

FROM ${PY_BASE} AS agent-passport
WORKDIR /app
COPY src/agent-passport/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY src/agent-passport/ ./
USER 1001
EXPOSE 8080
CMD ["python3", "-u", "server.py"]

FROM ${PY_BASE} AS agent-authority
WORKDIR /app
COPY src/agent-authority/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY src/agent-authority/ ./
USER 1001
EXPOSE 8080
CMD ["python3", "-u", "server.py"]

FROM ${PY_BASE} AS key-broker
WORKDIR /app
COPY src/key-broker/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY src/key-broker/ ./
USER 1001
EXPOSE 8080
CMD ["python3", "-u", "server.py"]

FROM ${PY_BASE} AS credential-lease
WORKDIR /app
COPY src/credential-lease/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY src/credential-lease/ ./
USER 1001
EXPOSE 8080
CMD ["python3", "-u", "server.py"]

FROM ${PY_BASE} AS frontend
WORKDIR /app
COPY frontend/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY frontend/app.py ./
USER 1001
EXPOSE 7860
ENV GRADIO_SERVER_NAME=0.0.0.0 GRADIO_SERVER_PORT=7860
CMD ["python3", "app.py"]
