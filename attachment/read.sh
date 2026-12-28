#!/bin/bash

source ./env-restapi.sh

echo -e "\nGet by Page ID\n"
echo -e "${CONF_RESTAPI_URL}?${PAGE_ID}&expand=body.storage,version,space \n"

curl -s -H "Authorization: Bearer ${CONF_AUTH}" "${CONF_RESTAPI_URL}/${PAGE_ID}?expand=body.storage,version,space" | jq -r '.id,.title,.body.storage.value'


echo -e "\n\nGet by Page Title\n"
echo -e "${CONF_RESTAPI_URL}?${PAGE_NAME}&expand=body.storage,version,space \n"

curl -s -H "Authorization: Bearer ${CONF_AUTH}" "${CONF_RESTAPI_URL}?${PAGE_NAME}&expand=body.storage,version,space" | jq -r '.results[]| .id + " " + .title + "\n" + .body.storage.value' | sortc -k 2
