-- Blog posts take registrations too. event_id is now the id of a CMS event or post, and kind says
-- which; the same number can be both, so kind is part of every key.
create type target_kind as enum ('event', 'post');

alter table registration drop constraint registration_event_id_fkey;
alter table event_config add column kind target_kind not null default 'event';
alter table registration add column kind target_kind not null default 'event';
-- existing rows are events; new rows must say what they are
alter table event_config alter column kind drop default;
alter table registration alter column kind drop default;

alter table event_config drop constraint event_config_pkey, add primary key (kind, event_id);
alter table registration add foreign key (kind, event_id) references event_config (kind, event_id) on delete restrict;

drop index registration_event_status;
create index registration_event_status on registration (kind, event_id, status, created_at);
drop index registration_active_email;
create unique index registration_active_email on registration (kind, event_id, lower(email))
    where status <> 'cancelled';
