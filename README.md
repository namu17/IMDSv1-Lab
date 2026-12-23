# IMDSv1-Lab
## 설명
SSRF 취약점을 이용하여 EC2 IMDS에 접근하고, 임시 자격 증명을 획득하는 과정 공부

## 사용 방법

### 1. 변수 설정
`terraform/envs/dev/terraform.tfvars.example`을 복사해서 `terraform.tfvars`를 만들고, `allowed_cidr`에 본인 IP를 넣습니다.
```bash
cd terraform/envs/dev
cp terraform.tfvars.example terraform.tfvars
# allowed_cidr = "본인 IP/32" (IP 확인: curl ifconfig.me)
```

### 2. 배포
```bash
terraform init
terraform apply
```
출력된 `app_url`로 접속해서 SSRF로 IMDS 접근

### 3. IMDSv2 전환
`terraform.tfvars`에서 `http_tokens = "required`를 추가하고 다시 `apply`하면, IMDSv2로 공격 차단

### 4. 정리
```bash
terraform destroy
```