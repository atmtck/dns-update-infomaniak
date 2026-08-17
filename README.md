# dns-update-infomaniak

- controllare che i comandi **curl** e **jq** siano installati

- assicurarsi che l'host abbia hostname corretto nel formato *host.dominio* (esempio **sg13.atmtc.eu**)

- creare un token dns infomaniak con permessi:
  ```
  mkdir -p /usr/local/etc
  printf '%s' "< API TOKEN >" > /usr/local/etc/infomaniak_api_token
  chmod 400 /usr/local/etc/infomaniak_api_token
  ```

- eseguire **install.sh**
