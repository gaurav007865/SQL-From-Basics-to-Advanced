-- 3. CREATE DATABASE
-- Create a new database named employeesdb
CREATE DATABASE employeesdb;
/*CREATE – Used to create a new database object.
DATABASE – Specifies that we want to create a database.
employeesdb – The name of our database.*/


-- 4. CREATE DATABASE IF NOT EXISTS
-- Create employeesdb only if it does not already exist
CREATE DATABASE IF NOT EXISTS employeesdb;
/*Benefits:
- Prevents errors when the database already exists.
- Allows scripts to be executed multiple times.
- Useful for automation and database management.*/


-- 5. CREATE DATABASE with CHARACTER SET
-- A character set defines how text characters are encoded and stored in a database.
-- Create a database using UTF-8 character encoding
CREATE DATABASE IF NOT EXISTS employeesdb
CHARACTER SET utf8mb4;

/*Why use utf8mb4?
It supports a wide range of Unicode characters, including different languages and special symbols.
Examples:
- English – Gaurav
- Hindi – गौरव
- Japanese – ガウラヴ 
- Emoji – 😊*/


-- 6. CREATE DATABASE with CHARACTER SET and COLLATE
-- COLLATE defines the rules used for comparing and sorting text.
-- Create a database with character encoding and collation
CREATE DATABASE IF NOT EXISTS employeesdb
CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;
/*
Collation breakdown:
Component	Meaning
utf8mb4	->  Unicode character support
0900	->  Unicode sorting rules version
ai	    ->  Accent-insensitive
ci	    ->  Case-insensitive
*/

