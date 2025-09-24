#!/bin/bash

# start backend nodejs server
## graphql
cd /exposed/projects/bid-notice-web/backend/nodejs/graphql && nohup npm run start > /exposed/projects/bid-notice-web/logs/nohup_graphql.out 2>&1 &

# start frontend nextjs server
cd /exposed/projects/bid-notice-web/frontend/nextjs && nohup npm run start > /exposed/projects/bid-notice-web/logs/nohup_nextjs.out 2>&1 &
