# ForCURD

个人图书借阅管理系统 CRUD 练习项目。

## 技术栈

- Java 21
- Spring Boot 3.5.8
- MyBatis 3.0.5
- MySQL 8.x
- Maven

## 项目结构

```text
src/main/java/com/example/forcurd
├── common              通用响应、分页、异常处理
├── controller          REST 接口层
├── domain
│   ├── entity          数据库实体
│   └── enums           业务枚举
├── dto
│   ├── request         请求 DTO
│   └── response        响应 DTO
├── mapper              MyBatis Mapper 接口
└── service             业务逻辑层

src/main/resources
├── application.yml
├── application-dev.yml
└── mapper              MyBatis XML SQL
```

## 初始化数据库

先执行初始化脚本：

```powershell
cmd /c "mysql -u root -p --default-character-set=utf8mb4 < sql\init_library_borrowing.sql"
```

如果你的 MySQL 用户名或密码不是默认配置，修改：

```text
src/main/resources/application-dev.yml
```

## 启动项目

```powershell
mvn spring-boot:run
```

启动后访问：

```text
GET http://localhost:8080/health
```

返回 `ok` 说明基础项目已经跑通。

## 接口文档

接口文档见：

```text
docs/api.md
```

## 建议练习顺序

1. 先完成 `Book` 的新增、查询详情、分页列表、编辑、删除。
2. 再完成 `Reader` 的同一套 CRUD。
3. 最后完成 `BorrowRecord` 的借书、还书、逾期查询和历史记录查询。
