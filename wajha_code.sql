DROP DATABASE IF EXISTS wajha;
CREATE DATABASE wajha
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE wajha;

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'traveler' CHECK (role IN ('traveler', 'admin')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE cities (
    city_id INT PRIMARY KEY AUTO_INCREMENT,
    city_name VARCHAR(80) NOT NULL UNIQUE,
    region VARCHAR(80) NOT NULL,
    description VARCHAR(500),
    image_url VARCHAR(500)
);

CREATE TABLE flights (
    flight_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_number VARCHAR(20) NOT NULL UNIQUE,
    origin_city VARCHAR(80) NOT NULL,
    destination_city_id INT NOT NULL,
    airline VARCHAR(80) NOT NULL,
    price DECIMAL(10, 2) NOT NULL CHECK (price > 0),
    flight_date DATE NOT NULL,
    FOREIGN KEY (destination_city_id) REFERENCES cities(city_id)
        ON DELETE CASCADE
);

CREATE TABLE attractions (
    attraction_id INT PRIMARY KEY AUTO_INCREMENT,
    city_id INT NOT NULL,
    attraction_name VARCHAR(120) NOT NULL,
    category VARCHAR(50) NOT NULL,
    rating DECIMAL(2, 1) DEFAULT 4.5 CHECK (rating BETWEEN 1.0 AND 5.0),
    description VARCHAR(500),
    image_url VARCHAR(500),
    FOREIGN KEY (city_id) REFERENCES cities(city_id)
        ON DELETE CASCADE
);

CREATE TABLE events (
    event_id INT PRIMARY KEY AUTO_INCREMENT,
    attraction_id INT NOT NULL,
    event_title VARCHAR(120) NOT NULL,
    event_date DATE NOT NULL,
    ticket_price DECIMAL(10, 2) NOT NULL DEFAULT 0.00 CHECK (ticket_price >= 0),
    description VARCHAR(500),
    image_url VARCHAR(500),
    FOREIGN KEY (attraction_id) REFERENCES attractions(attraction_id)
        ON DELETE CASCADE
);

CREATE TABLE hotels (
    hotel_id INT PRIMARY KEY AUTO_INCREMENT,
    attraction_id INT NOT NULL,
    hotel_name VARCHAR(120) NOT NULL,
    stars INT NOT NULL CHECK (stars BETWEEN 1 AND 5),
    price_per_night DECIMAL(10, 2) NOT NULL CHECK (price_per_night > 0),
    description VARCHAR(500),
    image_url VARCHAR(500),
    FOREIGN KEY (attraction_id) REFERENCES attractions(attraction_id)
        ON DELETE CASCADE
);

CREATE TABLE dining_places (
    place_id INT PRIMARY KEY AUTO_INCREMENT,
    attraction_id INT NOT NULL,
    place_name VARCHAR(120) NOT NULL,
    cuisine_type VARCHAR(60) NOT NULL,
    description VARCHAR(500),
    image_url VARCHAR(500),
    FOREIGN KEY (attraction_id) REFERENCES attractions(attraction_id)
        ON DELETE CASCADE
);

CREATE TABLE menu_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    place_id INT NOT NULL,
    item_name VARCHAR(120) NOT NULL,
    price DECIMAL(8, 2) NOT NULL CHECK (price > 0),
    is_available BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (place_id) REFERENCES dining_places(place_id)
        ON DELETE CASCADE
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NULL,
    traveler_name VARCHAR(100) NOT NULL,
    travelers INT NOT NULL DEFAULT 1 CHECK (travelers BETWEEN 1 AND 20),
    status VARCHAR(20) NOT NULL DEFAULT 'confirmed' CHECK (status IN ('pending', 'confirmed', 'cancelled')),
    total_price DECIMAL(10, 2) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON DELETE SET NULL
);

CREATE TABLE trip_items (
    trip_item_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL,
    item_type VARCHAR(10) NOT NULL CHECK (item_type IN ('flight', 'hotel', 'event', 'menu')),
    flight_id INT NULL,
    hotel_id INT NULL,
    event_id INT NULL,
    menu_item_id INT NULL,
    quantity INT NOT NULL DEFAULT 1 CHECK (quantity > 0),
    nights INT NOT NULL DEFAULT 1 CHECK (nights > 0),
    FOREIGN KEY (booking_id)   REFERENCES bookings(booking_id)   ON DELETE CASCADE,
    FOREIGN KEY (flight_id)    REFERENCES flights(flight_id)     ON DELETE CASCADE,
    FOREIGN KEY (hotel_id)     REFERENCES hotels(hotel_id)       ON DELETE CASCADE,
    FOREIGN KEY (event_id)     REFERENCES events(event_id)       ON DELETE CASCADE,
    FOREIGN KEY (menu_item_id) REFERENCES menu_items(item_id)    ON DELETE CASCADE
);

INSERT INTO users (full_name, email, password_hash, role) VALUES
('أحمد القحطاني', 'ahmed@wajha.sa', 'hash_101', 'traveler'),
('سارة العتيبي', 'sara@wajha.sa', 'hash_102', 'traveler'),
('مدير النظام', 'admin@wajha.sa', 'hash_999', 'admin');

INSERT INTO cities (city_name, region, description, image_url) VALUES
('الرياض', 'الوسطى', 'عاصمة المملكة ووجهة الأعمال والفعاليات الكبرى', 'https://images.unsplash.com/photo-1663900108404-a05e8bf82cda?auto=format&fit=crop&w=1200&q=75'),
('جدة', 'الغربية', 'عروس البحر الأحمر وموطن التاريخ والفن', 'https://images.unsplash.com/photo-1622274421175-87b87bde7fca?auto=format&fit=crop&w=1200&q=75'),
('جازان', 'الجنوبية', 'لؤلؤة الجنوب وجزر فرسان الساحرة', 'https://images.unsplash.com/photo-1659698645471-1a1966a5c1d1?auto=format&fit=crop&w=1200&q=75'),
('العلا', 'المدينة المنورة', 'متحف مفتوح للتراث والطبيعة الصحراوية', 'https://images.unsplash.com/photo-1643892151836-07fe5562d0f2?auto=format&fit=crop&w=1200&q=75');

INSERT INTO flights (flight_number, origin_city, destination_city_id, airline, price, flight_date) VALUES
('SV101', 'الدمام', 1, 'الخطوط السعودية', 450.00, '2026-12-20'),
('XY311', 'جدة', 1, 'طيران ناس', 380.00, '2026-12-22'),
('F3120', 'أبها', 1, 'طيران أديل', 340.00, '2026-12-24'),
('SV1043', 'المدينة المنورة', 1, 'الخطوط السعودية', 410.00, '2026-12-27'),
('XY205', 'الرياض', 2, 'طيران ناس', 380.00, '2026-12-22'),
('SV130', 'الدمام', 2, 'الخطوط السعودية', 560.00, '2026-12-23'),
('F3210', 'أبها', 2, 'طيران أديل', 310.00, '2026-12-26'),
('SV2216', 'المدينة المنورة', 2, 'الخطوط السعودية', 290.00, '2026-12-29'),
('SV330', 'جدة', 3, 'الخطوط السعودية', 320.00, '2026-12-25'),
('XY411', 'الرياض', 3, 'طيران ناس', 360.00, '2026-12-26'),
('F3555', 'الدمام', 3, 'طيران أديل', 480.00, '2026-12-28'),
('SV1752', 'أبها', 3, 'الخطوط السعودية', 270.00, '2026-12-30'),
('F3412', 'الرياض', 4, 'طيران أديل', 540.00, '2026-12-28'),
('SV3402', 'جدة', 4, 'الخطوط السعودية', 590.00, '2026-12-29'),
('XY731', 'الدمام', 4, 'طيران ناس', 610.00, '2026-12-30'),
('SV3410', 'المدينة المنورة', 4, 'الخطوط السعودية', 430.00, '2027-01-02');

INSERT INTO attractions (city_id, attraction_name, category, rating, description, image_url) VALUES
(1, 'بوليفارد سيتي', 'ترفيه', 4.80, 'وجهة ترفيهية مفتوحة بمطاعم ومسارح وألعاب وفعاليات موسمية على مدار العام.', 'https://images.unsplash.com/photo-1663900108404-a05e8bf82cda?auto=format&fit=crop&w=1200&q=75'),
(1, 'برج المملكة (سكاي بريدج)', 'معلم معماري', 4.70, 'ناطحة سحاب أيقونية بجسر معلّق يطل على أفق الرياض من الأعلى.', 'https://images.unsplash.com/photo-1694018359679-49465b4c0d61?auto=format&fit=crop&w=1200&q=75'),
(1, 'حي الطريف في الدرعية', 'تراث عالمي', 4.90, 'موقع مدرج في قائمة اليونسكو، بُني بالطين على الطراز النجدي وكان مقر الدولة السعودية الأولى.', 'https://images.unsplash.com/photo-1590959914819-b767b9fe4cfb?auto=format&fit=crop&w=1200&q=75'),
(1, 'قصر المصمك', 'تاريخي', 4.60, 'قلعة طينية تاريخية في قلب الرياض القديمة ارتبطت بتوحيد المملكة.', 'https://images.unsplash.com/photo-1755412734479-c0687daab775?auto=format&fit=crop&w=1200&q=75'),
(2, 'جدة التاريخية (البلد)', 'تاريخي', 4.70, 'حي مدرج في قائمة اليونسكو بمبانيه المرجانية ورواشينه الخشبية وأسواقه القديمة.', 'https://images.unsplash.com/photo-1781762258140-fae77c26ae5b?auto=format&fit=crop&w=1200&q=75'),
(2, 'كورنيش جدة', 'ترفيه وطبيعة', 4.60, 'واجهة بحرية ممتدة على البحر الأحمر للمشي والمقاهي ومشاهدة الغروب.', 'https://images.unsplash.com/photo-1699954669485-812988f5c2db?auto=format&fit=crop&w=1200&q=75'),
(2, 'نافورة الملك فهد', 'معلم', 4.50, 'من أعلى النوافير في العالم، تضيء سماء البحر ليلاً بمشهد مميز.', 'https://images.unsplash.com/photo-1785087363369-f07860094165?auto=format&fit=crop&w=1200&q=75'),
(2, 'مسجد الرحمة العائم', 'ديني ومعماري', 4.80, 'مسجد أبيض يبدو كأنه عائم فوق مياه البحر الأحمر على كورنيش جدة.', 'https://images.unsplash.com/photo-1586715065342-98d1f6016fd1?auto=format&fit=crop&w=1200&q=75'),
(3, 'جزر فرسان', 'طبيعة وبحر', 4.90, 'أرخبيل بكر من الجزر والشعاب المرجانية، محمية طبيعية وموطن للغزال العربي.', 'https://images.unsplash.com/photo-1659698645471-1a1966a5c1d1?auto=format&fit=crop&w=1200&q=75'),
(3, 'وادي لجب', 'طبيعة ومغامرة', 4.80, 'ممر مائي ضيق بين جدران صخرية شاهقة، من أروع مسارات الاستكشاف في الجنوب.', 'https://images.unsplash.com/photo-1568575621216-ca74d9a8c687?auto=format&fit=crop&w=1200&q=75'),
(3, 'كورنيش جازان', 'ترفيه', 4.50, 'كورنيش بحري هادئ بمقاهٍ ومنتزهات عائلية ونسيم الساحل.', 'https://images.unsplash.com/photo-1568575621216-ca74d9a8c687?auto=format&fit=crop&w=1200&q=75'),
(3, 'سد وادي جازان', 'طبيعة', 4.40, 'من أكبر السدود في المملكة، تحيط به مناظر خضراء ومواقع للنزهة.', 'https://images.unsplash.com/photo-1568575621216-ca74d9a8c687?auto=format&fit=crop&w=1200&q=75'),
(4, 'الحِجر (مدائن صالح)', 'تراث عالمي', 5.00, 'أول موقع سعودي في قائمة اليونسكو، بمقابر نبطية منحوتة في الصخر.', 'https://images.unsplash.com/photo-1643892150764-75ee9a645f6e?auto=format&fit=crop&w=1200&q=75'),
(4, 'جبل الفيل', 'طبيعة', 4.80, 'تكوين صخري ضخم يشبه الفيل وسط الصحراء، يبلغ جماله ذروته عند الغروب.', 'https://images.unsplash.com/photo-1591193424029-7775b25cabeb?auto=format&fit=crop&w=1200&q=75'),
(4, 'البلدة القديمة بالعلا', 'تراثي', 4.70, 'حي من الطوب اللبن يعود لقرون، تحيط به أسواق ومقاهٍ ومعارض فنية.', 'https://images.unsplash.com/photo-1741888019564-3e9d8fe95efb?auto=format&fit=crop&w=1200&q=75'),
(4, 'مرايا', 'ثقافي وفني', 4.90, 'أكبر مبنى مرايا في العالم يعكس الصحراء المحيطة، ويستضيف حفلات عالمية.', 'https://images.unsplash.com/photo-1643892114191-3d995e9e68c2?auto=format&fit=crop&w=1200&q=75');

INSERT INTO events (attraction_id, event_title, event_date, ticket_price, description, image_url) VALUES
(1, 'حفل شتاء الرياض', '2026-12-21', 150.00, 'أمسية غنائية وعروض ضوئية في أجواء الشتاء.', 'https://images.unsplash.com/photo-1663900108404-a05e8bf82cda?auto=format&fit=crop&w=1200&q=75'),
(3, 'مهرجان الدرعية للفنون', '2026-12-25', 90.00, 'معارض وعروض حية بين البيوت الطينية التراثية.', 'https://images.unsplash.com/photo-1590959914819-b767b9fe4cfb?auto=format&fit=crop&w=1200&q=75'),
(2, 'جولة سكاي بريدج عند الغروب', '2026-12-23', 75.00, 'جولة على الجسر المعلّق لمشاهدة الرياض وقت الغروب.', 'https://images.unsplash.com/photo-1694018359679-49465b4c0d61?auto=format&fit=crop&w=1200&q=75'),
(5, 'جولة الفن في البلد', '2026-12-23', 60.00, 'مسار مشي بين المعارض والرواشين برفقة مرشد.', 'https://images.unsplash.com/photo-1781762258140-fae77c26ae5b?auto=format&fit=crop&w=1200&q=75'),
(6, 'أمسية موسيقية على الكورنيش', '2026-12-28', 120.00, 'حفل موسيقي مفتوح على ساحل البحر الأحمر.', 'https://images.unsplash.com/photo-1699954669485-812988f5c2db?auto=format&fit=crop&w=1200&q=75'),
(7, 'عرض الإضاءة عند النافورة', '2026-12-24', 0.00, 'عرض مسائي مجاني تتراقص فيه الأضواء حول النافورة.', 'https://images.unsplash.com/photo-1785087363369-f07860094165?auto=format&fit=crop&w=1200&q=75'),
(9, 'مهرجان الحريد البحري', '2026-12-26', 0.00, 'فعالية تراثية مجانية تحتفي بموسم صيد الحريد في فرسان.', 'https://images.unsplash.com/photo-1659698645471-1a1966a5c1d1?auto=format&fit=crop&w=1200&q=75'),
(10, 'جولة مغامرات وادي لجب', '2026-12-29', 85.00, 'مسار استكشاف بين الجدران الصخرية مع مرشد متخصص.', 'https://images.unsplash.com/photo-1568575621216-ca74d9a8c687?auto=format&fit=crop&w=1200&q=75'),
(11, 'أمسية الفلكلور الجازاني', '2026-12-31', 40.00, 'فنون شعبية وأطعمة جنوبية على الكورنيش.', 'https://images.unsplash.com/photo-1568575621216-ca74d9a8c687?auto=format&fit=crop&w=1200&q=75'),
(16, 'ليالي مرايا الموسيقية', '2026-12-29', 300.00, 'حفل موسيقي داخل مبنى المرايا وسط الصحراء.', 'https://images.unsplash.com/photo-1643892114191-3d995e9e68c2?auto=format&fit=crop&w=1200&q=75'),
(13, 'جولة الحِجر عند الغروب', '2026-12-30', 120.00, 'زيارة المقابر النبطية بضوء الغروب مع مرشد.', 'https://images.unsplash.com/photo-1643892150764-75ee9a645f6e?auto=format&fit=crop&w=1200&q=75'),
(14, 'نزهة النجوم عند جبل الفيل', '2027-01-02', 110.00, 'جلسة تأمل النجوم في سماء الصحراء الصافية.', 'https://images.unsplash.com/photo-1591193424029-7775b25cabeb?auto=format&fit=crop&w=1200&q=75');

INSERT INTO hotels (attraction_id, hotel_name, stars, price_per_night, description, image_url) VALUES
(1, 'فندق فيرمونت الرياض', 5, 1100.00, 'إقامة فاخرة قريبة من أبرز مراكز الترفيه والتسوق في العاصمة.', 'https://images.unsplash.com/photo-1549294413-26f195200c16?auto=format&fit=crop&w=1200&q=75'),
(3, 'فندق الدرعية التراثي', 4, 680.00, 'نزل بطابع نجدي أصيل على مقربة من حي الطريف.', 'https://images.unsplash.com/photo-1760261799672-2469a6c4c6f3?auto=format&fit=crop&w=1200&q=75'),
(4, 'بوتيك المصمك', 4, 420.00, 'بوتيك هادئ في قلب الرياض القديمة بخدمة ودودة.', 'https://images.unsplash.com/photo-1630587148265-761cbd139043?auto=format&fit=crop&w=1200&q=75'),
(5, 'فندق البلد التراثي', 4, 650.00, 'غرف بروح حجازية تطل على أزقة جدة التاريخية.', 'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?auto=format&fit=crop&w=1200&q=75'),
(6, 'فندق كورنيش جدة الملكي', 5, 1250.00, 'إطلالة مباشرة على البحر الأحمر ومسبح علوي.', 'https://images.unsplash.com/photo-1549294413-26f195200c16?auto=format&fit=crop&w=1200&q=75'),
(8, 'نزل الرحمة الساحلي', 3, 380.00, 'نزل اقتصادي نظيف بالقرب من كورنيش جدة.', 'https://images.unsplash.com/photo-1630587148265-761cbd139043?auto=format&fit=crop&w=1200&q=75'),
(9, 'منتجع كورال فرسان', 4, 520.00, 'منتجع بحري هادئ على شواطئ فرسان.', 'https://images.unsplash.com/photo-1445019980597-93fa8acb246c?auto=format&fit=crop&w=1200&q=75'),
(10, 'نزل وادي لجب', 3, 340.00, 'نزل بسيط لعشاق الطبيعة والمغامرة.', 'https://images.unsplash.com/photo-1630587148265-761cbd139043?auto=format&fit=crop&w=1200&q=75'),
(11, 'فندق كورنيش جازان', 4, 460.00, 'غرف مريحة مقابل الكورنيش وقريبة من المطاعم.', 'https://images.unsplash.com/photo-1549294413-26f195200c16?auto=format&fit=crop&w=1200&q=75'),
(13, 'منتجع هابيتاس العلا', 5, 1800.00, 'فلل صحراوية فاخرة وسط الصخور الرملية.', 'https://images.unsplash.com/photo-1760261799672-2469a6c4c6f3?auto=format&fit=crop&w=1200&q=75'),
(15, 'نزل البلدة القديمة', 3, 450.00, 'نزل بطراز الطوب اللبن بجوار الأسواق القديمة.', 'https://images.unsplash.com/photo-1630587148265-761cbd139043?auto=format&fit=crop&w=1200&q=75'),
(14, 'منتجع جبل الفيل الصحراوي', 4, 950.00, 'خيام فاخرة وإطلالات على التكوينات الصخرية.', 'https://images.unsplash.com/photo-1760261799672-2469a6c4c6f3?auto=format&fit=crop&w=1200&q=75');

INSERT INTO dining_places (attraction_id, place_name, cuisine_type, description, image_url) VALUES
(1, 'مطعم نجد فيليج', 'سعودي تقليدي', 'أطباق نجدية أصيلة بأجواء تراثية.', 'https://images.unsplash.com/photo-1771285119318-b342c3ecc51c?auto=format&fit=crop&w=1200&q=75'),
(3, 'مطعم الدرعية للعشاء', 'سعودي معاصر', 'عشاء راقٍ بتقديم عصري للمأكولات السعودية.', 'https://images.unsplash.com/photo-1771285119318-b342c3ecc51c?auto=format&fit=crop&w=1200&q=75'),
(4, 'قهوة ومعمول المصمك', 'كافيه', 'قهوة سعودية وحلويات تمر بجوار القصر.', 'https://images.unsplash.com/photo-1774791500971-ddaafd214520?auto=format&fit=crop&w=1200&q=75'),
(5, 'مقهى ليالي جدة', 'كافيه وحلويات', 'جلسات شعبية وحلويات حجازية في قلب البلد.', 'https://images.unsplash.com/photo-1774791500971-ddaafd214520?auto=format&fit=crop&w=1200&q=75'),
(6, 'مطعم سمك الكورنيش', 'مأكولات بحرية', 'سمك طازج من البحر الأحمر على الكورنيش.', 'https://images.unsplash.com/photo-1771285119318-b342c3ecc51c?auto=format&fit=crop&w=1200&q=75'),
(5, 'مطعم حارة البلد', 'حجازي', 'مأكولات حجازية تقليدية في أزقة البلد.', 'https://images.unsplash.com/photo-1771285119318-b342c3ecc51c?auto=format&fit=crop&w=1200&q=75'),
(9, 'مطعم صيادية فرسان', 'مأكولات بحرية', 'مأكولات بحرية فرسانية مطبوخة على الطريقة المحلية.', 'https://images.unsplash.com/photo-1771285119318-b342c3ecc51c?auto=format&fit=crop&w=1200&q=75'),
(11, 'مطعم المندي الجنوبي', 'سعودي جنوبي', 'أطباق جازانية تقليدية على الفحم.', 'https://images.unsplash.com/photo-1771285119318-b342c3ecc51c?auto=format&fit=crop&w=1200&q=75'),
(11, 'كافيه كورنيش جازان', 'كافيه', 'قهوة بالزنجبيل وحلويات خفيفة بإطلالة بحرية.', 'https://images.unsplash.com/photo-1774791500971-ddaafd214520?auto=format&fit=crop&w=1200&q=75'),
(13, 'مطعم إرث العلا', 'عربي معاصر', 'مشاوي ومنتجات مزارع العلا في أجواء فاخرة.', 'https://images.unsplash.com/photo-1771285119318-b342c3ecc51c?auto=format&fit=crop&w=1200&q=75'),
(15, 'مقهى الواحة', 'كافيه', 'مقهى هادئ في البلدة القديمة بتمر ومشروبات العلا.', 'https://images.unsplash.com/photo-1774791500971-ddaafd214520?auto=format&fit=crop&w=1200&q=75'),
(14, 'مطعم نجمة الصحراء', 'مأكولات صحراوية', 'عشاء صحراوي على الفحم تحت النجوم.', 'https://images.unsplash.com/photo-1771285119318-b342c3ecc51c?auto=format&fit=crop&w=1200&q=75');

INSERT INTO menu_items (place_id, item_name, price, is_available) VALUES
(1, 'كبسة لحم نجدية', 95.00, TRUE),
(1, 'جريش بالدجاج', 70.00, TRUE),
(1, 'مرقوق لحم', 80.00, TRUE),
(1, 'قرصان بالخضار', 75.00, TRUE),
(2, 'مندي لحم', 110.00, TRUE),
(2, 'سليق بالدجاج', 85.00, TRUE),
(2, 'ستيك لحم محلي', 160.00, TRUE),
(2, 'أسيدة بالعسل', 40.00, TRUE),
(3, 'قهوة سعودية بالهيل', 25.00, TRUE),
(3, 'تمر سكري بالقشطة', 35.00, TRUE),
(3, 'معمول بالتمر', 30.00, TRUE),
(3, 'شاي كرك', 18.00, TRUE),
(4, 'قهوة عربية وتمر', 35.00, TRUE),
(4, 'مطبّق حلو', 40.00, TRUE),
(4, 'ليمون بالنعناع', 22.00, TRUE),
(4, 'كنافة بالقشطة', 45.00, TRUE),
(5, 'سمك مشوي مع الرز', 90.00, TRUE),
(5, 'جمبري مقلي', 120.00, FALSE),
(5, 'شوربة سمك', 35.00, TRUE),
(5, 'سلطة حارة', 28.00, TRUE),
(6, 'مطبّق لحم', 45.00, TRUE),
(6, 'فول حجازي', 20.00, TRUE),
(6, 'سوبيا', 15.00, TRUE),
(6, 'معصوب بالموز', 35.00, TRUE),
(7, 'صيادية سمك طازج', 85.00, TRUE),
(7, 'ربيان فرسان مشوي', 110.00, TRUE),
(7, 'مجبوس سمك', 90.00, TRUE),
(7, 'ليمون بارد', 18.00, TRUE),
(8, 'مغش لحم', 70.00, TRUE),
(8, 'حنيذ لحم', 120.00, TRUE),
(8, 'عصيدة بالعسل', 35.00, TRUE),
(8, 'شاهي أحمر', 15.00, TRUE),
(9, 'قهوة بالزنجبيل', 25.00, TRUE),
(9, 'موز بالقشطة', 30.00, TRUE),
(9, 'كيك التمر', 38.00, TRUE),
(9, 'عصير مانجو', 28.00, TRUE),
(10, 'مشاوي العلا الفاخرة', 140.00, TRUE),
(10, 'لحم غنم بالتمر', 125.00, TRUE),
(10, 'سلطة مزارع العلا', 55.00, TRUE),
(10, 'حلى التمر بالفستق', 45.00, TRUE),
(11, 'قهوة العلا', 28.00, TRUE),
(11, 'عصير حمضيات', 30.00, TRUE),
(11, 'تمر مجدول', 40.00, TRUE),
(11, 'فطيرة الزعتر', 32.00, TRUE),
(12, 'مندي دجاج بالفحم', 85.00, TRUE),
(12, 'خبز تنور مع لبنة', 40.00, TRUE),
(12, 'مشاوي مشكلة', 150.00, FALSE),
(12, 'كنافة العلا', 50.00, TRUE);

INSERT INTO bookings (user_id, traveler_name, travelers, status, total_price) VALUES
(1, 'أحمد القحطاني', 2, 'confirmed', 5560.00),
(2, 'سارة العتيبي', 1, 'confirmed', 1965.00);

INSERT INTO trip_items (booking_id, item_type, flight_id, hotel_id, event_id, menu_item_id, quantity, nights) VALUES
(1, 'flight', 13, NULL, NULL, NULL, 2, 1),
(1, 'hotel', NULL, 10, NULL, NULL, 1, 2),
(1, 'event', NULL, NULL, 10, NULL, 2, 1),
(1, 'menu', NULL, NULL, NULL, 37, 2, 1),
(2, 'flight', 9, NULL, NULL, NULL, 1, 1),
(2, 'hotel', NULL, 7, NULL, NULL, 1, 3),
(2, 'event', NULL, NULL, 7, NULL, 1, 1),
(2, 'menu', NULL, NULL, NULL, 25, 1, 1);

SELECT b.booking_id,
       b.traveler_name,
       b.travelers,
       COALESCE(SUM(f.price * ti.quantity), 0)                      AS flights_total,
       COALESCE(SUM(h.price_per_night * ti.nights * ti.quantity), 0) AS hotels_total,
       COALESCE(SUM(e.ticket_price * ti.quantity), 0)               AS events_total,
       COALESCE(SUM(m.price * ti.quantity), 0)                      AS meals_total,
       COALESCE(SUM(COALESCE(f.price, 0) * ti.quantity
                  + COALESCE(h.price_per_night, 0) * ti.nights * ti.quantity
                  + COALESCE(e.ticket_price, 0) * ti.quantity
                  + COALESCE(m.price, 0) * ti.quantity), 0)         AS grand_total_sar
FROM bookings b
LEFT JOIN trip_items ti ON ti.booking_id   = b.booking_id
LEFT JOIN flights    f  ON f.flight_id     = ti.flight_id
LEFT JOIN hotels     h  ON h.hotel_id      = ti.hotel_id
LEFT JOIN events     e  ON e.event_id      = ti.event_id
LEFT JOIN menu_items m  ON m.item_id       = ti.menu_item_id
GROUP BY b.booking_id, b.traveler_name, b.travelers
ORDER BY b.booking_id;

SELECT f.flight_number, f.origin_city, c.city_name AS destination,
       f.airline, f.price, f.flight_date
FROM flights f
JOIN cities c ON c.city_id = f.destination_city_id
WHERE c.city_name = 'العلا'
  AND f.price <= 600
ORDER BY f.price ASC, f.flight_date ASC;

SELECT h.hotel_name, h.stars, h.price_per_night, a.attraction_name AS near_attraction
FROM hotels h
JOIN attractions a ON a.attraction_id = h.attraction_id
JOIN cities c      ON c.city_id       = a.city_id
WHERE c.city_name = 'العلا'
  AND h.price_per_night <= 1000
ORDER BY h.price_per_night ASC;

SELECT c.city_name,
       COUNT(DISTINCT a.attraction_id)    AS total_attractions,
       COUNT(DISTINCT h.hotel_id)         AS total_hotels,
       ROUND(AVG(h.price_per_night), 2)   AS avg_hotel_price,
       MIN(f.price)                       AS cheapest_flight,
       MAX(a.rating)                      AS top_rating
FROM cities c
LEFT JOIN flights     f ON f.destination_city_id = c.city_id
LEFT JOIN attractions a ON a.city_id             = c.city_id
LEFT JOIN hotels      h ON h.attraction_id       = a.attraction_id
GROUP BY c.city_id, c.city_name
HAVING AVG(h.price_per_night) >= 600
ORDER BY avg_hotel_price DESC;

CREATE OR REPLACE VIEW vw_city_tourism_summary AS
SELECT c.city_id,
       c.city_name,
       c.region,
       COALESCE(fl.flights_count, 0)       AS flights_count,
       fl.cheapest_flight,
       COALESCE(att.attractions_count, 0)  AS attractions_count,
       att.top_rating,
       (SELECT a2.attraction_name
        FROM attractions a2
        WHERE a2.city_id = c.city_id
        ORDER BY a2.rating DESC, a2.attraction_id
        LIMIT 1)                           AS top_attraction,
       COALESCE(ht.hotels_count, 0)        AS hotels_count,
       ht.cheapest_hotel,
       ht.avg_hotel_price,
       COALESCE(ev.events_count, 0)        AS events_count,
       COALESCE(dn.restaurants_count, 0)   AS restaurants_count
FROM cities c
LEFT JOIN (SELECT destination_city_id AS city_id, COUNT(*) AS flights_count, MIN(price) AS cheapest_flight
           FROM flights GROUP BY destination_city_id) fl ON fl.city_id = c.city_id
LEFT JOIN (SELECT city_id, COUNT(*) AS attractions_count, MAX(rating) AS top_rating
           FROM attractions GROUP BY city_id) att ON att.city_id = c.city_id
LEFT JOIN (SELECT a.city_id, COUNT(*) AS hotels_count, MIN(h.price_per_night) AS cheapest_hotel,
                  ROUND(AVG(h.price_per_night), 2) AS avg_hotel_price
           FROM hotels h JOIN attractions a ON a.attraction_id = h.attraction_id
           GROUP BY a.city_id) ht ON ht.city_id = c.city_id
LEFT JOIN (SELECT a.city_id, COUNT(*) AS events_count
           FROM events e JOIN attractions a ON a.attraction_id = e.attraction_id
           GROUP BY a.city_id) ev ON ev.city_id = c.city_id
LEFT JOIN (SELECT a.city_id, COUNT(*) AS restaurants_count
           FROM dining_places d JOIN attractions a ON a.attraction_id = d.attraction_id
           GROUP BY a.city_id) dn ON dn.city_id = c.city_id;

SELECT * FROM vw_city_tourism_summary ORDER BY cheapest_flight;
