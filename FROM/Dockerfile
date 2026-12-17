FROM nginx:stable-perl
RUN sleep 100
LABEL app = frontend_label
ENV app = frontend_env
WORKDIR /app
COPY /app.code /app
#ADD 
ENTRYPOINT ["google.com"]
CMD ["ping"]
CMD sleep 100
RUN adduser testuser
USER testuser