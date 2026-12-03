-- null = no privacy checkbox on the form
alter table settings add column privacy_url text;
alter table settings add column newsletter_enabled boolean not null default false;
alter table registration add column newsletter boolean not null default false;
