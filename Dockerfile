FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY . /usr/share/nginx/html

# A mistake in the settings stops the build, so the running site stays up.
RUN nginx -t

EXPOSE 80
