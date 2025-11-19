#optimized method


FROM nginx:1.29.0-alpine

# Clean default configs & set up directories
RUN rm -f /etc/nginx/nginx.conf /etc/nginx/conf.d/default.conf && \
    mkdir -p /var/cache/nginx/{client_temp,proxy_temp,fastcgi_temp,uwsgi_temp,scgi_temp} && \
    mkdir -p /etc/nginx/ssl && \
    chown -R nginx:nginx /var/cache/nginx /etc/nginx /var/log/nginx /etc/nginx/ssl && \
    chmod -R 755 /etc/nginx /etc/nginx/ssl && \
    touch /var/run/nginx.pid && chown nginx:nginx /var/run/nginx.pid

# Copy custom config and static files
COPY nginx.conf /etc/nginx/nginx.conf
COPY static /usr/share/nginx/html/

# Document the exposed port
EXPOSE 80

# Run as non-root (nginx default user)
USER nginx

CMD ["nginx", "-g", "daemon off;"]

















# # first method
# FROM nginx
# RUN rm -rf /usr/share/nginx/html/*
# RUN rm -rf /etc/nginx/nginx.conf
# RUN rm -rf /etc/nginx/conf.d/default.conf


# COPY nginx.conf /etc/nginx/nginx.conf
# COPY static /usr/share/nginx/html/
# CMD ["nginx", "-g", "daemon off;"]