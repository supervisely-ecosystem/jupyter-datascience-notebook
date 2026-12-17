FROM jupyter/datascience-notebook:2023-10-20

LABEL python_sdk_version="6.73.564"

USER root

RUN apt-get update && apt-get install -y --no-install-recommends libmagic1 && rm -rf /var/lib/apt/lists/*

RUN pip install supervisely==6.73.564 "numpy<2"

WORKDIR /sly-app-data

COPY /demo.ipynb /repo/demo.ipynb
COPY /run.sh /repo/run.sh
COPY /preprocessing /repo/preprocessing
