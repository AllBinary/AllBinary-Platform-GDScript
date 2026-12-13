# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.address.shipping
class_name ShippingAddressesEntity
extends StreetAddressesEntity

const jinterfaces_ShippingAddressesEntity = " "
const jclassname_ShippingAddressesEntity = "org.allbinary.data.tables.user.address.shipping.ShippingAddressesEntity"
var TABLENAME = "shipping"

func jfields_ShippingAddressesEntity():
    return self

func jinit_ShippingAddressesEntity_1(userName):
    super.jinit_StreetAddressesEntity_1(userName)
    self.jfields_ShippingAddressesEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTableName_1(self.TABLENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

