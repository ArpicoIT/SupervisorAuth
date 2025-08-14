import 'dart:convert';
import 'package:crypto/crypto.dart';

// Function to generate the authentication code
String generateAuthCode(
    String sbuCode, String location, String machineNo, String currentTime) {
  // Concatenating the provided parameters to create an input string
  String input = "$sbuCode|$location|$machineNo|$currentTime";
  // Generating the SHA-256 hash of the input string
  String hash = hashSHA256(input);
  // Converting the hash to a numeric code
  return getNumericCode(hash);
}

// Function to generate a SHA-256 hash
String hashSHA256(String input) {
  // Create the SHA-256 hash
  var bytes = utf8.encode(input); // Convert input to bytes
  var digest = sha256.convert(bytes); // Generate the hash
  // Convert the hash to a hexadecimal string
  return digest.toString();
}

// Function to convert the hash to a 6-digit numeric code
String getNumericCode(String hash) {
  int numericValue = 0;
  // Convert each character in the hash to a numeric value and calculate a numeric code
  for (var c in hash.runes) {
    numericValue = (numericValue * 31 + _getNumericValue(c)) % 1000000;
  }
  // Ensure it's always 6 digits, adding leading zeroes if necessary

  if (numericValue < 100000) {
    numericValue += 100000;
  }

  // Return the last 6 digits as a padded string
  return numericValue.toString();
}

// Helper function to get the numeric value of a character
int _getNumericValue(int charCode) {
  // If character is a hex digit, convert it to the corresponding number
  if (charCode >= 48 && charCode <= 57) {
    return charCode - 48; // '0'-'9'
  } else if (charCode >= 97 && charCode <= 102) {
    return charCode - 87; // 'a'-'f'
  } else if (charCode >= 65 && charCode <= 70) {
    return charCode - 55; // 'A'-'F'
  }
  return 0; // If it's not a valid hex character
}

// Function to generate a SHA-256 hash
String hashMD5(String input) {
  // Create the SHA-256 hash
  var bytes = utf8.encode(input); // Convert input to bytes
  var digest = md5.convert(bytes); // Generate the hash
  // Convert the hash to a hexadecimal string
  return digest.toString();
}
