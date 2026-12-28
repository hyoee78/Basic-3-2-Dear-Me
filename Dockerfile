FROM nginx:stable-alpine

# 공개 체험판만 웹 서버에 복사합니다.
COPY index.html /usr/share/nginx/html/index.html
RUN nginx -t && grep -q 'Dear Me' /usr/share/nginx/html/index.html
EXPOSE 80
