<?xml version="1.0" encoding="UTF-8"?>
<package name="terminal" version="{{PLUGIN_VERSION}}">
    <!-- 1.依赖分析 - 描述运行本插件包需要的其他插件包 -->
    <packageDependencies>
        <packageDependency name="platform" version="v2.9.0" />
    </packageDependencies>

    <!-- 2.菜单注入 - 描述运行本插件包需要注入的菜单 -->
    <menus>
        <menu code='IMPLEMENTATION_TERMINAL' cat='IMPLEMENTATION' displayName="Terminal" localDisplayName="远程终端">/terminalOperation</menu>
        <menu code='ADMIN_TERMINAL_AUDIT' cat='ADMIN' displayName="Terminal Audit" localDisplayName="终端审计">/terminalAuthorization</menu>
        <menu code='ADMIN_TERMINAL_CONFIG' cat='ADMIN' displayName="Terminal Config" localDisplayName="终端管理">/terminalManagement</menu>
    </menus>

    <!-- 3.数据模型 - 描述本插件包的数据模型,并且描述和Framework数据模型的关系 -->
    <dataModel></dataModel>

    <!-- 4.系统参数 - 描述运行本插件包需要的系统参数 -->
    <systemParameters>
        <systemParameter name="TERMINAL_ASSET_TYPE" scopeType="plugins" defaultValue="wecmdb:host_resource" />
        <systemParameter name="TERMINAL_FIELD_NAME" scopeType="plugins" defaultValue="name" />
        <systemParameter name="TERMINAL_FIELD_IP" scopeType="plugins" defaultValue="ip_address" />
        <systemParameter name="TERMINAL_FIELD_POD_IP" scopeType="plugins" defaultValue="ip_address" />
        <systemParameter name="TERMINAL_POD_IGNORED_CONTAINERS" scopeType="plugins" defaultValue="" />
        <systemParameter name="TERMINAL_FIELD_PORT" scopeType="plugins" defaultValue="login_port" />
        <systemParameter name="TERMINAL_FIELD_USER" scopeType="plugins" defaultValue="root_user_name" />
        <systemParameter name="TERMINAL_FIELD_PASSWORD" scopeType="plugins" defaultValue="root_user_password" />
        <systemParameter name="TERMINAL_FIELD_DESC" scopeType="plugins" defaultValue="description" />
        <systemParameter name="TERMINAL_BOXES" scopeType="plugins" defaultValue="all" />
        <systemParameter name="TERMINAL_SESSION_TIMEOUT" scopeType="plugins" defaultValue="1800" />
        <systemParameter name="TERMINAL_WEBSOCKET_URL" scopeType="plugins" defaultValue="ws://127.0.0.1:19002" />
        <systemParameter name="TERMINAL_COMMAND_CHECK" scopeType="plugins" defaultValue="ON" />
        <systemParameter name="TERMINAL_FILE_DOWNLOAD_MAX_BYTES" scopeType="plugins" defaultValue="104857600" />
        <systemParameter name="TERMINAL_LOG_LEVEL" scopeType="plugins" defaultValue="info" />
        <systemParameter name="TERMINAL_EXPR_POD_TO_CLUSTER" scopeType="plugins" defaultValue="wecmdb:pod.app_instance>wecmdb:app_instance.k8s_cluster>wecmdb:k8s_cluster" />
        <systemParameter name="TERMINAL_CLUSTER_FIELD_API" scopeType="plugins" defaultValue="api_server_address" />
        <systemParameter name="TERMINAL_CLUSTER_FIELD_TOKEN" scopeType="plugins" defaultValue="api_token" />
        <systemParameter name="TERMINAL_CLUSTER_FIELD_NAMESPACE" scopeType="plugins" defaultValue="cluster_default_namespace" />
        <systemParameter name="TERMINAL_EXPR_POD_TO_NAMESPACE" scopeType="plugins" defaultValue="" />
        <systemParameter name="TERMINAL_NAMESPACE_FIELD_NAME" scopeType="plugins" defaultValue="code" />
        <systemParameter name="TERMINAL_NAMESPACE_FIELD_CLUSTER" scopeType="plugins" defaultValue="k8s_cluster" />
    </systemParameters>

    <!-- 5.权限设定 -->
    <authorities>
        <authority systemRoleName="SUPER_ADMIN">
            <menu code="IMPLEMENTATION_TERMINAL" />
            <menu code="ADMIN_TERMINAL_CONFIG" />
            <menu code="ADMIN_TERMINAL_AUDIT" />
        </authority>
    </authorities>

    <!-- 6.运行资源 - 描述部署运行本插件包需要的基础资源(如主机、虚拟机、容器、数据库等) -->
    <resourceDependencies>
        <docker imageName="{{IMAGENAME}}" containerName="{{CONTAINERNAME}}" portBindings="{{ALLOCATE_PORT}}:9001,9002:9002,19002:9002" volumeBindings="/etc/localtime:/etc/localtime,{{BASE_MOUNT_PATH}}/terminal/logs:/var/log/terminal,{{BASE_MOUNT_PATH}}/certs:/certs,{{BASE_MOUNT_PATH}}/terminal/records:/data/terminal/records" envVariables="TERMINAL_DB_USERNAME={{DB_USER}},TERMINAL_DB_PASSWORD={{DB_PWD}},TERMINAL_DB_HOSTIP={{DB_HOST}},TERMINAL_DB_HOSTPORT={{DB_PORT}},TERMINAL_DB_SCHEMA={{DB_SCHEMA}},TERMINAL_ASSET_TYPE={{TERMINAL_ASSET_TYPE}},TERMINAL_FIELD_NAME={{TERMINAL_FIELD_NAME}},TERMINAL_FIELD_IP={{TERMINAL_FIELD_IP}},TERMINAL_FIELD_POD_IP={{TERMINAL_FIELD_POD_IP}},TERMINAL_POD_IGNORED_CONTAINERS={{TERMINAL_POD_IGNORED_CONTAINERS}},TERMINAL_FIELD_PORT={{TERMINAL_FIELD_PORT}},TERMINAL_FIELD_USER={{TERMINAL_FIELD_USER}},TERMINAL_FIELD_PASSWORD={{TERMINAL_FIELD_PASSWORD}},TERMINAL_FIELD_DESC={{TERMINAL_FIELD_DESC}},GATEWAY_URL={{GATEWAY_URL}},JWT_SIGNING_KEY={{JWT_SIGNING_KEY}},TERMINAL_BOXES={{TERMINAL_BOXES}},TERMINAL_SESSION_TIMEOUT={{TERMINAL_SESSION_TIMEOUT}},TERMINAL_WEBSOCKET_URL={{TERMINAL_WEBSOCKET_URL}},TERMINAL_COMMAND_CHECK={{TERMINAL_COMMAND_CHECK}},TERMINAL_FILE_DOWNLOAD_MAX_BYTES={{TERMINAL_FILE_DOWNLOAD_MAX_BYTES}},SUB_SYSTEM_CODE={{SUB_SYSTEM_CODE}},SUB_SYSTEM_KEY={{SUB_SYSTEM_KEY}},ENCRYPT_SEED={{ENCRYPT_SEED}},S3_SERVER_URL={{S3_SERVER_URL}},S3_ACCESS_KEY={{S3_ACCESS_KEY}},S3_SECRET_KEY={{S3_SECRET_KEY}},S3_BUCKET=terminal,TERMINAL_LOG_LEVEL={{TERMINAL_LOG_LEVEL}},TERMINAL_EXPR_POD_TO_CLUSTER={{TERMINAL_EXPR_POD_TO_CLUSTER}},TERMINAL_CLUSTER_FIELD_API={{TERMINAL_CLUSTER_FIELD_API}},TERMINAL_CLUSTER_FIELD_TOKEN={{TERMINAL_CLUSTER_FIELD_TOKEN}},TERMINAL_CLUSTER_FIELD_NAMESPACE={{TERMINAL_CLUSTER_FIELD_NAMESPACE}},TERMINAL_EXPR_POD_TO_NAMESPACE={{TERMINAL_EXPR_POD_TO_NAMESPACE}},TERMINAL_NAMESPACE_FIELD_NAME={{TERMINAL_NAMESPACE_FIELD_NAME}},TERMINAL_NAMESPACE_FIELD_CLUSTER={{TERMINAL_NAMESPACE_FIELD_CLUSTER}}" />
        <mysql schema="terminal" initFileName="init.sql" upgradeFileName="upgrade.sql" />
        <s3 bucketName="terminal"/>
    </resourceDependencies>

    <!-- 7.插件列表 - 描述插件包中单个插件的输入和输出 -->
    <plugins></plugins>
</package>
