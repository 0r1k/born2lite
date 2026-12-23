---
title: "Code blocks in many languages"
description: "Syntax highlighting, line numbers, highlighted lines and the copy button."
date: 2026-12-16
tags: ["code", "devops"]
categories: ["sandbox"]
---

Each block below should get the copy button on hover.

## Go

```go
package main

import "fmt"

func main() {
	for i := range 3 {
		fmt.Println("hello", i)
	}
}
```

## Python, with line numbers and highlighted lines

```python {linenos=true, hl_lines=[2,4]}
def fib(n: int) -> int:
    a, b = 0, 1
    for _ in range(n):
        a, b = b, a + b
    return a
```

## YAML

```yaml
services:
  web:
    image: nginx:1.29-alpine
    ports: ["127.0.0.1:8080:80"]
    restart: unless-stopped
```

## Shell session and a diff

```console
$ docker compose up -d
[+] Running 1/1
 ✔ Container web  Started
```

```diff
- FROM golang:1.21-alpine AS builder
+ FROM golang:1.27-alpine AS builder
```

## A very long line

```text
this-line-is-deliberately-very-long-to-check-that-code-blocks-scroll-horizontally-instead-of-widening-the-whole-page-on-a-phone-screen-0123456789
```

## JSON and SQL

```json
{"tags": ["security", "kernel"], "sections": 15, "published": true}
```

```sql
SELECT source, count(*) AS n FROM entries GROUP BY source ORDER BY n DESC LIMIT 10;
```
