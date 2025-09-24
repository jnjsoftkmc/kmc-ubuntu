```sh
cd /volume1/docker/platforms

# create ubuntu platform docker
./cu.sh -n kmc-ubuntu -u jnjsoftkmc -d "KMC Ubuntu Platform"
```

## `_template_ubuntu` 복사

## platform 이름 설정

예: kmc-ubuntu

## .env 수정

> !! replace

```
# kmc-ubuntu -> kmc-ubuntu
# KMC_UBUNTU -> KMC_UBUNTU
# kmc_ubuntu -> kmc_ubuntu
```

> port 변경

- ssh
- backend
  - rest
  - graphql
- frontend

## docker-compose.yml 수정

cu.sh (create ubuntu platform docker)

===

아래와 같은 기능의 su.sh를 /volume1/docker/platforms 에 생성해주세요.

```sh
# create new ubuntu
./cu.sh -n <platform-name> -u <github-user-name> -d "<platform-description>" -l <target location(parent directory): default: ./> -t <template directory: default: /volume1/docker/platforms/_template_ubuntu>
```

0. cd <target location(parent directory default: ./)> && makedir <platform-name>
1. template directory의 내용을 target location/<platform-name>에 복사
2-1. 변수(PLATFORM_NAME) 치환
  - 치환 대상 파일:
    - /.env
    - /.env.sample
    - /docker-compose.yml
    - docker-start.sh
    - README.md
  - kmc-ubuntu -> <platform-name>
  - KMC_UBUNTU -> KMC_UBUNTU (<platform-name>을 대문자로 치환한 후, '-'를 '_'로 치환)
  - kmc_ubuntu -> kmc_ubuntu (<platform-name>을 소문자로 치환한 후, '-'를 '_'로 치환)

2-2. 변수(ENV_GITHUB_TOKEN)
  - 치환 대상 파일:
    - /configs/.bashrc
  - ${ENV_GITHUB_OWNER}, ${ENV_GITHUB_REPO}, ${ENV_GITHUB_TOKEN} -> /.env 에 있는 ENV_GITHUB_OWNER, ENV_GITHUB_REPO, ENV_GITHUB_TOKEN 값
  
  ...
  ENV_GITHUB_TOKEN=your_github_token_here

3. cd target location/<platform-name>
4. xgit -e make -n <platform-name> -u <github-user-name> -l <target location> -d "<platform-description>" 실행


```

```
