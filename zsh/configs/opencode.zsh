alias opencode='export GOOGLE_APPLICATION_CREDENTIALS=$(echo $OPENCODE_GOOGLE_APPLICATION_CREDENTIALS) && export GOOGLE_CLOUD_PROJECT=$(echo $OPENCODE_GOOGLE_CLOUD_PROJECT) && VERTEX_LOCATION=$(echo $OPENCODE_VERTEX_LOCATION) && opencode'
opencode-ethpower-aiagent() {
  env OPENCODE_PASSWORD="$(
    OP_SERVICE_ACCOUNT_TOKEN="$AXBLOX_OP_SERVICE_ACCOUNT_TOKEN" \
      op read 'op://AXBLOX-Infra/f7pu64w7vobylhxsklomozq43a/password'
  )" command opencode --server http://ethpower.taileb06d4.ts.net:4096
}
