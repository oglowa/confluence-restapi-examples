#!/bin/bash

# Configuration
CONFLUENCE_BASE_URL="https://your-confluence-instance.atlassian.net/wiki"
USERNAME="your-username"
API_TOKEN="your-api-token"
SPACE_KEY="your-space-key"
PAGE_ID="your-page-id"
DOWNLOAD_DIR="attachments"

# Create the download directory if it does not exist
mkdir -p "$DOWNLOAD_DIR"

# Function to download attachments
download_attachments() {
    local page_id=$1

    # Get attachments JSON
    attachments_json=$(curl -s -u "$USERNAME:$API_TOKEN" \
        -H "Content-Type: application/json" \
        "$CONFLUENCE_BASE_URL/rest/api/content/$page_id/child/attachment")

    # Extract attachment URLs and titles
    attachment_urls=$(echo "$attachments_json" | jq -r '.results[] | ._links.download')
    attachment_titles=$(echo "$attachments_json" | jq -r '.results[] | .title')

    # Download each attachment
    while IFS= read -r url && IFS= read -r title <&3; do
        full_url="$CONFLUENCE_BASE_URL$url"
        echo "Downloading $title..."
        curl -s -u "$USERNAME:$API_TOKEN" \
            -o "$DOWNLOAD_DIR/$title" \
            "$full_url"
        echo "Downloaded $title to $DOWNLOAD_DIR"
    done < <(echo "$attachment_urls") 3< <(echo "$attachment_titles")
}

# Execute the download function
