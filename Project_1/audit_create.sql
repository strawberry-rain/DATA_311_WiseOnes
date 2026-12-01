-- Do I remember how to do this?

prompt 
prompt Creating Tables...
prompt 

prompt
prompt Metrics...
prompt

DROP TABLE Metrics CASCADE CONSTRAINTS;

CREATE TABLE Metrics(
    metric_type varchar2(16),
    metric_val number(6,2),
    updated date,
    primary key (metric_type)
);

prompt
prompt Location...
prompt

DROP TABLE Location CASCADE CONSTRAINTS;

CREATE TABLE Location(
    location_name varchar2(30),
    shorthand varchar2(3),
    primary key (location_name)
);

prompt
prompt Employee...
prompt

DROP TABLE Employee CASCADE CONSTRAINTS;

CREATE TABLE Employee(
    emp_id varchar2(6),
    name varchar2(20),
    primary key (emp_id)
);

prompt
prompt Audit...
prompt

DROP TABLE Audit CASCADE CONSTRAINTS;

CREATE TABLE Audit(
    audit_id varchar2(6),
    emp_id varchar2(6),
    loc varchar2(3),
    audit_date date,
    dumpster_type varchar2(1) CONSTRAINT type CHECK (dumpster_type in ('L', 'R', 'C')),
    total_weight number(3, 2),
    raw_landfill number(2, 2),
    raw_recycling number(2, 2),
    raw_compost number(2, 2),
    perc_vol_L number(2),
    perc_vol_R number(2),
    perc_vol_C number(2),
    most_common_item varchar2(10),
    reccomendation varchar2(100),
    raw_univ number(2, 2),
    raw_hazard number(2, 2),
    raw_other number(2, 2),
    perc_vol_U number(2),
    perc_vol_H number(2),
    perc_vol_O number(2),
    primary key (audit_id),
    foreign key (emp_id) references Employee (emp_id),
    foreign key (loc) references Location (shorthand)

);