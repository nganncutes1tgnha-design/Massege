begin;

create policy messages_delete_own on public.direct_messages for delete to authenticated
  using (sender_id = (select auth.uid()));

grant delete on public.direct_messages to authenticated;

commit;

