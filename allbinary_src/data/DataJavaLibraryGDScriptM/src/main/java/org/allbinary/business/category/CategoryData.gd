# Generated Code Do Not Modify
# package org.allbinary.business.category
class_name CategoryData
extends JObject

const jinterfaces_CategoryData = " "
const jclassname_CategoryData = "org.allbinary.business.category.CategoryData"
var PARENT = "CATEGORY_PARENT"
var NAME = "CATEGORY_NAME"
var PATH = "CATEGORY_PATH"
var LABEL = "CATEGORY_LABEL"
var VIEW = "CATEGORY_VIEW_CATEGORY"
var LEVEL = "CATEGORY_LEVEL"
var REQUEST = "request"
var ROOTCATEGORY = "Category"
var UNCRYPTED_EXTENSION = null
var ENCRYPTED_EXTENSION = null
static var instance = null
static func jget_instance():
    jclinit_CategoryData()
    return instance
static func jset_instance(value):
    jclinit_CategoryData()
    instance = value
    return value

static var jclinitstate_CategoryData = false
static func jclinit_CategoryData():
    if jclinitstate_CategoryData:
        return
    jclinitstate_CategoryData = true
    instance = CategoryData.new().jinit_CategoryData_0()

func jfields_CategoryData():
    self.UNCRYPTED_EXTENSION = CommonDataFileStrings.getInstance_0().UNCRYPTED_EXTENSION
    self.ENCRYPTED_EXTENSION = CommonDataFileStrings.getInstance_0().ENCRYPTED_EXTENSION
    return self

static func getInstance_0():
    jclinit_CategoryData()
    return CategoryData.instance

func jinit_CategoryData_0():
    jclinit_CategoryData()
    super.jinit_JObject_0()
    self.jfields_CategoryData()
    pass
    return self

