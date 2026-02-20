# Tutorial 2 Game Development

**Nama :** Muhammad Fawwaz Edsa Fatin Setiawan  
**NPM :** 2306275582  

---

## Latihan: Playtest

**1. Apa saja pesan log yang dicetak pada panel Output?** 
`Platform initialized` dan `Reached objective!`

**2. Coba gerakkan landasan ke batas area bawah, lalu gerakkan kembali ke atas hingga hampir menyentuh batas atas. Apa saja pesan log yang dicetak pada panel Output?** 
Tidak mencetak log apapun saat digerakkan ke bawah, namun mencetak `Reached objective!` saat mencapai batas atas.

**3. Buka scene MainLevel dengan tampilan workspace 2D. Apakah lokasi scene ObjectiveArea memiliki kaitan dengan pesan log yang dicetak pada panel Output pada percobaan sebelumnya?** 
Ya, bisa dilihat pada MainLevel bahwa `ObjectiveArea` diposisikan di bagian atas. Saat pemain menekan panah atas, landasan akan naik membawa `BlueShip`. Ketika `BlueShip` bersentuhan dengan `ObjectiveArea`, Signal akan terpicu dan mengeksekusi pengecekan kondisi `if (body.name == "BlueShip")`, yang kemudian mencetak `"Reached objective!"`.

---

## Latihan: Memanipulasi Node dan Scene

**1. Scene BlueShip dan StonePlatform sama-sama memiliki sebuah child node bertipe Sprite2D. Apa fungsi dari node bertipe Sprite2D?** Untuk merender dan menampilkan gambar 2D ke dalam layar permainan. Tanpa node ini, objek ada di dalam *physics engine*, tetapi wujudnya tidak akan terlihat oleh pemain.

**2. Root node dari scene BlueShip dan StonePlatform menggunakan tipe yang berbeda. BlueShip menggunakan tipe RigidBody2D, sedangkan StonePlatform menggunakan tipe StaticBody2D. Apa perbedaan dari masing-masing tipe node?** 
* **RigidBody2D (BlueShip):** Objek yang pergerakannya dikendalikan penuh oleh *physics engine*. Objek ini memiliki massa, bisa ditarik gravitasi, dan bisa jatuh atau memantul saat bertabrakan.
* **StaticBody2D (StonePlatform):** Objek yang tidak terpengaruh gravitasi atau gaya fisika, namun memiliki *hitbox* sehingga `RigidBody2D` bisa bertabrakan atau berpijak di atasnya.

**3. Ubah nilai atribut Mass pada tipe RigidBody2D secara bebas di scene BlueShip, lalu coba jalankan scene MainLevel. Apa yang terjadi?** 
Massa kapal akan berubah. Namun secara kasat mata jatuhnya terlihat sama karena gravitasi konstan.

**4. Ubah nilai atribut Disabled milik node CollisionShape2D pada scene StonePlatform, lalu coba jalankan scene MainLevel. Apa yang terjadi?** 
*Hitbox* dari platform batu tersebut akan mati. Akibatnya, `BlueShip` tidak akan bisa berpijak lagi di atasnya dan akan langsung jatuh menembus platform tersebut.

**5. Pada scene MainLevel, coba manipulasi atribut Position, Rotation, dan Scale milik node BlueShip secara bebas. Apa yang terjadi pada visualisasi BlueShip di Viewport?** 
Wujud `BlueShip` akan berubah sesuai input: pindah tempat (*Position*), berputar (*Rotation*), dan membesar/mengecil (*Scale*).

**6. Pada scene MainLevel, perhatikan nilai atribut Position node PlatformBlue, StonePlatform, dan StonePlatform2. Mengapa nilai Position node StonePlatform dan StonePlatform2 tidak sesuai dengan posisinya di dalam scene (menurut Inspector) namun visualisasinya berada di posisi yang tepat?** 
Karena `StonePlatform` dan `StonePlatform2` adalah *child node* dari `PlatformBlue`. Nilai *Position* yang ada di tab Inspector adalah *local position* yang dihitung terhadap titik tengah *parent*-nya (`PlatformBlue`), bukan terhadap koordinat global layar permainan.
