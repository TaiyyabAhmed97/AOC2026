package main
import "core:fmt"
import "core:slice"
import "core:os"
import "core:strings"
import "core:strconv"

Entry :: struct {
	value: int,
	count: int
}

main :: proc() {
	file, err := os.read_entire_file_from_path("day1input.txt", context.allocator)
	if err != nil {
		fmt.println("error reading file", err)
	}
	
	dyn := make([dynamic]int, 5, 5)
	m := make(map[int]int)
	defer delete(dyn)
	defer delete(m)

	stringed := string(file)
	stringed_split := strings.split(stringed, "\n")
	for char in stringed_split[0:len(stringed_split)-1] {
		val, ok := strconv.parse_int(char)
		m[val] += 1
		if !ok {
			fmt.println("could not parse string", ok)
		}
		append(&dyn, val)
	}

	freq_m := make([dynamic]Entry)
	for key, val in m {
		entry := Entry{value=key, count=val}
		append(&freq_m, entry)
	}
	slice.sort_by(freq_m[:], proc(a, b: Entry) -> bool {
		if a.count < b.count {
			return true
		} else {
			return false
		}
	})
	fmt.println(freq_m[0:5])
}
