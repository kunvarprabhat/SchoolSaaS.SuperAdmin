# SchoolSaaS Super Admin

Multi-tenant schools, plans, revenue & platform control

- **Package**: `school_saas_super_admin`
- **Allowed Roles**: `superAdmin`
- **Shared Core**: `../packages/school_core`
- **Backend API**: `SchoolWeb_Api` (configured via `.env` → `API_BASE_URL`)

## Included Modules
- **Schools** — All schools management (`ApiEndpoints.schools`)
- **Subscriptions** — Subscription & billing (`ApiEndpoints.schoolSubscriptions`)
- **Tenants** — Tenant status history (`ApiEndpoints.tenantStatusHistory`)
- **Plans** — Plans & pricing (`ApiEndpoints.saasPlans`)
- **Revenue** — Revenue analytics (`ApiEndpoints.saasRevenue`)
- **Settings** — System configuration (`ApiEndpoints.systemSettings`)

## Run Commands
```bash
flutter create --platforms=android,ios .
flutter pub get
flutter run
```
