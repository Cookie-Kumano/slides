---
marp: true
theme: cookie
header: '自作 PC から Windows を追い出した話'
footer: '2026/02/28'
paginate: true
---

<!-- class: title -->

# 自作 PC から Windows を追い出した話

Cookie

---

<!-- class: slides -->

## お久しぶりです、あるいは初めまして

<div class = "column">
<div>

### Cookie

エンジニア見習い (2年目)

- @Cookie@mi.maikaze.moe
- @Cookie@mstdn.y-zu.org

</div>

![](./img/profile.jpg)

</div>

---

## 直近の LT

![bg contain](./img/recent_lt.jpg)

---

## 自宅サーバやってます (他の機会に喋るかも)

![](./img/maikaze.drawio.png)

---

<!-- class: title -->

## Windoze やめました

---

<!-- class: slides -->

## 事の発端 (GPU 買った)

![](./img/blackwell.jpg)

---

## 事の発端 (GPU 買った)

- GeForce RTX 2060 SUPER からの買い替え
- 計算資源を活かして色々遊ぼうとする
  - wan2.2 で動画生成とか
  - gpt-oss:20b を動かしたりとか
- Comfy UI や Ollama を、WSL2 (Docker) で動かしてた

**→ GPU 負荷が上がると、ホストプロセスを巻きこんで破壊**

---

## そもそも WSL2 は名前の通り SubSystem である

- ストレージの課題
  - どんどんデカくなる VHDX
  - 9P のボトルネック
- WSL2 が腐ると Windows に RDP するなどして機嫌を取ったり
- SSH サーバを WSL2 側に建てたり本末転倒なことをやっていた

---

<!-- class: title -->

## じゃあ Windows を Subsystem にすればよくね

お前が VM にな〜れ ☆

---

<!-- class: slides -->

## 前提を整理

- もはやメイン環境は Mac mini になっていた
- Windows (AMD Zen3 な自作 PC) は開発サーバみたいな位置づけだった
- 自分にとって Windows が必要な場面ってｴﾎｹﾞやごく一部のツールだけ
  - 前者はもはや Wine でいいよね

**→ ほしいのは安定した開発 & ローカル AI 検証基盤**

---

## 当時の様子 (年末)

![](./img/windows_fxxk.jpg)

---

## 構成

- `apt` に慣れてるから Debian を選択
- デスクトップ環境はナシ
- ふんわりと論理ボリュームを分ける (`/`, `/var`, `/opt`)
  - `/var/lib/docker` や `/opt` 配下の永続化ファイルが最も容量を食う要素なので

```
root@kumano:~# vgs
  VG      #PV #LV #SN Attr   VSize    VFree
  vg_data   1   1   0 wz--n- <931.51g      0
  vg_sys    1   2   0 wz--n- <931.04g 598.21g
root@kumano:~# lvs
  LV      VG      Attr       LSize    Pool Origin Data%  Meta%  Move Log Cpy%Sync Convert
  lv_opt  vg_data -wi-ao---- <931.51g
  lv_root vg_sys  -wi-ao----   46.56g
  lv_var  vg_sys  -wi-ao----  286.26g
```

---

## できあがったもの

![](./img/fastfetch.jpg)

---

## Windows をやる

![](./img/virt_manager.jpg)

X11 Forwarding を活用して GUI でらくらく VM 作成

---

![bg contain](./img/windows_vm.jpg)

---

## こんな感じに

![bg contain](./img/kumano_arch.drawio.png)

---

## 電気の無駄遣いだと思う

![](./img/llm_discord.jpg)

---

## まとめ

- WSL2 がいよいよ限界だから Windows ごとやめた
- 安定志向の面白みのない構成で作った
- 特にストレージ起因のボトルネックが解消して快適になった
- すべてをコンテナに押し込む前提で、ホスト OS の依存関係は薄めにした
- これで PC パーツ冬の時代を乗り切りたい
