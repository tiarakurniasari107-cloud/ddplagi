#include <iostream>
#include <string>
#include <iomanip>
using namespace std;

struct MENU{
	string nama;
	int harga;
};

const int max_menu = 50;
MENU daftarmenu[max_menu];
int jumlahmenu = 5;
void pilihan();
void isimenu();
void menu();
void tambahmenu();
void editmenu();
void hapusmenu();
int carimenu(string namamenu);
bool lanjut();

int main() {
	int p;
	isimenu();
	
	do {
		pilihan();
		cout << "Pilih: ";
		cin >> p;
		cin.ignore();
		
		switch (p) {
			case 1: menu(); break;
			case 2: tambahmenu(); break;
			case 3: editmenu(); break;
			case 4: hapusmenu(); break;
			case 5:
				cout << "Terimakasih Telah Menggunakan Sistem Kasir Lezatos!" << endl;
				return 0;
				default:
				cout << "Pilihan Tidak Valid." << endl;
			} 
			
			cout << endl;
			if (!lanjut()) {
				cout << "Terimakasih Telah Menggunakan Sistem Kasir Lezatos!" << endl;
				break;
			}
			} while (true);
			return 0;
		}
			
			
		void pilihan() {
			cout << "======================================================" << endl;
			cout << right << setw (41) << "ADMIN KASIR RESTORAN LEZATOS" << endl;
			cout << "======================================================" << endl;
			cout << "1. Tampilkan Menu" << endl;
			cout << "2. Tambah Menu Baru" << endl;
			cout << "3. Ubah Menu" << endl;
			cout << "4. Hapus Menu" << endl;
			cout << "5. Keluar Program" << endl;
			cout << "======================================================" << endl;
		}
		
		void  isimenu() {
			daftarmenu[0] = {"Nasi Goreng Spesial", 15000};
			daftarmenu[1] = {"Mie Goreng Spesial", 15000};
			daftarmenu[2] = {"Ayam Geprek", 20000};
			daftarmenu[3] = {"Pecel Lele", 18000};
			daftarmenu[4] = {"Nasi Uduk", 12000};
		}
		
		void menu() {
			cout << endl;
			cout << "=====================DAFTAR MENU=====================" << endl;
			cout << left << setw(5) << "No" << setw(35) << "Nama Menu" << setw(10) << "Harga(Rp)" << endl;
			cout << "=====================================================" << endl;
			for (int i = 0; i < jumlahmenu; i++) {
				cout << left << setw(1) << i + 1 << "." << "   " << setw(35) << daftarmenu[i].nama << setw(10) << daftarmenu[i].harga << endl;
			}	
			cout << "=====================================================" << endl;
		}
	
	    void tambahmenu() {
			cout << "Masukkan Nama Menu Baru: ";
			getline(cin, daftarmenu[jumlahmenu].nama);
			cout << "Masukkan Harga Menu: Rp ";
			cin >> daftarmenu[jumlahmenu].harga;
			cin.ignore();
			
			jumlahmenu++;
			cout << "Menu Berhasil Ditambahkan!" << endl;
		}
	
	    int carimenu(string namamenu) {
			for (int i = 0; i < jumlahmenu; i++) {
				if (daftarmenu[i].nama == namamenu) 
				return i;
			}
			return -1;
		}
		
		void editmenu() {
			string nama;
			cout << "Masukkan Nama Menu Yang Ingin Diedit: ";
			getline(cin, nama);
			
			int index = carimenu(nama);
			if (index < 0) {
				cout << "Menu Tidak Ditemukan" << endl;
			}else{ 
				cout << "Masukkan Nama Baru: ";
				getline(cin, daftarmenu[index].nama);
				cout << "Masukkan Harga Baru: Rp ";
				cin >> daftarmenu[index].harga;
				cin.ignore();
				cout << "Menu Berhasil Diperbarui!" << endl;
			}
		}
		
		void hapusmenu() {
			string nama;
			cout << "Masukkan Nama Menu Yang Ingin Dihapus: ";
			getline(cin, nama);
			
			int index = carimenu(nama);
			if (index < 0) {
				cout << "Menu Tidak Ditemukan" << endl;
			}else{
				for (int i = index; i < jumlahmenu - 1; i++) {
					daftarmenu[i] = daftarmenu[i + 1];
				}
				jumlahmenu--;
				cout << "Menu Berhasil Dihapus!" << endl;
			}
		}
		
		bool lanjut() {
		char jawab;
		cout << "\nApakah ingin melanjutkan program? (y/n): ";
		cin >> jawab;
		cout << endl;
		cin.ignore();
		if (jawab == 'y' || jawab == 'Y')
        return true;
		else
        return false;
}
	
	
	
	
	
	
	
	
	
	
	
	
	
