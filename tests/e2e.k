import std;
import doc_dom from "..";
fn main() {
    let src = "<?xml version='1.0'?><feed><!--a--><entry><title>茶&amp;水</title></entry><entry/></feed>";
    var out = str(""); var phase = 0; var off = 0;
    assert(doc_dom::replace_node(src, 1, "<item a='&quot;'/>", 3, out, phase, off) == 0 && out[..] == "<?xml version='1.0'?><feed><!--a--><item a='&quot;'/><entry/></feed>");
    let size = out.len;
    assert(doc_dom::dom_diagnostic(doc_dom::replace_node(src, 2, "<x><y/></x>", 3, out, phase, off)) == "depth exceeded" && phase == 2);
    assert(doc_dom::replace_node(src, 0, "<x></z>", 3, out, phase, off) == 2 && phase == 1 && off == 3);
    assert(doc_dom::replace_node("", 0, "<x/>", 3, out, phase, off) == 1 && phase == 0);
    assert(doc_dom::replace_node(src, 3, "<x a='1' a='2'/>", 3, out, phase, off) == 3 && off == 9 && out.len == size);
    var replay = str(""); assert(doc_dom::replace_node(out, 1, "<entry><title>茶&amp;水</title></entry>", 3, replay, phase, off) == 0 && replay[..] == src);
    var extra = str(""); assert(doc_dom::replace_node("<r><t>&#x41;&#65;<![CDATA[😀]]></t></r>", 1, "<n/>", 3, extra, phase, off) == 0);
    assert(doc_dom::replace_node("<r>&bad;</r>", 0, "<n/>", 3, extra, phase, off) == 4);
    assert(doc_dom::replace_node("<r>\xff</r>", 0, "<n/>", 3, extra, phase, off) != 0);
    print("E2E OK");
}
