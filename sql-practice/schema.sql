DROP TABLE IF EXISTS applications;
DROP TABLE IF EXISTS jobs;
DROP TABLE IF EXISTS companies;

CREATE TABLE companies (
  company_id INTEGER PRIMARY KEY,
  company_name TEXT NOT NULL,
  city TEXT NOT NULL,
  industry TEXT NOT NULL,
  company_type TEXT NOT NULL
);

CREATE TABLE jobs (
  job_id INTEGER PRIMARY KEY,
  company_id INTEGER NOT NULL,
  title TEXT NOT NULL,
  city TEXT NOT NULL,
  salary_min_k INTEGER,
  salary_max_k INTEGER,
  experience_level TEXT NOT NULL,
  job_type TEXT NOT NULL,
  requires_sql INTEGER NOT NULL,
  requires_python INTEGER NOT NULL,
  requires_english INTEGER NOT NULL,
  description TEXT NOT NULL,
  posted_date TEXT NOT NULL,
  FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

CREATE TABLE applications (
  application_id INTEGER PRIMARY KEY,
  job_id INTEGER NOT NULL,
  applied_date TEXT NOT NULL,
  status TEXT NOT NULL,
  interview_rounds INTEGER NOT NULL,
  notes TEXT,
  FOREIGN KEY (job_id) REFERENCES jobs(job_id)
);

