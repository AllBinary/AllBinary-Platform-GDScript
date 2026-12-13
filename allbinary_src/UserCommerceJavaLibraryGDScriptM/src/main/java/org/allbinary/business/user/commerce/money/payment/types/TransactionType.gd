# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
class_name TransactionType
extends JObject

const jinterfaces_TransactionType = " "
const jclassname_TransactionType = "org.allbinary.business.user.commerce.money.payment.types.TransactionType"
var name = null

func jfields_TransactionType():
    return self

func jinit_TransactionType_1(name):
    super.jinit_JObject_0()
    self.jfields_TransactionType()
    self.name = name
    return self

func isEqual_1(transactionType):
    if (J.s_compareTo_1(toString_0(), J.d_toString_0(transactionType)) == 0):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func toString_0():
    return self.name

