# Generated Code Do Not Modify
# package org.allbinary.business.installer
class_name InitDbCrypted
extends AbDatabaseManagement

const jinterfaces_InitDbCrypted = " "
const jclassname_InitDbCrypted = "org.allbinary.business.installer.InitDbCrypted"
var logUtil = null
var userDbInitInfo = null
var inventoryDbInitInfo = null
var historyDbInitInfo = null
var staticpagesDbInitInfo = null
var logDbInitInfo = null
var SQL_FILE = "initWeblisket.sql"

func jfields_InitDbCrypted():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InitDbCrypted_1(databaseConnectionInfoInterface):
    super.jinit_AbDatabaseManagement_1(databaseConnectionInfoInterface)
    self.jfields_InitDbCrypted()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addUsers_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.METHOD_ADD_USERS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.userDbInitInfo = UserDbInitInfo.new().jinit_UserDbInitInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.inventoryDbInitInfo = InventoryDbInitInfo.new().jinit_InventoryDbInitInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.historyDbInitInfo = HistoryDbInitInfo.new().jinit_HistoryDbInitInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.staticpagesDbInitInfo = StaticPagesDbInitInfo.new().jinit_StaticPagesDbInitInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logDbInitInfo = LogDbInitInfo.new().jinit_LogDbInitInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var CUSTOMERDB = self.userDbInitInfo.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var CUSTOMERDBUSER = self.userDbInitInfo.getUserName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var CUSTOMERDBPASSWORD = self.userDbInitInfo.getPassword_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not addDbUser_3(CUSTOMERDB, CUSTOMERDBUSER, CUSTOMERDBPASSWORD)):
            self.logUtil.putF_3((J.jstr(self.UNABLE_TO_CREATE_USER) + J.jstrs(CUSTOMERDBUSER)), self, self.METHOD_ADD_USERS)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var INVENTORYDB = self.inventoryDbInitInfo.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var INVENTORYDBUSER = self.inventoryDbInitInfo.getUserName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var INVENTORYDBPASSWORD = self.inventoryDbInitInfo.getPassword_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not addDbUser_3(INVENTORYDB, INVENTORYDBUSER, INVENTORYDBPASSWORD)):
            self.logUtil.putF_3((J.jstr(self.UNABLE_TO_CREATE_USER) + J.jstrs(INVENTORYDBUSER)), self, self.METHOD_ADD_USERS)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var HISTORYDB = self.historyDbInitInfo.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var HISTORYDBUSER = self.historyDbInitInfo.getUserName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var HISTORYDBPASSWORD = self.historyDbInitInfo.getPassword_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not addDbUser_3(HISTORYDB, HISTORYDBUSER, HISTORYDBPASSWORD)):
            self.logUtil.putF_3((J.jstr(self.UNABLE_TO_CREATE_USER) + J.jstrs(HISTORYDBUSER)), self, self.METHOD_ADD_USERS)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var STATICPAGESDB = self.staticpagesDbInitInfo.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var STATICPAGESDBUSER = self.staticpagesDbInitInfo.getUserName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var STATICPAGESDBPASSWORD = self.staticpagesDbInitInfo.getPassword_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not addDbUser_3(STATICPAGESDB, STATICPAGESDBUSER, STATICPAGESDBPASSWORD)):
            self.logUtil.putF_3((J.jstr(self.UNABLE_TO_CREATE_USER) + J.jstrs(STATICPAGESDBUSER)), self, self.METHOD_ADD_USERS)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var LOGDB = self.logDbInitInfo.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var LOGDBUSER = self.logDbInitInfo.getUserName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var LOGDBPASSWORD = self.logDbInitInfo.getPassword_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not addDbUser_3(LOGDB, LOGDBUSER, LOGDBPASSWORD)):
            self.logUtil.putF_3((J.jstr(self.UNABLE_TO_CREATE_USER) + J.jstrs(LOGDBUSER)), self, self.METHOD_ADD_USERS)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(self.commonStrings.END, self, self.METHOD_ADD_USERS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.METHOD_ADD_USERS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addDatabases_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.METHOD_ADD_DATABASES)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.userDbInitInfo = UserDbInitInfo.new().jinit_UserDbInitInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.inventoryDbInitInfo = InventoryDbInitInfo.new().jinit_InventoryDbInitInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.historyDbInitInfo = HistoryDbInitInfo.new().jinit_HistoryDbInitInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.staticpagesDbInitInfo = StaticPagesDbInitInfo.new().jinit_StaticPagesDbInitInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logDbInitInfo = LogDbInitInfo.new().jinit_LogDbInitInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var CUSTOMERDB = self.userDbInitInfo.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not addDb_1(CUSTOMERDB)):
            self.logUtil.putF_3((J.jstr(self.UNABLE_TO_CREATE_DATABASE) + J.jstrs(CUSTOMERDB)), self, self.METHOD_ADD_DATABASES)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var INVENTORYDB = self.inventoryDbInitInfo.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not addDb_1(INVENTORYDB)):
            self.logUtil.putF_3((J.jstr(self.UNABLE_TO_CREATE_DATABASE) + J.jstrs(INVENTORYDB)), self, self.METHOD_ADD_DATABASES)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var HISTORYDB = self.historyDbInitInfo.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not addDb_1(HISTORYDB)):
            self.logUtil.putF_3((J.jstr(self.UNABLE_TO_CREATE_DATABASE) + J.jstrs(HISTORYDB)), self, self.METHOD_ADD_DATABASES)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var STATICPAGESDB = self.staticpagesDbInitInfo.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not addDb_1(STATICPAGESDB)):
            self.logUtil.putF_3((J.jstr(self.UNABLE_TO_CREATE_DATABASE) + J.jstrs(STATICPAGESDB)), self, self.METHOD_ADD_DATABASES)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var LOGDB = self.logDbInitInfo.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not addDb_1(LOGDB)):
            self.logUtil.putF_3((J.jstr(self.UNABLE_TO_CREATE_DATABASE) + J.jstrs(LOGDB)), self, self.METHOD_ADD_DATABASES)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var file = FileFactory.getInstance_0().getInstance_1(self.SQL_FILE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        file.createNewFile_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var idOutData = DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(file)
        if JThrowable.any_pending and JThrowable.pending != null: break
        idOutData.writeBytes_1(J.d_toString_0(self.sqlCommandLog))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.METHOD_ADD_DATABASES, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addTables_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(self.commonStrings.START, self, self.METHOD_ADD_TABLES)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(UserEntityFactory.getInstance_0().createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0().createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(BillingAddressesEntityFactory.getInstance_0().getInstance_1(self.stringUtil.EMPTY_STRING).createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(ShippingAddressesEntityFactory.getInstance_0().getInstance_1(self.stringUtil.EMPTY_STRING).createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0().createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(QuoteRequestEntityFactory.getInstance_0().getQuoteRequestEntityInstance_0().createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(OrderHistoryEntityFactory.getInstance_0().createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(OrderItemsEntityFactory.getInstance_0().createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(TransactionEntityFactory.getInstance_0().getTransactionEntityInstance_0().createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(TransactionResultEntityFactory.getInstance_0().getTransactionResultEntityInstance_0().createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(PaymentGatewayEntityFactory.getInstance_0().createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0().createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(InitInfoEntity.new().jinit_InitInfoEntity_0().createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(LogTableEntityFactory.getInstance_0().getLogTableEntityInstance_0().createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(StaticPagesEntityFactory.getInstance_0().getStaticPagesEntityInstance_0().createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(TransformInfoEntityBuilder.getInstance_0().createTable_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3((J.jstr(J.jstaticof(InitDbCrypted, "ADD_TABLES_RESULTS_LABEL")) + J.jstrs(J.d_toString_0(stringBuffer))), self, self.METHOD_ADD_TABLES)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.METHOD_ADD_TABLES, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

