# master_plan

**Nama  :** Veren Regina Tirsya
**NIM   :** 2341760127
**Kelas :** SIB 3D

---

#Tugas Praktikum 1
(2.) Jelaskan maksud dari langkah 4 pada praktikum tersebut! Mengapa dilakukan demikian?
-
Jawab: Langkah 4 berfungsi sebagai penghubung (data layer) yang mengekspor semua model (plan.dart dan task.dart) agar cukup import satu file (data_layer.dart) saja ketika digunakan di file lain. Tujuannya untuk efisiensi dan memudahkan penggunaan kode, dimana nantinya banyak model lain.

(3.) Mengapa perlu variabel plan di langkah 6 pada praktikum tersebut? Mengapa dibuat konstanta ?
-
Jawab: Variabel plan digunakan untuk menyimpan seluruh daftar tugas / tasks yang ada di aplikasi. Bisa juga menggunakan const Plan() agar nilai awal plan tetap dan mudah diinisialisasi tanpa null error dan mencegah error late initialization saat pertama kali layar dibangun.

(4.) Lakukan capture hasil dari Langkah 9 berupa GIF, kemudian jelaskan apa yang telah Anda buat!
-
![Screenshot master_plan](images/01.png)
**Penjelasan:** Pada langkah 9, membuat _buildTaskTile() untuk menampilkan satu baris tugas (Task). Setiap Task berisikan: Checkbox untuk menandai complete / belum selesai, dan TextFormField untuk mengubah deskripsi tugas secara langsung. Dan ketika saat mengetik atau mencentang checkbox, data plan.tasks akan diperbarui secara real-time melalui setState().

(5.) Apa kegunaan method pada Langkah 11 dan 13 dalam lifecyle state ?
-
Jawab: 
(-) initState(): dipanggil saat pertama kali widget dibuat. Membuat ScrollController dan menambahkan listener agar ketika user melakukan scroll, keyboard otomatis tertutup.
(-) dispose(): dipanggil ketika widget dihapus dari tree, misalnya saat berpindah halaman. Dan berguna untuk membersihkan memory (dispose controller) agar tidak terjadi kebocoran memori.

---

#Tugas Praktikum 2
(2.) Jelaskan mana yang dimaksud InheritedWidget pada langkah 1 tersebut! Mengapa yang digunakan InheritedNotifier?
-
Jawab: InheritedWidget merupakan widget khusus di Flutter yang dapat meneruskan data ke semua widget turunannya tanpa harus mengoper data lewat constructor satu per satu. Dalam langkah 1, yang dimaksud InheritedWidget adalah PlanProvider itu sendiri.

(3.) Jelaskan maksud dari method di langkah 3 pada praktikum tersebut! Mengapa dilakukan demikian?
-
Jawab: Method completedCount dan completenessMessage digunakan untuk menghitung serta menampilkan kemajuan task. Tujuannya agar logika data dipisah dari tampilan dan UI bisa menampilkan status progress dengan mudah.

(4.) Lakukan capture hasil dari Langkah 9 berupa GIF, kemudian jelaskan apa yang telah Anda buat!
-
![Screenshot master_plan](images/02.png)
**Penjelasan:** Pada langkah 9, membuat aplikasi daftar rencana (to-do list) yang menggunakan InheritedNotifier untuk mengatur state. Perubahan data seperti menambah atau mencentang task otomatis memperbarui tampilan progress tanpa perlu setState secara manual.
