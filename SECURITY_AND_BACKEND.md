# OneLife security and backend plan

## Product decision
Documents are cloud-processed, stored privately only when required for processing, and automatically deleted after processing. Do not promise this behaviour publicly until it is implemented, tested and independently reviewed.

## Recommended architecture
- Flutter Android client.
- Supabase Auth for user identity.
- Supabase Storage private bucket in an EU region.
- Server-side Edge Function for upload orchestration and processing.
- OCR/document extraction and AI provider called only from the server.
- PostgreSQL for user settings and user-created tasks; avoid storing document contents by default.

## Document lifecycle
1. Explain the processing purpose, provider involvement and retention to the user before upload.
2. Obtain an affirmative user action/consent where required.
3. Upload to a private, non-public temporary object path scoped to the authenticated user.
4. Validate file type, size and malware scanning status server-side.
5. Process using server-side credentials only. Never embed API keys or service-role keys in the app.
6. Return only the minimum useful explanation to the client.
7. Delete the original object and temporary extracted text as soon as processing is complete, including failure/timeout paths.
8. Verify deletion and record a minimal deletion event without retaining document content.
9. Use a scheduled cleanup job as a safety net for abandoned temporary objects.
10. Provide a clear retry and deletion status to the user.

## Required controls before launch
- EU data residency review for every processor and subprocessor; EU hosting alone does not guarantee all processing stays in the EU.
- Data processing agreements and transfer assessment where applicable.
- Privacy notice, lawful-basis assessment, purpose limitation and data minimisation.
- Encryption in transit and at rest; private buckets; short-lived signed URLs.
- Row-level security for every user-owned database record.
- Storage policies scoped to authenticated user IDs.
- Rate limits, file-size/type restrictions, abuse monitoring and secure error handling.
- No sensitive document text in analytics, crash reports or application logs.
- Account export/deletion workflow and support contact.
- DPIA screening, especially if processing sensitive or high-risk personal data.
- Human-readable disclaimer: AI can make mistakes; verify deadlines and legal/financial decisions with the issuing authority or a qualified adviser.
- Penetration testing and independent security review before public launch.

## Important
Automatic deletion must cover original files, derived text, temporary files, provider retention settings and backups to the extent technically and contractually possible. If a third-party AI/OCR provider retains inputs, disclose that clearly and choose a suitable no-training/retention configuration. Do not claim instant or complete deletion until verified.
