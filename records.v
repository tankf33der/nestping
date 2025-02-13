import net.http
import net.html

fn main() {
	h := http.get_text('https://nest.pijul.com/tankf33der/picolisp/changes')
	dom := html.parse(h)
    div_tags := dom.get_tags_by_class_name('hash')[0].text()
    println(div_tags)

	// h := http.get('https://nest.pijul.com/tankf33der/picolisp/changes')!
	// println(h.body)
}
