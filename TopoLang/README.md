Что такое Topo?

Topo — это новый язык программирования, созданный для универсальной разработки.
На данный момент язык не имеет большого количества модулей и библиотек, но в дальнейшем планируется множество крупных обновлений.

Немного о Topo

Topo является интерпретируемым языком, интерпретатор которого написан на языке программирования C.
На данный момент в языке нет ООП (объектно-ориентированного программирования), однако его добавление планируется в ближайшем будущем.

Hello World!

Следуя традиции, при изучении нового языка программисту нужно вывести в консоль фразу "Hello World". Давайте сделаем это на языке Topo:

console("Hello World!") // Hello World!

console и consoleln

В примере выше мы использовали ключевое слово console для вывода информации в консоль, но в Topo также есть ещё одно ключевое слово — consoleln. Оно тоже выводит информацию в консоль. Отличие между console и consoleln заключается в том, что consoleln добавляет перенос строки в конце, а console этого не делает. Использование consoleln ничем не отличается от console:

consoleln("Hello World!") // Hello World!

consolef()

Ещё одним способом вывода информации в консоль является функция consolef(). В отличие от console и consoleln, consolef — это именно функция, а не ключевое слово. Поэтому её использование немного отличается:

consolef("Hello World!")

Данная функция принимает бесконечное количество аргументов, соединяет их в одну строку и выводит в консоль:

consolef("One: ", 1, ", two: ", 2, ", three: ", 3)

Переменные

Язык Topo поддерживает динамическую типизацию — тип переменных может меняться в ходе выполнения программы. Однако в будущем планируется переход на строгую типизацию.
Объявление переменной выглядит следующим образом:

number = 10

В данном примере создаётся переменная number со значением 10. По умолчанию в Topo все числа имеют тип float. Это сделано для более точных расчётов при работе с математическими выражениями.

Типы данных

На данный момент в Topo присутствуют следующие типы данных:

int — целые числа
float — дробные числа
string — строки
array — массивы
dict — словари

Функции

Вот пример простой функции в Topo:

func sum(a, b) {
    result = a + b
    return result
}
consoleln(sum(1, 1))

Данную функцию можно записать короче:

func sum(a, b) return a + b
consoleln(sum(1, 1))

Анонимные функции

Topo поддерживает анонимные функции:

a = func() {
    consoleln("Hi!")
}
a()

Анонимные функции можно помещать в словари:

my_dict = {
    "funcs": {
        "func": func() consoleln("Function from dict")
    }
}
my_dict.funcs.func()

Условные конструкции

Вот пример простой условной конструкции:

a = 10
if (a > 5) {
    a++
    consoleln(a)
}

Также Topo поддерживает блок else:

a = 10
if (a > 5) {
    a++
    consoleln(a)
}
else {
    a--
    consoleln(a)
}

Сокращённая запись:

a = 10
if (a > 5) a++
else a--
consoleln(a)

С версии 1.2.0 Topo поддерживает конструкцию elif:

a = 11
if (a == 5) {
    consoleln("a = 5")
}
elif (a == 10) {
    consoleln("a = 10")
}
elif (a == 11) {
    consoleln("a = 11")
}
else {
    consoleln("not 5, 10 and 11")
}

Сокращённая запись:

a = 11
if (a == 5) consoleln("a = 5")
elif (a == 10) consoleln("a = 10")
elif (a == 11) consoleln("a = 11")
else consoleln("not 5, 10 and 11")

Циклы

Цикл for

Вот простой пример цикла for:

words = ["word1", "word2", "word3"]
for (i = 0, i < length(words), i++) {
    consoleln(words[i])
}

Сокращённая запись:

words = ["word1", "word2", "word3"]
for (i = 0, i < length(words), i++) consoleln(words[i])

Цикл for-in

С версии 1.2.0 Topo поддерживает цикл for-in:

my_dict = {"number": 13.5, "word": "something"}
for (key in my_dict) {
    consolef(key, ": ", my_dict[key], "\n")
}

Цикл while

Вот простой пример цикла while:

words = ["word1", "word2", "word3"]
i = 0
while (i < length(words)) {
    consoleln(words[i])
    i++
}

Цикл do-while

Вот простой пример цикла do-while:

words = ["word1", "word2", "word3"]
i = 0
do {
    consoleln(words[i])
    i++
} while (i < length(words))

Стандартная библиотека

Все функции стандартной библиотеки Topo:

consolef(args) -> None
Принимает неограниченное количество аргументов любого типа, соединяет их в одну строку и выводит на экран. Ничего не возвращает.
consolef("Some ", "text")

getInt([text]) -> int
Запрашивает ввод в консоли у пользователя. Ввод обязательно должен быть целым числом. Принимает один необязательный аргумент text типа string, который выводится в консоль перед вводом. Возвращает полученное значение.
num1 = getInt()
num2 = getInt("Your number: ")

getFloat([text]) -> float
Запрашивает ввод в консоли у пользователя. Ввод обязательно должен быть дробным числом. Принимает один необязательный аргумент text типа string, который выводится в консоль перед вводом. Возвращает полученное значение.
num1 = getFloat()
num2 = getFloat("Your number: ")

getString([text]) -> string
Запрашивает ввод в консоли у пользователя. Ввод может быть строкой. Принимает один необязательный аргумент text типа string, который выводится в консоль перед вводом. Возвращает полученное значение.
str1 = getString()
str2 = getString("Your string: ")

toInt(arg) -> int
Конвертирует переданный аргумент в int и возвращает его.
a = toInt(13.3) // 13

toFloat(arg) -> float
Конвертирует переданный аргумент в float и возвращает его.
a = toFloat(5) // 5.0

toString(arg) -> string
Конвертирует переданный аргумент в string и возвращает его.
a = toString(100) // "100"

toArray(arg) -> array
Конвертирует переданный аргумент в array и возвращает его.
word = "Text"
a = toArray(word) // ["T", "e", "x", "t"]

typeOf(arg) -> string
Определяет тип переданного аргумента и возвращает его в виде строки.
type = typeOf(71.3) // "float"
type2 = typeOf(type) // "string"

exit() -> None
Завершает выполнение программы.
exit()

sleep(seconds) -> None
Останавливает выполнение программы на указанное количество секунд.
sleep(5)

length(arg) -> int
Поддерживается в версиях языка 1.2.0 и выше. Возвращает длину переданного аргумента. Работает только с типами string, array и dict.

Использование модулей

На данный момент Topo поддерживает 5 модулей:

String — для работы со строками
List — для работы со списками (продвинутая версия массивов)
Random — для работы со случайной генерацией
Math — для работы с математическими выражениями
File — для работы с файлами

Импортирование модуля:

using "Math"
consoleln(Math.cos(90))

Данная конструкция импортирует все функции и переменные из модуля. Если вы точно знаете, что не будете пользоваться всем содержимым модуля, лучше использовать следующую конструкцию:

using (cos, sin, tan) "Math"
consoleln(cos(90))
consoleln(sin(90))
consoleln(tan(90))

В данном случае мы получили доступ только к функциям cos, sin и tan из модуля Math. Обратите внимание: в этом случае мы не должны вызывать функции через Math.
Также данная конструкция позволяет переименовывать импортированные функции:

using (cos: c, sin: s, tan: t) "Math"
consoleln(c(90))
consoleln(s(90))
consoleln(t(90))

Модуль String

Импортирование модуля:

using "String"

String(str) -> dict
Принимает строку и возвращает словарь с функциями и свойствами для работы с переданной строкой.
text = String("My text")

split(separator) -> array
Разделяет строку на подстроки по указанному разделителю и возвращает массив.
string = String("word1, word2, word3")
words = string.split(", ") // ["word1", "word2", "word3"]

findIndex(str) -> int
Возвращает индекс первого вхождения указанного символа или подстроки. Если ничего не найдено, возвращает -1.
text = String("My text")
index_t = text.findIndex("t") // 3

findStr(str) -> string | int
Возвращает первую найденную подстроку. Если ничего не найдено, возвращает -1.
text = String("My text")
char_x = text.findStr("x") // "x"

upper() -> string
Переводит строку в верхний регистр.
text = String("My text")
upper_text = text.upper() // "MY TEXT"

lower() -> string
Переводит строку в нижний регистр.
text = String("MY TEXT")
lower_text = text.lower() // "my text"

trim() -> string
Удаляет пробелы в начале и в конце строки.
string = String("     spaces     ")
no_spaces = string.trim() // "spaces"

length -> int
Возвращает длину строки.
text = String("My text")
len = text.length // 7

text -> string
Возвращает исходную строку.
string = String("My text")
src = string.text // "My text"

Модуль Random

Импортирование модуля:

using "Random"

Random.int(start, end) -> int
Возвращает случайное целое число в диапазоне от start до end.
Random.int(1, 10)

Random.float(start, end) -> float
Возвращает случайное дробное число в диапазоне от start до end.
Random.float(1, 10)

Random.char() -> string
Возвращает случайный печатный символ (кроме пробельных).
Random.char()

Random.from(str) -> string
Возвращает случайный символ из переданной строки.
Random.from("abcdef")

Модуль Math

Импортирование модуля:

using "Math"

Math.factorial(N) -> int
Факториал числа N.
Math.factorial(5) // 120

Math.round(N) -> int
Округление числа N до ближайшего целого.
Math.round(5.7) // 6
Math.round(5.3) // 5

Math.roundUp(N) -> int
Округление до ближайшего большего целого.
Math.roundUp(10.1) // 11

Math.floor(N) -> int
Округление до ближайшего меньшего целого.
Math.floor(15.9) // 15

Math.sqrt(N) -> float
Квадратный корень из N.
Math.sqrt(100) // 10.0

Math.cos(N) -> float
Косинус N (в радианах).
Math.cos(170)

Math.sin(N) -> float
Синус N (в радианах).
Math.sin(170)

Math.tan(N) -> float
Тангенс N (в радианах).
Math.tan(170)

Math.degToRad(N) -> float
Конвертирует градусы в радианы.
Math.degToRad(90) // 1.5707963267948966

Math.radToDeg(N) -> float
Конвертирует радианы в градусы.
Math.radToDeg(90) // 5156.620156177409

Math.mod(N1, N2) -> float
Остаток от деления N1 на N2.
Math.mod(1, 2) // 1.0

Math.power(N1, N2) -> float
Возведение N1 в степень N2.
Math.power(5, 5) // 3125.0

Как проверить какая версия Topo установлена на вашем ПК?

Win+R

topo.exe -v

Как использовать? До версии 1.2.1 мы отказались от встроенной среды разработки, так как Topo 1.2.0 является эксперементальной версией.

Win+R

topo.exe -f name_file.tp