# 图书借阅管理系统接口文档

基础地址：

```text
http://localhost:8080
```

统一响应格式：

```json
{
  "code": 200,
  "message": "success",
  "data": {}
}
```

分页响应格式：

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "records": [],
    "total": 0,
    "page": 1,
    "size": 10
  }
}
```

## 健康检查

### 查询服务状态

```http
GET /health
```

响应示例：

```json
{
  "code": 200,
  "message": "success",
  "data": "ok"
}
```

## 图书接口

### 分页查询图书

```http
GET /books?page=1&size=10&keyword=Java&category=编程
```

查询参数：

| 参数 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| page | int | 否 | 页码，默认 1 |
| size | int | 否 | 每页数量，默认 10，最大 100 |
| keyword | string | 否 | 按书名、作者、ISBN 模糊搜索 |
| category | string | 否 | 按分类筛选 |

响应示例：

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "list": [
      {
        "id": 1,
        "title": "Java核心技术 卷I",
        "author": "Cay S. Horstmann",
        "isbn": "9787111636663",
        "category": "编程",
        "totalCount": 5,
        "availableCount": 3,
        "createdAt": "2026-04-01T09:00:00",
        "updatedAt": "2026-04-20T10:00:00"
      }
    ],
    "total": 1,
    "pageNum": 1,
    "pageSize": 10,
    "pages": 1
  }
}
```

### 查询图书详情

```http
GET /books/{id}
```

响应示例：

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "title": "Java核心技术 卷I",
    "author": "Cay S. Horstmann",
    "isbn": "9787111636663",
    "category": "编程",
    "totalCount": 5,
    "availableCount": 3,
    "createdAt": "2026-04-01T09:00:00",
    "updatedAt": "2026-04-20T10:00:00"
  }
}
```

### 新增图书

```http
POST /books
Content-Type: application/json
```

请求体：

```json
{
  "title": "Spring实战",
  "author": "Craig Walls",
  "isbn": "9787115527929",
  "category": "编程",
  "totalCount": 4,
  "availableCount": 4
}
```

校验建议：

| 字段 | 规则 |
| --- | --- |
| title | 必填，长度 1-120 |
| author | 必填，长度 1-80 |
| isbn | 必填，唯一 |
| category | 必填，长度 1-50 |
| totalCount | 必填，大于等于 0 |
| availableCount | 必填，大于等于 0，不能大于 totalCount |

响应示例：

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 8
  }
}
```

### 修改图书

```http
PUT /books/{id}
Content-Type: application/json
```

请求体：

```json
{
  "title": "Spring实战 第6版",
  "author": "Craig Walls",
  "isbn": "9787115527929",
  "category": "编程",
  "totalCount": 5,
  "availableCount": 4
}
```

响应示例：

```json
{
  "code": 200,
  "message": "success",
  "data": null
}
```

### 删除图书

```http
DELETE /books/{id}
```

业务规则：

- 如果该图书存在未归还记录，不允许删除。
- 删除不存在的图书时返回业务错误。

响应示例：

```json
{
  "code": 200,
  "message": "success",
  "data": null
}
```

## 读者接口

### 分页查询读者

```http
GET /readers?page=1&size=10&keyword=张&status=active
```

查询参数：

| 参数 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| page | int | 否 | 页码，默认 1 |
| size | int | 否 | 每页数量，默认 10，最大 100 |
| keyword | string | 否 | 按姓名、手机号、邮箱模糊搜索 |
| status | string | 否 | `active` 或 `disabled` |

响应示例：

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "records": [
      {
        "id": 1,
        "name": "张三",
        "phone": "13800000001",
        "email": "zhangsan@example.com",
        "status": "active",
        "createdAt": "2026-04-05T10:00:00",
        "updatedAt": "2026-04-05T10:00:00"
      }
    ],
    "total": 1,
    "page": 1,
    "size": 10
  }
}
```

### 查询读者详情

```http
GET /readers/{id}
```

### 新增读者

```http
POST /readers
Content-Type: application/json
```

请求体：

```json
{
  "name": "张三",
  "phone": "13800000001",
  "email": "zhangsan@example.com",
  "status": "active"
}
```

校验建议：

| 字段 | 规则 |
| --- | --- |
| name | 必填，长度 1-60 |
| phone | 必填，唯一 |
| email | 可空，唯一，格式合法 |
| status | 必填，只能是 `active` 或 `disabled` |

响应示例：

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1
  }
}
```

### 修改读者

```http
PUT /readers/{id}
Content-Type: application/json
```

请求体：

```json
{
  "name": "张三",
  "phone": "13800000001",
  "email": "zhangsan@example.com",
  "status": "active"
}
```

### 删除读者

```http
DELETE /readers/{id}
```

业务规则：

- 如果该读者存在未归还记录，不允许删除。
- 删除不存在的读者时返回业务错误。

## 借阅接口

### 分页查询借阅记录

```http
GET /borrow-records?page=1&size=10&status=borrowed&bookId=1&readerId=1
```

查询参数：

| 参数 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| page | int | 否 | 页码，默认 1 |
| size | int | 否 | 每页数量，默认 10，最大 100 |
| status | string | 否 | `borrowed`、`returned`、`overdue` |
| bookId | long | 否 | 按图书筛选 |
| readerId | long | 否 | 按读者筛选 |

响应示例：

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "records": [
      {
        "id": 2,
        "bookId": 2,
        "bookTitle": "深入理解Java虚拟机",
        "readerId": 1,
        "readerName": "张三",
        "borrowedAt": "2026-04-12T10:30:00",
        "dueAt": "2026-04-26T23:59:59",
        "returnedAt": null,
        "status": "overdue"
      }
    ],
    "total": 1,
    "page": 1,
    "size": 10
  }
}
```

### 查询借阅详情

```http
GET /borrow-records/{id}
```

### 创建借阅记录

```http
POST /borrow-records
Content-Type: application/json
```

请求体：

```json
{
  "bookId": 1,
  "readerId": 1,
  "dueAt": "2026-05-20T23:59:59"
}
```

业务规则：

- 图书必须存在。
- 读者必须存在且状态为 `active`。
- 图书 `availableCount` 必须大于 0。
- 创建借阅记录后，图书 `availableCount - 1`。
- 借阅记录初始状态为 `borrowed`。

响应示例：

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 10
  }
}
```

### 归还图书

```http
POST /borrow-records/{id}/return
```

业务规则：

- 借阅记录必须存在。
- 只有 `borrowed` 或 `overdue` 状态可以归还。
- 归还后设置 `returnedAt` 为当前时间。
- 归还后状态改为 `returned`。
- 归还后图书 `availableCount + 1`。

响应示例：

```json
{
  "code": 200,
  "message": "success",
  "data": null
}
```

### 查询图书借阅历史

```http
GET /books/{id}/borrow-records?page=1&size=10
```

### 查询读者借阅历史

```http
GET /readers/{id}/borrow-records?page=1&size=10
```

### 查询逾期记录

```http
GET /borrow-records/overdue?page=1&size=10
```

建议实现：

- 查询 `status = 'overdue'` 的记录。
- 后续可以加定时任务，把 `status = 'borrowed' AND due_at < NOW()` 的记录自动更新为 `overdue`。

## 仪表盘接口

### 查询统计数据

```http
GET /dashboard/summary
```

响应示例：

```json
{
  "code": 200,
  "message": "success",
  "data": {
    "bookTypeCount": 8,
    "totalBookCount": 32,
    "borrowedCount": 7,
    "overdueCount": 2,
    "activeReaderCount": 4
  }
}
```

字段说明：

| 字段 | 说明 |
| --- | --- |
| bookTypeCount | 图书种类数量 |
| totalBookCount | 图书总库存 |
| borrowedCount | 当前未归还数量，包含 `borrowed` 和 `overdue` |
| overdueCount | 当前逾期数量 |
| activeReaderCount | 启用状态读者数量 |

## 错误响应约定

参数错误：

```json
{
  "code": 400,
  "message": "title 不能为空",
  "data": null
}
```

资源不存在：

```json
{
  "code": 404,
  "message": "图书不存在",
  "data": null
}
```

业务冲突：

```json
{
  "code": 409,
  "message": "该图书存在未归还记录，不能删除",
  "data": null
}
```

服务器错误：

```json
{
  "code": 500,
  "message": "服务器内部错误",
  "data": null
}
```

## 推荐实现顺序

1. `GET /health`
2. 图书 CRUD：`/books`
3. 读者 CRUD：`/readers`
4. 借书：`POST /borrow-records`
5. 还书：`POST /borrow-records/{id}/return`
6. 借阅记录分页和历史查询
7. 仪表盘统计
