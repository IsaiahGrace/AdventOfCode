from pathlib import Path

input = [int(line) for line in Path("input").read_text().splitlines()]

print(sum((value - prev) > 0 for value, prev in zip(input[1:], input)))

input = [sum(d) for d in (zip(input[2:], input[1:], input))]

print(sum((value - prev) > 0 for value, prev in zip(input[1:], input)))
