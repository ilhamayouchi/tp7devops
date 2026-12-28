#!/usr/bin/env bash
set -euo pipefail
api="$SONAR_HOST_URL/api"
for i in {1..90}; do
  if curl -fs "$api/system/status" | jq -e '.status=="UP"' >/dev/null; then break; fi
  sleep 3
done
pw=$(openssl rand -hex 24)Aa7
echo "::add-mask::$pw"
curl -fsS -u admin:admin -X POST "$api/users/change_password" \
  -d login=admin -d previousPassword=admin -d password="$pw"
sonar() { curl -fsS -u "admin:$pw" "$@"; }
key=mon-app-qualite
sonar -X POST "$api/projects/create" -d project="$key" --data-urlencode 'name=Mon Application Qualité' -d mainBranch=main
token=$(sonar -X POST "$api/user_tokens/generate" -d name=token-ci-pipeline \
  -d type=PROJECT_ANALYSIS_TOKEN -d projectKey="$key" | jq -er .token)
echo "::add-mask::$token"
SONAR_TOKEN="$token" mvn -B -ntp org.sonarsource.scanner.maven:sonar-maven-plugin:4.0.0.4121:sonar
task=$(sed -n 's/^ceTaskId=//p' target/sonar/report-task.txt)
for i in {1..90}; do
  state=$(sonar "$api/ce/task?id=$task" | jq -r .task.status)
  case "$state" in
    SUCCESS) break ;;
    FAILED|CANCELED) exit 1 ;;
  esac
  sleep 2
done
test "$state" = SUCCESS
mkdir -p resultats
sonar "$api/qualitygates/project_status?projectKey=$key" > resultats/gate.json
sonar "$api/measures/component?component=$key&metricKeys=bugs,vulnerabilities,code_smells,security_hotspots,coverage,duplicated_lines_density,sqale_index" > resultats/mesures.json
sonar "$api/issues/search?componentKeys=$key&resolved=false" | jq '[.issues[] | {rule,line,message,severity}]' > resultats/issues.json
jq . resultats/*.json
echo "SQ_PASSWORD=$pw" >> "$GITHUB_ENV"
