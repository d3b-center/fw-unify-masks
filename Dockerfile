FROM python:3.12.16-slim-trixie

ENV FLYWHEEL="/flywheel/v0"
WORKDIR ${FLYWHEEL}

# install dependencies first so the layer is cached across code changes
COPY requirements.txt $FLYWHEEL/
RUN pip install --no-cache-dir -r requirements.txt

# copy main files into working directory
COPY ./ $FLYWHEEL/

# start the pipeline
RUN chmod a+x $FLYWHEEL/run.py
RUN chmod -R 777 .
ENTRYPOINT ["python","/flywheel/v0/run.py"]
