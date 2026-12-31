#!/bin/sh
# 34OS更新サービス導入スクリプト
# v2.2既存ユーザー向け: 公開鍵と参照先1行を入れ、34os-toolsを導入する。
set -eu
if [ "$(id -u)" -ne 0 ]; then
  echo "エラー [UPDATE_NEED_ROOT]: sudoをつけて実行してください。" >&2
  exit 1
fi
mkdir -p /usr/share/keyrings
cat > /usr/share/keyrings/34os.asc <<'KEYEOF'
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
# aptはarmored鍵(.asc)をそのまま読める。gpgコマンド不要
chmod 644 /usr/share/keyrings/34os.asc
cat > /etc/apt/sources.list.d/34os.list <<'EOF'
deb [signed-by=/usr/share/keyrings/34os.asc] https://34os.nekomimi0128.com/34update topnumber main
EOF
apt-get update -o Dir::Etc::sourcelist=/etc/apt/sources.list.d/34os.list -o Dir::Etc::sourceparts=- -o APT::Get::List-Cleanup=0
apt-get install -y 34os-keyring 34os-tools 34os-astro
echo "導入が終わりました。34update で更新を確認できます。"
