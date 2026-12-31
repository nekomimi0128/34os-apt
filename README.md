# 34OS apt repository

34OSの更新配布用aptリポジトリです。GitHub Pagesで公開しています。

## 導入（既存の34OS向け）

```sh
curl -fsSL https://nekomimi0128.github.io/34os-apt/install-34update.sh -o /tmp/install-34update.sh
sudo sh /tmp/install-34update.sh
```

導入後は `34update` コマンドで更新を確認・適用できます。

## 手動設定

```
deb [signed-by=/usr/share/keyrings/34os.gpg] https://nekomimi0128.github.io/34os-apt topnumber main
```

公開鍵: `34os.gpg` / `34os.asc`
フィンガープリント: `0D0C 0AAC D340 52A7 44FF 4A6D 2EBF 94CF 5975 6F6F`

バカ軽いOS。
