# Generated Code Do Not Modify
# package org.allbinary.logic.java.jar
class_name JarUtil
extends JObject

const jinterfaces_JarUtil = " "
const jclassname_JarUtil = "org.allbinary.logic.java.jar.JarUtil"
var jarURL = null

func jfields_JarUtil():
    return self

func jinit_JarUtil_1(jarURL):
    super.jinit_JObject_0()
    self.jfields_JarUtil()
    self.jarURL = jarURL
    return self

func show_0():
    var cache = J.jnewarray(1024, 0)
    while true:
        var conn = self.jarURL.openConnection_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jis = JarInputStream.new().jinit_JarInputStream_1(conn.getInputStream_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        while true:
            var entry = jis.getNextJarEntry_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (entry != null):
                if (not entry.isDirectory_0()):
                    var offset = 0
                    var i = [0]
                    while true:
                        i[0] = jis.read_3(cache, offset, (((int(J.jlen(cache) - offset) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if not (((i[0]) != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))): break
                        offset = (((int(offset + i[0]) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if (offset >= J.jlen(cache)):
                            var newcache = J.jnewarray((((int(J.jlen(cache) + 1024) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
                            System.arraycopy_5(cache, 0, newcache, 0, J.jlen(cache))
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            cache = newcache
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var tmp = J.jnewarray(offset, 0)
                    System.arraycopy_5(cache, 0, tmp, 0, offset)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    System.out.println_1(entry.getName_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "IOException")):
        var ex = JThrowable.take()
        System.err.println_1(ex)
        if JThrowable.any_pending and JThrowable.pending != null: return
        ex.printStackTrace_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func main_1(args):
    JarUtil.new().jinit_JarUtil_1(URL.new().jinit_URL_1("file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar")).show_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

