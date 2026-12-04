# REST API & `jq` Summary

## What is a REST API?

A **REST (Representational State Transfer) API** is an architectural style for web services that lets clients and servers exchange data over standard HTTP methods such as `GET`, `POST`, `PUT`, and `DELETE`. Resources (like a GitHub user profile or a list of blog posts) are identified by URLs and typically returned as lightweight, structured **JSON** payloads. Because REST is stateless, every request carries all the information the server needs to process it independently.

---

## HTTP Status Codes

- **`200 OK`**: The request succeeded, and the server returned the requested resource in the response body (for example, fetching `https://api.github.com/users/nilabhhu` or `https://jsonplaceholder.typicode.com/posts`).
- **`404 Not Found`**: The server could not find a resource matching the requested URL—either the endpoint path is misspelled or the requested user/item does not exist.

---

## Explaining the `jq` Filter

Command used:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

Breakdown of each part:

- **`{ ... }`**: Constructs a new JSON object containing only the selected fields instead of printing the entire API payload.
- **`name:.name`**: Reads the top-level `.name` field from the input JSON and outputs it under the key `name`.
- **`repos:.public_repos`**: Reads `.public_repos` from the input JSON and renames it to `repos` in the output object.
- **`followers:.followers`**: Extracts the `.followers` count under the key `followers`.
- **`joined:.created_at`**: Extracts the account creation timestamp `.created_at` and renames the key to `joined`.

For `API/sample_posts.json`, `jq length` counts the total number of post objects in the top-level JSON array (`100`).
