# Angular Posts + NgRx — wersja poprawiona

Aplikacja realizuje zadanie rekrutacyjne:

- strona główna z listą postów,
- strona pojedynczego posta,
- komentarze,
- dodawanie komentarza,
- Angular Modules,
- Components,
- Routes,
- NgRx Store + Effects,
- JSONPlaceholder API,
- responsywny wygląd inspirowany projektem Figma.

## Windows — najprościej

1. Rozpakuj ZIP do nowego folderu.
2. Wejdź do folderu `angular-posts-ngrx-fixed`.
3. Uruchom `START_WINDOWS.bat`.

Skrypt wykona `npm install`, a następnie uruchomi serwer Angular.

## Uruchomienie ręczne

W terminalu, w katalogu projektu:

```bash
npm install
npm run serve
```

Następnie otwórz:

```text
http://localhost:4200
```

Możesz też użyć:

```bash
npm start
```

W tym przypadku Angular spróbuje automatycznie otworzyć przeglądarkę.

## Kompilacja produkcyjna

```bash
npm run build
```

Wynik znajdzie się w katalogu `dist/`.

## Jeżeli wcześniej próbowałeś uruchamiać poprzednią wersję

Nie kopiuj nowego `package.json` do starego katalogu z `node_modules`.
Najlepiej rozpakuj tę wersję do całkowicie nowego folderu.

Jeżeli mimo to pracujesz w starym katalogu, usuń najpierw:

```text
node_modules
package-lock.json
```

a następnie wykonaj:

```bash
npm install
npm run serve
```

## API

Aplikacja korzysta z:

```text
https://jsonplaceholder.typicode.com
```

Endpointy:

- `GET /posts`
- `GET /posts/:id`
- `GET /posts/:id/comments`
- `POST /comments`

JSONPlaceholder symuluje zapis komentarza — nowy komentarz nie jest trwale zapisywany na serwerze. Po odpowiedzi `POST` aplikacja dopisuje go do NgRx Store, więc jest widoczny od razu w interfejsie.

## Struktura

```text
src/app/
├── core/
│   ├── models/
│   └── services/
├── features/
│   ├── comments/
│   └── posts/
├── store/
├── app-routing.module.ts
├── app.component.*
└── app.module.ts
```
