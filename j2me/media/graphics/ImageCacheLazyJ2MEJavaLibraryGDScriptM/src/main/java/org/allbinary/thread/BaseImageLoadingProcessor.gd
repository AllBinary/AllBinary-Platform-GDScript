# Generated Code Do Not Modify
# package org.allbinary.thread
class_name BaseImageLoadingProcessor
extends JObject

const jinterfaces_BaseImageLoadingProcessor = " "
const jclassname_BaseImageLoadingProcessor = "org.allbinary.thread.BaseImageLoadingProcessor"
static var instance = null
static func jget_instance():
    jclinit_BaseImageLoadingProcessor()
    return instance
static func jset_instance(value):
    jclinit_BaseImageLoadingProcessor()
    instance = value
    return value

static var jclinitstate_BaseImageLoadingProcessor = false
static func jclinit_BaseImageLoadingProcessor():
    if jclinitstate_BaseImageLoadingProcessor:
        return
    jclinitstate_BaseImageLoadingProcessor = true
    instance = BaseImageLoadingProcessor.new().jinit_BaseImageLoadingProcessor_0()

func jfields_BaseImageLoadingProcessor():
    return self

func jinit_BaseImageLoadingProcessor_0():
    jclinit_BaseImageLoadingProcessor()
    super.jinit_JObject_0()
    self.jfields_BaseImageLoadingProcessor()
    return self

static func getInstance_0():
    jclinit_BaseImageLoadingProcessor()
    return BaseImageLoadingProcessor.instance

func runTask_0():
    pass

