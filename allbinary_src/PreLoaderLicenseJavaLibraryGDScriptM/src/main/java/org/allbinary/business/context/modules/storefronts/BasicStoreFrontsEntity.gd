# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefronts
class_name BasicStoreFrontsEntity
extends InitSql

const jinterfaces_BasicStoreFrontsEntity = " "
const jclassname_BasicStoreFrontsEntity = "org.allbinary.business.context.modules.storefronts.BasicStoreFrontsEntity"
var logUtil = null
var tableName = "storefronts"

func jfields_BasicStoreFrontsEntity():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasicStoreFrontsEntity_0():
    super.jinit_InitSql_1(UserDbInitInfo.new().jinit_UserDbInitInfo_0())
    self.jfields_BasicStoreFrontsEntity()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTable_1(self.tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getStoreFrontInterface_1(name):
    var keysAndValues = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    keysAndValues.put_2(StoreFrontData.getInstance_0().NAME, name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeHashMap = super.getRow_1(keysAndValues)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (storeHashMap == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such Store: ") + J.jstrs(name))))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().FACTORYERROR):
        self.logUtil.putF_3((J.jstrs("StoreFront: ") + J.jstrs(J.d_toString_0(storeHashMap))), self, "getStore()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return BasicStoreFront.new().jinit_BasicStoreFront_1(storeHashMap)

