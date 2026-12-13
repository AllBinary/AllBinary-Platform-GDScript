# Generated Code Do Not Modify
# package org.allbinary.business.init.db
class_name DbConnectionInfo
extends JObject

const jinterfaces_DbConnectionInfo = " DatabaseConnectionInfoInterface "
const jclassname_DbConnectionInfo = "org.allbinary.business.init.db.DbConnectionInfo"
var jdbcDriver = null
var name = null
var userName = null
var password = null
var schema = null
var server = null
var port = null
var url = null
var host = null
var SCHEMA_SEP = "://"
var USER_NAME_KEY = "?user="
var PASSWORD_KEY = "&password="

func jfields_DbConnectionInfo():
    return self

func jinit_DbConnectionInfo_0():
    super.jinit_JObject_0()
    self.jfields_DbConnectionInfo()
    pass
    return self

func updateUrl_0():
    updateHost_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getHost_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getUserNameKey_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getUserName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getPasswordKey_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getPassword_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.url = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getUrl_0():
    return self.url

func getJdbcDriver_0():
    return self.jdbcDriver

func getName_0():
    return self.name

func getUserName_0():
    return self.userName

func getPassword_0():
    return self.password

func updateHost_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getSchema_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.SCHEMA_SEP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(getServer_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((getPort_0() != null) and (J.s_length_0(getPort_0()) > 1)):
        stringBuffer.append_1(CommonSeps.getInstance_0().COLON)
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringBuffer.append_1(getPort_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.host = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getHost_0():
    return self.host

func getSchema_0():
    return self.schema

func getServer_0():
    return self.server

func getPort_0():
    return self.port

func setJdbcDriver_1(value):
    self.jdbcDriver = value

func setName_1(value):
    self.name = value
    updateUrl_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setUserName_1(value):
    self.userName = value
    updateUrl_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setPassword_1(value):
    self.password = value
    updateUrl_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setSchema_1(value):
    self.schema = value
    updateUrl_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setServer_1(value):
    self.server = value
    updateUrl_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setPort_1(value):
    self.port = value
    updateUrl_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getUserNameKey_0():
    return self.USER_NAME_KEY

func getPasswordKey_0():
    return self.PASSWORD_KEY

