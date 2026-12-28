@echo off
setlocal ENABLEEXTENSIONS DISABLEDELAYEDEXPANSION

REM Reference
REM - https://confluence.atlassian.com/confkb/using-the-confluence-rest-api-to-upload-an-attachment-to-one-or-more-pages-1014274390.html
REM - https://docs.atlassian.com/ConfluenceServer/rest/7.20.0/#content/{id}/child/attachment-createAttachments
REM 
REM Requirements:
REM - Windows Commandline
REM - Cygwin + curl (Intune-Client)
REM   - Alternative: https://curl.se/windows/
REM
REM (c) 2024 Oliver Glowa (glo03)
REM 
REM !!!! Works only with privat access token (PAT) !!!!


echo.
echo Common
echo ==============
echo.

SET CONF_USER=%USERNAME%
SET CONF_PWD=%USERPWD%
REM SET CONF_AUTH=%CONF_USER%:%CONF_PWD% -- not working
SET CONF_AUTH=%CONF_PAT_INTE%

SET CONF_BASE_URL_TEST=https://confluence-test.x-y.de
SET CONF_BASE_URL_INTE=https://confluence-test.x-y.de/integration
SET CONF_BASE_URL=%CONF_BASE_URL_INTE%

SET CONF_RESTAPI_URL=%CONF_BASE_URL%/rest/api/content
SET ATTACHMENT_FOLDER=%~dps0


echo.
echo Page specific
echo ==============
echo.

SET PAGE_ID=538378347
SET PAGE_NAME=spaceKey^=NMVS^^^&title^=Upload%%20Attachment%%20Rest%%20API

echo %PAGE_NAME%
rem exit /B 0

SET FILE_NAME01=sample01.txt
SET FILE_TYPE01=file
SET FILE_NAME02=picture01.jpg
SET FILE_TYPE02=image

SET ATTACHMENT_TYPE=%FILE_TYPE01%
SET ATTACHMENT_FILE_NAME=%FILE_NAME01%
SET ATTACHMENT_FILE=%ATTACHMENT_FOLDER%\%ATTACHMENT_FILE_NAME%

echo.
echo Checks
echo ==============
echo.

IF "%CONF_AUTH%x"=="x" ( 
	SET CHECK_ITEM=CONF_AUTH
	goto checkFailed
)
IF "%CONF_RESTAPI_URL%x"=="x" (
	SET CHECK_ITEM=CONF_RESTAPI_URL
	goto checkFailed
)
IF "%ATTACHMENT_FOLDER%x"=="x" (
	SET CHECK_ITEM=ATTACHMENT_FOLDER
	goto checkFailed
)
IF not exist %ATTACHMENT_FILE% (
	echo '%ATTACHMENT_FILE%' does not exists
	goto endbatch
)


echo.
echo Info
echo ==============
echo.
echo Working on '%CONF_RESTAPI_URL%/%PAGE_ID%'
echo.


echo.
echo Do the upload
echo ==============
echo.

REM curl -s -H "Authorization: Bearer %CONF_AUTH%" -X POST -H "X-Atlassian-Token: no-check" -F "file=@%ATTACHMENT_FILE%" -F "comment=attached at %DATE% %TIME%" %CONF_RESTAPI_URL%/%PAGE_ID%/child/attachment?allowDuplicated=true | jq -r

pause
echo.
echo.
echo Do a lookup
echo ==============
echo.
echo By Page ID

REM echo curl -u %CONF_USER%:%CONF_PWD% %CONF_RESTAPI_URL%/%PAGE_ID% -- not working
curl -s -H "Authorization: Bearer %CONF_AUTH%" %CONF_RESTAPI_URL%/%PAGE_ID%?expand=body.storage,version,space | jq -r '.id,.title,.body.storage.value'


pause
echo.
echo.
echo By Page Title

curl -s -H "Authorization: Bearer %CONF_AUTH%" %CONF_RESTAPI_URL%?%PAGE_NAME% | jq -r '.results[]^| .id + " " + .title' | sortc -k 2


pause
echo.
echo.
echo Get attachment
echo ==============

curl -s -H "Authorization: Bearer %CONF_AUTH%" %CONF_RESTAPI_URL%/%PAGE_ID%/child/attachment?filename=%ATTACHMENT_FILE_NAME% | jq -r '.results[].extensions,.results[]._links'


goto endbatch

:checkFailed
echo Configuration '%CHECK_ITEM%' is invalid
goto endbatch

:endbatch
endlocal