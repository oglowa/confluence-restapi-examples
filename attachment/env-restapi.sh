#!/bin/bash

# Reference
# - https://confluence.atlassian.com/confkb/using-the-confluence-rest-api-to-upload-an-attachment-to-one-or-more-pages-1014274390.html
# - https://docs.atlassian.com/ConfluenceServer/rest/7.20.0/#content/
# 
# Requirements:
# - Windows Commandline
# - Cygwin + curl (Intune-Client)
#   - Alternative: https://curl.se/windows/
#
# (c) 2024 Oliver Glowa (glo03)
# 
# !!!! Works only with privat access token (PAT) !!!!

if exists ~/.restapi; then
  source "~/.restapi"
fi

TS=`date`

CONF_AUTH=${CONF_PAT_INTE}

CONF_BASE_URL_TEST=https://confluence-test.x-y.de
CONF_BASE_URL_INTE=https://confluence-mig.x-y.de
CONF_BASE_URL=${CONF_BASE_URL_INTE}

CONF_RESTAPI_URL=${CONF_BASE_URL}/rest/api/content
ATTACHMENT_FOLDER=`dirname "${0}"`/files
DL_DIR=${TEMP}

FILE_NAME01=sample01.txt
FILE_TYPE01=file
FILE_NAME02=picture01.jpg
FILE_TYPE02=image

ATTACHMENT_TYPE=${FILE_TYPE01}
ATTACHMENT_FILE_NAME=${FILE_NAME01}
ATTACHMENT_FILE=${ATTACHMENT_FOLDER}/${ATTACHMENT_FILE_NAME}

PAGE_ID=538378347
PAGE_NAME="spaceKey=NMVS&title=Upload%20Attachment%20Rest%20API"


# Check
if [ "x${CONF_AUTH}" = "x" ]; then
	echo -e "No PAT (personal access token) defined!"
	exit 10
fi
