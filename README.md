# Periodic Table Database

AI-assisted freeCodeCamp learning project for PostgreSQL, Bash, and Git.
This repository records the real migration, lookup program, and validation.

## Usage

Run chmod +x element.sh validate.sh after downloading through a web interface.
Use ./element.sh 1, ./element.sh H, or ./element.sh Hydrogen for a lookup.
Run ./validate.sh to check the specified output and missing-element behavior.

The required export periodic_table.sql contains DROP DATABASE periodic_table
and CREATE DATABASE periodic_table. Restore it only in a practice instance.
Migration SQL is intended for the original course starter database only.
Public Git commit authorship uses a GitHub noreply address.
