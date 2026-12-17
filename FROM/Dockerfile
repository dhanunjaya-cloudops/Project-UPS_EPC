FROM nginx:stable-perl
RUN sleep 100
LABEL app = frontend_label
ENV app = frontend_env
WORKDIR /app
COPY /app.code /app
#ADD 
ENTRYPOINT ["curl", "http://"]
CMD ["google.com"]
CMD sleep 100
RUN useradd testuser
USER testuser