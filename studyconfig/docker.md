####
> 启动
> docker compose up -d
> 修改 Caddyfile 后的生效命令
> docker exec -w /etc/caddy ityu_caddy caddy reload
> 查看运行状态：
> docker compose ps
> 彻底停止：
> docker compose down



#### 挂载
>一个是手动创建文件夹挂载到docker
>定义一个空间让docker去挂载到docker上面



####
> 修改了Serverpod 的 Dart 代码和里面的config
> docker compose -f docker-compose-prod.yaml up --build -d
> 修改了docker-compose YAML 配置（如端口、环境变量、网络）
> docker compose -f docker-compose-prod.yaml up -d
> 停止旧容器（清理网络缓存）：
> docker compose -f docker-compose-prod.yaml down
> 查看日志
> docker logs -f serverpod



####
> 查状态：全用 docker ps
> 查日志：全用 docker logs
> 开机启：全用 restart: always
> 手动删除旧网络（如果还在的话）：
> docker network rm ityu_network
> docker exec -i ityu_postgres psql -U postgres -d ityu < migrations/20260124094027664/definition.sql