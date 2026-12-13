# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
class_name SqlTypeStrings
extends JObject

const jinterfaces_SqlTypeStrings = " "
const jclassname_SqlTypeStrings = "org.allbinary.logic.communication.sql.SqlTypeStrings"
var CHAR_COLUMN = "VARCHAR"
var INT_COLUMN = "VARCHAR"
var MAX_SIZE = "(255)"
var SIXTY_SIZE = "(60)"
var NOT_NULL = "NOT NULL"
var ONE_SIZE = "(1)"
var TWO_SIZE = "(2)"
var THREE_SIZE = "(3)"
var SIX_SIZE = "(6)"
var ELEVEN_SIZE = "(11)"
var TWELVE_SIZE = "(12)"
var ONE_KB_CHAR_COLUMN = null
var MAX_CHAR_COLUMN = null
var MAX_CHAR_COLUMN_NOT_NULL = null
var SIXTY_CHAR_COLUMN_NOT_NULL = null
var ONE_CHAR_COLUMN_NOT_NULL = null
var SIX_CHAR_COLUMN_NOT_NULL = null
var TWELVE_CHAR_COLUMN_NOT_NULL = null
var TWO_INT_NOT_NULL = " INT(2) NOT NULL, "
var THREE_INT_NOT_NULL = " INT(3) NOT NULL, "
var FOUR_INT_NOT_NULL = " INT(4) NOT NULL, "
var MAX_INT_NOT_NULL = " INT(11) NOT NULL, "
var MAX_INT_UNSIGNED = " INT(11) UNSIGNED, "
var MAX_INT_UNSIGNED_NOT_NULL = " INT(11) UNSIGNED NOT NULL, "
var MAX_BIG_INT_NOT_NULL = " BIGINT(19) NOT NULL, "
var MAX_BIG_INT_UNSIGNED = " BIGINT(19) UNSIGNED, "
var MAX_BIG_INT_UNSIGNED_NOT_NULL = " BIGINT(19) UNSIGNED NOT NULL, "
var MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL = " BIGINT(19) UNSIGNED AUTO_INCREMENT NOT NULL,"
var LONG_BLOB = " LONGBLOB, "
var BLOB = " BLOB, "
var BLOB_NOT_NULL = " BLOB NOT NULL, "
static var instance = null
static func jget_instance():
    jclinit_SqlTypeStrings()
    return instance
static func jset_instance(value):
    jclinit_SqlTypeStrings()
    instance = value
    return value

static var jclinitstate_SqlTypeStrings = false
static func jclinit_SqlTypeStrings():
    if jclinitstate_SqlTypeStrings:
        return
    jclinitstate_SqlTypeStrings = true
    instance = SqlTypeStrings.new().jinit_SqlTypeStrings_0()

func jfields_SqlTypeStrings():
    self.ONE_KB_CHAR_COLUMN = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().SPACE).append_1(self.CHAR_COLUMN).append_1("(1024)").append_1(CommonSeps.getInstance_0().COMMA_SEP))
    self.MAX_CHAR_COLUMN = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().SPACE).append_1(self.CHAR_COLUMN).append_1(self.MAX_SIZE).append_1(CommonSeps.getInstance_0().COMMA_SEP))
    self.MAX_CHAR_COLUMN_NOT_NULL = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().SPACE).append_1(self.CHAR_COLUMN).append_1(self.MAX_SIZE).append_1(CommonSeps.getInstance_0().SPACE).append_1(self.NOT_NULL).append_1(CommonSeps.getInstance_0().COMMA_SEP))
    self.SIXTY_CHAR_COLUMN_NOT_NULL = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().SPACE).append_1(self.CHAR_COLUMN).append_1(self.SIXTY_SIZE).append_1(self.NOT_NULL).append_1(CommonSeps.getInstance_0().COMMA_SEP))
    self.ONE_CHAR_COLUMN_NOT_NULL = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().SPACE).append_1(self.CHAR_COLUMN).append_1(self.ONE_SIZE).append_1(self.NOT_NULL).append_1(CommonSeps.getInstance_0().COMMA_SEP))
    self.SIX_CHAR_COLUMN_NOT_NULL = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().SPACE).append_1(self.CHAR_COLUMN).append_1(self.SIX_SIZE).append_1(self.NOT_NULL).append_1(CommonSeps.getInstance_0().COMMA_SEP))
    self.TWELVE_CHAR_COLUMN_NOT_NULL = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(CommonSeps.getInstance_0().SPACE).append_1(self.CHAR_COLUMN).append_1(self.TWELVE_SIZE).append_1(self.NOT_NULL).append_1(CommonSeps.getInstance_0().COMMA_SEP))
    return self

func jinit_SqlTypeStrings_0():
    jclinit_SqlTypeStrings()
    super.jinit_JObject_0()
    self.jfields_SqlTypeStrings()
    return self

static func getInstance_0():
    jclinit_SqlTypeStrings()
    return SqlTypeStrings.instance

