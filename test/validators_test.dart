import 'package:flutter_test/flutter_test.dart';
import 'package:unittest/validators.dart';

void main() {
  group('Email Validation', () {
    test('Email valid harus return true', () {
      expect(Validators.isEmailValid('test@gmail.com'), true);
      expect(Validators.isEmailValid('test123@gmail.com'), true);
    });
    
    test('Email invalid harus return false', () {
      expect(Validators.isEmailValid('testgmailcom'), false);
      expect(Validators.isEmailValid('testgmail.com'), false);
      expect(Validators.isEmailValid('test@gmailcom'), false);
      expect(Validators.isEmailValid('test.gmail.com'), false);
    });
    
    test('Email kosong harus return error', () {
      expect(Validators.isEmailInvalid(''), 'Email tidak boleh kosong');
    });
  });
  
  group('Password Validation', () {
    test('Password valid harus return true', () {
      expect(Validators.isPasswordValid('abc123'), true);
      expect(Validators.isPasswordValid('abc123/'), true);
    });

    test('Password invalid harus return false', () {
      expect(Validators.isPasswordValid('abc'), false);
      expect(Validators.isPasswordValid('abc*123'), false);
    });

    test('Password kosong harus return error', () {
      expect(Validators.isPasswordInvalid(''), 'Password tidak boleh kosong');
    });
  });

  group('Login Validation', () {
    test('Login valid (email & password benar)', () {
      expect(Validators.isLoginValid('test@gmail.com', '123456'), true);
    });

    test('Login invalid (email kosong)', () {
      expect(Validators.isLoginInvalid('', '123456'), 'Email tidak boleh kosong');
    });

    test('Login invalid (password kurang)', () {
      expect(Validators.isLoginInvalid('test@gmail.com', '123'), 'Password minimal 6 karakter');
    });
  });
}