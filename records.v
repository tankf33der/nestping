import net.http
import net.html

fn main() {
	h := http.get_text('https://nest.pijul.com/tankf33der/picolisp/changes')
	d := html.parse(h)
    r := d.get_tags_by_class_name('hash')[0].text()
    println(r)

	// h := http.get('https://nest.pijul.com/tankf33der/picolisp/changes')!
	// println(h.body)
}
