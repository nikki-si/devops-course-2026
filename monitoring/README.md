# DevOps VM monitoring

Compose stack: Prometheus, Grafana, Node Exporter, cAdvisor and an isolated Python demo container. The additional lab was run on Docker Desktop (Linux VM); the web interfaces are bound to loopback ports 19090 and 13000.

Set `GRAFANA_LAB_PASSWORD` in a private environment file or environment variable. Run `docker compose config -q`, `docker compose up -d`, and check Prometheus `/targets`. The dashboard is provisioned from `dashboard.json`. Both data volumes persist when the service containers are recreated without `-v`.
