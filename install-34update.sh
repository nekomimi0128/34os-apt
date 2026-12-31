#!/bin/sh
# 34OS更新サービス導入スクリプト
# v2.2既存ユーザー向け: 公開鍵と参照先1行を入れ、34os-toolsを導入する。
set -eu
if [ "$(id -u)" -ne 0 ]; then
  echo "エラー [UPDATE_NEED_ROOT]: sudoをつけて実行してください。" >&2
  exit 1
fi
mkdir -p /usr/share/keyrings
cat > /tmp/34os-key.asc <<'KEYEOF'
-----BEGIN PGP PUBLIC KEY BLOCK-----

mDMEay5bxhYJKwYBBAHaRw8BAQdA4TUoNAvXa5HmQO9+/NJoBHv0Gh4zR4u5uDBk
GRoMEae0OzM0T1MgUmVwb3NpdG9yeSBTaWduaW5nIEtleSA8Y29udGFjdEAzNG9z
Lm5la29taW1pMDEyOC5jb20+iJMEExYKADsWIQQNDAqs00BSp0T/Sm0uv5TPWXVv
bwUCay5bxgIbAwULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgAAKCRAuv5TPWXVv
b99xAP9aqPi6dvvYJADpAKOUgGFgKTotVdwbRSmzSK9VN9vRJwEA3dsLnUB7vbu+
mTm+RMLKQH6G6CK7+Sl/efGYH+LT2Qs=
=ogu8
-----END PGP PUBLIC KEY BLOCK-----
KEYEOF
# フィンガープリント確認: 0D0C 0AAC D340 52A7 44FF 4A6D 2EBF 94CF 5975 6F6F
gpg --batch --yes --dearmor -o /usr/share/keyrings/34os.gpg /tmp/34os-key.asc
rm -f /tmp/34os-key.asc
cat > /etc/apt/sources.list.d/34os.list <<'EOF'
deb [signed-by=/usr/share/keyrings/34os.gpg] https://nekomimi0128.github.io/34os-apt topnumber main
EOF
apt-get update
apt-get install -y 34os-keyring 34os-tools
echo "導入が終わりました。34update で更新を確認できます。"
