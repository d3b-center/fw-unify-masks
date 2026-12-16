FROM python:3.12-slim

ENV FLYWHEEL="/flywheel/v0"
WORKDIR ${FLYWHEEL}


# copy main files into working directory
COPY run.py manifest.json requirements.txt $FLYWHEEL/
COPY fw_unify_masks ${FLYWHEEL}/fw_unify_masks 
COPY ./ $FLYWHEEL/

RUN pip install -r requirements.txt

# start the pipeline
RUN chmod a+x $FLYWHEEL/run.py
RUN chmod -R 777 .
ENTRYPOINT ["python","/flywheel/v0/run.py"]
