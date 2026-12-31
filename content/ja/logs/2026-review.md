---
title: "2026 年の振り返り"
author: sivchari
date: 2026-12-31
tags: ["2026"]
categories: ["振り返り"]
draft: false
---

4 月に LayerX に入って haro を作り、9 月には 3 年間務めた Go Conference の Chair を引き継ぎました。11 月にはイタリアで初めて海外登壇もしました。

こうして並べると仕事や登壇の話が先に出てきますが、今年いちばん印象に残っているのは、子どもが誕生日に歩き始めたことです。仕事も家のこともバタバタしていたけど、楽しかったなと思います。

## LayerX に入社した

4 月に LayerX に入社し、Enabling チームに入りました。決め手は、ここならめっちゃ楽しいことができそうだと思えたことです。とにかく人が好きでしたし、以前使っていたバクラク勤怠が使いやすくて最高だったのもあります。

今年の仕事で特に力を入れたのは、社内向けの Background Coding Agent である haro の開発です。haro の中で haro 自身を開発できるようにして、その仕組みをブログに書きました。[^haro][^video] 11 月には Red Hat 様主催の「ソフトウェアファクトリーとハーネスの実践 LT 会」で、haro が目指す開発体験について話しました。[^redhat] 12 月には Kubernetes Novice Tokyo でも haro について話しました。

haro のほかにも、GitHub Actions の実行時間を短くしてコストを削減したり、社内システムのセキュリティ対策を進めたりと、開発を支える仕事にいろいろ取り組めました。プロダクトを作るみんなの熱量が高くて、毎日楽しく、あっという間に年末でした。来年も頑張っていきたいです。

## kumo が 1,000 スターを超えた

2 月に、LocalStack の代替として使える AWS Emulatorを作り始めました。最初は awsim という名前でしたが、今は kumo です。

3 月に X で紹介したポストが思った以上に広まり、4 月には 1,000 スターを超えました。個人で 1,000 スターのプロジェクトを作れたのは、嬉しすぎました。Issue や PR をくれたみなさん、ありがとうございます。[^kumo]

## Mutation Testing の話をし続けた

2 月に仙台の Go Conference mini で、自作の Mutation Testing ツール gomu について話しました。その発表をきっかけに、Software Design 2026 年 6 月号の第 2 特集に「Mutation Testing で見抜く、AI テストコードの落とし穴」を寄稿しました。[^sendai][^sd]

5 月の GopherCon Singapore にも採択されて、初めての海外登壇を楽しみにしていました。家庭の事情で行けなくなってしまったのは残念でしたが、11 月にはイタリアの GoLab で同じテーマを英語で話すことができました。めっちゃ緊張しましたが、まだ拙い英語でも、発表のあとにいろいろ話せたのが楽しかったです。

今年は GopherCon Singapore、GoLab に加えて、来年の KubeCon + CloudNativeCon Europe にも採択されました。海外カンファレンスで 3 件もプロポーザルが通ったのは、嬉しかったです。[^kubecon]

## Go Conference の Chair を降りた

9 月 11 日の Go Conference 2026 を最後に、3 年間務めた Chair を suu さんと momi さんに引き継ぎました。

今年のテーマは「Go Far, Go Together」でした。コアチームが全員入れ替わっても回る運営を目指した 1 年で、自分が 3 年間掲げてきたものがここで完成した気がしています。本当に楽しかったです。[^gocon]

## 子どもが歩き始めた

今年一番印象に残っているのは、子どもが誕生日に歩き始めたことです。

喋れる言葉も少しずつ増えて、意思疎通ができるようになってきました。何気ない一言も、やんちゃなところも、毎日可愛いです。バタバタすることも多い 1 年でしたが、それも含めて楽しかったです。

## 今年買ったもの

2 月に 3D プリンターの Bambu Lab P2S を買いました。料理用には COSORI のノンフライヤーとレコルトのキッチン家電も買い足しました。GoLab でイタリアに行ったときは、帰国したその日に Bialetti のモカポットを注文しました。

年末には Galaxy Z Fold8 と Sony の WH-1000XM5 を買いました。Meta の AI グラスも注文していて、年明けに届くのを楽しみにしています。

Dell の 40 インチモニターは、注文して 1 か月半以上待ったところ、お届け予定の最終日に在庫不足でキャンセルの連絡が来ました。届くのを楽しみにしていたので、残念でした。

## 来年の抱負

今年はできることが増えて、自分にはまだまだ伸びしろがあることもわかりました。来年も楽しみながら、その幅を広げていきたいです。

### 技術の引き出しを増やす

kumo は、AWS Simulator や LocalStack に負けじと開発を続けます。自分の引き出しを増やしながら、難しい問題を芸術的に解くような、いいものを作りたいです。今年は Cluster API をはじめとしたメンテナ活動にあまり時間を取れなかったので、来年はまた力を入れます。Agent Substrate にも取り組んでいきたいです。

3 月にはバルセロナの KubeCon + CloudNativeCon Europe で haro について話します。発表のあとにいろいろな人と話せるのも楽しみです。会場で見かけたら声をかけてください。

### 手を動かす趣味を増やす

3D プリンターでもっといろいろ作りたいです。はんだ付けも練習して、自作キーボードにも取り組みたいです。

### 家族との時間をもっと楽しむ

今年も家族との時間は十分楽しかったので、来年は子どもや奥さんと過ごす時間をもっと作りたいです。料理の腕を上げて、家で寿司を握れるようになりたいです。

### ジムと英語を続ける

ジムに通うのも、英語の勉強も引き続き頑張ります。英語は登壇の準備に加えて、会場での何気ない会話ももっと楽しめるようになりたいです。

今年お世話になったみなさん、ありがとうございました。良いお年を！

## 参照

[^haro]: [haro in haro の記事](https://tech.layerx.co.jp/entry/haro-in-haro)
[^redhat]: [Red Hat 主催イベント](https://redhat-labs.connpass.com/event/413557/)・[登壇スライド](https://speakerdeck.com/sivchari/software-factory-harness-lt)
[^video]: [登壇動画](https://www.youtube.com/watch?v=R4-SzHwwW-U)
[^kumo]: [kumo](https://github.com/sivchari/kumo)
[^sendai]: [仙台での登壇](../sendai-go-2026/)
[^sd]: [Software Design 2026 年 6 月号](https://gihyo.jp/magazine/SD/archive/2026/202606)
[^gocon]: [Go Conference 2026 の振り返り](../goconference2026/)
[^kubecon]: [KubeCon + CloudNativeCon Europe の登壇情報](https://events.linuxfoundation.org/kubecon-cloudnativecon-europe/program/schedule/?id=1356081)
