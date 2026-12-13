# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql.connection.pool
class_name SqlConnectionPool
extends JObject

const jinterfaces_SqlConnectionPool = " "
const jclassname_SqlConnectionPool = "org.allbinary.logic.communication.sql.connection.pool.SqlConnectionPool"
var logUtil = null
var stdUtil = null
var connectionHashMap = null
var FIRST_NEW_CONNECTION_CREATED = "First New Connection Created: "
var FIRST = "First "
var NEW_CONNECTION_FOR = "New Connection For "
var CREATED = " Created"
var NUMBER_OF_SQL_CONNECTIONS_FOR = "Number Of Sql Connections for: "
var NUMBER_OF_SQL_CONNECTION_VECTORS = "Number Of Sql Connection Vectors: "
var IS = " is "
var CONNECTION_ALLREADY_CLOSED = "Connection AllReady Closed"
var METHOD_GET = "get()"
var METHOD_ADD = "add()"
static var instance = null
static func jget_instance():
    jclinit_SqlConnectionPool()
    return instance
static func jset_instance(value):
    jclinit_SqlConnectionPool()
    instance = value
    return value

static var jclinitstate_SqlConnectionPool = false
static func jclinit_SqlConnectionPool():
    if jclinitstate_SqlConnectionPool:
        return
    jclinitstate_SqlConnectionPool = true
    instance = SqlConnectionPool.new().jinit_SqlConnectionPool_0()

func jfields_SqlConnectionPool():
    self.logUtil = LogUtil.getInstance_0()
    self.stdUtil = StdUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_SqlConnectionPool()
    return SqlConnectionPool.instance

func jinit_SqlConnectionPool_0():
    jclinit_SqlConnectionPool()
    super.jinit_JObject_0()
    self.jfields_SqlConnectionPool()
    pass
    return self

func get_1(url):
    if (self.connectionHashMap == null):
        self.connectionHashMap = self.stdUtil.createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGPOOL):
            self.logUtil.putF_3((J.jstrs(self.FIRST_NEW_CONNECTION_CREATED) + J.jstrs(url)), self, self.METHOD_GET)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return DriverManager.getConnection_1(url)
    else:
        var connectionVector = self.connectionHashMap.get_1(url)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (connectionVector == null):
            connectionVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGPOOL):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(self.FIRST)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(self.NEW_CONNECTION_FOR)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(url)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(self.CREATED)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.METHOD_GET)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            return DriverManager.getConnection_1(url)
        elif (connectionVector.size_0() == 0):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGPOOL):
                self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.NEW_CONNECTION_FOR).append_1(url).append_1(self.CREATED)), self, self.METHOD_GET)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            return DriverManager.getConnection_1(url)
        else:
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var size = connectionVector.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if true:
                var i = 0
                while (i < size):
                    var sqlConnection = connectionVector.get_1(i)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if (not sqlConnection.isClosed_0()):
                        connectionVector.remove_1(sqlConnection)
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                        self.connectionHashMap.put_2(url, connectionVector)
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGPOOL):
                            stringBuffer.delete_2(0, stringBuffer.length_0())
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            stringBuffer.append_1(self.NUMBER_OF_SQL_CONNECTIONS_FOR)
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            stringBuffer.append_1(url)
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            stringBuffer.append_1(self.IS)
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            stringBuffer.appendint_1(connectionVector.size_0())
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            self.logUtil.putF_3((J.jstrs(self.NUMBER_OF_SQL_CONNECTION_VECTORS) + J.jstr(self.connectionHashMap.size_0())), self, self.METHOD_GET)
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.METHOD_GET)
                            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                        return sqlConnection
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    i = J.jint(i + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGPOOL):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(self.NEW_CONNECTION_FOR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(url)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(self.CREATED)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.METHOD_GET)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return DriverManager.getConnection_1(url)

func add_2(url, sqlConnection):
    if (not sqlConnection.isClosed_0()):
        var connectionVector = null
        if (self.connectionHashMap == null):
            self.connectionHashMap = self.stdUtil.createHashMap_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            connectionVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            connectionVector.add_1(sqlConnection)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            connectionVector = self.connectionHashMap.get_1(url)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (connectionVector == null):
                connectionVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            connectionVector.add_1(sqlConnection)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.connectionHashMap.put_2(url, connectionVector)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGPOOL):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(self.NUMBER_OF_SQL_CONNECTIONS_FOR)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(url)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(self.IS)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.appendint_1(connectionVector.size_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.putF_3((J.jstrs(self.NUMBER_OF_SQL_CONNECTION_VECTORS) + J.jstr(self.connectionHashMap.size_0())), self, self.METHOD_ADD)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.METHOD_ADD)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGPOOL):
        self.logUtil.putF_3(self.CONNECTION_ALLREADY_CLOSED, self, self.METHOD_ADD)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

