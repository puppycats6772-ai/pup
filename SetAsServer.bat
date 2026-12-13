@echo off
copy server-config\pms_config-server.ini pms_config.ini 
>nul find "IS_SERVER_MODE" server\config_tpl\httpd.conf || (
  echo. >> server\config_tpl\httpd.conf
  echo SetEnv IS_SERVER_MODE true >> server\config_tpl\httpd.conf
)
echo Complete
pause
