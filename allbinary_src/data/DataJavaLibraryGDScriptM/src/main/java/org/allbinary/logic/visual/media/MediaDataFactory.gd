# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media
class_name MediaDataFactory
extends JObject

const jinterfaces_MediaDataFactory = " "
const jclassname_MediaDataFactory = "org.allbinary.logic.visual.media.MediaDataFactory"
var AVI = null
var BMP = null
var CEL = null
var FITS = null
var FLI = null
var GBR = null
var GIF = null
var GIH = null
var JPG = null
var PIX = null
var PNG = null
var PNM = null
var PSD = null
var PSP = null
var PS = null
var SGI = null
var SWF = null
var TGA = null
var TIFF = null
var WMF = null
static var instance = null
static func jget_instance():
    jclinit_MediaDataFactory()
    return instance
static func jset_instance(value):
    jclinit_MediaDataFactory()
    instance = value
    return value

static var jclinitstate_MediaDataFactory = false
static func jclinit_MediaDataFactory():
    if jclinitstate_MediaDataFactory:
        return
    jclinitstate_MediaDataFactory = true
    instance = MediaDataFactory.new().jinit_MediaDataFactory_0()

func jfields_MediaDataFactory():
    self.AVI = MediaData.new().jinit_MediaData_1("avi")
    self.BMP = MediaData.new().jinit_MediaData_1("bmp")
    self.CEL = MediaData.new().jinit_MediaData_1("cel")
    self.FITS = MediaData.new().jinit_MediaData_1("fits")
    self.FLI = MediaData.new().jinit_MediaData_1("fli")
    self.GBR = MediaData.new().jinit_MediaData_1("gbr")
    self.GIF = MediaData.new().jinit_MediaData_1("gif")
    self.GIH = MediaData.new().jinit_MediaData_1("gih")
    self.JPG = MediaData.new().jinit_MediaData_1("jpg")
    self.PIX = MediaData.new().jinit_MediaData_1("pix")
    self.PNG = MediaData.new().jinit_MediaData_1("png")
    self.PNM = MediaData.new().jinit_MediaData_1("pnm")
    self.PSD = MediaData.new().jinit_MediaData_1("psd")
    self.PSP = MediaData.new().jinit_MediaData_1("psp")
    self.PS = MediaData.new().jinit_MediaData_1("ps")
    self.SGI = MediaData.new().jinit_MediaData_1("SGI")
    self.SWF = MediaData.new().jinit_MediaData_1("swf")
    self.TGA = MediaData.new().jinit_MediaData_1("tga")
    self.TIFF = MediaData.new().jinit_MediaData_1("tiff")
    self.WMF = MediaData.new().jinit_MediaData_1("wmf")
    return self

func jinit_MediaDataFactory_0():
    jclinit_MediaDataFactory()
    super.jinit_JObject_0()
    self.jfields_MediaDataFactory()
    return self

static func getInstance_0():
    jclinit_MediaDataFactory()
    return MediaDataFactory.instance

