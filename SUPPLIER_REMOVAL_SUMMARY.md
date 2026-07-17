# Supplier Actor Removal Summary

This document summarizes the changes made to remove the supplier actor from the system and reassign capabilities to internal staff.

## ✅ Changes Completed

### 1. Authentication & Authorization
- **Removed**: `supplier` role from `USER_ROLES` in `api/utils/auth.py`
- **Updated Roles**:
  - `inventory_officer`: Added `receive_delivery` and `attach_delivery_note` permissions
  - `facility_manager`: Added `view_replenishment_status` permission

### 2. API Endpoints

#### Removed
- `/supplier/delivery/{id}/deliver` - Deleted supplier router entirely
- `/supplier/delivery/pending` - Removed

#### Added/Reassigned
- **Inventory Officer** (`/inventory-officer`):
  - `PATCH /replenishment/{id}/receive` - Mark delivery as received
  - `POST /replenishment/{id}/delivery-note` - Attach delivery note

- **Facility Manager** (`/facility-manager`):
  - `GET /replenishment/status-report` - View comprehensive replenishment status reports

### 3. Data Model Changes

#### DeliveryRecord Model Updates
- `supplier_id`: Changed to nullable (optional reference)
- `supplier_name`: Added as VARCHAR field to store supplier name directly
- `delivered_by`: Renamed to `received_by` (internal staff who received delivery)
- Removed supplier user relationship

**Rationale**: Suppliers are external entities, so we store supplier name as text rather than requiring a user account.

### 4. Code Changes

#### Files Deleted
- `api/routers/supplier.py` - Entire supplier router removed

#### Files Modified
- `api/utils/auth.py` - Removed supplier role, updated permissions
- `api/routers/inventory_officer.py` - Added delivery receiving endpoints
- `api/routers/facility_manager.py` - Added status report endpoint
- `api/main.py` - Removed supplier router registration
- `api/models.py` - Updated DeliveryRecord model
- `dashboard/components/api_client.py` - Removed supplier methods, added new endpoints
- `migrations/init.sql` - Updated delivery_records table schema

### 5. Database Migration

Updated `delivery_records` table:
```sql
-- Changes:
- supplier_id: Made nullable (ON DELETE SET NULL)
- supplier_name: Added VARCHAR(200) field
- delivered_by: Renamed to received_by
```

### 6. Default Users

No supplier user in `DEFAULT_USERS` - suppliers are external entities, not system users.

## 📋 Reassigned Capabilities

### From Supplier → Inventory Officer
- ✅ View approved orders (via GET /replenishment)
- ✅ Mark order delivered (via PATCH /replenishment/{id}/receive)
- ✅ Attach delivery note (via POST /replenishment/{id}/delivery-note)

### From Supplier → Facility Manager
- ✅ View replenishment status reports (via GET /replenishment/status-report)

## 🔄 Workflow Changes

### Before (with Supplier)
1. Inventory Officer creates replenishment request
2. Facility Manager approves request
3. **Supplier logs in and marks delivery**
4. Inventory updated

### After (without Supplier)
1. Inventory Officer creates replenishment request
2. Facility Manager approves request
3. **Inventory Officer receives delivery and marks as received**
4. Inventory updated automatically

## 📝 Notes

- Suppliers are now modeled as external entities (name stored as text)
- All delivery operations are handled by internal staff
- Delivery notes can include supplier name for reference
- Status reports provide comprehensive view for facility managers
- Audit logs track all delivery operations by internal staff

## 🚀 Next Steps

1. **Database Migration**: Run updated `migrations/init.sql` to update schema
2. **Dashboard Updates**: Remove supplier login UI, add delivery receiving UI for inventory officers
3. **Documentation**: Update architecture diagrams and use case diagrams
4. **Testing**: Verify all delivery workflows work with internal staff

## 🔐 Security

- All endpoints require proper authentication
- Role-based access control enforced
- Internal staff only can receive deliveries
- Audit logs track all operations



