import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Navigation
      'add': 'Add',
      'stats': 'Stats',
      'home': 'Home',
      
      // Transaction Page
      'add_transaction': 'Add Transaction',
      'expense': 'Expense',
      'income': 'Income',
      'amount': 'Amount',
      'note': 'Note',
      'save_transaction': 'Save Transaction',
      'add_note': 'Add a note (optional)',
      'enter_amount': 'Please enter an amount',
      'transaction_added': 'Transaction added successfully',
      
      // Home Page
      'today': 'Today',
      'yesterday': 'Yesterday',
      'daily_balance': 'Daily Balance',
      'no_transactions': 'No transactions yet',
      'tap_add': 'Tap + to add your first transaction',
      'delete_transaction': 'Delete Transaction',
      'delete_confirm': 'Are you sure you want to delete this transaction?',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'transaction_deleted': 'Transaction deleted',
      'edit_transaction': 'Edit Transaction',
      'save': 'Save',
      'fill_fields': 'Please fill all fields',
      'transaction_updated': 'Transaction updated',
      
      // Statistics Page
      'statistics': 'Statistics',
      'monthly_balance': 'Monthly Balance',
      'select_month': 'Select Month',
      'yearly_overview': 'Yearly Overview',
      
      // Months
      'jan': 'Jan',
      'feb': 'Feb',
      'mar': 'Mar',
      'apr': 'Apr',
      'may': 'May',
      'jun': 'Jun',
      'jul': 'Jul',
      'aug': 'Aug',
      'sep': 'Sep',
      'oct': 'Oct',
      'nov': 'Nov',
      'dec': 'Dec',
    },
    'ms': {
      // Navigation
      'add': 'Tambah',
      'stats': 'Statistik',
      'home': 'Utama',
      
      // Transaction Page
      'add_transaction': 'Tambah Transaksi',
      'expense': 'Perbelanjaan',
      'income': 'Pendapatan',
      'amount': 'Jumlah',
      'note': 'Nota',
      'save_transaction': 'Simpan Transaksi',
      'add_note': 'Tambah nota (pilihan)',
      'enter_amount': 'Sila masukkan jumlah',
      'transaction_added': 'Transaksi berjaya ditambah',
      
      // Home Page
      'today': 'Hari Ini',
      'yesterday': 'Semalam',
      'daily_balance': 'Baki Harian',
      'no_transactions': 'Tiada transaksi lagi',
      'tap_add': 'Tekan + untuk tambah transaksi pertama',
      'delete_transaction': 'Padam Transaksi',
      'delete_confirm': 'Adakah anda pasti mahu memadamkan transaksi ini?',
      'cancel': 'Batal',
      'delete': 'Padam',
      'transaction_deleted': 'Transaksi dipadam',
      'edit_transaction': 'Edit Transaksi',
      'save': 'Simpan',
      'fill_fields': 'Sila isi semua ruangan',
      'transaction_updated': 'Transaksi dikemaskini',
      
      // Statistics Page
      'statistics': 'Statistik',
      'monthly_balance': 'Baki Bulanan',
      'select_month': 'Pilih Bulan',
      'yearly_overview': 'Gambaran Tahunan',
      
      // Months
      'jan': 'Jan',
      'feb': 'Feb',
      'mar': 'Mac',
      'apr': 'Apr',
      'may': 'Mei',
      'jun': 'Jun',
      'jul': 'Julai',
      'aug': 'Ogos',
      'sep': 'Sep',
      'oct': 'Okt',
      'nov': 'Nov',
      'dec': 'Dis',
    },
    'id': {
      // Navigation
      'add': 'Tambah',
      'stats': 'Statistik',
      'home': 'Beranda',
      
      // Transaction Page
      'add_transaction': 'Tambah Transaksi',
      'expense': 'Pengeluaran',
      'income': 'Pemasukan',
      'amount': 'Jumlah',
      'note': 'Catatan',
      'save_transaction': 'Simpan Transaksi',
      'add_note': 'Tambah catatan (opsional)',
      'enter_amount': 'Silakan masukkan jumlah',
      'transaction_added': 'Transaksi berhasil ditambahkan',
      
      // Home Page
      'today': 'Hari Ini',
      'yesterday': 'Kemarin',
      'daily_balance': 'Saldo Harian',
      'no_transactions': 'Belum ada transaksi',
      'tap_add': 'Ketuk + untuk menambah transaksi pertama',
      'delete_transaction': 'Hapus Transaksi',
      'delete_confirm': 'Apakah Anda yakin ingin menghapus transaksi ini?',
      'cancel': 'Batal',
      'delete': 'Hapus',
      'transaction_deleted': 'Transaksi dihapus',
      'edit_transaction': 'Edit Transaksi',
      'save': 'Simpan',
      'fill_fields': 'Silakan isi semua kolom',
      'transaction_updated': 'Transaksi diperbarui',
      
      // Statistics Page
      'statistics': 'Statistik',
      'monthly_balance': 'Saldo Bulanan',
      'select_month': 'Pilih Bulan',
      'yearly_overview': 'Ikhtisar Tahunan',
      
      // Months
      'jan': 'Jan',
      'feb': 'Feb',
      'mar': 'Mar',
      'apr': 'Apr',
      'may': 'Mei',
      'jun': 'Jun',
      'jul': 'Jul',
      'aug': 'Agu',
      'sep': 'Sep',
      'oct': 'Okt',
      'nov': 'Nov',
      'dec': 'Des',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }

  String get add => translate('add');
  String get stats => translate('stats');
  String get home => translate('home');
  String get addTransaction => translate('add_transaction');
  String get expense => translate('expense');
  String get income => translate('income');
  String get amount => translate('amount');
  String get note => translate('note');
  String get saveTransaction => translate('save_transaction');
  String get addNote => translate('add_note');
  String get enterAmount => translate('enter_amount');
  String get transactionAdded => translate('transaction_added');
  String get today => translate('today');
  String get yesterday => translate('yesterday');
  String get dailyBalance => translate('daily_balance');
  String get noTransactions => translate('no_transactions');
  String get tapAdd => translate('tap_add');
  String get deleteTransaction => translate('delete_transaction');
  String get deleteConfirm => translate('delete_confirm');
  String get cancel => translate('cancel');
  String get delete => translate('delete');
  String get transactionDeleted => translate('transaction_deleted');
  String get editTransaction => translate('edit_transaction');
  String get save => translate('save');
  String get fillFields => translate('fill_fields');
  String get transactionUpdated => translate('transaction_updated');
  String get statistics => translate('statistics');
  String get monthlyBalance => translate('monthly_balance');
  String get selectMonth => translate('select_month');
  String get yearlyOverview => translate('yearly_overview');
  
  String getMonth(int month) {
    const monthKeys = ['jan', 'feb', 'mar', 'apr', 'may', 'jun',
                       'jul', 'aug', 'sep', 'oct', 'nov', 'dec'];
    return translate(monthKeys[month - 1]);
  }
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ms', 'id'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}