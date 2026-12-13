-- ============================================================
-- 02. 테이블 DDL + 샘플 데이터
-- ============================================================

USE WAREHOUSE STUDY_WH;
USE SCHEMA STUDY_DB.RAW;

-- 고객
CREATE OR REPLACE TABLE CUSTOMERS (
  CUSTOMER_ID   NUMBER        NOT NULL PRIMARY KEY,
  NAME          VARCHAR(100)  NOT NULL,
  EMAIL         VARCHAR(200),
  CITY          VARCHAR(50),
  SIGNUP_DATE   DATE          DEFAULT CURRENT_DATE()
);

-- 상품
CREATE OR REPLACE TABLE PRODUCTS (
  PRODUCT_ID    NUMBER        NOT NULL PRIMARY KEY,
  PRODUCT_NAME  VARCHAR(100)  NOT NULL,
  CATEGORY      VARCHAR(50),
  PRICE         NUMBER(10,2)
);

-- 주문
CREATE OR REPLACE TABLE ORDERS (
  ORDER_ID      NUMBER        AUTOINCREMENT START 1001 INCREMENT 1,
  CUSTOMER_ID   NUMBER        REFERENCES CUSTOMERS(CUSTOMER_ID),
  PRODUCT_ID    NUMBER        REFERENCES PRODUCTS(PRODUCT_ID),
  QUANTITY      NUMBER,
  ORDER_TS      TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP(),
  STATUS        VARCHAR(20)
);

INSERT INTO CUSTOMERS (CUSTOMER_ID, NAME, EMAIL, CITY, SIGNUP_DATE) VALUES
  (1, '김철수', 'cs.kim@example.com',   '서울', '2026-01-05'),
  (2, '이영희', 'yh.lee@example.com',   '부산', '2026-02-11'),
  (3, '박민수', 'ms.park@example.com',  '서울', '2026-03-20'),
  (4, '최지은', 'je.choi@example.com',  '대구', '2026-04-02'),
  (5, '정우성', 'ws.jung@example.com',  '인천', '2026-05-15');

INSERT INTO PRODUCTS VALUES
  (101, '노트북',   '전자기기', 1500000),
  (102, '마우스',   '전자기기',   30000),
  (103, '키보드',   '전자기기',   80000),
  (104, '책상',     '가구',      250000),
  (105, '의자',     '가구',      180000);

INSERT INTO ORDERS (CUSTOMER_ID, PRODUCT_ID, QUANTITY, ORDER_TS, STATUS) VALUES
  (1, 101, 1, '2026-06-01 10:15:00', 'DELIVERED'),
  (1, 102, 2, '2026-06-01 10:16:00', 'DELIVERED'),
  (2, 104, 1, '2026-06-03 14:00:00', 'SHIPPED'),
  (3, 103, 1, '2026-06-05 09:30:00', 'DELIVERED'),
  (3, 105, 2, '2026-07-10 18:45:00', 'CANCELLED'),
  (4, 101, 1, '2026-07-12 11:20:00', 'PENDING'),
  (5, 102, 5, '2026-08-01 08:00:00', 'DELIVERED'),
  (2, 103, 1, '2026-08-15 16:10:00', 'DELIVERED');

-- 대량 샘플 데이터 생성 (GENERATOR)
CREATE OR REPLACE TABLE ORDERS_BULK AS
SELECT
  SEQ4()                                         AS ORDER_ID,
  UNIFORM(1, 5, RANDOM())                        AS CUSTOMER_ID,
  UNIFORM(101, 105, RANDOM())                    AS PRODUCT_ID,
  UNIFORM(1, 10, RANDOM())                       AS QUANTITY,
  DATEADD('minute', -UNIFORM(0, 525600, RANDOM()), CURRENT_TIMESTAMP())::TIMESTAMP_NTZ AS ORDER_TS
FROM TABLE(GENERATOR(ROWCOUNT => 10000));

-- 확인
SELECT * FROM CUSTOMERS;
SELECT * FROM ORDERS ORDER BY ORDER_ID;
SELECT COUNT(*) FROM ORDERS_BULK;
