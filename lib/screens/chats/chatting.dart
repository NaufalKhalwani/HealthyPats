import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';

class Chatting extends StatelessWidget {
  Chatting({super.key});
  static const routName = '/chatting';
  final List<Map<String, dynamic>> messages = [
    {'text': 'Halo, ada yang bisa saya bantu?', 'isSentByMe': false},
    {
      'text':
          'Selamat pagi. Saya ingin bertanya tentang jadwal praktik dokter.',
      'isSentByMe': true,
    },
    {
      'text':
          'Selamat pagi. Dokter kami buka setiap hari kerja pukul 08.00-17.00. Apakah Anda ingin membuat janji?',
      'isSentByMe': false,
    },
    {
      'text': 'Ya, saya ingin membuat janji untuk hari Rabu pukul 10.00 pagi.',
      'isSentByMe': true,
    },
    {
      'text':
          'Baik. Mohon tunggu sebentar, saya akan cek ketersediaan jadwalnya.',
      'isSentByMe': false,
    },
    {'text': 'Terima kasih.', 'isSentByMe': true},
    {
      'text':
          'Jadwal Anda sudah berhasil kami buat untuk hari Rabu pukul 10.00 pagi. Kami tunggu kedatangannya!',
      'isSentByMe': false,
    },
    {'text': 'Terima kasih banyak!', 'isSentByMe': true},
    {
      'text': 'Sama-sama. Apakah ada hal lain yang bisa kami bantu?',
      'isSentByMe': false,
    },
    {
      'text':
          'Ya, saya ingin tahu, apakah saya perlu membawa dokumen khusus saat kunjungan nanti?',
      'isSentByMe': true,
    },
    {
      'text':
          'Mohon membawa kartu identitas dan kartu asuransi kesehatan Anda (jika ada).',
      'isSentByMe': false,
    },
    {
      'text': 'Baik, akan saya siapkan. Terima kasih atas informasinya.',
      'isSentByMe': true,
    },
    {
      'text': 'Senang bisa membantu. Semoga Anda sehat selalu!',
      'isSentByMe': false,
    },
    {'text': 'Amin. Selamat siang.', 'isSentByMe': true},
  ];

  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context).colorScheme;
    return Scaffold(
      resizeToAvoidBottomInset: true,
      // backgroundColor: theme.surface,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.lightBlue[50],
        actions: [
          Row(
            children: [
              IconButton(onPressed: () {}, icon: Icon(Icons.call_outlined)),
              IconButton(onPressed: () {}, icon: Icon(Icons.videocam_outlined)),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(children: [SizedBox(height: 10), _card(), _chat()]),
      ),
      bottomNavigationBar: _typing(),
    );
  }

  Container _chat() {
    return Container(
      child: ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: messages.length,
        itemBuilder: (context, index) {
          final message = messages[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            child: Align(
              alignment: message['isSentByMe']
                  ? Alignment.centerRight
                  : Alignment.centerLeft,
              child: Card(
                color: message['isSentByMe']
                    ? Colors.lightBlue[50]
                    : Colors.white,
                child: Padding(
                  padding: EdgeInsets.all(10),
                  // Menampilkan teks dari data
                  child: Text(message['text']),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  BottomAppBar _typing() {
    return BottomAppBar(
      color: Colors.white,
      // height: ,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                suffixIcon: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.more_vert),
                ),
                hintText: 'Tulis sesuatu...',
                filled: true,
                fillColor: Colors.lightBlue[50],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 20,
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.send, color: Colors.lightBlue),
          ),
        ],
      ),
    );
  }

  Padding _card() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: DottedBorder(
        // <-- Taruh di sini
        borderType: BorderType.RRect,
        radius: const Radius.circular(10),
        dashPattern: const [8, 4], // Atur pola putus-putus
        strokeWidth: 2,
        color: Colors.lightBlue[50]!,
        child: Container(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),

          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                Image.asset('assets/image/drstone.png', height: 58, width: 73),
                SizedBox(width: 5),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dr Stone',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.call, color: Colors.purple),
                        SizedBox(width: 10),
                        Text(
                          'Panggilan konsultasi',
                          style: TextStyle(color: Colors.purple),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
