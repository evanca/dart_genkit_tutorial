# Stage 1: Build
# Uses dart:stable — the backend is a pure Dart package with no Flutter
# dependencies, so no Flutter SDK is needed.
FROM dart:stable AS build

WORKDIR /app

# Resolve dependencies first (layer-cached unless pubspec changes).
COPY pubspec.* ./
RUN dart pub get

# Copy source and re-resolve to ensure everything is up-to-date.
COPY . .
RUN dart pub get --offline

# Compile to a self-contained AOT bundle.
# dart build cli is required (instead of dart compile exe) because the project
# uses build hooks (.dart_tool/hooks_runner).
RUN dart build cli --target bin/backend.dart -o output

# Stage 2: Runtime
# Minimal image — only the Dart AOT runtime + the compiled bundle (~10 MB).
FROM scratch

# Copy the Dart AOT runtime libraries from the build stage.
COPY --from=build /runtime/ /

# Copy the compiled application bundle.
COPY --from=build /app/output/bundle/ /app/

EXPOSE 8080

CMD ["/app/bin/backend"]
