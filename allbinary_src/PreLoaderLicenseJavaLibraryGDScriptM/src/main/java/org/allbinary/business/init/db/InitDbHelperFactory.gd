# Generated Code Do Not Modify
# package org.allbinary.business.init.db
class_name InitDbHelperFactory
extends JObject

const jinterfaces_InitDbHelperFactory = " "
const jclassname_InitDbHelperFactory = "org.allbinary.business.init.db.InitDbHelperFactory"
static var CLASSNAME = "org.allbinary.business.installer.InitDbCrypted"
static func jget_CLASSNAME():
    return CLASSNAME
static func jset_CLASSNAME(value):
    CLASSNAME = value
    return value

func jfields_InitDbHelperFactory():
    return self

func jinit_InitDbHelperFactory_0():
    super.jinit_JObject_0()
    self.jfields_InitDbHelperFactory()
    pass
    return self

static func getInstance_2(abeClientInformation, databaseConnectionInfoInterface):
    var params = J.jnewarray(1, null)
    var classes = J.jnewarray(1, null)
    classes[0] = J.jclassof("DatabaseConnectionInfoInterface")
    params[0] = databaseConnectionInfoInterface
    var anyType = AbeFactory.getInstance_0().getInstance_4(abeClientInformation, InitDbHelperFactory.CLASSNAME, classes, params)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return anyType

static func getInstance_1(abeClientInformation):
    var anyType = AbeFactory.getInstance_0().getInstance_4(abeClientInformation, InitDbHelperFactory.CLASSNAME, null, null)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return anyType

