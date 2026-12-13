# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address.billing
class_name BillingAddressesEntity
extends StreetAddressesEntity

const jinterfaces_BillingAddressesEntity = " "
const jclassname_BillingAddressesEntity = "org.allbinary.data.tables.user.address.billing.BillingAddressesEntity"
var TABLENAME = "billing"

func jfields_BillingAddressesEntity():
    return self

func jinit_BillingAddressesEntity_1(userName):
    super.jinit_StreetAddressesEntity_1(userName)
    self.jfields_BillingAddressesEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.TABLENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

