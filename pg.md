# PG

*Generated: 2026-12-08 08:16*


## HELP

**`help (phe) [filter]`** - Show help, optionally filtered by pattern


## SESSION

**`connect (pc) [db_name]`**

**`set connection defaults (pscd) <host> <port> <db_name> <username> <PASSWORD>`**

**`print connection details (ppcd)`**


## DICTIONARY

**`describe (pd) <db_name> <schema_name> <object_name>`**

**`list databases (pld)`**

**`list indices (pli) <db_name> [schema_name]`**

**`list schema (pls) [db_name]`**

**`list tables (plt) <db_name> [schema_name]`**

**`list objects (plo) <db_name> [schema_name]`**

**`search dictionary (psd) <db_name> <search_term>`** - % matches multiple chars (inc. none), _ matches a single char


## QUERY

**`run sql (prs) <db_name> <sql>`**

**`select all (psa) <db_name> [schema_name] <table_name>`**

**`truncate table (ptt) <db_name> [schema_name] <table_name>`**

