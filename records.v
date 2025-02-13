import net.http

fn main() {
	res := http.get_text('https://nest.pijul.com/pijul/pijul/changes')
	println(res)
}
