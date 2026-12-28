#!/bin/bash

source ./env-restapi.sh


echo -e "\nGet attachment info\n"

json=$(curl -s -H "Authorization: Bearer ${CONF_AUTH}" ${CONF_RESTAPI_URL}/${PAGE_ID}/child/attachment?filename=${ATTACHMENT_FILE_NAME}) 

echo -e "\n${json}| jq -r '.results[].extensions,.results[]._links'\n"

# Extract attachment URLs and titles
attach_url=$(echo "${json}" | jq -r '.results[] | ._links.download')
attach_title=$(echo "${json}" | jq -r '.results[] | .title')

echo -e "\n${attach_url}\n${attach_title}\n"

curl -H "Authorization: Bearer ${CONF_AUTH}" -o "${DL_DIR}/${attach_title}" "${CONF_BASE_URL}${attach_url}"

