#!/bin/bash
# 패키지 업데이트
yum update -y

# AWS CLI 확인 (Amazon Linux는 기본 설치)
# EFS 마운트
yum install -y amazon-efs-utils
mkdir -p /var/www/html
mount -t efs ${efs_dns_name}:/ /var/www/html
echo "${efs_dns_name}:/ /var/www/html efs defaults,_netdev 0 0" >> /etc/fstab

# Apache, PHP 설치
yum install -y httpd php php-mysqlnd php-fpm php-json

# S3에서 설정파일 다운로드
aws s3 cp s3://${s3_bucket_name}/wordpress/wp-config.php /var/www/html/wp-config.php

# 워드프레스 설치
if [ ! -f /var/www/html/wp-login.php ]; then
  cd /tmp
  wget https://wordpress.org/latest.tar.gz
  tar -xzf latest.tar.gz
  cp -r wordpress/* /var/www/html/
fi

# Apache 시작
systemctl start httpd
systemctl enable httpd