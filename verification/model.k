import std;
import doc_dom from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for count in 5 { for id in 7 { for limit in 4 { for nested in [true, false] {
        let replacement = if nested { "<x><y/></x>" } else { "<b/>" };
        var src = str("<r>"); var want = str("!");
        if id == 0 { want.append(replacement); } else { want.append("<r>"); }
        for j in count { src.append("<a/>"); if id != 0 { want.append(if j + 1 == id { replacement } else { "<a/>" }); } }
        src.append("</r>"); if id != 0 { want.append("</r>"); }
        var out = str("!"); var off = 0; var phase = 0; let rc = doc_dom::replace_node(src, id, replacement, limit, out, phase, off);
        let doc = limit >= 1 && (count == 0 || limit >= 2); let repl = !nested || limit >= 2;
        let valid = doc && id <= count && repl && (id == 0 || !nested || limit >= 3);
        let ok = if valid { out[..] == want[..] } else { out[..] == "!" && (if !doc { phase == 0 && rc == 5 } else if id > count { phase == 0 && rc == 6 } else if !repl { phase == 1 && rc == 5 } else { phase == 2 && rc == 5 }) };
        law(k, valid, rc == 0, ok); k += 1;
    } } } }
}
