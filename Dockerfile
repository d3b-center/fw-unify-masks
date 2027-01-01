FROM python:3.12-slim-trixie@sha256:d348349087e79cfc52b4a3eda389c62ff9cee8f71f01cafb9e0f4e3e7eb70c14

ENV FLYWHEEL="/flywheel/v0"
WORKDIR ${FLYWHEEL}

# install dependencies first so the layer is cached across code changes
COPY requirements.txt $FLYWHEEL/
RUN pip install --no-cache-dir -r requirements.txt

# copy main files into working directory
COPY run.py manifest.json $FLYWHEEL/
COPY fw_unify_masks ${FLYWHEEL}/fw_unify_masks

# start the pipeline
RUN chmod a+x $FLYWHEEL/run.py
RUN chmod -R 777 .
ENTRYPOINT ["python","/flywheel/v0/run.py"]
