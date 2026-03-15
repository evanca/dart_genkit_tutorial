# Deploy Backend to Google Cloud Run

## Prerequisites

- [gcloud CLI](https://cloud.google.com/sdk/docs/install) installed and authenticated
- A Google Cloud project with billing enabled
- Required APIs enabled:
  ```bash
  gcloud services enable run.googleapis.com cloudbuild.googleapis.com \
    containerregistry.googleapis.com secretmanager.googleapis.com
  ```

---

## Step 1 — Set your project

```bash
gcloud config set project YOUR_PROJECT_ID
```

Verify:

```bash
gcloud config get-value project
```

---

## Step 2 — Store your Gemini API key in Secret Manager

```bash
echo -n "YOUR_GEMINI_API_KEY" | gcloud secrets create GEMINI_API_KEY --data-file=-
```

> If the secret already exists, add a new version instead:
> ```bash
> echo -n "YOUR_GEMINI_API_KEY" | gcloud secrets versions add GEMINI_API_KEY --data-file=-
> ```

---

## Step 3 — Create a service account for Cloud Run

```bash
gcloud iam service-accounts create genkit-backend-sa \
  --display-name="Genkit Backend Service Account"
```

---

## Step 4 — Grant the service account access to the secret

```bash
gcloud secrets add-iam-policy-binding GEMINI_API_KEY \
  --role=roles/secretmanager.secretAccessor \
  --member=serviceAccount:genkit-backend-sa@YOUR_PROJECT_ID.iam.gserviceaccount.com
```

---

## Step 5 — Grant your account Cloud Build permissions

```bash
gcloud projects add-iam-policy-binding YOUR_PROJECT_ID \
  --member=user:YOUR_EMAIL \
  --role=roles/cloudbuild.builds.editor

gcloud projects add-iam-policy-binding YOUR_PROJECT_ID \
  --member=user:YOUR_EMAIL \
  --role=roles/storage.admin
```

---

## Step 6 — Build and push the container image

From the **project root** (not `backend/`), run:

```bash
gcloud builds submit backend/ --tag gcr.io/YOUR_PROJECT_ID/dart-genkit-backend
```

This uses `dart:stable` (no Flutter SDK needed) and compiles the backend into a minimal AOT container image (~10 MB).

---

## Step 7 — Deploy to Cloud Run

```bash
gcloud run deploy dart-genkit-backend \
  --image gcr.io/YOUR_PROJECT_ID/dart-genkit-backend \
  --platform managed \
  --region us-central1 \
  --allow-unauthenticated \
  --service-account genkit-backend-sa@YOUR_PROJECT_ID.iam.gserviceaccount.com \
  --set-secrets GEMINI_API_KEY=GEMINI_API_KEY:latest
```

After a successful deploy, gcloud prints the service URL:

```
Service URL: https://dart-genkit-backend-xxxx-uc.a.run.app
```

---

## Step 8 — Wire up the Flutter app

Update `lib/shared/services/avatar_service.dart` — replace the localhost URL with your Cloud Run service URL:

```dart
final _action = defineRemoteAction(
  url: 'https://dart-genkit-backend-xxxx-uc.a.run.app/avatarGenerator',
  ...
);
```

---

## Step 9 — Verify

Test the deployed endpoint directly:

```bash
curl -X POST https://dart-genkit-backend-xxxx-uc.a.run.app/avatarGenerator \
  -H "Content-Type: application/json" \
  -d '"Flutter enthusiast"'
```

A successful response returns a JSON object with a `url` field containing the generated image.

Then launch the Flutter app and trigger an avatar generation end-to-end.
