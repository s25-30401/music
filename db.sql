-- 1. 앨범 테이블 생성
CREATE TABLE album (
    id NUMBER PRIMARY KEY,
    title VARCHAR2(100),
    artist VARCHAR2(100),
    release_date DATE,
    genre VARCHAR2(50)
);

-- 2. 판매 테이블 생성
CREATE TABLE sale (
    id NUMBER PRIMARY KEY,
    album_id NUMBER,
    sale_date DATE,
    quantity NUMBER,
    FOREIGN KEY (album_id) REFERENCES album(id)
);

-- 3. 시퀀스 생성
CREATE SEQUENCE album_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE sale_seq START WITH 1 INCREMENT BY 1;

-- 4. 너가 원하는 아티스트 중심 샘플 앨범 데이터 삽입
INSERT INTO album (id, title, artist, release_date, genre) VALUES (album_seq.NEXTVAL, 'Whole Lotta Red', 'Playboi Carti', TO_DATE('2020-12-25', 'YYYY-MM-DD'), 'Trap');
INSERT INTO album (id, title, artist, release_date, genre) VALUES (album_seq.NEXTVAL, 'Project X', 'Ken Carson', TO_DATE('2021-07-23', 'YYYY-MM-DD'), 'Trap');
INSERT INTO album (id, title, artist, release_date, genre) VALUES (album_seq.NEXTVAL, 'Snot or Not', 'Homixide Gang', TO_DATE('2023-04-19', 'YYYY-MM-DD'), 'Rage');
INSERT INTO album (id, title, artist, release_date, genre) VALUES (album_seq.NEXTVAL, 'Tec', 'Lil Tecca', TO_DATE('2023-09-22', 'YYYY-MM-DD'), 'Hip-hop');
INSERT INTO album (id, title, artist, release_date, genre) VALUES (album_seq.NEXTVAL, 'Soft Sculptures', 'Oklou', TO_DATE('2021-03-15', 'YYYY-MM-DD'), 'Electronic');
INSERT INTO album (id, title, artist, release_date, genre) VALUES (album_seq.NEXTVAL, 'Digital Bloom', 'xsty*', TO_DATE('2024-11-05', 'YYYY-MM-DD'), 'Hyperpop');
INSERT INTO album (id, title, artist, release_date, genre) VALUES (album_seq.NEXTVAL, 'Jetpay Love', 'nettspend', TO_DATE('2023-12-12', 'YYYY-MM-DD'), 'Experimental');
INSERT INTO album (id, title, artist, release_date, genre) VALUES (album_seq.NEXTVAL, 'VOYAGER', 'Osamason', TO_DATE('2024-05-01', 'YYYY-MM-DD'), 'Emo-Rap');
INSERT INTO album (id, title, artist, release_date, genre) VALUES (album_seq.NEXTVAL, 'ZIGZAG BOULEVARD', 'Che', TO_DATE('2023-06-30', 'YYYY-MM-DD'), 'Alt-Trap');
INSERT INTO album (id, title, artist, release_date, genre) VALUES (album_seq.NEXTVAL, 'Fast Life Symphony', '2hollis', TO_DATE('2024-02-14', 'YYYY-MM-DD'), 'Drill');

-- 5. 판매 데이터 삽입 (최근 날짜 기준, Top5 차트 가능하도록)
INSERT INTO sale (id, album_id, sale_date, quantity) VALUES (sale_seq.NEXTVAL, 1, TO_DATE('2025-08-17', 'YYYY-MM-DD'), 300);
INSERT INTO sale (id, album_id, sale_date, quantity) VALUES (sale_seq.NEXTVAL, 2, TO_DATE('2025-08-18', 'YYYY-MM-DD'), 250);
INSERT INTO sale (id, album_id, sale_date, quantity) VALUES (sale_seq.NEXTVAL, 3, TO_DATE('2025-08-19', 'YYYY-MM-DD'), 120);
INSERT INTO sale (id, album_id, sale_date, quantity) VALUES (sale_seq.NEXTVAL, 4, TO_DATE('2025-08-19', 'YYYY-MM-DD'), 95);
INSERT INTO sale (id, album_id, sale_date, quantity) VALUES (sale_seq.NEXTVAL, 5, TO_DATE('2025-08-19', 'YYYY-MM-DD'), 180);
INSERT INTO sale (id, album_id, sale_date, quantity) VALUES (sale_seq.NEXTVAL, 6, TO_DATE('2025-08-19', 'YYYY-MM-DD'), 210);
INSERT INTO sale (id, album_id, sale_date, quantity) VALUES (sale_seq.NEXTVAL, 7, TO_DATE('2025-08-19', 'YYYY-MM-DD'), 80);
INSERT INTO sale (id, album_id, sale_date, quantity) VALUES (sale_seq.NEXTVAL, 8, TO_DATE('2025-08-18', 'YYYY-MM-DD'), 190);
INSERT INTO sale (id, album_id, sale_date, quantity) VALUES (sale_seq.NEXTVAL, 9, TO_DATE('2025-08-17', 'YYYY-MM-DD'), 170);
INSERT INTO sale (id, album_id, sale_date, quantity) VALUES (sale_seq.NEXTVAL, 10, TO_DATE('2025-08-19', 'YYYY-MM-DD'), 160);
