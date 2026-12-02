from math import prod as product, inf
import requests
from collections import Counter
from dotenv import load_dotenv
import os

load_dotenv()


def input_file_fetcher(year=2026, day=0):
    session = os.getenv("SESSION_COOKIE")
    if not session:
        raise ValueError("SESSION_COOKIE is not configured")
    url = f"https://adventofcode.com/{year}/day/{day}/input"
    resp = requests.get(url, cookies={"session": session}, timeout=15)
    resp.raise_for_status()
    return resp.text


class AdventCode:
    def __init__(self, year=2026):
        self.year = year
        self._inputs = {}

    def _get_input_file(self, day) -> str:
        if day not in self._inputs:
            self._inputs[day] = input_file_fetcher(year=self.year, day=day)
        return self._inputs[day]

    def day_1(self, variant=1):

        test_input = self._get_input_file(1)

        test_input_arr = [int(num) for num in test_input.strip().splitlines()]
        counts = Counter(test_input_arr)
        sorted_counts = sorted(counts.items(), key=lambda x: x[1], reverse=variant == 1)
        values = [i[0] for i in sorted_counts[:3]]
        return product(values)

    def day_2(self, variant=1):
        test_input = self._get_input_file(2).strip()
        _map = {"r": 1, "o": 2, "y": 3, "g": 4, "b": 5, "v": 6}
        N = len(_map)
        start = "r"

        test_input = (
            sorted(
                test_input,
                key=lambda x: (_map[x] - _map[start]) % N or inf,
                reverse=True,
            )
            if variant == 2
            else test_input
        )

        res = 0
        for i in test_input:
            res += (_map[i] - _map[start]) % N or N
            start = i
        return res

    def day_3(self, variant=1):
        test_input = self._get_input_file(3)
        pass

    def day_4(self, variant=1):
        test_input = self._get_input_file(4)
        pass

    def day_5(self, variant=1):
        test_input = self._get_input_file(5)
        pass

    def day_6(self, variant=1):
        test_input = self._get_input_file(6)
        pass

    def day_7(self, variant=1):
        test_input = self._get_input_file(7)
        pass

    def day_8(self, variant=1):
        test_input = self._get_input_file(8)
        pass

    def day_9(self, variant=1):
        test_input = self._get_input_file(9)
        pass

    def day_10(self, variant=1):
        test_input = self._get_input_file(10)
        pass

    def day_11(self, variant=1):
        test_input = self._get_input_file(11)
        pass

    def day_12(self, variant=1):
        test_input = self._get_input_file(12)
        pass

    def day_13(self, variant=1):
        test_input = self._get_input_file(13)
        pass

    def day_14(self, variant=1):
        test_input = self._get_input_file(14)
        pass

    def day_15(self, variant=1):
        test_input = self._get_input_file(15)
        pass

    def day_16(self, variant=1):
        test_input = self._get_input_file(16)
        pass

    def day_17(self, variant=1):
        test_input = self._get_input_file(17)
        pass

    def day_18(self, variant=1):
        test_input = self._get_input_file(18)
        pass

    def day_19(self, variant=1):
        test_input = self._get_input_file(19)
        pass

    def day_20(self, variant=1):
        test_input = self._get_input_file(20)
        pass

    def day_21(self, variant=1):
        test_input = self._get_input_file(21)
        pass

    def day_22(self, variant=1):
        test_input = self._get_input_file(22)
        pass

    def day_23(self, variant=1):
        test_input = self._get_input_file(23)
        pass

    def day_24(self, variant=1):
        test_input = self._get_input_file(24)
        pass

    def day_25(self, variant=1):
        test_input = self._get_input_file(25)
        pass


if __name__ == "__main__":
    obj = AdventCode(2026)
    # print(obj.day_1(variant=1), obj.day_1(variant=2))
    # print(obj.day_2(variant=1), obj.day_2(variant=2))
    print(obj.day_3(variant=1), obj.day_3(variant=2))
    # print(obj.day_4(variant=1), obj.day_4(variant=2))
    # print(obj.day_5(variant=1), obj.day_5(variant=2))
    # print(obj.day_6(variant=1), obj.day_6(variant=2))
    # print(obj.day_7(variant=1), obj.day_7(variant=2))
    # print(obj.day_8(variant=1), obj.day_8(variant=2))
    # print(obj.day_9(variant=1), obj.day_9(variant=2))
    # print(obj.day_10(variant=1), obj.day_10(variant=2))
    # print(obj.day_11(variant=1), obj.day_11(variant=2))
    # print(obj.day_12(variant=1), obj.day_12(variant=2))
    # print(obj.day_13(variant=1), obj.day_13(variant=2))
    # print(obj.day_14(variant=1), obj.day_14(variant=2))
    # print(obj.day_15(variant=1), obj.day_15(variant=2))
    # print(obj.day_16(variant=1), obj.day_16(variant=2))
    # print(obj.day_17(variant=1), obj.day_17(variant=2))
    # print(obj.day_18(variant=1), obj.day_18(variant=2))
    # print(obj.day_19(variant=1), obj.day_19(variant=2))
    # print(obj.day_20(variant=1), obj.day_20(variant=2))
    # print(obj.day_21(variant=1), obj.day_21(variant=2))
    # print(obj.day_22(variant=1), obj.day_22(variant=2))
    # print(obj.day_23(variant=1), obj.day_23(variant=2))
    # print(obj.day_24(variant=1), obj.day_24(variant=2))
    # print(obj.day_25(variant=1), obj.day_25(variant=2))
