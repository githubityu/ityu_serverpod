#### psql

> sudo -i -u postgres psql
> ssh -o ServerAliveInterval=60 -L 5433:127.0.0.1:5432 -L 6380:127.0.0.1:6379 root@39.107.156.42
> \c apicors_db
> \dt

#### 完整的开发更新流程应该是：

> 1. 改后端 YAML/Endpoint 代码。
> 2. serverpod generate （更新通讯协议）。
> 3. （可选）serverpod run flutter_build （如果你想更新 localhost:8082/app 里的网页）。
> 4. serverpod create-migration
> 5. serverpod run start （启动后端）。

#### 记住这个**“三步排查法”**：

> 改数据库结构了
> serverpod generate -> serverpod create-migration -> serverpod run start
> 我只改了后端接口逻辑吗？（Endpoint 里的 Dart 代码）
> serverpod generate -> serverpod run start
>

#### Serverpod 的生成器（Generator）只扫描两个地方：

> lib/src/models：为了生成数据库表结构和 Dart 实体类。
> lib/src/endpoints：为了给前端（Flutter/Web）生成对应的 Client 类。

#### psql 终端快捷指令 (Meta-Commands)

> * \l：列出所有数据库 (List)。
> * \c 数据库名：切换到指定数据库 (Connect)。
> * \dt：列出当前数据库中所有的表 (Describe Tables)。
> * \d 表名：查看该表的详细结构（列名、类型、索引、约束等）。
> * \dn：列出所有的 Schema（命名空间）。
> * \du：列出所有的角色/用户。
> * \q：退出 psql 终端 (Quit)。
> * \x：开启/关闭扩展显示模式（当表列数太多，屏幕显示不下时，开启后会纵向显示记录）

####  

> docker-compose down -v
> docker compose up --build --detach
> serverpod generate
> serverpod create-migration
> dart bin/main.dart --apply-migrations

#### 备份数据库

> docker exec -t ityu_server-postgres-1 pg_dump -U postgres ityu > ~/Desktop/ityu_full_backup.sql
> docker exec -i ityu_server-postgres-1 psql -U postgres -d ityu < ~/Desktop/ityu_full_backup.sql


####
>docker build -t ityu_server:v1.0 .
>docker save -o ./ityu_server_v1.0.tar ityu_server:v1.0
>docker load -i ityu_server_v1.0.tar