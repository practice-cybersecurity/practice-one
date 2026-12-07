# Practice One

Open practice materials for independent learners, study groups and instructor-led assessments. No enrolment with a particular school is required.

## Choose an exercise

| Exercise | Start here | Environment |
| --- | --- | --- |
| Ethical hacking: Kestrel Microfinance Bank | [Questions](final-exam/QUESTIONS.md) and [supporting files](final-exam/README.md) | Static evidence, your isolated DVWA/Metasploitable 2 labs, and assigned PortSwigger Academy labs |
| SQL and e-commerce data analysis | [SQL questions](questions/Readme.md) | The local PostgreSQL service below |

The PostgreSQL container is only for the SQL exercise. It does not create DVWA, Metasploitable, Splunk or a live Kestrel target. The `final-exam` directory name is retained so question links remain stable; its contents can also be used for self-study.

## Get the materials

```bash
git clone https://github.com/practice-cybersecurity/practice-one.git
cd practice-one
```

## SQL practice scenario

Analyse fictional e-commerce customer activity: visiting, adding or removing cart items, checking out and abandoning carts. Use the events as the source of truth for successful checkouts; order checkout timestamps may be unreliable.

![Customer activity flow](assets/flow.png)
![Table relationships](assets/relationships.png)

Complete `infra_setup/init.sql` using the CSV headers and relationship diagram, then write your queries in `questions/answers.sql`. The starter loads only products; completing the other tables and imports is part of the exercise. Do not enforce foreign-key constraints for this deliberately imperfect practice dataset.

## Start the SQL environment

Install Docker with Docker Compose, complete the starter SQL, and run these commands from the repository root:

```bash
docker compose up -d
docker compose logs postgres
```

Connect using DBeaver or another PostgreSQL client:

| Setting | Value |
| --- | --- |
| Host | `127.0.0.1` |
| Port | `5434` |
| Database | `practice_lab` |
| Username | `practice_user` |
| Password | `practice-local-only` |
| Schema | `practice` |

These published credentials are for the disposable local lab only. The port binds to loopback, and the database uses an internal Docker network. Do not expose this service to the internet. PostgreSQL 15 is used explicitly rather than a moving `latest` tag.

Initialization SQL runs only when the database volume is empty. Stop without deleting data using `docker compose down`. If you intentionally want to discard this lab's database and reload your revised initialization file, run:

```bash
docker compose down --volumes
docker compose up -d
```

The reset deletes this Compose project's database volume. Export anything you need first. The old `pg_data` directory is not used or migrated automatically; the new lab uses the `practice_data` named volume.

## Practice and assessment

Independent learners can work at their own pace and keep their answers locally. For a SQL submission, fork this repository, create your own `submission` branch, and open a pull request against your own fork's `main` branch. Do not submit answers to this public repository unless explicitly requested.

For ethical hacking, follow the report structure and assessment options in [the question paper](final-exam/QUESTIONS.md). An instructor may set a deadline and submission channel; neither is required for self-study.

The existing `submission` branch is a historical worked SQL attempt, not a verified answer key. Use `main` for the starter exercise. Existing contributor attribution is preserved.
