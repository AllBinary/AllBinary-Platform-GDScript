# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
class_name SqlStrings
extends JObject

const jinterfaces_SqlStrings = " "
const jclassname_SqlStrings = "org.allbinary.logic.communication.sql.SqlStrings"
var CREATE_DATABASE = "CREATE DATABASE "
var DROP_TABLE = "DROP TABLE "
var CREATE_TABLE = "CREATE TABLE "
var START = " ("
var SELECT = "SELECT "
var FROM = " FROM "
var SELECT_ALL = "SELECT *"
var WHERE = " WHERE "
var AND = " AND "
var UPDATE = "UPDATE "
var SET = " SET "
var SELECT_ALL_FROM = null
var DELETE = "DELETE"
var LIKE_QUOTE = " LIKE \""
var INSERT_INTO = "INSERT INTO "
var VALUES = " VALUES ('"
var ORDER_BY = "ORDER BY"
var COUNT = "COUNT("
var ASC = "ASC"
var DESC = "DESC"
var PRIMARY_KEY = "PRIMARY KEY("
var END = ") )"
var EQUAL_QUOTE = " = \""
var CLOSE_QUOTE = null
var EQUAL_QUOTE_NO_SPACE = "=\""
var ESCAPE = "\\"
var DOUBLE_ESCAPE = "\\\\"
var MORE_THAN_QUOTE = " > \""
var LESS_THAN_QUOTE = " < \""
var SINGLE_QUOTE_COMMA_SEP = "','"
var ID = "ID"
var SQL_STATEMENT_LABEL = "SQL Statement: "
var COLUMN_VALUE = "\nColumn Value: "
var CREATE_RETURN = " Created Successfully"
var FIELD_VALUE = "\nField Value: "
static var instance = null
static func jget_instance():
    jclinit_SqlStrings()
    return instance
static func jset_instance(value):
    jclinit_SqlStrings()
    instance = value
    return value

static var jclinitstate_SqlStrings = false
static func jclinit_SqlStrings():
    if jclinitstate_SqlStrings:
        return
    jclinitstate_SqlStrings = true
    instance = SqlStrings.new().jinit_SqlStrings_0()

func jfields_SqlStrings():
    self.SELECT_ALL_FROM = (J.jstrs(self.SELECT_ALL) + J.jstrs(self.FROM))
    self.CLOSE_QUOTE = CommonSeps.getInstance_0().QUOTE
    return self

func jinit_SqlStrings_0():
    jclinit_SqlStrings()
    super.jinit_JObject_0()
    self.jfields_SqlStrings()
    return self

static func getInstance_0():
    jclinit_SqlStrings()
    return SqlStrings.instance

