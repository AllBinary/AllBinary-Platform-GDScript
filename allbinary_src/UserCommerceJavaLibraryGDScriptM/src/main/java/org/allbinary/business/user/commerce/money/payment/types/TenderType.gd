# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
class_name TenderType
extends JObject

const jinterfaces_TenderType = " "
const jclassname_TenderType = "org.allbinary.business.user.commerce.money.payment.types.TenderType"
var name = null

func jfields_TenderType():
    return self

func jinit_TenderType_1(name):
    super.jinit_JObject_0()
    self.jfields_TenderType()
    self.name = name
    return self

func isEqual_1(tenderType):
    if (J.s_compareTo_1(toString_0(), J.d_toString_0(tenderType)) == 0):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func toString_0():
    return self.name

