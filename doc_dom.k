namespace doc_dom;
import std;
import .internal.markup;
inline fn dom_diagnostic(rc: i64) -> const u8[:] { if rc == 6 { return "missing element"; } if rc == 7 { return "expected one element fragment"; } return markup::message(rc); }
// phase 0 document, 1 replacement, 2 composed document. IDs are zero-based preorder.
fn replace_node(src: const u8[:], id: i64, fragment: const u8[:], limit: i64, out: u8[>..]&, phase: i64&, offset: i64&) -> i64 {
    var nodes: markup::Node[>..] = []; var attrs: markup::Attr[>..] = []; var events: markup::Event[>..] = []; var data = str("");
    phase = 0; let rc = markup::parse(src, limit, nodes, attrs, events, data, offset); if rc != 0 { return rc; }
    if id < 0 || id >= nodes.len { return 6; } let n = nodes[id];
    phase = 1; let err = markup::parse(fragment, limit, nodes, attrs, events, data, offset); if err != 0 { return err; }
    if nodes[0].start != 0 || nodes[0].stop != fragment.len { offset = nodes[0].start; return 7; }
    var buf = str(""); buf.append(src[0..n.start]); buf.append(fragment); buf.append(src[n.stop..src.len]);
    phase = 2; let status = markup::parse(buf, limit, nodes, attrs, events, data, offset); if status != 0 { return status; }
    out.append(buf); return 0;
}

fn node_count(src: const u8[:], limit: i64) -> i64 {
    var nodes: markup::Node[>..] = []; var attrs: markup::Attr[>..] = []; var events: markup::Event[>..] = []; var data = str("");
    var off: i64 = 0;
    if markup::parse(src, limit, nodes, attrs, events, data, off) != 0 { return -1; }
    return nodes.len;
}

fn remove_node(src: const u8[:], id: i64, limit: i64, out: u8[>..]&, offset: i64&) -> i64 {
    var nodes: markup::Node[>..] = []; var attrs: markup::Attr[>..] = []; var events: markup::Event[>..] = []; var data = str("");
    let rc = markup::parse(src, limit, nodes, attrs, events, data, offset); if rc != 0 { return rc; }
    if id <= 0 || id >= nodes.len { return 6; }
    let n = nodes[id];
    var buf = str(""); buf.append(src[0..n.start]); buf.append(src[n.stop..src.len]);
    let status = markup::parse(buf, limit, nodes, attrs, events, data, offset); if status != 0 { return status; }
    out.append(buf); return 0;
}

fn insert_after(src: const u8[:], id: i64, fragment: const u8[:], limit: i64, out: u8[>..]&, phase: i64&, offset: i64&) -> i64 {
    var nodes: markup::Node[>..] = []; var attrs: markup::Attr[>..] = []; var events: markup::Event[>..] = []; var data = str("");
    phase = 0; let rc = markup::parse(src, limit, nodes, attrs, events, data, offset); if rc != 0 { return rc; }
    if id <= 0 || id >= nodes.len { return 6; }
    let n = nodes[id];
    phase = 1; let err = markup::parse(fragment, limit, nodes, attrs, events, data, offset); if err != 0 { return err; }
    if nodes[0].start != 0 || nodes[0].stop != fragment.len { offset = nodes[0].start; return 7; }
    var buf = str(""); buf.append(src[0..n.stop]); buf.append(fragment); buf.append(src[n.stop..src.len]);
    phase = 2; let status = markup::parse(buf, limit, nodes, attrs, events, data, offset); if status != 0 { return status; }
    out.append(buf); return 0;
}
