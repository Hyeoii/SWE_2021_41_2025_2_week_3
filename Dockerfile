FROM ubuntu:latest

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n: int) -> bool:\n\
  num = set()\n\
  while n != 1 and n not in num:\n\
    num.add(n)\n\
    sum = 0\n\
    tmp = n\n\
    while tmp > 0:\n\
      digit = tmp % 10\n\
      sum += digit ** 2\n\
      tmp //= 10\n\
    n = sum\n\
  return n == 1\n\
\n\
print(isHappy(19))\n\
print(isHappy(2))\
"]
