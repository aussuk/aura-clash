create table if not exists public.game_room_messages (
  id bigint generated always as identity primary key,
  room_code text not null references public.game_rooms(code) on delete cascade,
  player smallint not null check (player in (1, 2)),
  message text not null check (char_length(message) between 1 and 500),
  created_at timestamptz not null default now()
);

create index if not exists game_room_messages_room_created_idx
  on public.game_room_messages (room_code, created_at);

alter table public.game_room_messages enable row level security;

revoke all on table public.game_room_messages from anon, authenticated;
grant all on table public.game_room_messages to service_role;
grant usage, select on sequence public.game_room_messages_id_seq to service_role;
