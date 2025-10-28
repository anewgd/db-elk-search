Create table family_names (
	id UUID PRIMARY KEY NOT NULL DEFAULT gen_random_uuid(),
  name varchar(20),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now() ON UPDATE now()
);

Create table full_names (
	id UUID PRIMARY KEY NOT NULL DEFAULT gen_random_uuid(),
  name varchar(20),
  family_name UUID NOT NULL,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now() ON UPDATE now(),

  CONSTRAINT family_name_fk FOREIGN KEY (family_name) REFERENCES family_names(id)
);

CREATE VIEW elasticsearch_view
AS SELECT f1.id as id, f1.name as first_name, f2.name as last_name, greatest(f1.updated_at, f2.updated_at) as updated_at FROM full_names f1
JOIN family_names f2 ON f1.family_name = f2.id;


INSERT INTO family_names (id, name)
VALUES ('c56a4262-47be-4471-8fc2-b78fa01a4364','Targaryen'),
('9033674f-e7a6-4088-b2b9-de12b4787dc4','Lannister'),
('b981f39a-07da-48b8-bfe1-0dbede6cc0b7','Stark');

INSERT INTO full_names (name, family_name)
VALUES ('Daenarys', 'c56a4262-47be-4471-8fc2-b78fa01a4364'),
('Tyrion', '9033674f-e7a6-4088-b2b9-de12b4787dc4'),
('Arya', 'b981f39a-07da-48b8-bfe1-0dbede6cc0b7');