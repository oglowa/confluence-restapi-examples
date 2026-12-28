#!/bin/bash

source ./env-restapi.sh

echo -e "\bDo the upload\n"

curl -s -H "Authorization: Bearer ${CONF_AUTH}" -X POST -H "X-Atlassian-Token: no-check" -F "file=@${ATTACHMENT_FILE}" -F "comment=attached at ${TS}" ${CONF_RESTAPI_URL}/${PAGE_ID}/child/attachment?allowDuplicated=true | jq -r
