#import,file "module.jai";
#import "Basic";

main :: () {
	pcg32_init(17549943240325799693);
	pcg32_fast_init(17549943240325799693);

	a := pcg32();
	b := pcg32_fast();
	print("a: %\nb: %\n", a, b);
}
