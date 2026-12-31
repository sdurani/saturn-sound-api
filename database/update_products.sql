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

-- More albums. Ones already in the database are skipped.
DROP TEMPORARY TABLE IF EXISTS new_albums;
CREATE TEMPORARY TABLE new_albums (
    position INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100), price DECIMAL(10, 2), description TEXT,
    image_url VARCHAR(200), stock INT, subcategory VARCHAR(20)
);
INSERT INTO new_albums (name, price, description, image_url, stock, subcategory) VALUES
    ('TV Girl - Who Really Cares Vinyl', 29.99, 'Sample-heavy indie pop with deadpan vocals, including Not Allowed and Cigarettes Out the Window.', 'tv-girl-who-really-cares-vinyl.jpg', 15, 'Indie Pop'),
    ('The Marías - Submarine Vinyl', 31.99, 'The band''s second album of hushed dream pop, with vocals in English and Spanish, including No One Noticed.', 'the-marias-submarine-vinyl.jpg', 22, 'Indie Pop'),
    ('Lorde - Pure Heroine Vinyl', 28.99, 'Lorde''s debut: spare, bass-heavy pop about growing up in the suburbs, including Royals and Team.', 'lorde-pure-heroine-vinyl.jpg', 29, 'Pop'),
    ('Faye Webster - I Know I''m Funny haha Vinyl', 32.99, 'Relaxed indie pop with pedal steel and dry humor, including In a Good Way and Cheers.', 'faye-webster-i-know-im-funny-haha-vinyl.jpg', 13, 'Indie Pop'),
    ('beabadoobee - Loveworm Vinyl', 27.99, 'A 2019 EP of warm, fuzzy guitar pop from her bedroom-pop days.', 'beabadoobee-loveworm-vinyl.jpg', 20, 'Indie Pop'),
    ('Yo La Tengo - And Then Nothing Turned Itself Inside-Out Vinyl', 36.99, 'Quiet, late-night indie rock with hushed vocals and long, drifting songs.', 'yo-la-tengo-and-then-nothing-turned-itself-inside-out-vinyl.jpg', 27, 'Alternative'),
    ('Cigarettes After Sex - Cigarettes After Sex Vinyl', 31.99, 'The band''s debut: slow, reverb-soaked dream pop, including Apocalypse and K.', 'cigarettes-after-sex-cigarettes-after-sex-vinyl.jpg', 11, 'Alternative'),
    ('Ariana Grande - thank u, next Vinyl', 28.99, 'Candid pop and R&B, including the title track and 7 rings.', 'ariana-grande-thank-u-next-vinyl.jpg', 18, 'Pop'),
    ('Kali Uchis - Isolation Vinyl', 32.99, 'Her debut album, mixing soul, funk and pop, including After the Storm.', 'kali-uchis-isolation-vinyl.jpg', 25, 'R&B'),
    ('Brent Faiyaz - Larger Than Life Vinyl', 27.99, 'Hazy, low-key R&B released in 2023.', 'brent-faiyaz-larger-than-life-vinyl.jpg', 9, 'R&B'),
    ('Ravyn Lenae - Bird''s Eye Vinyl', 29.99, 'Her second album of bright, warm R&B and pop, including Love Me Not.', 'ravyn-lenae-birds-eye-vinyl.jpg', 16, 'R&B'),
    ('Blood Orange - Negro Swan Vinyl', 31.99, 'Dev Hynes blends R&B, soul and spoken word on a record about identity and belonging.', 'blood-orange-negro-swan-vinyl.jpg', 23, 'R&B'),
    ('Elliott Smith - Either/Or Vinyl', 28.99, 'Close, quiet songwriting from 1997, including Between the Bars and Say Yes.', 'elliott-smith-either-or-vinyl.jpg', 30, 'Alternative'),
    ('Solange - True Vinyl', 32.99, 'A short 2012 set of 1980s-style pop and R&B made with Dev Hynes, including Losing You.', 'solange-true-vinyl.jpg', 14, 'R&B'),
    ('Ryan Beatty - Boy in Jeans Vinyl', 27.99, 'His debut album of soft, sun-faded pop and R&B.', 'ryan-beatty-boy-in-jeans-vinyl.jpg', 21, 'Pop'),
    ('Steve Lacy - Apollo XXI Vinyl', 29.99, 'His first solo album: loose, guitar-led funk and R&B.', 'steve-lacy-apollo-xxi-vinyl.jpg', 28, 'R&B'),
    ('The Cranberries - Everybody Else Is Doing It, So Why Can''t We? Vinyl', 31.99, 'The band''s debut, with chiming guitars and Dolores O''Riordan''s voice on Dreams and Linger.', 'the-cranberries-everybody-else-is-doing-it-so-why-cant-we-vinyl.jpg', 12, 'Alternative'),
    ('88rising - Head In The Clouds II Vinyl', 36.99, 'A 2019 collection of pop, R&B and rap from the artists of 88rising.', '88rising-head-in-the-clouds-ii-vinyl.jpg', 19, 'Pop'),
    ('The Cardigans - First Band On The Moon Vinyl', 32.99, 'Sweet-sounding Swedish pop with a sharp edge, including Lovefool.', 'the-cardigans-first-band-on-the-moon-vinyl.jpg', 26, 'Alternative'),
    ('Lana Del Rey - Ultraviolence Vinyl', 27.99, 'Slow, guitar-heavy pop produced largely by Dan Auerbach, including West Coast.', 'lana-del-rey-ultraviolence-vinyl.jpg', 10, 'Alternative Pop'),
    ('Ariana Grande - eternal sunshine Vinyl', 29.99, 'Sleek pop and R&B about a breakup, including we can''t be friends.', 'ariana-grande-eternal-sunshine-vinyl.jpg', 17, 'Pop'),
    ('Her''s - Invitation to Her''s Vinyl', 31.99, 'The Liverpool duo''s debut album of shimmering, melodic indie pop.', 'hers-invitation-to-hers-vinyl.jpg', 24, 'Indie Pop'),
    ('Beach House - Depression Cherry Vinyl', 28.99, 'Dream pop built on slow keyboards and slide guitar, including Space Song.', 'beach-house-depression-cherry-vinyl.jpg', 8, 'Alternative'),
    ('Kali Uchis - Red Moon In Venus Vinyl', 32.99, 'Lush, romantic R&B and soul, including Moonlight.', 'kali-uchis-red-moon-in-venus-vinyl.jpg', 15, 'R&B'),
    ('Lana Del Rey - Did you know that there''s a tunnel under Ocean Blvd Vinyl', 36.99, 'A long, reflective set of piano ballads and hazy pop, including A&W.', 'lana-del-rey-did-you-know-that-theres-a-tunnel-under-ocean-blvd-vinyl.jpg', 22, 'Alternative Pop'),
    ('Jhené Aiko - Sail Out Vinyl', 29.99, 'A 2013 EP of soft, airy R&B, including The Worst.', 'jhene-aiko-sail-out-vinyl.jpg', 29, 'R&B'),
    ('Drake - Nothing Was The Same Vinyl', 31.99, 'Moody rap and R&B, including Started from the Bottom and Hold On, We''re Going Home.', 'drake-nothing-was-the-same-vinyl.jpg', 13, 'Hip-Hop'),
    ('Cuco - Para Mi Vinyl', 28.99, 'His debut album of dreamy bedroom pop, sung in English and Spanish.', 'cuco-para-mi-vinyl.jpg', 20, 'Indie Pop'),
    ('Mac Ayres - Drive Slow Vinyl', 32.99, 'A 2017 EP of mellow, jazz-tinged soul.', 'mac-ayres-drive-slow-vinyl.jpg', 27, 'R&B'),
    ('BROCKHAMPTON - SATURATION III Vinyl', 27.99, 'The last of the group''s 2017 trilogy: restless, playful hip-hop, including Boogie.', 'brockhampton-saturation-iii-vinyl.jpg', 11, 'Hip-Hop'),
    ('The Internet - Hive Mind Vinyl', 29.99, 'Laid-back funk and R&B, with the band members sharing the spotlight.', 'the-internet-hive-mind-vinyl.jpg', 18, 'R&B'),
    ('Omar Apollo - Apolonio Vinyl', 31.99, 'Funk, soul and guitar pop in English and Spanish.', 'omar-apollo-apolonio-vinyl.jpg', 25, 'R&B'),
    ('Childish Gambino - Camp Vinyl', 36.99, 'His first studio album: wordy, personal rap with big string arrangements, including Heartbeat.', 'childish-gambino-camp-vinyl.jpg', 9, 'Hip-Hop'),
    ('Mac DeMarco - 2 Vinyl', 32.99, 'Easygoing, woozy guitar pop, including Ode to Viceroy and My Kind of Woman.', 'mac-demarco-2-vinyl.jpg', 16, 'Alternative'),
    ('Malcolm Todd - Sweet Boy Vinyl', 27.99, 'Loose, catchy guitar pop and R&B.', 'malcolm-todd-sweet-boy-vinyl.jpg', 23, 'Indie Pop'),
    ('Paramore - Paramore Vinyl', 29.99, 'The band''s fourth album of bright pop rock, including Still Into You and Ain''t It Fun.', 'paramore-paramore-vinyl.jpg', 30, 'Rock'),
    ('Arctic Monkeys - Favourite Worst Nightmare Vinyl', 31.99, 'Their second album of fast, tight indie rock, including Fluorescent Adolescent and 505.', 'arctic-monkeys-favourite-worst-nightmare-vinyl.jpg', 14, 'Rock'),
    ('A$AP Rocky - LONG.LIVE.A$AP Vinyl', 28.99, 'His first studio album of hazy, bass-heavy rap, including Goldie.', 'asap-rocky-long-live-asap-vinyl.jpg', 21, 'Hip-Hop'),
    ('beabadoobee - Beatopia Vinyl', 32.99, 'Her second album of dreamy indie rock and pop, named for a world she imagined as a child.', 'beabadoobee-beatopia-vinyl.jpg', 28, 'Alternative'),
    ('The Smiths - The Queen Is Dead Vinyl', 36.99, 'Witty 1986 indie rock, including There Is a Light That Never Goes Out.', 'the-smiths-the-queen-is-dead-vinyl.jpg', 12, 'Alternative'),
    ('Bryson Tiller - A N N I V E R S A R Y Vinyl', 29.99, 'Smooth R&B made to mark five years since his debut, Trapsoul.', 'bryson-tiller-a-n-n-i-v-e-r-s-a-r-y-vinyl.jpg', 19, 'R&B'),
    ('The Weeknd - Starboy Vinyl', 31.99, 'Dark, glossy pop and R&B, including Starboy and I Feel It Coming.', 'the-weeknd-starboy-vinyl.jpg', 26, 'R&B'),
    ('Melanie Martinez - Cry Baby Vinyl', 28.99, 'Her debut: pop with a storybook theme and a darker side, including Pity Party.', 'melanie-martinez-cry-baby-vinyl.jpg', 10, 'Pop'),
    ('Justin Bieber - Believe Vinyl', 32.99, 'Dance-pop and R&B from 2012, including Boyfriend.', 'justin-bieber-believe-vinyl.jpg', 17, 'Pop'),
    ('The Kooks - Inside In / Inside Out Vinyl', 27.99, 'The band''s debut of breezy British guitar pop, including Naive.', 'the-kooks-inside-in-inside-out-vinyl.jpg', 24, 'Rock'),
    ('Drake - If You''re Reading This It''s Too Late Vinyl', 29.99, 'A 2015 mixtape of cold, spare rap, including Know Yourself.', 'drake-if-youre-reading-this-its-too-late-vinyl.jpg', 8, 'Hip-Hop'),
    ('Mac Miller - Circles Vinyl', 36.99, 'A gentle, reflective album finished with Jon Brion after Miller''s death, including Good News.', 'mac-miller-circles-vinyl.jpg', 15, 'Hip-Hop'),
    ('Alex G - Trick Vinyl', 28.99, 'Early lo-fi indie rock recorded at home.', 'alex-g-trick-vinyl.jpg', 22, 'Alternative'),
    ('N.E.R.D - In Search Of... Vinyl', 36.99, 'The debut from Pharrell Williams, Chad Hugo and Shay Haley, mixing rock, funk and hip-hop.', 'n-e-r-d-in-search-of-vinyl.jpg', 29, 'Alternative'),
    ('Tears For Fears - Songs From The Big Chair Vinyl', 27.99, 'Big 1980s pop rock, including Shout and Everybody Wants to Rule the World.', 'tears-for-fears-songs-from-the-big-chair-vinyl.jpg', 13, 'Rock'),
    ('Ariana Grande - Sweetener Vinyl', 36.99, 'Airy pop and R&B, including No Tears Left to Cry and God Is a Woman.', 'ariana-grande-sweetener-vinyl.jpg', 20, 'Pop'),
    ('Mariah the Scientist - RY RY WORLD Vinyl', 31.99, 'Candid, moody R&B from the Atlanta singer.', 'mariah-the-scientist-ry-ry-world-vinyl.jpg', 27, 'R&B'),
    ('The Smashing Pumpkins - The Aeroplane Flies High Vinyl', 36.99, 'The singles and B-sides from the Mellon Collie and the Infinite Sadness era.', 'the-smashing-pumpkins-the-aeroplane-flies-high-vinyl.jpg', 11, 'Alternative Rock'),
    ('Doja Cat - Vie Vinyl', 32.99, 'Her 2025 album of glossy, 1980s-inspired pop and rap, including Jealous Type.', 'doja-cat-vie-vinyl.jpg', 18, 'Pop'),
    ('Imogen Heap - Speak for Yourself Vinyl', 27.99, 'Layered electronic pop, including Hide and Seek.', 'imogen-heap-speak-for-yourself-vinyl.jpg', 25, 'Electronic'),
    ('Aaliyah - Age Ain''t Nothing But A Number Vinyl', 29.99, 'Her debut album of smooth 1990s R&B, including Back & Forth.', 'aaliyah-age-aint-nothing-but-a-number-vinyl.jpg', 9, 'R&B'),
    ('KAYTRANADA - TIMELESS Vinyl', 31.99, 'Dance and R&B grooves with a long list of guest singers.', 'kaytranada-timeless-vinyl.jpg', 16, 'Electronic'),
    ('Kanye West - Late Registration Vinyl', 36.99, 'Soul samples and orchestral touches, including Gold Digger and Touch the Sky.', 'kanye-west-late-registration-vinyl.jpg', 23, 'Hip-Hop'),
    ('Men I Trust - Equus Caballus Vinyl', 32.99, 'Soft, unhurried indie pop from the Quebec band.', 'men-i-trust-equus-caballus-vinyl.jpg', 30, 'Indie Pop'),
    ('Odd Future - 12 Odd Future Songs Vinyl', 27.99, 'A compilation of songs from the Los Angeles rap collective.', 'odd-future-12-odd-future-songs-vinyl.jpg', 14, 'Hip-Hop'),
    ('Thundercat - Drunk Vinyl', 29.99, 'Nimble bass, funk and soft rock with a sense of humor, including Them Changes.', 'thundercat-drunk-vinyl.jpg', 21, 'R&B'),
    ('Tyler, The Creator - Goblin Vinyl', 31.99, 'His first studio album of raw, dark hip-hop, including Yonkers.', 'tyler-the-creator-goblin-vinyl.jpg', 28, 'Hip-Hop'),
    ('The 1975 - The 1975 Vinyl', 28.99, 'The band''s debut of bright, 1980s-tinged pop rock, including Chocolate and Sex.', 'the-1975-the-1975-vinyl.jpg', 12, 'Rock'),
    ('The Apples In Stereo - Her Wallpaper Reverie Vinyl', 32.99, 'A short 1999 record of psychedelic indie pop.', 'the-apples-in-stereo-her-wallpaper-reverie-vinyl.jpg', 19, 'Alternative'),
    ('Eyedress - Let''s Skip to the Wedding Vinyl', 27.99, 'Hazy lo-fi indie pop and rock, including Jealous.', 'eyedress-lets-skip-to-the-wedding-vinyl.jpg', 26, 'Alternative'),
    ('Childish Gambino - Because the Internet Vinyl', 36.99, 'His second studio album of restless rap and R&B, including 3005.', 'childish-gambino-because-the-internet-vinyl.jpg', 10, 'Hip-Hop'),
    ('MGMT - Oracular Spectacular Vinyl', 31.99, 'Colorful psychedelic pop, including Time to Pretend, Electric Feel and Kids.', 'mgmt-oracular-spectacular-vinyl.jpg', 17, 'Alternative');

INSERT INTO products (name, price, category_id, description, image_url, stock, featured, subcategory)
SELECT n.name, n.price, 1, n.description, n.image_url, n.stock, 0, n.subcategory
FROM new_albums n
LEFT JOIN products p ON p.name = n.name
WHERE p.product_id IS NULL
ORDER BY n.position;

DROP TEMPORARY TABLE new_albums;

-- Keep one listing of each product. Carts and past orders move to the one that stays.
START TRANSACTION;

SET @keep = (SELECT MIN(product_id) FROM products WHERE name = 'Audio-Technica AT-LP120XUSB Turntable');

UPDATE order_line_items o
JOIN products p ON p.product_id = o.product_id
SET o.product_id = @keep
WHERE p.name = 'Audio-Technica AT-LP120XUSB Turntable' AND p.product_id <> @keep;

DROP TEMPORARY TABLE IF EXISTS moved_cart;
CREATE TEMPORARY TABLE moved_cart AS
SELECT c.user_id, SUM(c.quantity) AS quantity
FROM shopping_cart c
JOIN products p ON p.product_id = c.product_id
WHERE p.name = 'Audio-Technica AT-LP120XUSB Turntable' AND p.product_id <> @keep
GROUP BY c.user_id;

DELETE c FROM shopping_cart c
JOIN products p ON p.product_id = c.product_id
WHERE p.name = 'Audio-Technica AT-LP120XUSB Turntable' AND p.product_id <> @keep;

INSERT INTO shopping_cart (user_id, product_id, quantity)
SELECT m.user_id, @keep, m.quantity FROM moved_cart m
ON DUPLICATE KEY UPDATE shopping_cart.quantity = shopping_cart.quantity + m.quantity;

DELETE FROM products WHERE name = 'Audio-Technica AT-LP120XUSB Turntable' AND product_id <> @keep;

SET @keep = (SELECT MIN(product_id) FROM products WHERE name = 'Vinyl Record Storage Crate');

UPDATE order_line_items o
JOIN products p ON p.product_id = o.product_id
SET o.product_id = @keep
WHERE p.name = 'Vinyl Record Storage Crate' AND p.product_id <> @keep;

DROP TEMPORARY TABLE IF EXISTS moved_cart;
CREATE TEMPORARY TABLE moved_cart AS
SELECT c.user_id, SUM(c.quantity) AS quantity
FROM shopping_cart c
JOIN products p ON p.product_id = c.product_id
WHERE p.name = 'Vinyl Record Storage Crate' AND p.product_id <> @keep
GROUP BY c.user_id;

DELETE c FROM shopping_cart c
JOIN products p ON p.product_id = c.product_id
WHERE p.name = 'Vinyl Record Storage Crate' AND p.product_id <> @keep;

INSERT INTO shopping_cart (user_id, product_id, quantity)
SELECT m.user_id, @keep, m.quantity FROM moved_cart m
ON DUPLICATE KEY UPDATE shopping_cart.quantity = shopping_cart.quantity + m.quantity;

DELETE FROM products WHERE name = 'Vinyl Record Storage Crate' AND product_id <> @keep;

COMMIT;
DROP TEMPORARY TABLE IF EXISTS moved_cart;
SET SQL_SAFE_UPDATES = 1;

SELECT COUNT(*) AS products_now FROM products;
