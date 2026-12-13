FROM almalinux:8
RUN yum install nginx -y
RUN rm -rf /usr/share/nginx/html/index.html 
RUN echo "<h1>This is from App-1</h1>" > /usr/share/nginx/html/index.html 
CMD ["nginx", "-g", "daemon off;" ]