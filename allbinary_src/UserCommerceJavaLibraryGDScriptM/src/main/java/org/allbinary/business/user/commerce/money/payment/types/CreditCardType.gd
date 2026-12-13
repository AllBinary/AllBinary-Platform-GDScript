# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
class_name CreditCardType
extends JObject

const jinterfaces_CreditCardType = " "
const jclassname_CreditCardType = "org.allbinary.business.user.commerce.money.payment.types.CreditCardType"
var name = null
static var MAXLEN = 19
static func jget_MAXLEN():
    return MAXLEN
static func jset_MAXLEN(value):
    MAXLEN = value
    return value

func jfields_CreditCardType():
    return self

func jinit_CreditCardType_1(cardType):
    super.jinit_JObject_0()
    self.jfields_CreditCardType()
    self.name = cardType
    return self

func toString_0():
    return self.name

