# Generated Code Do Not Modify
# package admin.taghelpers
class_name PaymentGatewayHelper
extends BasicTable

const jinterfaces_PaymentGatewayHelper = " "
const jclassname_PaymentGatewayHelper = "admin.taghelpers.PaymentGatewayHelper"
var logUtil = null
var weblisketSession = null
var httpServletRequest = null
var portion = null

func jfields_PaymentGatewayHelper():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PaymentGatewayHelper_2(hashMap, pageContext):
    super.jinit_BasicTable_0()
    self.jfields_PaymentGatewayHelper()
    while true:
        self.weblisketSession = WeblisketSession.new().jinit_WeblisketSession_2(hashMap, pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.httpServletRequest = pageContext.getRequest_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.portion = Portion.new().jinit_Portion_1(hashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENTERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        JThrowable.jraise(e)
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func insert_0():
    while true:
        var paymentGatewayInterface = PaymentGatewayInterfaceFactory.new().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(self.httpServletRequest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        paymentGatewayInterface.setStoreName_1(self.weblisketSession.getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        PaymentGatewayEntityFactory.getInstance_0().add_1(paymentGatewayInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = "Successfully Added New Payment Gateway"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "insert()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return (J.jstrs(success) + J.jstrs("<br/>"))
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to add"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "add()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return (J.jstrs((J.jstrs((J.jstrs((J.jstrs(error) + J.jstrs("<br>"))) + J.jstrs("Exception: "))) + J.jstr(e))) + J.jstrs("<br>"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func update_0():
    while true:
        var paymentGatewayInterface = PaymentGatewayInterfaceFactory.new().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(self.httpServletRequest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        paymentGatewayInterface.setStoreName_1(self.weblisketSession.getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Gateway Name: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(paymentGatewayInterface.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" HashMap=")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(J.d_toString_0(paymentGatewayInterface.toHashMap_1(true)))
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "update()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        PaymentGatewayEntityFactory.getInstance_0().update_1(paymentGatewayInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = "Successfully Updated Payment Gateway information"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "update()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return (J.jstrs(success) + J.jstrs("<br/>"))
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to update payment gateway information"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "update()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return (J.jstrs((J.jstrs((J.jstrs((J.jstrs(error) + J.jstrs("<br/>"))) + J.jstrs("Exception: "))) + J.jstr(e))) + J.jstrs("<br/>"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func delete_0():
    while true:
        var paymentGatewayInterface = PaymentGatewayInterfaceFactory.new().jinit_PaymentGatewayInterfaceFactory_0().getInstance_1(self.httpServletRequest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        paymentGatewayInterface.setStoreName_1(self.weblisketSession.getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeName = paymentGatewayInterface.getStoreName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var gatewayName = paymentGatewayInterface.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        PaymentGatewayEntityFactory.getInstance_0().remove_2(storeName, BasicPaymentTypeUtil.getInstance_0().get_1(gatewayName))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1("Successfully Removed payment gateway where store name=")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(storeName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(" and gateway name=")
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(gatewayName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "delete()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return (J.jstrs(success) + J.jstrs("<br/>"))
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to remove payment gateway from table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "remove()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return (J.jstrs((J.jstrs((J.jstrs((J.jstrs(error) + J.jstrs("<br/>"))) + J.jstrs("Exception: "))) + J.jstr(e))) + J.jstrs("<br>"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func drop_0():
    while true:
        var success = PaymentGatewayEntityFactory.getInstance_0().dropTable_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, self.commonStrings.DROP)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to drop payment transaction result table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.DROP, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func create_0():
    while true:
        var success = PaymentGatewayEntityFactory.getInstance_0().createTable_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "create()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return success
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to create payment transaction result table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "create()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func restore_0():
    while true:
        var success = "Restore Successful"
        var result = AbSqlTableUtil.getInstance_0().restoreTable_2(PaymentGatewayEntityFactory.getInstance_0(), self.portion)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "restore()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to restore backup"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "restore()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func backup_0():
    while true:
        var success = "Restore Successful"
        var result = AbSqlTableUtil.getInstance_0().backupTable_1(PaymentGatewayEntityFactory.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGS):
            self.logUtil.putF_3(success, self, "backup()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to make backup"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "backup()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

