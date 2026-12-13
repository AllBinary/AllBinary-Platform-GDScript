# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction
class_name PaymentTransactionKeysFactory
extends JObject

const jinterfaces_PaymentTransactionKeysFactory = " "
const jclassname_PaymentTransactionKeysFactory = "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionKeysFactory"
var TRXTYPE = null
var TENDER = null
var ACCT = null
var EXPDATE = null
var AMT = null
var AUTHCODE = null
var MICR = null
var CHECKNUM = null
var NAME = null
var STREET = null
var CITY = null
var STATE = null
var ZIP = null
var DL = null
var EMAIL = null
var COMMENT1 = null
var COMMENT2 = null
var ORIGID = null
var PONUM = null
var DESC = null
var DESC1TO4 = null
var INVNUM = null
var SHIPTOZIP = null
var SWIPE = null
var TAXAMT = null
var COMMCARD = null
var DUTYAMT = null
var FRIEGHTAMT = null
var ORDERDATE = null
var TAXEXEMPT = null
var COUNTRYCODE = null
var CUSTCODE = null
var CVV2 = null
var ABA = null
var ACCTTYPE = null
var DISCOUNT = null
var FIRSTNAME = null
var LASTNAME = null
var SHIPFROMZIP = null
var PRENOTE = null
var CHKTYPE = null
var DOB = null
var PHONENUM = null
var SS = null
var COMPANYNAME = null
var COUNTRY = null
var FREIGHTAMT = null
var SHIPTOCITY = null
var SHIPTOFIRSTNAME = null
var SHIPTOLASTNAME = null
var SHIPTOSTATE = null
var SHIPTOSTREET = null
var SPECIAL1 = null
var SPECIAL2 = null
var SPECIAL3 = null
var PARTNER = null
var VENDOR = null
var USER = null
var PWD = null
var CHKNUM = null
var AVSADDR = null
var AVSZIP = null
var PNREF = null
var RESPMSG = null
var RESULT = null
var ORIGRESULT = null
var STATUS = null
var FRAUDCODE = null
var FRAUDMSG = null
var ERRCODE = null
var SCORE = null
var REASON1 = null
var REASON2 = null
var REASON3 = null
var EXCEPTION1 = null
var EXCEPTION2 = null
var EXCEPTION3 = null
var EXCEPTION4 = null
var EXCEPTION5 = null
var EXCEPTION6 = null
var EXCEPTION7 = null
static var instance = null
static func jget_instance():
    jclinit_PaymentTransactionKeysFactory()
    return instance
static func jset_instance(value):
    jclinit_PaymentTransactionKeysFactory()
    instance = value
    return value

static var jclinitstate_PaymentTransactionKeysFactory = false
static func jclinit_PaymentTransactionKeysFactory():
    if jclinitstate_PaymentTransactionKeysFactory:
        return
    jclinitstate_PaymentTransactionKeysFactory = true
    instance = PaymentTransactionKeysFactory.new().jinit_PaymentTransactionKeysFactory_0()

func jfields_PaymentTransactionKeysFactory():
    self.TRXTYPE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("TRXTYPE")
    self.TENDER = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("TENDER")
    self.ACCT = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("ACCT")
    self.EXPDATE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("EXPDATE")
    self.AMT = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("AMT")
    self.AUTHCODE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("AUTHCODE")
    self.MICR = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("MICR")
    self.CHECKNUM = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("CHECKNUM")
    self.NAME = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("NAME")
    self.STREET = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("STREET")
    self.CITY = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("CITY")
    self.STATE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("STATE")
    self.ZIP = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("ZIP")
    self.DL = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("DL")
    self.EMAIL = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("EMAIL")
    self.COMMENT1 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("COMMENT1")
    self.COMMENT2 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("COMMENT2")
    self.ORIGID = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("ORIGID")
    self.PONUM = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("PONUM")
    self.DESC = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("PaymentTransactionDESC")
    self.DESC1TO4 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("DESC1TO4")
    self.INVNUM = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("INVNUM")
    self.SHIPTOZIP = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("SHIPTOZIP")
    self.SWIPE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("SWIPE")
    self.TAXAMT = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("TAXAMT")
    self.COMMCARD = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("COMMCARD")
    self.DUTYAMT = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("DUTYAMT")
    self.FRIEGHTAMT = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("FRIEGHTAMT")
    self.ORDERDATE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("ORDERDATE")
    self.TAXEXEMPT = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("TAXEXEMPT")
    self.COUNTRYCODE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("COUNTRYCODE")
    self.CUSTCODE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("CUSTCODE")
    self.CVV2 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("CVV2")
    self.ABA = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("ABA")
    self.ACCTTYPE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("ACCTTYPE")
    self.DISCOUNT = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("DISCOUNT")
    self.FIRSTNAME = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("FIRSTNAME")
    self.LASTNAME = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("LASNAME")
    self.SHIPFROMZIP = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("SHIPFROMZIP")
    self.PRENOTE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("PRENOTE")
    self.CHKTYPE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("CHKTYPE")
    self.DOB = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("DOB")
    self.PHONENUM = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("PHONENUM")
    self.SS = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("SS")
    self.COMPANYNAME = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("COMPANYNAME")
    self.COUNTRY = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("COUNTRY")
    self.FREIGHTAMT = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("FREIGHTAMT")
    self.SHIPTOCITY = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("SHIPTOCITY")
    self.SHIPTOFIRSTNAME = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("SHIPTOFIRSTNAME")
    self.SHIPTOLASTNAME = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("SHIPTOLASTNAME")
    self.SHIPTOSTATE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("SHIPTOSTATE")
    self.SHIPTOSTREET = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("SHIPTOSTREET")
    self.SPECIAL1 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("SPECIAL1")
    self.SPECIAL2 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("SPECIAL2")
    self.SPECIAL3 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("SPECIAL3")
    self.PARTNER = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("PARTNER")
    self.VENDOR = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("VENDOR")
    self.USER = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("USER")
    self.PWD = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("PWD")
    self.CHKNUM = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("CHKNUM")
    self.AVSADDR = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("AVSADDR")
    self.AVSZIP = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("AVSZIP")
    self.PNREF = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("PNREF")
    self.RESPMSG = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("RESPMSG")
    self.RESULT = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("RESULT")
    self.ORIGRESULT = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("ORIGRESULT")
    self.STATUS = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("STATUS")
    self.FRAUDCODE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("FRAUDCODE")
    self.FRAUDMSG = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("FRAUDMSG")
    self.ERRCODE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("ERRCODE")
    self.SCORE = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("SCORE")
    self.REASON1 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("REASON1")
    self.REASON2 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("REASON2")
    self.REASON3 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("REASON3")
    self.EXCEPTION1 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("EXCEPTION1")
    self.EXCEPTION2 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("EXCEPTION2")
    self.EXCEPTION3 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("EXCEPTION3")
    self.EXCEPTION4 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("EXCEPTION4")
    self.EXCEPTION5 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("EXCEPTION5")
    self.EXCEPTION6 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("EXCEPTION6")
    self.EXCEPTION7 = PaymentTransactionKeys.new().jinit_PaymentTransactionKeys_1("EXCEPTION7")
    return self

func jinit_PaymentTransactionKeysFactory_0():
    jclinit_PaymentTransactionKeysFactory()
    super.jinit_JObject_0()
    self.jfields_PaymentTransactionKeysFactory()
    return self

static func getInstance_0():
    jclinit_PaymentTransactionKeysFactory()
    return PaymentTransactionKeysFactory.instance

