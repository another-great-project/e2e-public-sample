FROM mirror.gcr.io/library/alpine:3.22
COPY version.txt /version.txt
RUN sha256sum /version.txt > /sum.txt
RUN echo "a step from a fork" > /fork.txt
