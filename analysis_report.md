## Q1. Listar todas las inscripciones del curso 'Intro to Python', mostrando nombre del estudiante, email y porcentaje de completado

| student_name | student_email                     | course_title    | completion_percentage |
| ------------ | --------------------------------- | --------------- | --------------------- |
| Emily Watson | emily.watson@student.edutrack.com | Intro to Python | 85                    |
| Klaus Weber  | klaus.weber@student.edutrack.com  | Intro to Python | 92                    |
| Marco Rossi  | marco.rossi@student.edutrack.com  | Intro to Python | 88                    |
| James Miller | james.miller@test.com             | Intro to Python | 30                    |
| Priya Sharma | priya.sharma@student.edutrack.com | Intro to Python | 55                    |


## Q2. Obtener todas las inscripciones donde completion_percentage sea menor que10 - estos son posibles abandonos

| student_name    | student_email                        | course_title          | completion_percentage |
| --------------- | ------------------------------------ | --------------------- | --------------------- |
| Lucia Fernandes | lucia.fernandes@student.edutrack.com | Web Design Basics     | 5                     |
| Lucia Fernandes | lucia.fernandes@student.edutrack.com | Digital Marketing 101 | 3                     |
| Yuki Nakamura   | yuki.nakamura@student.edutrack.com   | UI/UX Fundamentals    | 0                     |
| Pierre Dubois   | pierre.dubois@student.edutrack.com   | UI/UX Fundamentals    | 0                     |

## Q3. Encontrar todas las inscripciones donde el campo instructor sea NULL
| id | course_title       | instructor |
| -- | ------------------ | ---------- |
| 10 | UI/UX Fundamentals | null       |
| 11 | UI/UX Fundamentals | null       |

## Q4. Listar los 5 estudiantes con mayor completion_percentage que todavía no han aprobado ( passed = false )
| student_name  | completion_percentage | passed |
| ------------- | --------------------- | ------ |
| Emily Watson  | 60                    | false  |
| Priya Sharma  | 55                    | false  |
| Yuki Nakamura | 45                    | false  |
| Emily Watson  | 40                    | false  |
| James Miller  | 30                    | false  |

## Q5. Mostrar todas las inscripciones con enrollment_date desde el '2024-07-01 ',ordenadas por enrollment_date descendente
| student_name    | enrollment_date | passed |
| --------------- | --------------- | ------ |
| Emily Watson    | 2025-03-05      | false  |
| Pierre Dubois   | 2025-02-20      | false  |
| Priya Sharma    | 2025-01-10      | false  |
| Priya Sharma    | 2024-12-01      | true   |
| Pierre Dubois   | 2024-11-05      | false  |
| Yuki Nakamura   | 2024-10-11      | false  |
| Yuki Nakamura   | 2024-09-03      | false  |
| Marco Rossi     | 2024-08-09      | true   |
| Lucia Fernandes | 2024-07-01      | false  |


## Q6. INSERT del registro de inscripción faltante indicado en el brief (el nombre del estudiante, email, curso, fecha valores iniciales están especificados en los comentarios del archivo edutrack.sql) -->  select * from enrollments where id =18; posterior a su inserción.
| id | student_id | student_name    | student_email                        | course_id | course_title    | category    | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor  |
| -- | ---------- | --------------- | ------------------------------------ | --------- | --------------- | ----------- | --------------- | --------------------- | ------ | ---------------- | ----------- |
| 18 | 3          | Lucia Fernandes | lucia.fernandes@student.edutrack.com | 5         | Advanced Python | Programming | 2025-04-01      | 0                     | false  | 69.99            | Carlos Vega |

## Q7. UPDATE de todas las inscripciones donde instructor sea NULL - asignar elvalor por defecto 'Pending assignment"
| id | student_name  | course_title       | instructor         |
| -- | ------------- | ------------------ | ------------------ |
| 10 | Yuki Nakamura | UI/UX Fundamentals | Pending assignment |
| 11 | Pierre Dubois | UI/UX Fundamentals | Pending assignment |

## Q8. DELETE de todas las inscripciones ligadas a las cuentas de prueba importadas ( @test. com ) - confirmar las filas afectadas con un SELECT previo

select *
from enrollments
where student_email like '%@test.com';

delete from enrollments
where student_email like '%@test.com';

## Q9. Contar el número de inscripciones agrupado por category

| course_title           | average_course |
| ---------------------- | -------------- |
| Data Analysis with SQL | 3              |
| Web Design Basics      | 2              |
| Digital Marketing 101  | 2              |
| Advanced Python        | 3              |
| UI/UX Fundamentals     | 2              |
| Intro to Python        | 4              |

## Q10. Calcular el promedio de completion_percentage agrupado por course_title, ordenado de menor a mayor

| course_title           | average                |
| ---------------------- | ---------------------- |
| UI/UX Fundamentals     | 0.00000000000000000000 |
| Web Design Basics      | 32.5000000000000000    |
| Digital Marketing 101  | 36.5000000000000000    |
| Advanced Python        | 45.0000000000000000    |
| Data Analysis with SQL | 47.6666666666666667    |
| Intro to Python        | 80.0000000000000000    |

## Q11. Mostrar únicamente los cursos con más de 3 inscripciones (usar HAVING )
| course_title    | total |
| --------------- | ----- |
| Intro to Python | 4     |

## Q12. Calcular los ingresos totales ( SUM de monthly_fee_paid)
| category    | ingresos |
| ----------- | -------- |
| Programming | 409.93   |
| Data        | 179.97   |
| Design      | 169.96   |
| Marketing   | 59.98    |