# OFFSET2 AutoLISP

![Version](https://img.shields.io/badge/version-1.1-blue)
![AutoCAD](https://img.shields.io/badge/AutoCAD-2015%2B-red)
![Language](https://img.shields.io/badge/language-AutoLISP-green)

[English](README.md)

AutoCAD'de 2D nesneleri tek seferde iki tarafa offsetler. Bir nesne seçin, her iki tarafında aynı mesafede birer kopya oluşsun.

## Özellikler

* Tek seçimle iki tarafa offset oluşturur
* Siz çıkana kadar nesne istemeye devam eder
* Komutu yeniden başlatmadan mesafe ve seçenekleri değiştirir
* Kaynak nesneyi korur veya siler
* Yeni nesneleri kaynak katmanda veya geçerli katmanda oluşturur
* Standart `OFFSET` komutu gibi tüm oturumu tek `U` ile geri alır
* Mesafeyi ve seçenekleri sonraki kullanımlar için hatırlar
* AutoCAD'in kendi `OFFSET` komutunu kullanır, `vla` veya `vlax` işlevleri içermez

## Desteklenen nesneler

LINE, ARC, CIRCLE, ELLIPSE, SPLINE, LWPOLYLINE, 2D POLYLINE, XLINE ve RAY

3D polyline'lar, mesh'ler, kilitli katmandaki nesneler ve geçerli UCS'ye paralel olmayan nesneler işlenmez.

## Gereksinimler

AutoCAD 2015 veya üzeri. AutoCAD 2024 (İngilizce) üzerinde test edilmiştir.

## Kurulum

1. `Offset2.lsp` dosyasını indirin.
2. AutoCAD'de `APPLOAD` yazıp dosyayı seçin.

Her açılışta otomatik yüklenmesi için dosyayı `APPLOAD` penceresindeki Startup Suite bölümüne ekleyin.

## Kullanım

`OFFSET2` komutunu veya kısaltması olan `O2` komutunu çalıştırın.

```
Current settings: Erase source=No  Layer=Source
Specify offset distance or [Erase/Layer] <1.0000>:
Select object or [Distance/Exit] <exit>:
```

1. Bir mesafe yazın, ekranda iki nokta tıklayın veya köşeli ayraç içindeki değeri kabul etmek için Enter'a basın.
2. Nesneleri tek tek seçin. Her biri hemen iki tarafa offsetlenir.
3. Başka bir mesafe için `Distance` seçeneğini kullanın. Yeni değer yalnızca sonraki nesnelere uygulanır.
4. Bitirmek için Enter'a basın veya `Exit` seçin.

| Seçenek | Değerler | Açıklama |
| --- | --- | --- |
| Erase | Yes / **No** | Offset sonrası kaynak nesneyi siler |
| Layer | Current / **Source** | Yeni nesnelerin katmanını belirler |
| Distance | | Mesafe sorusuna döner, `Erase` ve `Layer` da buradan değiştirilebilir |
| Exit | | Komutu bitirir |

Kalın yazılanlar varsayılan değerlerdir.

## Notlar

* Standart `OFFSET` komutundaki `Through` seçeneği bulunmaz.
* Yalnızca bir taraf oluşturulabiliyorsa (örneğin mesafe çemberin yarıçapından büyükse) ve `Erase` değeri `Yes` ise kaynak nesne yine silinir.
* Mesafe ve `Layer` tercihi standart `OFFSET` komutunun ayarlarını da değiştirir. `OFFSET2` içinde ne seçerseniz seçin, standart komutun `Erase` ayarı `No` olarak kalır.
* Nesnelerin sık olduğu yerlerde seçim noktası komşu nesneye yakalanabilir. Seçmeden önce yakınlaştırın.
* İlk offsetten sonra, komut çalışırken yapılan zoom ve pan işlemleri de `U` ile geri alınır.

## Tarihçe

### v1.1 (02/01/2027)

* Komutu yeniden başlatmadan mesafeyi değiştiren `Distance` seçeneği eklendi
* `Exit` seçeneği eklendi; boş yere tıklamak artık komutu bitirmiyor
* Tek `U` artık tüm oturumu geri alıyor
* 3D polyline'lar, mesh'ler ve kilitli katmandaki nesneler offsetten önce eleniyor
* Reddedilen bir nesne artık `OFFSET` komutunu açık bırakmıyor
* Yaklaşık 70.7 derecelik nesnelerde tarafların yanlış bulunması düzeltildi

### v1.0 (29/12/2026)

* İlk sürüm

## Yazar

Mesut Akcan

* E-posta: makcan@gmail.com
* Blog: https://mesutakcan.blogspot.com
* YouTube: https://www.youtube.com/@mesutakcan
* GitHub: https://github.com/mesutakcan/OFFSET2-AutoLISP
