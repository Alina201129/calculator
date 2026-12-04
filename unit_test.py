import unittest
import main
import operations as calc
import main 

def tearDownModule():
    main.window.destroy()


class TestCalculator(unittest.TestCase):

    def setUp(self):
        main.btn_clear()
        main.memory_clear()

    def calculate(self, expression):
        main.input_text.set(expression)
        main.equal()
        return main.input_text.get()

    def test_arithmetic_edges(self):
        self.assertEqual(calc.divide(5, 0), "Ошибка: деление на 0")
        self.assertEqual(calc.modulo(-10, 3), 2)
        self.assertEqual(calc.degree(2, -3), 0.125)
        with self.assertRaises(ZeroDivisionError):
            calc.degree(0, -1)

    def test_math_edges(self):
        self.assertEqual(calc.Sqrt(-1), "Ошибка: корень из отрицательного")
        self.assertAlmostEqual(calc.Sqrt(16), 4)
        self.assertAlmostEqual(calc.Sin(30) ** 2 + calc.Cos(30) ** 2, 1)
        self.assertEqual((calc.Floor(-4.1), calc.Ceil(-4.1)), (-5, -4))

    def test_memory_sequence(self):
        main.input_text.set("10.5")
        main.memory_add()
        main.input_text.set("2.25")
        main.memory_subtract()
        main.input_text.set("0")
        main.memory_recall()
        self.assertEqual(main.input_text.get(), "8.25")

        main.input_text.set("abc")
        main.memory_add()
        main.memory_recall()
        self.assertEqual(main.input_text.get(), "8.25")

        main.memory_clear()
        main.memory_recall()
        self.assertEqual(main.input_text.get(), "0")


    def test_expression_engine(self):
        cases = {
            "2 + 3 * 4 ** 2": "50",
            "2 ** 3 ** 2": "512",
            "-(2 + 3) * 2": "-10",
            "1 / 3": "0.3333333333",
            "0.1 + 0.2": "0.3",
            "2.0 + 2.0": "4",
            "Sqrt(Sqrt(16))": "2",
            "Floor(-4.1) + Ceil(4.1)": "0",
            "2 ** 100": str(2 ** 100),
        }
        for expression, expected in cases.items():
            with self.subTest(expression=expression):
                self.assertEqual(self.calculate(expression), expected)

    def test_errors_and_recovery(self):
        for expression in ["", "2+", "(", "Sqrt()", "1/0", "1%0", "2;3"]:
            with self.subTest(expression=expression):
                self.assertEqual(self.calculate(expression), "Ошибка")
        self.assertEqual(self.calculate("2 + 2"), "4")

    def test_eval_is_restricted(self):
        payloads = [
            "__import__('os')",
            "open('/etc/passwd')",
            "print(1)",
            "globals()",
        ]
        for payload in payloads:
            with self.subTest(payload=payload):
                self.assertEqual(self.calculate(payload), "Ошибка")

    @unittest.expectedFailure
    def test_dunder_access_is_blocked(self):
        self.assertEqual(self.calculate("().__class__.__name__"), "Ошибка")

if __name__ == "__main__":
    unittest.main()
