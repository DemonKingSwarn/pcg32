pcg32_init :: (seed: u64) {
	state = seed + increment;
	pcg32();
}

pcg32_fast_init :: (seed: u64) {
	mcg_state = 2*seed + 1;
	pcg32_fast();
}

pcg32 :: () -> u32 {
	x := state;
	count := (x >> 59);

	state = x * multiplier + increment;
	x ^= x >> 18;
	return rotr32(cast,trunc(u32)(x >> 27), cast(u32)count);
}

pcg32_fast :: () -> u32 {
	x := mcg_state;
	count := cast(u32)(x >> 61);

	mcg_state = x * pcg_fast_multiplier;
	x ^= x >> 22;
	return cast,trunc(u32)(x >> (22 + count));
}

#scope_file

mcg_state : u64 = 0xcafef00dd15ea5e5;
pcg_fast_multiplier : u64 : 6364136223846793005;

state : u64 = 0x4d595df4d0f33173;
multiplier : u64 : 6364136223846793005;
increment : u64 : 1442695040888963407;

rotr32 :: (x: u32, r: u32) -> u32 {
	return (x >> r) | (x << ((-(cast(s32)r)) & 31));
}

#import "Basic";
