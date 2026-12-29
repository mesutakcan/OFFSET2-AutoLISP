# OFFSET2 AutoLISP

[Türkçe](README-TR.md) | [English](README.md)

AutoCAD'de 2D nesneleri tek seferde iki tarafa offsetler. Bir nesne seçin, her iki tarafında aynı mesafede birer kopya oluşsun.

## Özellikler

* Tek seçimle iki tarafa offset oluşturur
* Komut istemleri standart `OFFSET` komutu gibi çalışır
* Kaynak nesneyi korur veya siler
* Yeni nesneleri kaynak katmanda veya geçerli katmanda oluşturur
* Mesafeyi ve seçenekleri sonraki kullanımlar için hatırlar
* AutoCAD'in kendi `OFFSET` komutunu kullanır, `vla` veya `vlax` işlevleri içermez

## Desteklenen nesneler

LINE, ARC, CIRCLE, ELLIPSE, SPLINE, LWPOLYLINE, 2D POLYLINE, XLINE ve RAY

## Gereksinimler

AutoCAD 2015 veya üzeri

## Kurulum

1. `Offset2.lsp` dosyasını indirin.
2. AutoCAD'de `APPLOAD` yazıp dosyayı seçin.

Her açılışta otomatik yüklenmesi için dosyayı `APPLOAD` penceresindeki Startup Suite bölümüne ekleyin.

## Kullanım

`OFFSET2` komutunu veya kısaltması olan `O2` komutunu çalıştırın.

```
Current settings: Erase source=No  Layer=Source
Specify offset distance or [Erase/Layer] <1.0000>:
Select object <exit>:
```

1. Bir mesafe yazın, ekranda iki nokta tıklayın veya köşeli ayraç içindeki değeri kabul etmek için Enter'a basın.
2. Nesneleri tek tek seçin.
3. Bitirmek için Enter'a basın.

| Seçenek | Değerler | Açıklama |
| --- | --- | --- |
| Erase | Yes / **No** | Offset sonrası kaynak nesneyi siler |
| Layer | Current / **Source** | Yeni nesnelerin katmanını belirler |

Kalın yazılanlar varsayılan değerlerdir.

## Notlar

* Standart `OFFSET` komutundaki `Through` seçeneği bulunmaz.
* Yalnızca bir taraf oluşturulabiliyorsa (örneğin mesafe çemberin yarıçapından büyükse) ve `Erase` değeri `Yes` ise kaynak nesne yine silinir.
* `Erase` ve `Layer` tercihleri standart `OFFSET` komutunun ayarlarını da değiştirir.
* Nesnelerin sık olduğu yerlerde seçim noktası komşu nesneye yakalanabilir. Seçmeden önce yakınlaştırın.
* Nadiren, nesnenin seçim noktasındaki teğeti yaklaşık 70.7 derece ise iki taraf doğru bulunamayabilir. Nesneyi başka bir noktasından seçin.

## Yazar

Mesut Akcan

* E-posta: makcan@gmail.com
* Blog: https://mesutakcan.blogspot.com
* YouTube: https://www.youtube.com/@mesutakcan
* GitHub: https://github.com/mesutakcan/OFFSET2-AutoLISP
