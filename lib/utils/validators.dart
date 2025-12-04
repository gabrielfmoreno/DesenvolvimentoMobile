String? validateNotEmpty(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Campo obrigatório';
  }
  return null;
}

// NOME E SOBRENOME — NÃO PODE TER NÚMEROS
String? validateOnlyLetters(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Campo obrigatório';
  }

  final regex = RegExp(r"^[A-Za-zÀ-ÖØ-öø-ÿ\s]+$");

  if (!regex.hasMatch(value.trim())) {
    return 'Somente letras são permitidas';
  }
  return null;
}

// EMAIL — OBRIGATÓRIO TER "@", ".", e estrutura correta
String? validateEmail(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Campo obrigatório';
  }

  final email = value.trim();

  final regex = RegExp(
    r"^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"
  );

  if (!regex.hasMatch(email)) {
    return 'Email inválido';
  }

  return null;
}

// IDADE — SÓ NÚMERO INTEIRO POSITIVO
String? validateAge(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Campo obrigatório';
  }

  final age = int.tryParse(value);

  if (age == null || age <= 0) {
    return 'Idade inválida';
  }

  return null;
}
