# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
class_name PaymentGateway
extends JObject

const jinterfaces_PaymentGateway = " PaymentGatewayInterface "
const jclassname_PaymentGateway = "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGateway"
var storeName = null
var name = null
var enable = null
var paymentMethod = null
var mode = null
var testProtocol = null
var testServer = null
var testPort = null
var testPath = null
var serverProtocol = null
var server = null
var serverPort = null
var serverPath = null
var timeout = null
var userName = null
var password = null
var proxyProtocol = null
var proxyServer = null
var proxyPort = null
var proxyPath = null
var proxyUserName = null
var proxyPassword = null
var proxyTimeout = null
var special1 = null
var special2 = null
var special3 = null
var special4 = null
var special5 = null
var special6 = null
var special7 = null
var special8 = null
var special9 = null
var lastModified = null
var timeEntered = null

func jfields_PaymentGateway():
    return self

func jinit_PaymentGateway_1(hashMap):
    super.jinit_JObject_0()
    self.jfields_PaymentGateway()
    getFormData_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_1(hashMap):
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var empty = stringUtil.EMPTY_STRING
    self.storeName = hashMap.get_1(J.d_toString_0(StoreFrontData.getInstance_0().NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.name = hashMap.get_1(J.d_toString_0(PaymentGatewayData.NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.enable = stringUtil.getNonNull_1(hashMap.get_1(J.d_toString_0(EntryData.getInstance_0().ENABLE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.paymentMethod = stringUtil.getNonNull_1(hashMap.get_1(J.d_toString_0(PaymentData.METHOD)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mode = stringUtil.getNonNull_1(hashMap.get_1(J.d_toString_0(PaymentGatewayData.MODE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.testProtocol = stringUtil.getNonNull_1(hashMap.get_1(J.d_toString_0(PaymentGatewayData.TESTPROTOCOL)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.testServer = stringUtil.getNonNull_1(hashMap.get_1(J.d_toString_0(PaymentGatewayData.TESTSERVER)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.testPort = stringUtil.getNonNull_1(hashMap.get_1(J.d_toString_0(PaymentGatewayData.TESTPORT)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.testPath = hashMap.get_1(J.d_toString_0(PaymentGatewayData.TESTPATH))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.testPath == null):
        self.testPath = empty
    self.serverProtocol = hashMap.get_1(J.d_toString_0(PaymentGatewayData.SERVERPROTOCOL))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.serverProtocol == null):
        self.serverProtocol = empty
    self.server = hashMap.get_1(J.d_toString_0(PaymentGatewayData.SERVER))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.server == null):
        self.server = empty
    self.serverPort = hashMap.get_1(J.d_toString_0(PaymentGatewayData.SERVERPORT))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.serverPort == null):
        self.serverPort = empty
    self.serverPath = hashMap.get_1(J.d_toString_0(PaymentGatewayData.SERVERPATH))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.serverPath == null):
        self.serverPath = empty
    self.userName = hashMap.get_1(J.d_toString_0(UserData.USERNAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.userName == null):
        self.userName = empty
    self.password = hashMap.get_1(J.d_toString_0(UserData.PASSWORD))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.password == null):
        self.password = empty
    self.timeout = hashMap.get_1(J.d_toString_0(PaymentGatewayData.TIMEOUT))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.timeout == null):
        self.timeout = empty
    self.proxyProtocol = hashMap.get_1(J.d_toString_0(PaymentGatewayData.PROXYPROTOCOL))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.proxyProtocol == null):
        self.proxyProtocol = empty
    self.proxyServer = hashMap.get_1(J.d_toString_0(PaymentGatewayData.PROXYSERVER))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.proxyServer == null):
        self.proxyServer = empty
    self.proxyPort = hashMap.get_1(J.d_toString_0(PaymentGatewayData.PROXYPORT))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.proxyPort == null):
        self.proxyPort = empty
    self.proxyPath = hashMap.get_1(J.d_toString_0(PaymentGatewayData.PROXYPATH))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.proxyPath == null):
        self.proxyPath = empty
    self.proxyUserName = hashMap.get_1(J.d_toString_0(PaymentGatewayData.PROXYUSERNAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.proxyUserName == null):
        self.proxyUserName = empty
    self.proxyPassword = hashMap.get_1(J.d_toString_0(PaymentGatewayData.PROXYPASSWORD))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.proxyPassword == null):
        self.proxyPassword = empty
    self.proxyTimeout = hashMap.get_1(J.d_toString_0(PaymentGatewayData.PROXYTIMEOUT))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.proxyTimeout == null):
        self.proxyTimeout = empty
    self.special1 = hashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL1))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.special1 == null):
        self.special1 = empty
    self.special2 = hashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL2))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.special2 == null):
        self.special2 = empty
    self.special3 = hashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL3))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.special3 == null):
        self.special3 = empty
    self.special4 = hashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL4))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.special4 == null):
        self.special4 = empty
    self.special5 = hashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL5))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.special5 == null):
        self.special5 = empty
    self.special6 = hashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL6))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.special6 == null):
        self.special6 = empty
    self.special7 = hashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL7))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.special7 == null):
        self.special7 = empty
    self.special8 = hashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL8))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.special8 == null):
        self.special8 = empty
    self.special9 = hashMap.get_1(J.d_toString_0(PaymentGatewayData.SPECIAL9))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.special9 == null):
        self.special9 = empty
    self.lastModified = hashMap.get_1(J.d_toString_0(EntryData.getInstance_0().LASTMODIFIED))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.lastModified == null):
        self.lastModified = empty
    self.timeEntered = hashMap.get_1(J.d_toString_0(EntryData.getInstance_0().TIMECREATED))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.timeEntered == null):
        self.timeEntered = empty

func getStoreName_0():
    return self.storeName

func getName_0():
    return self.name

func getEnable_0():
    return self.enable

func getPaymentMethod_0():
    return self.paymentMethod

func getMode_0():
    return self.mode

func getTestProtocol_0():
    return self.testProtocol

func getTestServer_0():
    return self.testServer

func getTestPort_0():
    return self.testPort

func getTestPath_0():
    return self.testPath

func getServerProtocol_0():
    return self.serverProtocol

func getServer_0():
    return self.server

func getServerPort_0():
    return self.serverPort

func getServerPath_0():
    return self.serverPath

func getUserName_0():
    return self.userName

func getPassword_0():
    return self.password

func getProxyProtocol_0():
    return self.proxyProtocol

func getProxyServer_0():
    return self.proxyServer

func getProxyPath_0():
    return self.proxyPath

func getProxyPort_0():
    return self.proxyPort

func getProxyUserName_0():
    return self.proxyUserName

func getProxyPassword_0():
    return self.proxyPassword

func getTimeout_0():
    return self.timeout

func getProxyTimeout_0():
    return self.proxyTimeout

func getSpecial1_0():
    return self.special1

func getSpecial2_0():
    return self.special2

func getSpecial3_0():
    return self.special3

func getSpecial4_0():
    return self.special4

func getSpecial5_0():
    return self.special5

func getSpecial6_0():
    return self.special6

func getSpecial7_0():
    return self.special7

func getSpecial8_0():
    return self.special8

func getSpecial9_0():
    return self.special9

func getLastModified_0():
    return self.lastModified

func getTimeEntered_0():
    return self.timeEntered

func setEnable_1(value):
    self.enable = value

func setStoreName_1(value):
    self.storeName = value

func setName_1(value):
    self.name = value

func setPaymentMethod_1(value):
    self.paymentMethod = value

func setMode_1(value):
    self.mode = value

func setTestProtocol_1(value):
    self.testProtocol = value

func setTestServer_1(value):
    self.testServer = value

func setTestPort_1(value):
    self.testPort = value

func setTestPath_1(value):
    self.testPath = value

func setServerProtocol_1(value):
    self.serverProtocol = value

func setServer_1(value):
    self.server = value

func setServerPort_1(value):
    self.serverPort = value

func setServerPath_1(value):
    self.serverPath = value

func setTimeout_1(value):
    self.timeout = value

func setUserName_1(value):
    self.userName = value

func setPassword_1(value):
    self.password = value

func setProxyProtocol_1(value):
    self.proxyProtocol = value

func setProxyServer_1(value):
    self.proxyServer = value

func setProxyPort_1(value):
    self.proxyPort = value

func setProxyPath_1(value):
    self.proxyPath = value

func setProxyUserName_1(value):
    self.proxyUserName = value

func setProxyPassword_1(value):
    self.proxyPassword = value

func setProxyTimeout_1(value):
    self.proxyTimeout = value

func setSpecial1_1(value):
    self.special1 = value

func setSpecial2_1(value):
    self.special2 = value

func setSpecial3_1(value):
    self.special3 = value

func setSpecial4_1(value):
    self.special4 = value

func setSpecial5_1(value):
    self.special5 = value

func setSpecial6_1(value):
    self.special6 = value

func setSpecial7_1(value):
    self.special7 = value

func setSpecial8_1(value):
    self.special8 = value

func setSpecial9_1(value):
    self.special9 = value

func setLastModified_1(value):
    self.lastModified = value

func setTimeEntered_1(value):
    self.timeEntered = value

func toHashMap_0():
    return toHashMap_1(true)

func toHashMap_1(isEncrypted):
    var paymentGatewayHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(EntryData.getInstance_0().ENABLE, self.enable)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(StoreFrontData.getInstance_0().NAME), self.storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.NAME), getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentData.METHOD), self.paymentMethod)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.MODE), self.mode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.TESTPROTOCOL), self.testProtocol)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.TESTSERVER), self.testServer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.TESTPORT), self.testPort)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.TESTPATH), self.testPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SERVERPROTOCOL), self.serverProtocol)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SERVER), self.server)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SERVERPORT), self.serverPort)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SERVERPATH), self.serverPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if isEncrypted:
        var superCrypt = SuperCrypt.new().jinit_SuperCrypt_1(PaymentGatewayData.CRYPTNUM)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(UserData.USERNAME), superCrypt.encrypt_1(self.userName))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(UserData.PASSWORD), superCrypt.encrypt_1(self.password))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        paymentGatewayHashMap.put_2(J.d_toString_0(UserData.USERNAME), self.userName)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(UserData.PASSWORD), self.password)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.TIMEOUT), self.timeout)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.PROXYPROTOCOL), self.proxyProtocol)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.PROXYSERVER), self.proxyServer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.PROXYPORT), self.proxyPort)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.PROXYPATH), self.proxyPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.PROXYUSERNAME), self.proxyUserName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.PROXYPASSWORD), self.proxyPassword)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.PROXYTIMEOUT), self.proxyTimeout)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if isEncrypted:
        var superCrypt = SuperCrypt.new().jinit_SuperCrypt_1(PaymentGatewayData.CRYPTNUM)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL1), superCrypt.encrypt_1(self.special1))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL2), superCrypt.encrypt_1(self.special2))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL3), superCrypt.encrypt_1(self.special3))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL4), superCrypt.encrypt_1(self.special4))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL5), superCrypt.encrypt_1(self.special5))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL6), superCrypt.encrypt_1(self.special6))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL7), superCrypt.encrypt_1(self.special7))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL8), superCrypt.encrypt_1(self.special8))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL1), self.special1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL2), self.special2)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL3), self.special3)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL4), self.special4)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL5), self.special5)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL6), self.special6)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL7), self.special7)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL8), self.special8)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        paymentGatewayHashMap.put_2(J.d_toString_0(PaymentGatewayData.SPECIAL9), self.special9)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    paymentGatewayHashMap.put_2(J.d_toString_0(EntryData.getInstance_0().LASTMODIFIED), self.lastModified)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return paymentGatewayHashMap

func toVector_0():
    return toVector_1(true)

func toVector_1(isEncrypted):
    var updateVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.enable)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.paymentMethod)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.mode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.testProtocol)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.testServer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.testPort)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.testPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.serverProtocol)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.server)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.serverPort)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.serverPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if isEncrypted:
        var superCrypt = SuperCrypt.new().jinit_SuperCrypt_1(PaymentGatewayData.CRYPTNUM)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(superCrypt.encrypt_1(self.userName))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(superCrypt.encrypt_1(self.password))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        updateVector.add_1(self.userName)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(self.password)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.timeout)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.proxyProtocol)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.proxyServer)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.proxyPort)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.proxyPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.proxyUserName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.proxyPassword)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    updateVector.add_1(self.proxyTimeout)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if isEncrypted:
        var superCrypt = SuperCrypt.new().jinit_SuperCrypt_1(PaymentGatewayData.CRYPTNUM)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(superCrypt.encrypt_1(self.special1))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(superCrypt.encrypt_1(self.special2))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(superCrypt.encrypt_1(self.special3))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(superCrypt.encrypt_1(self.special4))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(superCrypt.encrypt_1(self.special5))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(superCrypt.encrypt_1(self.special6))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(superCrypt.encrypt_1(self.special7))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(superCrypt.encrypt_1(self.special8))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(superCrypt.encrypt_1(self.special9))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        updateVector.add_1(self.special1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(self.special2)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(self.special3)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(self.special4)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(self.special5)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(self.special6)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(self.special7)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(self.special8)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        updateVector.add_1(self.special9)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return updateVector

func getKey_0():
    return PaymentGatewayPrimaryKey.new().jinit_PaymentGatewayPrimaryKey_2(getStoreName_0(), getName_0())

