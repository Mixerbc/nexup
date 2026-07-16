FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY QRMAGNO /usr/share/nginx/html/QRMAGNO

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
