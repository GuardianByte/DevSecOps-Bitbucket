 GNU nano 7.2                                                                                97.sh                                                                                         
#!/bin/bash

BITBUCKET_API_URL="https://api.bitbucket.org/2.0"
WORKSPACE="moonshinedevs"          
USERNAME="pb-devops"
PASSWORD="ATBBznGkVmXTM4xj7Z49fh7Sxgc947FC00F2"  

SINCE_DATE=$(date -u -d "24 hours ago" +"%Y-%m-%dT%H:%M:%SZ")

echo "Repositories with commits in last 24 hours:"
echo "-------------------------------------------"

PAGE=1
while true; do
    REPOS=$(curl -s -u "$USERNAME:$PASSWORD" \
        "$BITBUCKET_API_URL/repositories/$WORKSPACE?pagelen=100&page=$PAGE" | jq -r '.values[].slug')
    
    [ -z "$REPOS" ] && break
    
    for REPO in $REPOS; do
        COMMITS=$(curl -s -u "$USERNAME:$PASSWORD" \
            "$BITBUCKET_API_URL/repositories/$WORKSPACE/$REPO/commits?pagelen=50" | \
            jq -r --arg SINCE "$SINCE_DATE" \
            '[.values[] | select(.date >= $SINCE)] | length')

        if [ "$COMMITS" -gt 0 ]; then 
            echo "$REPO" 
        fi
    done
    
    PAGE=$((PAGE + 1))
done
