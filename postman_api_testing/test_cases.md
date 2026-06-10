# POSTMAN
    Postman is an API testing tool that allows developers to send HTTP requests and inspect API responses without building a frontend application.
    Common uses of Postman



# Postman is used to:

- Test APIs
- Send HTTP Requests
- View Responses
- Test Authentication
- Organize Requests
- Automate API Testing

# HTTP Methods Testing Using Postman

## Overview

This document contains the testing results and screenshots of various HTTP methods performed using Postman.

---

## GET Method

### Purpose

Retrieve data from the server.

### Screenshot

<img src="./crud_images/get.png"  alt="Postman Collection">


---

## GET SINGLE EXPENSE DETAIL


### Screenshot

<img src="./crud_images/get_single_expenses.png"  alt="Postman Collection">

.

## GET ALL EXPENSESES DETAIL

### Screenshot


<img src="./crud_images/get_expenses.png"  alt="Postman Collection">




## POST Method

### Purpose

Create a New data.

### Screenshot


<img src="./crud_images/post_expenses.png"  alt="Postman Collection">



---

## PUT Method

### Purpose

Update or replace an existing resource.

### Screenshot


<img src="./crud_images/put_single_expenses.png"  alt="Postman Collection">



---

## PATCH Method

### Purpose

Partially update an existing resource.

### Screenshot

<img src="./crud_images/patch.png"  alt="Postman Collection">



---

## DELETE Method

### Purpose

Remove a resource from the server.

### Screenshot


<img src="./crud_images/delete_single_expenses.png"  alt="Postman Collection">



---
## HEAD Method

### Purpose

The HEAD method is used to retrieve only the response headers from the server without returning the response body. It is commonly used to check whether a resource exists and to inspect metadata such as content type and content length.

### Screenshot

<img src="./crud_images/head.png"  alt="Postman Collection">

### Response Headers

| Header         | Value                         | Description                                          |
| -------------- | ----------------------------- | ---------------------------------------------------- |
| date           | Wed, 10 Jun 2026 14:45:42 GMT | Time when the response was generated                 |
| server         | uvicorn                       | ASGI server handling the request                     |
| allow          | POST                          | Indicates the HTTP methods allowed for this endpoint |
| content-length | 31                            | Size of the response body in bytes                   |
| content-type   | application/json              | Format of the response data                          |

### Why the 405 Error Occurred

A **405 Method Not Allowed** response indicates that the requested URL exists, but the HTTP method used is not permitted for that endpoint.

In this case, the server's **Allow** header contains:POST

This indicates that the URL being accessed currently accepts only **POST** requests, while a **HEAD** request was sent.

As a result, the server rejected the request and returned a **405 Method Not Allowed** response.

## OPTIONS Method

### Purpose

The OPTIONS method is used to discover which HTTP methods and communication options are supported by a specific API endpoint. It helps clients understand the capabilities of the server before making requests.

### Screenshot
<img src="./crud_images/option.png"  alt="Postman Collection">


## API Testing Using Postman Scripts


API Testing Using Postman Scripts is the process of validating API functionality by writing automated test scripts within Postman. These scripts are executed after a request is sent and help verify response status codes, response bodies, headers, and other expected behaviors.

Postman test scripts enable developers to automate API validation, reduce manual testing efforts, and ensure that API endpoints return the correct responses. This approach improves reliability, consistency, and efficiency during API development and testing.

### screenshots

<img src="./crud_images/api_testing.png"  alt="Postman Collection">

### Objectives

* Verify API response status codes.
* Validate response data and JSON structure.
* Check response headers and metadata.
* Automate API testing workflows.
* Ensure API endpoints behave as expected.

### Benefits

* Reduces manual testing.
* Detects issues early in development.
* Provides consistent test validation.
* Supports automated API testing and regression testing.
* Improves API quality and reliability.





## COLLECTION

A **Collection** in Postman is a container used to organize and store related API requests in one place.

It helps developers manage, group, and reuse API requests efficiently during development and testing.

<img src="./crud_images/collection1.png"  alt="Postman Collection">


### Simple Analogy

Think of a collection like a folder on your computer:

* A folder contains files.
* A Postman collection contains API requests.


### Benefits of Using Collections

* Organize related API requests.
* Reuse requests across projects.
* Share API requests with team members.
* Run multiple requests using the Collection Runner.
* Maintain API documentation in a structured manner.



# Collection Variables in Postman

## What are Collection Variables?

Collection Variables are key-value pairs stored within a specific Postman collection. They allow reusable values such as base URLs, IDs, tokens, and other configuration data to be shared across all requests in that collection.

Collection variables help reduce duplication, improve maintainability, and make API testing more efficient.

---

<img src="./crud_images/variable1.png"  alt="Postman Collection">

## Example

Suppose a collection contains the following variable:

| Variable | Value                 |
| -------- | --------------------- |
| baseurl  | http://127.0.0.1:8000 |

Instead of writing the full URL in every request:

```text
http://127.0.0.1:8000/expenses
http://127.0.0.1:8000/expenses/1
http://127.0.0.1:8000/docs
```

you can use:

```text
{{baseurl}}/expenses
{{baseurl}}/expenses/1
{{baseurl}}/docs
```

Postman automatically replaces:

```text
{{baseurl}}
```

with:

```text
http://127.0.0.1:8000
```

---






