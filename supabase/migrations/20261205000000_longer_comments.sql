-- Match the app limit: comment bodies may now be up to 10,000 characters.
alter table public.report_comments drop constraint report_comments_body_check;
alter table public.report_comments add constraint report_comments_body_check
  check (char_length(body) <= 10000 and (char_length(body) >= 1 or cardinality(photos) > 0));
