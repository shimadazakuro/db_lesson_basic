CREATE TABLE departments (
    department_id INT UNSIGNED AUTO_INCREMENT,
    name VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (department_id)
);

ALTER TABLE people
ADD department_id INT UNSIGNED NULL AFTER email;

INSERT INTO departments (name) VALUES
    -> ('営業'),
    -> ('開発'),
    -> ('経理'),
    -> ('人事'),
    -> ('情報システム');

 INSERT INTO people (name, email, department_id, age, gender) VALUES
    -> ('孫悟空', 'son@gizumo.jp', 1, 23, 1),
    -> ('草薙もとこ', 'kusanagi@gizumo.jp', 1, 28, 2),
    -> ('アムロレイ', 'amuro@gizumo.jp', 1, 31, 1),
    -> ('マリオ', 'mario@gizumo.jp', 2, 26, 1),
    -> ('デーモン閣下', 'kogure@gizumo.jp', 2, 63, 1),
    -> ('宇多田ヒカル', 'utada@gizumo.jp', 2, 43, 1),
    -> ('緑谷いずく', 'smash@gizumo.jp', 2, 43, 1),
    -> ('鳥山明', 'toriyama@gizumo.jp', 3, 60, 1),
    -> ('藤原拓海', 'ae86@gizumo.jp', 3, 18, 1),
    -> ('綾波レイ', 'ayanami@gizumo.jp', 5, 14, 2)；
    ->
    -> ;

 INSERT INTO reports (person_id, content) VALUES
    -> (7, '本日は営業のロープレを3時間行い、アプローチ手順を確認しました。'),
    -> (8, '新規クライアントへのアポイントが1件獲得できたので共有します。'),
    -> (9, '提案資料の修正を行い、明日の商談に向けた準備を完了しました。'),
    -> (10, '開発環境の構築を行い、必要なパッケージのインストールを完了。'),
    -> (11, 'ソースコードのレビューを依頼し、修正箇所のフィードバックを受領。'),
    -> (12, '既存バグの修正パッチを適用し、テスト環境での挙動を確認しました。'),
    -> (13, '新機能のUIデザインに関するモックアップをツールで作成完了。'),
    -> (14, '経理システムのデータ移行作業に伴う、不整合データの精査を実施。'),
    -> (15, '来月の採用イベントに向けて、求人票の記載内容をブラッシュアップ。'),
    -> (16, 'セキュリティソフトのアップデート手順書をシステム部に展開した。');


 UPDATE people
    -> SET department_id = 1
    -> WHERE person_id IN (1, 3);

 UPDATE people
    -> SET department_id = 2
    -> WHERE person_id IN (2, 4, 6);


 SELECT
    ->   `name`, `age`
    -> FROM
    ->   `people`
    -> WHERE
    ->   `gender` = 1
    -> ORDER BY
    ->   `age` DESC;


`people` テーブルから `department_id` カラムが営業の レコード を抽出し昇順にソートして `name`, `email`, `age` カラム を取得。 SELECT name, email, age FROM people WHERE department_id = 1 ORDER BY created_at;


 SELECT name FROM people WHERE (gender = 2 AND age BETWEEN 20 AND 29) OR (gender = 1 AND age BETWEEN 40 AND 49);


 SELECT * FROM people WHERE department_id = 1 ORDER BY age ASC;


SELECT AVG(age) AS average_age FROM people WHERE department_id = 2 AND gender = 2;


SELECT p.name, d.name AS dept_name, r.content FROM people p INNER JOIN departments d ON p.department_id = d.department_id INNER JOIN reports r ON p.person_id = r.person_id;


 SELECT p.name FROM people p LEFT JOIN reports r ON p.person_id = r.person_id WHERE r.person_id IS NULL;


