## 默认配置路径: 

- /root/backend_local/jar
- /root/backend_local/nacos
- /root/backend_local/mysql

## 包含文件: 

- jar:目录  所有后端jar文件，必须提供正确版本号
- mysql目录: 后端服务依赖的sql文件，包含了数据结构、表数据
- nacos目录: 后端服务的nacos配置信息
- 目录树详情

```bash
/root/backend_local
├── jar
│   ├── alarm-model-3.0.jar
│   ├── asset-atom-3.0.jar
│   ├── asset-brace-3.0.jar
│   ├── asset-brain-3.0.jar
│   ├── asset-detection-3.0.jar
│   ├── asset-view-3.0.jar
│   ├── asset-warn-3.0.jar
│   ├── chart-operation-model-3.0.jar
│   ├── clover-3.0.4.jar
│   ├── dionaea-policy-agent-3.0.1.jar
│   ├── dionaea-policy-agent-3.0.tar.gz
│   ├── dionaea-service-3.0.1.jar
│   ├── form-model-3.0.jar
│   ├── graph-editor-3.0.jar
│   ├── inbox-model-3.0.jar
│   ├── interface-model-3.0.jar
│   ├── mint-3.0.jar
│   ├── morningglory-3.0-SNAPSHOT.jar
│   ├── platform-model-3.0.jar
│   ├── search-model-3.0.jar
│   ├── service-monitor-3.0.jar
│   ├── taxus-platform-3.0.jar
│   ├── threat-model-3.0.jar
│   ├── vuln-model-3.0.jar
│   ├── vuln-prioritization-tech-3.0.jar
│   ├── vuln-task-center-3.0.jar
│   └── vuln-verification-vpt-3.0.jar
├── mysql
│   ├── alarm_model.sql
│   ├── asset_atom.sql
│   ├── asset_brace.sql
│   ├── asset_brain.sql
│   ├── asset_detection.sql
│   ├── asset_fingerprint_database.sql
│   ├── asset_pool.sql
│   ├── asset_warn.sql
│   ├── chart_operation_model.sql
│   ├── clover.sql
│   ├── dionaea_service.sql
│   ├── emer_model.sql
│   ├── form_model.sql
│   ├── graph_editor.sql
│   ├── inbox_model.sql
│   ├── interface_model.sql
│   ├── mint.sql
│   ├── nacos.sql
│   ├── platform_model.sql
│   ├── search_model.sql
│   ├── taxus_platform.sql
│   ├── threat_model.sql
│   ├── vuln_model.sql
│   ├── vuln_prioritization_tech.sql
│   ├── vuln_task_center.sql
│   └── vuln_verification_vpt.sql
└── nacos
    ├── alarm-model.yml
    ├── asset-atom.yml
    ├── asset-brace.yml
    ├── asset-brain.yml
    ├── asset-detection.yml
    ├── asset-pool.yml
    ├── asset-view.yml
    ├── asset-warn.yml
    ├── chart-operation-model.yml
    ├── clover.yml
    ├── dionaea-service.yml
    ├── emer-model.yml
    ├── form-model.yml
    ├── inbox-model.yml
    ├── interface-model.yml
    ├── mint.yml
    ├── morningglory.yml
    ├── platform-model.yml
    ├── search-model.yml
    ├── service-monitor.yml
    ├── taxus-platform.yml
    ├── threat-model.yml
    ├── vuln-model.yml
    ├── vuln-prioritization-tech.yml
    ├── vuln-task-center.yml
    ├── vuln-verification-vpt.yml
    └── webservice.yml

```

