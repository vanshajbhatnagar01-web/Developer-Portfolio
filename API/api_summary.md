
# API Interaction Summary

## 1. What is a REST API?

A REST API allows different applications to communicate over the internet using HTTP requests. It lets a client request information from a server and receive data, often in JSON format.

## 2. HTTP Status Codes

### 200 OK
This means the request was successful and the server returned the requested data.

### 404 Not Found
This means the requested resource could not be found on the server.

## 3. GitHub API

Endpoint:
https://api.github.com/users/vanshajbhatnagar01-web

Response file: github_profile.json

The GitHub API provides public information about my GitHub profile.

## 4. JSONPlaceholder API

Endpoint:
https://jsonplaceholder.typicode.com/posts

Response file: sample_posts.json

This API provides sample post data for testing and learning.

## 5. jq Filter

Command:

jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' API/github_profile.json

Explanation:

- .name extracts the GitHub profile name.
- .public_repos extracts the number of public repositories.
- .followers extracts the follower count.
- .created_at extracts the account creation date.

The jq command creates a new JSON object containing only the required fields.
