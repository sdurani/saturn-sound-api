-- Updates the products in a database you already have, without recreating it.
-- Accounts, profiles, carts and orders are kept. It is safe to run more than once.
-- Run the whole file in MySQL Workbench. Fresh installs only need create_database_recordshop.sql.
SET NAMES utf8mb4;
USE recordshop;
SET SQL_SAFE_UPDATES = 0;

-- Clearer and corrected names and descriptions
UPDATE products SET description = 'The Beatles'' 1969 classic, remastered on 180-gram vinyl, with Come Together and Here Comes the Sun.' WHERE name IN ('The Beatles - Abbey Road Vinyl');
UPDATE products SET description = 'Pink Floyd''s 1970 album, opening with a side-long suite for band, brass and choir.' WHERE name IN ('Pink Floyd - Atom Heart Mother Vinyl');
UPDATE products SET name = 'Led Zeppelin - Led Zeppelin IV Vinyl', description = 'The band''s fourth album, with Black Dog, Rock and Roll and Stairway to Heaven.' WHERE name IN ('Led Zeppelin IV Vinyl', 'Led Zeppelin - Led Zeppelin IV Vinyl');
UPDATE products SET description = 'A calm, open-ended jazz session from 1959, with So What and Blue in Green.' WHERE name IN ('Miles Davis - Kind of Blue Vinyl');
UPDATE products SET description = 'Melodic soft rock from 1977, with Dreams and Go Your Own Way.' WHERE name IN ('Fleetwood Mac - Rumours Vinyl');
UPDATE products SET description = 'Folk rock from 1968 about youth and old age, with Mrs. Robinson and America.' WHERE name IN ('Simon & Garfunkel - Bookends Vinyl');
UPDATE products SET description = 'A collection of Marley''s best-known songs, including Three Little Birds and Redemption Song.' WHERE name IN ('Bob Marley - Legend Vinyl');
UPDATE products SET description = 'Theatrical 1975 rock, with Bohemian Rhapsody and You''re My Best Friend.' WHERE name IN ('Queen - A Night at the Opera Vinyl');
UPDATE products SET description = 'Cash''s 1968 live set inside Folsom State Prison, with Folsom Prison Blues.' WHERE name IN ('Johnny Cash - At Folsom Prison Vinyl');
UPDATE products SET description = 'A 1976 double album of soul, funk and jazz, with Sir Duke and Isn''t She Lovely.' WHERE name IN ('Stevie Wonder - Songs in the Key of Life Vinyl');
UPDATE products SET description = 'Bowie''s 1972 glam rock concept album about a doomed rock star, with Starman.' WHERE name IN ('David Bowie - The Rise and Fall of Ziggy Stardust Vinyl');
UPDATE products SET description = 'The Stones'' 1973 album of loose rock and slow ballads, with Angie.' WHERE name IN ('The Rolling Stones - Goats Head Soup Vinyl');
UPDATE products SET description = 'Her debut album of hushed, dark pop with heavy bass, including bad guy.' WHERE name IN ('Billie Eilish - When We All Fall Asleep Vinyl');
UPDATE products SET description = 'Gritty British rhythm and blues from the 1960s, including The House of the Rising Sun.' WHERE name IN ('The Animals - The Animals Vinyl');
UPDATE products SET description = 'A posthumous album of loose, jazzy and psychedelic hip-hop.' WHERE name IN ('Mac Miller - Balloonerism Vinyl');
UPDATE products SET description = 'Radiohead''s 1997 album about modern unease, with Paranoid Android and Karma Police.' WHERE name IN ('Radiohead - OK Computer Vinyl');
UPDATE products SET description = 'A 1976 road album of long, reflective songs with fluid fretless bass.' WHERE name IN ('Joni Mitchell - Hejira Vinyl');
UPDATE products SET description = 'Jittery, funky post-punk from 2018, produced by Danger Mouse.' WHERE name IN ('Parquet Courts - Wide Awake! Vinyl');
UPDATE products SET description = 'Lamar''s Pulitzer Prize-winning 2017 album, with HUMBLE. and DNA.' WHERE name IN ('Kendrick Lamar - DAMN. Vinyl');
UPDATE products SET description = 'Glossy psychedelic pop from 2015, with Let It Happen and The Less I Know the Better.' WHERE name IN ('Tame Impala - Currents Vinyl');
UPDATE products SET description = 'A loose, good-natured 2024 rock record with band members trading vocals.' WHERE name IN ('King Gizzard - Flight b741 Vinyl');
UPDATE products SET description = 'The Beatles'' sprawling 1968 double album, remastered on two discs.' WHERE name IN ('The Beatles - White Album CD');
UPDATE products SET description = 'The 1959 jazz landmark on CD, with So What and Blue in Green.' WHERE name IN ('Miles Davis - Kind of Blue CD');
UPDATE products SET description = 'Hard rock from 1980, remastered, with Hells Bells and You Shook Me All Night Long.' WHERE name IN ('AC/DC - Back in Black CD');
UPDATE products SET name = 'The Cars - The Cars CD', description = 'New wave debut from 1978, with Just What I Needed and My Best Friend''s Girl.' WHERE name IN ('The Cars - Cars CD', 'The Cars - The Cars CD');
UPDATE products SET description = 'U2''s 1987 album, with Where the Streets Have No Name and With or Without You.' WHERE name IN ('U2 - The Joshua Tree CD');
UPDATE products SET description = 'Thrash metal from 1986, remastered, with Battery and the title track.' WHERE name IN ('Metallica - Master of Puppets CD');
UPDATE products SET description = 'Loud, fast rock from 1980, led by the title track.' WHERE name IN ('Motörhead - Ace of Spades CD');
UPDATE products SET description = 'Nirvana''s acoustic 1993 performance, with their own songs and well-chosen covers.' WHERE name IN ('Nirvana - MTV Unplugged in New York CD');
UPDATE products SET name = 'Red Hot Chili Peppers - By the Way CD', description = 'Melodic funk rock from 2002, with the title track and Can''t Stop.' WHERE name IN ('Red Hot Chili Peppers - By the way CD', 'Red Hot Chili Peppers - By the Way CD');
UPDATE products SET description = 'Radiohead''s 1993 debut album, including Creep.' WHERE name IN ('Radiohead - Pablo Honey CD');
UPDATE products SET description = 'Britpop from 1995, with Wonderwall and Champagne Supernova.' WHERE name IN ('Oasis - (What''s the Story) Morning Glory? CD');
UPDATE products SET description = 'The band''s second album, from 1997, with Everlong and My Hero.' WHERE name IN ('Foo Fighters - The Colour and the Shape CD');
UPDATE products SET name = 'Beastie Boys - Licensed to Ill CD', description = 'The 1986 debut, with Fight for Your Right and No Sleep Till Brooklyn.' WHERE name IN ('Beastie Boys - License to Ill CD', 'Beastie Boys - Licensed to Ill CD');
UPDATE products SET description = 'Pearl Jam''s 1991 debut, with Alive, Even Flow and Jeremy.' WHERE name IN ('Pearl Jam - Ten CD');
UPDATE products SET description = 'Heavy, psychedelic-tinged rock from 1994, with Black Hole Sun and Spoonman.' WHERE name IN ('Soundgarden - Superunknown CD');
UPDATE products SET description = 'The band''s 1992 debut, with Plush and Creep.' WHERE name IN ('Stone Temple Pilots - Core CD');
UPDATE products SET description = 'A dark, heavy 1992 album, with Rooster and Would?' WHERE name IN ('Alice in Chains - Dirt CD');
UPDATE products SET description = 'A 1992 debut mixing ska, punk and reggae.' WHERE name IN ('Sublime - 40oz. to Freedom CD');
UPDATE products SET description = 'Fast, catchy pop punk from 1999, with All the Small Things and What''s My Age Again?' WHERE name IN ('Blink-182 - Enema of the State CD');
