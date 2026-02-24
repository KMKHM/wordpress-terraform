# WordPress Terraform Infrastructure

AWS 위에 WordPress를 운영하기 위한 Terraform 인프라 코드입니다.

## 아키텍처
```
인터넷 → ALB (퍼블릭 서브넷)
     → EC2 Auto Scaling (프라이빗 서브넷)
     → EFS (워드프레스 코드 공유)
     → RDS MySQL (데이터베이스)
     → S3 (설정파일)
```

## 모듈 구조
```
modules/
├── vpc/            # VPC, 서브넷, IGW, NAT Gateway, 라우팅 테이블
├── security_group/ # ALB, EC2, EFS, RDS 보안그룹
├── s3/             # S3 버킷
├── efs/            # EFS 파일시스템 및 마운트 타겟
├── alb/            # Application Load Balancer, 타겟 그룹
├── rds/            # RDS MySQL 인스턴스
├── autoscaling/    # Launch Template, Auto Scaling Group
└── iam/            # EC2 IAM Role, Instance Profile
```

## 사용법

### 사전 준비

- Terraform 설치
- AWS CLI 설치 및 자격증명 설정
- SSH 키페어 생성 (`~/.ssh/my_terraform_key`)

### 실행
```bash
cd environments/dev

# tfvars 파일 생성
cp terraform.tfvars.example terraform.tfvars
vi terraform.tfvars  # 값 입력

# wp-config.php 작성 후 S3 업로드 (terraform output으로 버킷이름 확인)
aws s3 cp wp-config.php s3://버킷이름/wordpress/wp-config.php

# 초기화
terraform init

# 확인
terraform plan

# 배포
terraform apply

# 삭제
terraform destroy
```

## 주요 특징

- 멀티 AZ 구성 (ap-northeast-2a, ap-northeast-2c)
- EC2는 프라이빗 서브넷에 위치, ALB만 퍼블릭 노출
- EFS를 통한 워드프레스 코드 공유 (오토스케일링 대응)
- S3에서 설정파일 로드 (민감정보 코드 분리)
- IAM Role 기반 EC2 권한 관리